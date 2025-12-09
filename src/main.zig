const std = @import("std");
const zlicing = @import("zlicing");

pub fn main() !void {
    // Prints to stderr, ignoring potential errors.

    const devTeam = [_]zlicing.User{
        zlicing.User.init("Alice", 30, .Developer),
        zlicing.User.init("Bob", 25, .Manager),
        zlicing.User.init("Charlie", 28, .Intern),
    };
    std.debug.print("Dev Team Members:\n", .{});
    for (devTeam) |user| {
        std.debug.print("- Name: {s}, Age: {d}, Job: {s}\n", .{ user.name, user.age, switch (user.job) {
            .Developer => "Developer",
            .Manager => "Manager",
            .Intern => "Intern",
            .NotAssigned => "Not Assigned",
        } });
    }

    //std.debug.print("myslice: {any}\n", .{myslice});
}
