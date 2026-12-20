# k-nn-init

K1706 · 权重初始化 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Xavier/Glorot 与 Kaiming/He 确定性权重初始化器，校验 fan_in/fan_out 并保证权重严格落在理论区间内。

## 架构与安装

根门面 [`nn_init.k`](nn_init.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import nn_init;`：

```sh
k add kense-labs/k-nn-init --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](nn_init.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：初始化策略 0..2、fan_in/fan_out 维度组合共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
