//! compline provides a loadable bash builtin to display completion options in the command line dynamically while typing
//
// Initial template modeled after bash's examples/loadables/template.c
// Currently, builtin only supports -h/--help,-v/--version
//

const std = @import("std");
const bash = @import("bash.zig");
const rl = @import("readline.zig");
const build_opts = @import("build_options");

fn printVersion() void {
    const version_text = std.fmt.comptimePrint(
        \\compline {s}
        \\Copyright (C) 2026 Daniel Tucker <github.com/Vision940>
        \\
        \\License MIT
    , .{build_opts.version});
    _ = std.c.printf(version_text ++ "\n");
}

fn registerCompletion() c_int {
    var template = std.mem.zeroes(bash.COMPSPEC);

    template.words = @constCast("enable disable --help --version");
    template.filterpat = @constCast("&-*");

    const spec = bash.compspec_copy(&template);
    defer bash.compspec_dispose(spec);

    return bash.progcomp_insert(@constCast("compline"), spec);
}

fn unregisterCompletion() void {
    _ = bash.progcomp_remove("compline");
}

export fn compline_builtin(list: [*c]bash.WORD_LIST) c_int {
    if (list != null) {
        const arg = std.mem.span(list.*.word.*.word);
        if (std.mem.eql(u8, arg, "--version")) {
            printVersion();
            return bash.EXECUTION_SUCCESS;
        }
    }

    bash.reset_internal_getopt();

    while (true) {
        switch (bash.internal_getopt(list, @constCast("hv"))) {
            -1 => break,
            bash.GETOPT_HELP, 'h' => {
                bash.builtin_help();
                return bash.EX_USAGE;
            },
            'v' => {
                printVersion();
                return bash.EXECUTION_SUCCESS;
            },
            else => {
                bash.builtin_usage();
                return bash.EX_USAGE;
            },
        }
    }

    // TODO
    var args = bash.loptend;
    while (args != null) : (args = args.*.next) {
        _ = std.c.printf("%s\n", args.*.word.*.word);
    }

    return 0;
}

export fn compline_builtin_load(_: [*c]u8) c_int {
    // Register completion on load
    return registerCompletion();
}

export fn compline_builtin_unload(_: [*c]u8) void {
    // Unregister completion on unload
    unregisterCompletion();
}

export var compline_doc = [_][*c]u8{
    @constCast("Command line completion plugin."),
    @constCast(""),
    @constCast("compline enable"),
    @constCast("compline disable"),
    null,
};

export var compline_struct: bash.struct_builtin = .{
    .name = @constCast("compline"),
    .function = compline_builtin,
    .flags = bash.BUILTIN_ENABLED,
    .long_doc = &compline_doc,
    .short_doc = "compline enable|disable",
    .handle = null,
};

