namespace graph_color;

import std;
import .internal.graph_color_core;

struct ColorResult {
    ok:          bool = false,
    rc:          i64  = 0,
    colors_used: i64  = 0,
}

inline fn color_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid palette size or self-loop graph"; }
    return "graph requires more colors than max_colors";
}

inline fn color_graph(adj: const bool[:], n: i64, max_colors: i64, colors: i64[:]) -> ColorResult {
    if n <= 0 || n > 8 || max_colors <= 0 || max_colors > 8 || adj.len < 64 || colors.len < n || graph_color_core::has_self_loop(adj, n) {
        return ColorResult { ok: false, rc: 1, colors_used: 0 };
    }
    for i in 0..n { colors[i] = -1; }
    var max_c: i64 = 0;
    for u in 0..n {
        var used: bool[8] = [false; 8];
        for v in 0..n {
            if (adj[u * 8 + v] || adj[v * 8 + u]) && colors[v] >= 0 {
                used[(colors[v]) & 7] = true;
            }
        }
        var chosen: i64 = -1;
        for c in 0..max_colors {
            if !used[c] { chosen = c; break; }
        }
        if chosen < 0 { return ColorResult { ok: false, rc: 2, colors_used: 0 }; }
        colors[u] = chosen;
        if chosen + 1 > max_c { max_c = chosen + 1; }
    }
    return ColorResult { ok: true, rc: 0, colors_used: max_c };
}
