//! Dummy-slot assembly for explicit-interface calls: an absent OPTIONAL dummy
//! must keep its position in the callee's argument list.

const h = @import("../harness.zig");
const std = h.std;
const sema = h.sema;
const builder_mod = h.builder_mod;
const Expr = h.Expr;
const TestHarness = h.TestHarness;
const emitCall = h.emitCall;
const emitCallSlots = h.emitCallSlots;
const makeIdent = h.makeIdent;

fn putTwoDummySignature(harness: *TestHarness, name: []const u8) !void {
    const args = try harness.arena.allocator().alloc(h.ast.sema.KnownProcedureSig.ArgSig, 2);
    args[0] = .{ .name = "a", .type_spec = sema.TypeSpec.fromResolvedKind(.integer, .integer, null), .type_explicit = true };
    args[1] = .{ .name = "b", .type_spec = sema.TypeSpec.fromResolvedKind(.integer, .integer, null), .type_explicit = true, .optional = true };
    try harness.known_procedure_sigs.put(name, .{
        .name = name,
        .kind = .subroutine,
        .arg_count = 2,
        .alt_return_count = 0,
        .args = args,
    });
}

test "an absent OPTIONAL dummy keeps its slot as a null pointer" {
    const testing = std.testing;
    const allocator = testing.allocator;

    var harness = try TestHarness.init(allocator);
    defer harness.deinit();
    try putTwoDummySignature(harness, "bar_");
    try putTwoDummySignature(harness, "baz_");

    var buffer: std.Io.Writer.Allocating = .init(allocator);
    defer buffer.deinit();
    const writer = &buffer.writer;
    var builder = builder_mod.Builder(@TypeOf(writer)).init(writer);

    const ident = try makeIdent(harness.arena.allocator(), "A");
    // The binder marks the middle optional absent explicitly.
    const slots = [_]?*Expr{ ident, null };
    _ = try emitCallSlots(&harness.ctx, &builder, "bar_", .void, &slots, true);
    try testing.expect(std.mem.indexOf(u8, writer.buffered(), "call void @bar_(ptr %a, ptr null)") != null);

    // A positional call that stops before the trailing optional pads it.
    _ = try emitCall(&harness.ctx, &builder, "baz_", .void, @constCast(&[_]*Expr{ident}), true);
    try testing.expect(std.mem.indexOf(u8, writer.buffered(), "call void @baz_(ptr %a, ptr null)") != null);
}
