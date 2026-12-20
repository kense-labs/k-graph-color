import std;
import graph_color from "..";

fn main() {
    // Triangle K3 needs 3 colors
    var k3: bool[64] = [false; 64];
    k3[0 * 8 + 1] = true; k3[1 * 8 + 2] = true; k3[0 * 8 + 2] = true;
    var cs: i64[3] = [-1; 3];
    let r = graph_color::color_graph(k3[..], 3, 3, cs[..]);
    assert(r.ok && r.colors_used == 3 && cs[0] != cs[1] && cs[1] != cs[2] && cs[0] != cs[2]);

    let bad = graph_color::color_graph(k3[..], 3, 2, cs[..]);
    assert(!bad.ok && bad.rc == 2);
    assert(graph_color::color_diagnostic(bad.rc) == "graph requires more colors than max_colors");
    // edge coverage
    let inv = graph_color::color_graph(k3[..], 0, 3, cs[..]);
    assert(!inv.ok && inv.rc == 1 && graph_color::color_diagnostic(inv.rc) == "invalid palette size or self-loop graph");
    print("E2E OK");
}
