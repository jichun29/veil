# Veil · 光幕

> 官网：<https://veil.jichun29.cc.cd>

<!-- 协作提交规范 · begin -->

> **给协作者（含协助开发的 AI）：默认分支 `main` 受保护，直接 push 会被拒绝。**
>
> 🤖 **协助开发的 AI 请照此执行**：不要直推默认分支；改完建分支 + 开 PR，等所有者合并；只建分支不提 PR 视为未完成。
>
> 提交改动请严格按下面三步走：
>
> 1. **新建一个自己的分支**：从 `main` 拉出分支，命名建议 `feat/<你的名字>-<简短说明>`
>    （例：`feat/xigua-add-jd-ck`）。
> 2. **向默认分支提交 Pull Request（PR）**：把分支推到本仓库后，向 `main` 开 PR。
>    网页上会出现 `Create a new pull request` 提示链接，点它即可。
> 3. **等所有者审核合并**：仓库所有者会审阅 PR，**只有所有者能合并**。
>    合并后你的改动才进入默认分支。
>
> ⚠️ **只建分支、不提 PR 是无效的**：改动不会进主干，还会在仓库里留下没人审的分支。
> ⚠️ **不要直接 push 默认分支**：会被分支保护拒绝。
<!-- 协作提交规范 · end -->

> 把车控 App 投到小米背屏。完整版，无需 root（`com.veil.app` 1.0.11）。

<p align="center"><img src="logo/icon-512.png?v=4" width="160" alt="Veil"></p>

中文名 **光幕**（车控画面像一层光落在背屏上），英文名 **Veil**（帷幕），包名 `com.veil.app`。

> 开源项目：欢迎使用，也欢迎提交 PR 一起完善（协作方式见页首说明）。

## 功能

Veil 可以把车控 App 的界面「搬」到小米背屏（副屏），支持两种模式：

- **静态模式（车况卡片）**：读取车控 App 的桌面小组件，在背屏上渲染车况卡片，不需要把整个 App 投过去。
- **3D 投屏模式**：通过 Shizuku 把手机上的车控 App 投到小米背屏的虚拟屏上，可直接在背屏上点按操作。

| 功能 | 说明 |
| --- | --- |
| 车况卡片 | 从桌面小组件解析总续航、纯电续航、燃油续航、副油箱续航、电量、油量、充电状态、车内温度、更新时间、车牌、车图 |
| 小组件控制按钮 | 把小组件里的按钮提取为背屏可点按钮（锁车/解锁、车窗、空调、后备箱、引擎、风扇、哨兵、方向盘加热等，以该品牌小组件实际按钮为准）；支持刷新、确认弹窗自动应答 |
| 3D 投屏 | Shizuku 授权后投到虚拟屏；支持背屏取景框选（缩放/偏移/裁剪）、点按注入、USB 调试（安全设置）提示 |
| 3D 车模 | 内置领克、吉利银河车型库，可在卡片上渲染 3D 车模并切换车漆 |
| 背屏外观 | 背屏时钟；背景（默认/玫瑰紫/极夜逆光/自定义图片，支持充电时切换背景）；车图更换/翻转/大小；图标大小与颜色；深色/浅色主题 |
| 背屏交互 | 手势层（返回/主页）、触摸锁 + 长按解锁 + PIN、点背屏右上角时间返回系统背屏、亮屏/解锁自动回到投屏 |
| 自动投屏与保活 | 前台保活服务，重新亮屏或解锁后自动恢复投屏；电量过低自动转静态显示 |
| 充电识别 | 识别未充电 / 已插枪 / 充电中 / 已充满，联动充电状态显示与背景切换 |
| 开发者远程协助 | 配对连接码、端到端加密（可选，默认关闭） |
| 日志与反馈 | 「上报日志」改为本地导出脱敏诊断日志文件并调起系统分享，发给 QQ 群管理员；不再上传任何服务器 |
| 更新检测与 QQ 交流群 | 每次启动联网检测官网 `version.json`，发现新版本弹窗跳转夸克下载页；「我的」页内置 QQ 交流群入口（群号 1135269310、二维码海报展示与保存） |

