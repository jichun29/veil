# Java 组件 → smali 构建链

`apktool b` 只编译 `apktool/smali*`。本目录保存 Veil 自有 UI 与辅助组件的 Java 源码和编译脚本，
便于后续 AI 直接修改 Java 再生成 smali，不必手工维护巨型 `Panel.smali` 寄存器。

## 组件

| 类 | 作用 |
|---|---|
| `HomeTabs` | 底部 4 标签导航（车况 / 外观 / 设置 / 我的）与卡片分流 |
| `VeilUpdate` | 每次冷启动联网检查 `https://veil.jichun29.cc.cd/version.json`，弹窗后跳夸克下载页 |
| `BrandInstall` | 「未安装车企APP」行点击 → 跳本机应用商店对应官方包名，失败回退应用宝网页 |
| `LogExport` | 本地生成脱敏诊断日志 `.txt` → `VeilLogProvider` 分享给 QQ 群管理员，或复制文本 |
| `VeilLogProvider` | 只读 ContentProvider（`com.veil.app.logfiles`），供系统分享面板读取日志文件 |
| `VeilSupport` | 「我的 → QQ 交流群」弹窗：群号 1135269310、二维码海报展示/保存、复制群号、打开 QQ |
| `VeilUI` / `VeilConfig` | 深色圆角弹窗、Toast、剪贴板、群号与下载链接常量 |

## 重新生成 smali

```bash
ANDROID_HOME=/path/to/Android \
APKTOOL_JAR=/path/to/apktool.jar \
python3 tools/java-smali/build.py
```

脚本会清空并重建 `apktool/smali/com/veil/rear/` 下属于上述组件的 smali 文件。
`stub/` 仅用于 javac/d8 的 `--classpath`，**绝不作为 d8 输入**（否则会覆盖真实的 Panel/Log/Redact 类）。

## Panel.smali 与 Manifest 的挂钩

- `Panel.onCreate`：`Updater.check(...)` 已改为 `VeilUpdate.check(...)`（签名不变）。
- `Panel.showPresetPicker → fillApps → appOptions`：未安装分支显示「未安装车企APP」，点击回调为 `BrandInstall$Click`，不再 `setEnabled(false)`。
- `Panel` 两处 `LogReport.ask(...)` 已改为 `LogExport.ask(...)`。
- `AndroidManifest.xml` 新增 `com.veil.rear.VeilLogProvider`（`com.veil.app.logfiles`，exported=false，grantUriPermissions=true）。

## 发版联动

版本检测的 `versionCode` 来源为官网公开文件 `sites/veil/version.json`，不含任何私有仓库地址或 token。
每次发版需同步更新该文件的 `versionCode` / `versionName` / `release_notes` / `qq_group`。
旧 `Updater.smali` / `LogReport.smali` 保留但不再被调用，避免误删其内部类导致引用断裂。
