const std = @import("std");
const cli = @import("cli.zig");

pub const methods = struct {
    pub const commands = struct {
        pub fn helloFn(_options: []const cli.option) bool {
            std.debug.print("Hello, ", .{});

            for (_options) |opt| {
                if (std.mem.eql(u8, opt.name, "name")) {
                    if (opt.value.len > 0) {
                        std.debug.print("{s}", .{opt.value});
                    } else {
                        std.debug.print("World", .{});
                    }
                    break;
                }
            }
            std.debug.print("!\n", .{});
            return true;
        }
    };

    pub const options = struct {
        pub fn nameFn(_: []const u8) bool {
            return true;
        }
    };
};