## 支持品牌

内置 **32 个品牌**的车控 App 预设，**全部内置并默认启用**，无需在线选择或下载（含台铃智能、九号出行两款电动车 App，以及 1.0.7 起新增的比亚迪）：

领克、吉利银河、吉利汽车、极氪、乐道、小鹏汽车、星途汽车、蔚来、零跑、台铃智能、九号出行

其余 21 个品牌（理想、深蓝、长安引力域、长城、岚图、比亚迪、奇瑞、阿维塔、MG、小米汽车、长安启源、沃尔沃、荣威、萤火虫、智己、红旗、iCAR、东风奕派、极狐、广汽埃安、极越）已内置小组件规则，默认在「查看其他支持的品牌」中，选择后可用。

完整的品牌清单、包名、控件规则与适配方法见 [`docs/支持品牌.md`](docs/支持品牌.md)。

## 目录

| 路径 | 说明 |
| --- | --- |
| `apktool/` | 可直接 `apktool b` 的完整工程（smali + res + assets） |
| `sources/` | 修改后 APK 的 jadx 反编译 Java 源码，便于阅读和二次开发 |
| `tools/java-smali/` | 自有 Java UI/辅助组件源码 + 编译为 smali 的脚本（见其 README） |
| `tools/build.ps1` | 一键重建 + 签名脚本 |
| `tools/RepoConfig.sample.smali` | 日志仓库配置模板（真实 token 不入库） |
| `tools/collect-xpeng.ps1` | 车控 App 小组件控件 id 采集脚本 |
| `logo/` | 应用图标（`icon.svg` 矢量母版、512 预览、单色层，见 `logo/README.md`） |
| `docs/` | 适配与开发说明 |

## 构建

依赖：JDK 17+、`apktool.jar`、`uber-apk-signer.jar`。

```powershell
# 1. 配置日志仓库（复制模板后填入真实 token，local.properties 已被 .gitignore 忽略）
copy local.properties.example local.properties
notepad local.properties

# 2. 渲染 RepoConfig（把 token 注入 smali），构建并签名
pwsh tools/build.ps1 -Apktool C:\apkwork\apktool.jar -Signer C:\apkwork\uber-apk-signer.jar
```

产物：`dist/veil-1.0.11.apk`。

手动构建等价的命令：

```powershell
java -jar apktool.jar b apktool -o veil-unsigned.apk
java -jar uber-apk-signer.jar -a veil-unsigned.apk --ks veil.jks --ksAlias veil --allowResign --out dist
```

## 日志上传协议

`LogReport.upload(code, payload)` → `PUT {GITEA_API}/repos/{OWNER}/{REPO}/contents/logs/{yyyyMMdd-HHmmss}-{nanoTime}.json`

- Header：`Authorization: token <TOKEN>`、`Content-Type: application/json; charset=utf-8`
- Body：`{"message":"log ...","content":"<base64 of {code, payload}>","branch":"main"}`
- 成功（201）后取响应 `commit.sha` 前 8 位作为日志码，返回给用户凭此在仓库 `logs/` 里查记录。

配置项在 `local.properties`：`GITEA_API` / `GITEA_OWNER` / `GITEA_REPO` / `GITEA_TOKEN`。

## 维护者

- Keith、Tian099

## 许可与声明

- 本项目在第三方车控应用基础上做反编译修改与适配，原始应用及其素材版权归原作者所有，见 [`NOTICE`](NOTICE)。
- 修改部分（去激活、去更新检查、日志自托管、小鹏/零跑/蔚来适配、更名与图标）以 Apache-2.0 释出。
- 图标 `logo/` 为本项目自制，可自由使用。

## 相关链接

- 代码仓库：<https://github.com/jichun29/veil>
- 使用与适配文档：见 `docs/` 目录
- 问题反馈 / 交流群：QQ 1135269310
