# 有限域契约验证

- 实现提交 `8d3869878cc5af187ce7aa6d42f0d9201f3ee52a`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为无向图 k-着色引擎，拒绝含自环图并在颜色数 k 上限内贪心分配相邻无冲突颜色，无法着色返回诊断。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 6 个，为假的有 10 个。
- 输入边界为颜色上限 k 0..3 与 3 节点无向边(空图/链/三角形/自环)共 32 组着色验证。
- 契约文件 SHA-256 为 `317ca1d60f60b27044208efc9f95f77b49f10c088fb1cbc08f3eb448b3af2c3f`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if chosen < 0 { return ColorResult { ok: false, rc: 2, colors_used: 0 }; }` 改为 `        if chosen < 0 { colors[u] = 0; }` 后，第 5 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
