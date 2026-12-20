# k-db-firestore

K0650 · 云端文档存储 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Firestore 文档路径校验与读取器，严格校验偶分段文档路径（collection/doc/...）及非空分段，拒绝集合路径。

## 架构与安装

根门面 [`db_firestore.k`](db_firestore.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import db_firestore;`：

```sh
k add kense-labs/k-db-firestore --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](db_firestore.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：16 组含合法 2/4 段文档路径、奇段集合路径、首尾斜杠、空分段与未命中路径。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
