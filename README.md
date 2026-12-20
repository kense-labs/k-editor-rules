# k-editor-rules

K1273 · 编辑行为配置 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

编辑器行为规则（缩进风格、行尾符、最大行宽）验证与合并器，拒绝非法缩进宽度或未知行尾模式。

## 架构与安装

根门面 [`editor_rules.k`](editor_rules.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import editor_rules;`：

```sh
k add kense-labs/k-editor-rules --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](editor_rules.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：缩进宽、行尾类型、换行限宽与空格标志共 48 组编辑规则验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
