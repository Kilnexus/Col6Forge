const common = @import("common.zig");
const std = common.std;
const Col6Forge = common.Col6Forge;
const directive_text = @import("directive_text.zig");
const containsNoCase = directive_text.containsNoCase;
const extractDirectivePattern = directive_text.extractDirectivePattern;
const trimCr = directive_text.trimCr;

pub const SupportedDgOptions = struct {
    bounds_check: bool = false,
    sign_zero: bool = true,
    f2003_std: bool = false,
    f2008_std: bool = false,
    range_check: bool = false,
    fbackslash: bool = false,
    implicit_none: bool = false,
    default_module_private: bool = false,
    argument_mismatch_allowed: bool = false,
    allow_invalid_boz: bool = false,
    pedantic: bool = false,
    unsigned_enabled: bool = false,
    cray_pointer: bool = false,
    realloc_lhs: bool = true,
    max_array_constructor_elements: usize = 65535,
    fixed_form: Col6Forge.frontend.fixed_form.Options = .{},
};

pub fn hasUnsupportedDgOptions(text: []const u8, run_mode: bool) bool {
    if (containsNoCase(text, "dg-add-options")) return true;

    var it = std.mem.splitScalar(u8, text, '\n');
    while (it.next()) |raw_line| {
        const line = trimCr(raw_line);
        if (!containsNoCase(line, "dg-options") and !containsNoCase(line, "dg-additional-options")) continue;

        if (containsNoCase(line, "dg-options")) {
            const payload = extractDirectivePattern(line, "dg-options") orelse return true;
            if (optionsTextHasUnsupportedFlags(payload, run_mode)) return true;
        }
        if (containsNoCase(line, "dg-additional-options")) {
            const payload = extractDirectivePattern(line, "dg-additional-options") orelse return true;
            if (optionsTextHasUnsupportedFlags(payload, run_mode)) return true;
        }
    }
    return false;
}

fn optionsTextHasUnsupportedFlags(text: []const u8, run_mode: bool) bool {
    // Flags that need a feature we do not implement yet stay unsupported in
    // both modes: preprocessing, coarrays, OpenMP/OpenACC, DEC extensions.
    const feature_gap = containsNoCase(text, "-fopenmp") or
        containsNoCase(text, "-fopenacc") or
        containsNoCase(text, "-fcoarray") or
        containsNoCase(text, "-cpp") or
        containsNoCase(text, "-fdec");
    if (feature_gap) return true;
    // In full mode the dialect switches, -nocpp and the form selectors are
    // accepted: the dialect policy and fixed/free-form selection are part of
    // the pipeline options, so such cases can be compiled instead of skipped.
    if (run_mode) return false;
    return containsNoCase(text, "-std=") or
        containsNoCase(text, "-nocpp") or
        containsNoCase(text, "-ffixed-form") or
        containsNoCase(text, "-ffree-form");
}

pub fn parseSupportedDgOptions(text: []const u8) SupportedDgOptions {
    var result: SupportedDgOptions = .{};
    var it = std.mem.splitScalar(u8, text, '\n');
    while (it.next()) |raw_line| {
        const line = trimCr(raw_line);
        if (!containsNoCase(line, "dg-options") and !containsNoCase(line, "dg-additional-options")) continue;
        // `-fbounds-check` and `-fcheck=all` are the spellings the suite uses
        // most; mapping only `-fcheck=bounds` left those cases without the
        // runtime checks their dg-output/shouldfail expectations describe.
        if (containsNoCase(line, "-fno-bounds-check")) {
            result.bounds_check = false;
        } else if (containsNoCase(line, "-fbounds-check") or
            containsNoCase(line, "-fcheck=all") or
            containsNoCase(line, "-fcheck=bounds"))
        {
            result.bounds_check = true;
        }
        if (containsNoCase(line, "-fcheck=none")) result.bounds_check = false;
        if (containsNoCase(line, "-fno-sign-zero")) result.sign_zero = false;
        if (containsNoCase(line, "-fsign-zero")) result.sign_zero = true;
        if (containsNoCase(line, "-std=f2003")) result.f2003_std = true;
        if (containsNoCase(line, "-std=f2008")) result.f2008_std = true;
        if (containsNoCase(line, "-fno-range-check")) result.range_check = false;
        if (containsNoCase(line, "-frange-check")) result.range_check = true;
        if (containsNoCase(line, "-fno-backslash")) result.fbackslash = false;
        if (containsNoCase(line, "-fbackslash")) result.fbackslash = true;
        if (containsNoCase(line, "-fimplicit-none")) result.implicit_none = true;
        if (containsNoCase(line, "-fmodule-private")) result.default_module_private = true;
        if (containsNoCase(line, "-fallow-argument-mismatch")) result.argument_mismatch_allowed = true;
        if (containsNoCase(line, "-fallow-invalid-boz")) result.allow_invalid_boz = true;
        if (containsNoCase(line, "-pedantic")) result.pedantic = true;
        if (containsNoCase(line, "-funsigned")) result.unsigned_enabled = true;
        if (containsNoCase(line, "-fno-realloc-lhs")) result.realloc_lhs = false;
        if (containsNoCase(line, "-frealloc-lhs")) result.realloc_lhs = true;
        if (containsNoCase(line, "-fcray-pointer")) result.cray_pointer = true;
        if (parseMaxArrayConstructorElements(line)) |limit| result.max_array_constructor_elements = limit;
        if (containsNoCase(line, "-fd-lines-as-code")) result.fixed_form.d_lines = .code;
        if (containsNoCase(line, "-fd-lines-as-comments")) result.fixed_form.d_lines = .comments;
        if (containsNoCase(line, "-ffixed-line-length-0") or containsNoCase(line, "-ffixed-line-length-none")) result.fixed_form.line_length = null;
        if (containsNoCase(line, "-ffixed-line-length-72")) result.fixed_form.line_length = 72;
        if (containsNoCase(line, "-ffixed-line-length-80")) result.fixed_form.line_length = 80;
        if (containsNoCase(line, "-ffixed-line-length-132")) result.fixed_form.line_length = 132;
    }
    return result;
}

fn parseMaxArrayConstructorElements(line: []const u8) ?usize {
    const prefix = "-fmax-array-constructor=";
    const start = std.ascii.findIgnoreCase(line, prefix) orelse return null;
    const value_start = start + prefix.len;
    var value_end = value_start;
    while (value_end < line.len and std.ascii.isDigit(line[value_end])) value_end += 1;
    if (value_end == value_start) return null;
    return std.fmt.parseInt(usize, line[value_start..value_end], 10) catch null;
}
