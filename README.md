# k-ui-gesture

K1209 · 手势识别 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

指针手势识别状态机，依据位移向量与持续时间区分点击、长按与四向滑动手势，拒绝负时长样本。

## 架构与安装

根门面 [`ui_gesture.k`](ui_gesture.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ui_gesture;`：

```sh
k add kense-labs/k-ui-gesture --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](ui_gesture.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：水平/垂直位移与按压时长组合共 48 组手势分类验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
