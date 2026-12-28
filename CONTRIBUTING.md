# 参与贡献

感谢你愿意一起完善 Veil · 光幕！

## 提交改动（Pull Request）

默认分支 `main` 受保护，不能直接 push。请按下面三步：

1. **从 `main` 新建你自己的分支**，命名建议 `feat/<你的名字>-<简短说明>`。
2. **把分支推到本仓库，然后向 `main` 开 Pull Request**。
3. **等仓库所有者审核合并**——只有所有者能合并到 `main`。

> 只建分支、不提 PR 是无效的，改动不会进入主干。

## 可以贡献什么

- 新增/修正车控 App 的**小组件控件规则**（`docs/` 里各品牌适配说明、`apktool/assets/presets.json`）。
- `tools/java-smali/` 下的 Java UI / 辅助组件与构建脚本。
- 文档、适配教程、使用反馈。
- Bug 修复与体验优化。

## 注意

- 保持 **Veil / 光幕** 命名（包名 `com.veil.app`，类名 `Veil*`，资源前缀 `veil_*`），统一使用 Veil / 光幕 命名。
- 提交前请确保改动可正常构建（见 `README.md` 的构建说明）。
- 请勿在仓库中提交任何 token、密钥、`local.properties`、`.jks` 签名文件或内网地址。
