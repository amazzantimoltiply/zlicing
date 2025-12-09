//! By convention, root.zig is the root source file when making a library.
const std = @import("std");

pub const JobType = enum {
    Developer,
    Manager,
    Intern,
    NotAssigned,
};

pub const User = struct {
    name: []const u8,
    age: u8,
    job: JobType,
    pub fn init(name: []const u8, age: u8, j: JobType) @This() {
        return @This(){
            .name = name,
            .age = age,
            .job = j,
        };
    }
};
