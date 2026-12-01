//
// Adapted from `zig translate-c` output
// Implements bash definitions for compline functionality
//

// Bash Constants
pub const EXECUTION_SUCCESS: c_int = 0;
pub const EX_USAGE: c_int = 258;
pub const BUILTIN_ENABLED: c_int = 0x01;
pub const GETOPT_HELP: c_int = -99;

// Bash Structs
pub const WORD_DESC = extern struct {
    word: [*c]u8,
    flags: c_int,
};

pub const WORD_LIST = extern struct {
    next: [*c]WORD_LIST,
    word: [*c]WORD_DESC,
};

pub const sh_builtin_func_t =
    fn ([*c]WORD_LIST) callconv(.c) c_int;

pub const struct_builtin = extern struct {
    name: [*c]u8,
    function: ?*const sh_builtin_func_t,
    flags: c_int,
    long_doc: [*c]const [*c]u8,
    short_doc: [*c]const u8,
    handle: [*c]u8,
};

// Bash Functions
pub extern fn reset_internal_getopt() void;
pub extern fn internal_getopt([*c]WORD_LIST, [*c]u8) c_int;
pub extern fn builtin_help() void;
pub extern fn builtin_usage() void;

// Bash Completion
pub const COMPSPEC = extern struct {
    refcount: c_int,
    actions: c_ulong,
    options: c_ulong,
    globpat: [*c]u8,
    words: [*c]u8,
    prefix: [*c]u8,
    suffix: [*c]u8,
    funcname: [*c]u8,
    command: [*c]u8,
    lcommand: [*c]u8,
    filterpat: [*c]u8,
};
pub extern fn compspec_copy(*COMPSPEC) *COMPSPEC;
pub extern fn compspec_dispose(*COMPSPEC) void;
pub extern fn progcomp_insert([*c]u8, *COMPSPEC) c_int;
pub extern fn progcomp_remove([*c]const u8) c_int;

// Bash Variables
pub extern var loptend: [*c]WORD_LIST;

