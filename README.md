# k-graph-color

K0775 · 图着色 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

无向图 k-着色引擎，拒绝含自环图并在颜色数 k 上限内贪心分配相邻无冲突颜色，无法着色返回诊断。

## 架构与安装

根门面 [`graph_color.k`](graph_color.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import graph_color;`：

```sh
k add kense-labs/k-graph-color --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](graph_color.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：颜色上限 k 0..3 与 3 节点无向边(空图/链/三角形/自环)共 32 组着色验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
