//
// Adapted from `zig translate-c` output
// Implements readline definitions for compline functionality
//

pub extern var rl_point: c_int;
pub extern var rl_end: c_int;
pub extern var rl_line_buffer: [*c]u8;

pub extern fn rl_redisplay() void;
pub extern fn rl_insert_text([*c]const u8) c_int;

