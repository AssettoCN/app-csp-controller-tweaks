# 控制器调校（Controller Tweaks）

在赛道上调整方向盘力反馈、手柄转向曲线和键鼠按键，并可导入或生成 LUT 曲线。

这是 Assetto Corsa（神力科莎）Custom Shaders Patch（CSP）Lua 应用的中文独立版。

## 安装方式

可通过 OpenShelf 游戏内伴侣一键热装（[商店详情页](https://openshelf.acmods.cn/apps/csp-controller-tweaks)）。如需使用 ZIP 安装，请按以下步骤操作。

1. 从 [Releases](https://github.com/AssettoCN/app-csp-controller-tweaks/releases/tag/v1.1.0-cn.1) 下载 `app-csp-controller-tweaks-v1.1.0-cn.1.zip`。请使用发布附件中的安装包。
2. 把 ZIP 拖入 Content Manager 确认安装，或将包内的 `apps/` 解压到游戏根目录。安装后，`assettocorsa/apps/lua/csp-controller-tweaks/` 下应直接包含 `manifest.ini`、`csp-controller-tweaks.lua`、`icon.png` 和 `LICENSE`，其余文件保持原有相对路径。
3. 进入赛道，在右侧应用栏中打开「控制器调校」。独立目录 `csp-controller-tweaks` 可避免覆盖 CSP 自带的 `ControllerTweaks`。使用 OpenShelf 伴侣时请安装 CSP 0.3.x（基线 0.3.1 build 4302+）。

## 使用说明与设置项

进入赛道后打开「控制器调校」，窗口会根据当前输入设备显示对应选项。应用会写入控制配置，建议先备份已有设置。

- **方向盘**　先调「增益」和「滤波」，观察反馈变化。可在「力反馈后处理」中选择伽马或 LUT，导入曲线或使用 WheelCheck 数据生成曲线。直驱方向盘请从较低的力度开始。
- **手柄和键鼠**　选择转向摇杆，调节死区、速度和振动，或设置键盘回正速度、鼠标转向和换挡按键。按 Ctrl+M 切换鼠标转向。
- **微调和恢复**　按住 Shift 拖动滑块可微调，按住 Ctrl 点击可输入数值。点击参数旁的重置按钮恢复原值。窗口设置可开启更高精度和隐藏选项。

## 上游来源与许可

- 原作者为 x4fab / AC Modders Team，来自 [ac-custom-shaders-patch/app-csp-defaults 的 ControllerTweaks 目录](https://github.com/ac-custom-shaders-patch/app-csp-defaults/tree/7b9a279919ecc44cf0903dbb30547c53d03a2561/ControllerTweaks)。
- 固定提交为 [`7b9a279919ecc44cf0903dbb30547c53d03a2561`](https://github.com/ac-custom-shaders-patch/app-csp-defaults/commit/7b9a279919ecc44cf0903dbb30547c53d03a2561)。上游版本 `1.1`，中文独立版 `1.1.0-cn.1`。
- 沿用 [MIT 许可证](LICENSE)。[改动说明与汉化对照表](NOTICE.md) 列出了界面译文及原样保留的文件。
