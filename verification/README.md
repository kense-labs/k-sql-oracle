# 有限域契约验证

- 实现提交 `a00049f652fedb8af065bd87a3aca09064d04a49`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为Oracle PL/SQL 存储过程绑定与调用引擎，校验 IN/OUT/INOUT 绑定参数模式与游标行数上限。
- [独立判据及枚举](model.k) 生成 60 个观察值，期望为真的有 12 个，为假的有 48 个。
- 输入边界为过程编号 0..3、参数模式组合与游标行限制 0..4 共 72 组调用状态。
- 契约文件 SHA-256 为 `ce0770e78a2d3067db5884a0db2b4a8e03699346a52635c3b7327e7bc37e14aa`。

## 结果

```text
states: 119 generated, 60 distinct, 0 left on queue, depth 2
actions (times enabled): Done=59 Evaluate=59
VERDICT: PASS
states: 121 generated, 61 distinct, 0 left on queue, depth 2
actions (times enabled): Done=60 Evaluate=60
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if proc_id < 1 || proc_id > 3 {` 改为 `    if proc_id < 1 || proc_id >= 3 {` 后，第 40 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
