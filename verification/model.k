import std;
import graph_color from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for k in 0..4 {
        for kind in 0..4 {
            // kind: 0=edgeless(chi=1), 1=path 0-1-2(chi=2), 2=K3(chi=3), 3=self-loop(invalid)
            var adj: bool[64] = [false; 64];
            if kind == 1 { adj[0 * 8 + 1] = true; adj[1 * 8 + 2] = true; }
            else if kind == 2 { adj[0 * 8 + 1] = true; adj[1 * 8 + 2] = true; adj[0 * 8 + 2] = true; }
            else if kind == 3 { adj[0] = true; }
            let chi = if kind == 0 { 1 } else if kind == 1 { 2 } else { 3 };
            let exp = kind < 3 && k >= chi;
            var cs: i64[3] = [-1; 3];
            let r = graph_color::color_graph(adj[..], 3, k, cs[..]);
            var valid_col = true;
            if exp {
                for u in 0..3 {
                    if cs[u] < 0 || cs[u] >= k { valid_col = false; }
                    for v in 0..3 {
                        if (adj[u * 8 + v] || adj[v * 8 + u]) && cs[u] == cs[v] { valid_col = false; }
                    }
                }
            }
            let post = if exp { r.rc == 0 && r.colors_used == chi && valid_col } else { r.rc > 0 && r.colors_used == 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
