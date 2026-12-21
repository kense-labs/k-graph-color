namespace graph_color_core;

import std;

inline fn has_self_loop(adj: const bool[:], n: i64) -> bool {
    for i in 0..n { if adj[i * 8 + i] { return true; } }
    return false;
}
