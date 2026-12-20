# k-sql-oracle

K0612 · 商业数据库适配 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Oracle PL/SQL 存储过程绑定与调用引擎，校验 IN/OUT/INOUT 绑定参数模式与游标行数上限。

## 架构与安装

根门面 [`sql_oracle.k`](sql_oracle.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import sql_oracle;`：

```sh
k add kense-labs/k-sql-oracle --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](sql_oracle.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：过程编号 0..3、参数模式组合与游标行限制 0..4 共 72 组调用状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
