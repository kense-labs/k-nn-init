# 有限域契约验证

- 实现提交 `c885c9380296f101167d80f11ee93e0e04b681ce`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为Xavier/Glorot 与 Kaiming/He 确定性权重初始化器，校验 fan_in/fan_out 并保证权重严格落在理论区间内。
- [独立判据及枚举](model.k) 生成 18 个观察值，期望为真的有 8 个，为假的有 10 个。
- 输入边界为初始化策略 0..2、fan_in/fan_out 维度组合共 24 组状态。
- 契约文件 SHA-256 为 `d13cf9c3a8c39dabe0fc616761d3ac91ad678c4312b0b7f6250bd4ecab73ee38`。

## 结果

```text
states: 35 generated, 18 distinct, 0 left on queue, depth 2
actions (times enabled): Done=17 Evaluate=17
VERDICT: PASS
states: 37 generated, 19 distinct, 0 left on queue, depth 2
actions (times enabled): Done=18 Evaluate=18
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if mode < 0 || mode > 1 || fan_in < 1 || fan_out < 1 || fan_in * fan_out > 64 {` 改为 `    if mode < 0 || mode >= 1 || fan_in < 1 || fan_out < 1 || fan_in * fan_out > 64 {` 后，第 8 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
