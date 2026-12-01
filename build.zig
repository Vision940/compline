//
// Adapted from https://ziglang.org/learn/build-system/#dynamic-library
//

const std = @import("std");
const zon = @import("build.zig.zon");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const options = b.addOptions();
    options.addOption([]const u8, "version", "v" ++ zon.version);

    const libcompline = b.addLibrary(.{
        .name = "compline",
        .linkage = .dynamic,
        .version = std.SemanticVersion.parse(zon.version) catch unreachable,
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/compline.zig"),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .pic = true,
        }),
    });

    libcompline.root_module.addOptions("build_options", options);
    b.installArtifact(libcompline);
}

