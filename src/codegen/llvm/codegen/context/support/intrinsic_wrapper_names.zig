//! Registration of LLVM wrapper functions for intrinsic procedures passed as
//! actual arguments (for example `call foo(abs, x)`).
const std = @import("std");
const llvm_types = @import("../../../types.zig");

pub fn ensure(ctx: anytype, name: []const u8) !?[]const u8 {
    if (std.ascii.eqlIgnoreCase(name, "ABS")) {
        const wrapper = "__cf_intrinsic_abs";
        if (!ctx.intrinsic_wrappers.contains(wrapper)) {
            _ = try ctx.ensureDeclRaw("fabsf", .f32, &[_]llvm_types.IRType{.f32}, false);
            try ctx.intrinsic_wrappers.put(wrapper, .fabs);
        }
        return wrapper;
    }
    if (std.ascii.eqlIgnoreCase(name, "ALOG10")) {
        const wrapper = "__cf_intrinsic_alog10";
        if (!ctx.intrinsic_wrappers.contains(wrapper)) {
            _ = try ctx.ensureDeclRaw("log10f", .f32, &[_]llvm_types.IRType{.f32}, false);
            try ctx.intrinsic_wrappers.put(wrapper, .alog10);
        }
        return wrapper;
    }
    if (std.ascii.eqlIgnoreCase(name, "IABS")) {
        const wrapper = "__cf_intrinsic_iabs";
        if (!ctx.intrinsic_wrappers.contains(wrapper)) {
            try ctx.intrinsic_wrappers.put(wrapper, .iabs);
        }
        return wrapper;
    }
    if (std.ascii.eqlIgnoreCase(name, "SIN")) {
        const wrapper = "__cf_intrinsic_sin";
        if (!ctx.intrinsic_wrappers.contains(wrapper)) {
            _ = try ctx.ensureDeclRaw("sinf", .f32, &[_]llvm_types.IRType{.f32}, false);
            try ctx.intrinsic_wrappers.put(wrapper, .sin);
        }
        return wrapper;
    }
    if (std.ascii.eqlIgnoreCase(name, "DCOS")) {
        const wrapper = "__cf_intrinsic_dcos";
        if (!ctx.intrinsic_wrappers.contains(wrapper)) {
            _ = try ctx.ensureDeclRaw("cos", .f64, &[_]llvm_types.IRType{.f64}, false);
            try ctx.intrinsic_wrappers.put(wrapper, .dcos);
        }
        return wrapper;
    }
    if (std.ascii.eqlIgnoreCase(name, "DCOSH")) {
        const wrapper = "__cf_intrinsic_dcosh";
        if (!ctx.intrinsic_wrappers.contains(wrapper)) {
            _ = try ctx.ensureDeclRaw("cosh", .f64, &[_]llvm_types.IRType{.f64}, false);
            try ctx.intrinsic_wrappers.put(wrapper, .dcosh);
        }
        return wrapper;
    }
    if (std.ascii.eqlIgnoreCase(name, "DEXP")) {
        const wrapper = "__cf_intrinsic_dexp";
        if (!ctx.intrinsic_wrappers.contains(wrapper)) {
            _ = try ctx.ensureDeclRaw("exp", .f64, &[_]llvm_types.IRType{.f64}, false);
            try ctx.intrinsic_wrappers.put(wrapper, .dexp);
        }
        return wrapper;
    }
    if (std.ascii.eqlIgnoreCase(name, "CONJG")) {
        const wrapper = "__cf_intrinsic_conjg";
        if (!ctx.intrinsic_wrappers.contains(wrapper)) {
            try ctx.intrinsic_wrappers.put(wrapper, .conjg);
        }
        return wrapper;
    }
    return null;
}
