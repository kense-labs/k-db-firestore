# 有限域契约验证

- 实现提交 `d83bf86636eb4c3e348c4a22cb699073bec32dc1`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为Firestore 文档路径校验与读取器，严格校验偶分段文档路径（collection/doc/...）及非空分段，拒绝集合路径。
- [独立判据及枚举](model.k) 生成 12 个观察值，期望为真的有 5 个，为假的有 7 个。
- 输入边界为16 组含合法 2/4 段文档路径、奇段集合路径、首尾斜杠、空分段与未命中路径。
- 契约文件 SHA-256 为 `9d5f497f650995f10f074cf3aaff49bc241ab4846166ca1246e9008ce006df69`。

## 结果

```text
states: 23 generated, 12 distinct, 0 left on queue, depth 2
actions (times enabled): Done=11 Evaluate=11
VERDICT: PASS
states: 25 generated, 13 distinct, 0 left on queue, depth 2
actions (times enabled): Done=12 Evaluate=12
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if segs <= 0 || (segs % 2) != 0 {` 改为 `    if segs <= 0 || (segs % 2) == 0 {` 后，第 0 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
