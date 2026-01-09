const std = @import("std");

pub fn main() !void {
    const address = try std.net.Address.parseIp4("127.0.0.1", 9999);

    var server = try address.listen(std.net.Address.ListenOptions{});
    defer server.deinit();

    var conn = try server.accept();
    defer conn.stream.close();

    const n = try conn.stream.write("hi");
    std.debug.print("Wrote {d} bytes...\n", .{n});
}
