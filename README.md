# k-binaryfmt-archive

K1175 · 对象库符号索引 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Unix ar 对象库成员遍历器，校验 !<arch>\n 魔数与成员偶数对齐填充规则，拒绝越界成员尺寸。

## 架构与安装

根门面 [`binaryfmt_archive.k`](binaryfmt_archive.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import binaryfmt_archive;`：

```sh
k add kense-labs/k-binaryfmt-archive --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](binaryfmt_archive.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：魔数、奇数/偶数成员尺寸填充与截断缓冲共 24 组对象库遍历。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
