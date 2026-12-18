# 控制器调校的上游来源与改动说明

- 上游仓库为 [ac-custom-shaders-patch/app-csp-defaults](https://github.com/ac-custom-shaders-patch/app-csp-defaults)，取自 [`ControllerTweaks/`](https://github.com/ac-custom-shaders-patch/app-csp-defaults/tree/7b9a279919ecc44cf0903dbb30547c53d03a2561/ControllerTweaks)。
- 固定提交为 [`7b9a279919ecc44cf0903dbb30547c53d03a2561`](https://github.com/ac-custom-shaders-patch/app-csp-defaults/commit/7b9a279919ecc44cf0903dbb30547c53d03a2561)。
- 原作者为 x4fab / AC Modders Team。原始 [MIT 许可证](LICENSE) 保留 `Copyright (c) 2023 AC Modders Team`。

## 改动清单

1. 将主脚本 `ControllerTweaks.lua` 改名为 `csp-controller-tweaks.lua`，对应独立安装目录 `apps/lua/csp-controller-tweaks/`。
2. 更新应用元数据和窗口名称。保留 `[CORE]`、窗口 ID、入口、尺寸、标志及其他配置。
3. 翻译主脚本中的用户界面文案，保留原有逻辑、参数、格式占位符、存储键、路径和显式 ImGui 标识。键名表 `keys.lua` 沿用上游按键名称。
4. 增加中文使用说明与本文件。安装包只包含应用文件和上游许可。

## 未改动文件

根目录 `LICENSE` 与上游仓库根目录原文逐字节一致。以下文件与上游 `ControllerTweaks/` 中的对应文件逐字节一致。

`icon.png`、`keys.lua`

## manifest.ini 对照

| 行号 | 字段 | 上游 | 中文独立版 |
| --- | --- | --- | --- |
| 2 | `NAME` | `Controller Tweaks` | `控制器调校` |
| 3 | `AUTHOR` | `x4fab` | `x4fab / AssettoCN 汉化` |
| 4 | `VERSION` | `1.1` | `1.1.0-cn.1` |
| 5 | `DESCRIPTION` | `Tune FFB for wheels, change gamepad or keyboard settings during the race. Allows to bind buttons of DualSense and DualShock gamepads connected via Bluetooth.` | `在赛道上调整方向盘力反馈、手柄转向曲线和键鼠按键，并可导入或生成 LUT 曲线。` |
| 6 | `URL` | `https://github.com/ac-custom-shaders-patch/app-csp-defaults/tree/main/ControllerTweaks` | `https://github.com/AssettoCN/app-csp-controller-tweaks` |
| 20 | `NAME` | `Controller Tweaks` | `控制器调校` |
| 32 | `NAME` | `Create new FFB LUT` | `新建力反馈 LUT` |

## csp-controller-tweaks.lua 汉化对照

行号对应上述固定提交的主脚本。表中保留换行转义和格式占位符。

| 行号 | 原文 | 译文 |
| --- | --- | --- |
| 222 | `Input` | `输入` |
| 231 | `Output` | `输出` |
| 261 | `Curve:` | `曲线` |
| 263 | `Curve is missing or damaged` | `曲线缺失或已损坏` |
| 274 | `Curve:` | `曲线` |
| 336 | `LUT files` | `LUT 文件` |
| 336 | `WheelCheck CSV tables` | `WheelCheck CSV 数据表` |
| 341 | `Failed to set a curve, file is empty` | `文件为空，无法设置曲线` |
| 350 | `Failed to convert a curve to LUT format` | `无法将曲线转换为 LUT 格式` |
| 359 | `File with the same name and contents has been selected` | `所选文件与现有文件同名且内容相同` |
| 371 | `Failed to find a new file name for a curve` | `无法为曲线找到可用的新文件名` |
| 378 | `Curve file has been copied to AC configs folder` | `曲线文件已复制到 AC 配置目录` |
| 381 | `Failed to copy curve file to AC configs folder` | `无法将曲线文件复制到 AC 配置目录` |
| 421 | `Found tables (newest first):` | `找到的数据表（最新优先）` |
| 436 | `Smoothing steps: %.0f` | `平滑次数 %.0f` |
| 442 | `Intensity: %.0f%%` | `强度 %.0f%%` |
| 466 | `Test current curve` | `测试当前曲线` |
| 471 | `Save and apply the curve` | `保存并应用曲线` |
| 473 | `• Select some generated tables. If several tables are selected, they will be averaged;` | `• 请选择已生成的数据表。选择多张表时会取平均值。` |
| 474 | `• To generate a table, you can use WheelCheck:` | `• 可使用 WheelCheck 生成数据表。` |
| 476 | `Find WheelCheck` | `查找 WheelCheck` |
| 479 | `• Simply launch it and select “Step Log 2” in “Spring Force” dropdown, and wait for a bit until your wheel would stop moving, new table should appear in this list;` | `• 启动后，在 Spring Force 下拉菜单中选择 Step Log 2。等方向盘停止转动后，列表中会出现新的数据表。` |
| 480 | `• If WheelCheck doesn’t work, close Content Manager (when AC is running, it minimizes itself to Windows tray);` | `• 如果 WheelCheck 无法运行，请关闭 Content Manager。AC 运行时它会最小化到 Windows 系统托盘。` |
| 481 | `• Or, you can use LUT Generator for AC from RaceDepartment, it might produce more accurate results.` | `• 也可试试 RaceDepartment 上的 LUT Generator for AC，结果可能更准确。` |
| 539 | `Click to restore original value: %s` | `点击恢复原值 %s` |
| 539 | `Original value: %s` | `原值 %s` |
| 566 | `Click to restore original value: %s` | `点击恢复原值 %s` |
| 566 | `Original value: %s` | `原值 %s` |
| 566 | `yes` | `是` |
| 566 | `no` | `否` |
| 589 | `Click to restore original value: %s` | `点击恢复原值 %s` |
| 589 | `Original value: %s` | `原值 %s` |
| 602 | `None` | `无` |
| 616 | `None` | `无` |
| 617 | `Click to restore original value: %s` | `点击恢复原值 %s` |
| 617 | `Original value: %s` | `原值 %s` |
| 634 | `D-Pad Left` | `方向键左` |
| 635 | `D-Pad Right` | `方向键右` |
| 636 | `D-Pad Up` | `方向键上` |
| 637 | `D-Pad Down` | `方向键下` |
| 642 | `Left Shoulder` | `左肩键` |
| 643 | `Right Shoulder` | `右肩键` |
| 644 | `Left Thumb` | `左摇杆按下` |
| 645 | `Right Thumb` | `右摇杆按下` |
| 646 | `Start` | `开始` |
| 647 | `Back` | `返回` |
| 658 | `None` | `无` |
| 672 | `None` | `无` |
| 673 | `Click to restore original value: %s` | `点击恢复原值 %s` |
| 673 | `Original value: %s` | `原值 %s` |
| 698 | `None` | `无` |
| 698 | `Left` | `左键` |
| 698 | `Right` | `右键` |
| 698 | `Middle` | `中键` |
| 698 | `Fourth` | `第四键` |
| 698 | `Fifth` | `第五键` |
| 701 | `None` | `无` |
| 720 | `Click to restore original value: %s` | `点击恢复原值 %s` |
| 720 | `Original value: %s` | `原值 %s` |
| 720 | `None` | `无` |
| 731 | `Car FFB gain: %.0f%%` | `车辆力反馈增益 %.0f%%` |
| 736 | `Click to set FFB gain to 100%` | `点击将力反馈增益设为 100%` |
| 736 | `Base value: 100%` | `基准值 100%` |
| 741 | `Click to restore original FFB gain: %.0f%%` | `点击恢复原力反馈增益 %.0f%%` |
| 741 | `Original value: %.0f%%` | `原值 %.0f%%` |
| 756 | `Mode:` | `模式` |
| 760 | `None` | `无` |
| 760 | `Standard` | `标准` |
| 760 | `FFB Tweaks` | `力反馈增强` |
| 760 | `None` | `无` |
| 760 | `Standard` | `标准` |
| 768 | `Click to restore original gyro mode setting: %s` | `点击恢复原陀螺效应模式 %s` |
| 768 | `Original gyro mode setting: %s` | `原陀螺效应模式 %s` |
| 769 | `FFB Tweaks` | `力反馈增强` |
| 769 | `standard` | `标准` |
| 769 | `none` | `无` |
| 793 | `Mode:` | `模式` |
| 797 | `Gamma` | `伽马` |
| 797 | `Disabled` | `已禁用` |
| 798 | `Disabled` | `已禁用` |
| 800 | `Gamma` | `伽马` |
| 812 | `Click to restore original post-processing mode setting: %s` | `点击恢复原后处理模式 %s` |
| 812 | `Original post-processing mode setting: %s` | `原后处理模式 %s` |
| 813 | `gamma` | `伽马` |
| 813 | `none` | `无` |
| 820 | `Gamma value: %.0f%%` | `伽马值 %.0f%%` |
| 821 | `Decrease above 100% to boost smaller forces, increase above 100% to attenuate smaller forces:` | `以 100% 为基准，调低可增强微弱的力，调高到 100% 以上可减弱微弱的力。` |
| 825 | `Curve:` | `曲线` |
| 828 | `None` | `无` |
| 838 | `Add new curve from LUT…` | `从 LUT 导入新曲线…` |
| 842 | `Select a LUT file and it will be copied to “Documents/Assetto Corsa/cfg” and selected` | `选择 LUT 文件后，会将它复制到 Documents/Assetto Corsa/cfg 并选用` |
| 844 | `Create new curve using WheelCheck…` | `用 WheelCheck 创建曲线…` |
| 848 | `Create new curve for your steering wheel using WheelCheck` | `使用 WheelCheck 为你的方向盘创建新曲线` |
| 861 | `Click to restore original curve: %s` | `点击恢复原曲线 %s` |
| 861 | `Original curve: %s` | `原曲线 %s` |
| 871 | `Keyboard steering:` | `键盘转向` |
| 872 | `Speed: %.0f%%` | `速度 %.0f%%` |
| 873 | `Opposite direction speed: %.0f%%` | `反向转向速度 %.0f%%` |
| 873 | `Speed of steering when steering back to zero` | `反向操作使方向盘回正的速度` |
| 874 | `Reset speed: %.0f%%` | `回正速度 %.0f%%` |
| 874 | `Speed of automatic return to zero` | `自动回正的速度` |
| 877 | `Mouse steering:` | `鼠标转向` |
| 878 | `Mouse steering` | `鼠标转向` |
| 878 | `Use Ctrl+M to get cursor pointer back` | `按 Ctrl+M 恢复鼠标指针` |
| 879 | `Mouse acceleration and braking` | `鼠标加速和制动` |
| 879 | `Use mouse buttons to accelerate and brake` | `用鼠标按键控制加速和制动` |
| 880 | `No mouse steering in background` | `后台禁用鼠标转向` |
| 880 | `Stops mouse steering (including mouse capture) if Assetto Corsa is not in foreground` | `当神力科莎不在前台时，停止鼠标转向并释放鼠标指针` |
| 881 | `Speed: %.0f%%` | `速度 %.0f%%` |
| 883 | `Shift gears with mouse wheel` | `滚轮换挡` |
| 883 | `Use mouse wheel to change gears` | `使用鼠标滚轮切换挡位` |
| 884 | `Shift with 4th and 5th buttons` | `侧键换挡` |
| 884 | `Use additional mouse buttons to change gears` | `使用鼠标第四、第五键切换挡位` |
| 887 | `Buttons:` | `按键` |
| 888 | `Gas` | `油门` |
| 889 | `Brake` | `制动` |
| 890 | `Right` | `向右` |
| 891 | `Left` | `向左` |
| 892 | `Gear up` | `升挡` |
| 893 | `Gear down` | `降挡` |
| 894 | `Handbrake` | `手刹` |
| 897 | `Forced throttle:` | `强制油门` |
| 898 | `Enable forced throttle` | `启用强制油门` |
| 898 | `A CSP feature allowing to bind alternative throttle buttons overriding built-in traction control` | `使用 CSP 的备用油门按键绕过内置牵引力控制` |
| 899 | `Full throttle` | `全油门` |
| 899 | `If button is pressed, full throttle is applied` | `按下此键时施加全油门` |
| 900 | `Throttle modifier` | `油门组合键` |
| 900 | `If gas button and this button both are pressed, full throttle is applied` | `同时按住油门键和此键时施加全油门` |
| 901 | `Full throttle` | `全油门` |
| 901 | `If mouse button is pressed, full throttle is applied` | `按下此鼠标键时施加全油门` |
| 902 | `Throttle modifier` | `油门组合键` |
| 902 | `If gas button and this mouse button both are pressed, full throttle is applied` | `同时按住油门键和此鼠标键时施加全油门` |
| 903 | `Filter (up): %.0f%%` | `踩下滤波 %.0f%%` |
| 903 | `Filter for forced throttle to kick in` | `强制油门开始生效时的滤波` |
| 904 | `Filter (down): %.0f%%` | `松开滤波 %.0f%%` |
| 904 | `Filter for forced throttle to turn off` | `强制油门停止生效时的滤波` |
| 907 | `Pedals state:` | `踏板状态` |
| 909 | `Gas` | `油门` |
| 912 | `Brake` | `制动` |
| 917 | `Next gear` | `升挡` |
| 918 | `Previous gear` | `降挡` |
| 919 | `Handbrake` | `手刹` |
| 920 | `Clutch` | `离合器` |
| 921 | `Headlights` | `前灯` |
| 923 | `Additional` | `其他按键` |
| 924 | `Horn` | `喇叭` |
| 925 | `Look back` | `向后看` |
| 926 | `Look left` | `向左看` |
| 927 | `Look right` | `向右看` |
| 928 | `Change camera` | `切换视角` |
| 929 | `Driver names` | `车手姓名` |
| 930 | `Pause` | `暂停` |
| 931 | `Teleport to pits` | `返回维修区` |
| 933 | `Car control` | `车辆控制` |
| 934 | `ABS (reduce)` | `降低 ABS` |
| 935 | `ABS (increase)` | `提高 ABS` |
| 936 | `TC (reduce)` | `降低 TC` |
| 937 | `TC (increase)` | `提高 TC` |
| 938 | `Turbo (reduce)` | `降低增压` |
| 939 | `Turbo (increase)` | `提高增压` |
| 943 | `Car extras` | `车辆附加功能` |
| 944 | `Wipers (reduce)` | `雨刷减速` |
| 945 | `Wipers (increase)` | `雨刷加速` |
| 988 | `Left stick (Y+)` | `左摇杆 (Y+)` |
| 989 | `Left stick (Y−)` | `左摇杆 (Y−)` |
| 990 | `Right stick (Y+)` | `右摇杆 (Y+)` |
| 991 | `Right stick (Y−)` | `右摇杆 (Y−)` |
| 992 | `Left stick (X+)` | `左摇杆 (X+)` |
| 993 | `Left stick (X−)` | `左摇杆 (X−)` |
| 994 | `Right stick (X+)` | `右摇杆 (X+)` |
| 995 | `Right stick (X−)` | `右摇杆 (X−)` |
| 1019 | `Steering:` | `转向` |
| 1020 | `Thumb` | `摇杆` |
| 1020 | `Left` | `左` |
| 1020 | `Right` | `右` |
| 1021 | `Left` | `左` |
| 1022 | `Right` | `右` |
| 1023 | `If you are using Neck FX, you might need to change thumb used for glancing around in its settings too` | `使用 Neck FX 时，可能还需在其设置中更换用于环顾四周的摇杆` |
| 1024 | `Speed: %.0f%%` | `速度 %.0f%%` |
| 1024 | `Base speed of turning the steering wheel` | `方向盘的基础转动速度` |
| 1025 | `Gamma: %.0f%%` | `伽马 %.0f%%` |
| 1026 | `Curve (use steering thumb to see it in action):` | `曲线（拨动转向摇杆可预览）` |
| 1045 | `Filter: %.0f%%` | `滤波 %.0f%%` |
| 1045 | `Smooths out steering angle` | `让转向角变化更平滑` |
| 1046 | `Speed sensitivity: %.0f%%` | `速度灵敏度 %.0f%%` |
| 1046 | `Increase to reduce steering range with high speeds` | `调高后会缩小高速时的转向范围` |
| 1047 | `Deadzone: %.0f%%` | `死区 %.0f%%` |
| 1047 | `Ignore steering inputs within that range` | `忽略此范围内的转向输入` |
| 1048 | `Rumble intensity: %.0f%%` | `振动强度 %.0f%%` |
| 1048 | `How much gamepad would shake (if supported)` | `调节手柄振动幅度（需手柄支持）` |
| 1051 | `Buttons:` | `按键` |
| 1063 | `Tweaks:` | `调整` |
| 1064 | `Throttle` | `油门` |
| 1065 | `Brakes` | `制动` |
| 1070 | `Curve (use %s to see it in action):` | `曲线（操作%s可预览）` |
| 1091 | `Steering:` | `转向` |
| 1092 | `Gamma: %.0f%%` | `伽马 %.0f%%` |
| 1093 | `Curve (steer to see it in action):` | `曲线（转动方向盘可预览）` |
| 1114 | `Speed sensitivity: %.0f%%` | `速度灵敏度 %.0f%%` |
| 1114 | `Reduces sensitivity when car accelerates` | `车速提高时降低转向灵敏度` |
| 1117 | `Others:` | `其他` |
| 1118 | `Debouncing: %.0f ms` | `防抖延迟 %.0f ms` |
| 1118 | `Minimum delay between gear shifts with sequential gearbox` | `序列式变速箱两次换挡之间的最短间隔` |
| 1120 | `Gas gamma: %.0f%%` | `油门伽马 %.0f%%` |
| 1120 | `gas pedal` | `油门踏板` |
| 1122 | `Brakes gamma: %.0f%%` | `制动伽马 %.0f%%` |
| 1122 | `brake pedal` | `制动踏板` |
| 1124 | `Clutch gamma: %.0f%%` | `离合器伽马 %.0f%%` |
| 1124 | `clutch pedal` | `离合器踏板` |
| 1125 | `Handbrake gamma: %.0f%%` | `手刹伽马 %.0f%%` |
| 1125 | `handbrake` | `手刹` |
| 1129 | `FFB:` | `力反馈` |
| 1130 | `Gain: %.0f%%` | `增益 %.0f%%` |
| 1130 | `Overall FFB intensity` | `整体力反馈强度` |
| 1131 | `Filter: %.0f%%` | `滤波 %.0f%%` |
| 1131 | `Increase to smooth out FFB` | `调高可让力反馈更平滑` |
| 1132 | `Skip steps: %.0f` | `跳过步数 %.0f` |
| 1133 | `Resulting FFB refresh rate: %.0f Hz` | `实际力反馈刷新率 %.0f Hz` |
| 1136 | `FFB tweaks:` | `力反馈微调` |
| 1137 | `Minimum force: %.0f%%` | `最小力 %.0f%%` |
| 1138 | `Minimum force to be sent to the wheel (high values might introduce rattling at high speeds)` | `传给方向盘的最小作用力，数值过高可能导致高速抖动` |
| 1139 | `Center boost gain: %.0f%%` | `中心增益 %.0f%%` |
| 1140 | `Specifies amount of optional FFB increase in the center of steering range` | `调整方向盘中央区域额外增强的力反馈强度` |
| 1141 | `Center boost range: %.0f%%` | `中心范围 %.0f%%` |
| 1142 | `Specifies width of what constitutes a middle of that optional FFB increase in the center of steering range` | `调整方向盘中央力反馈增强区域的宽度` |
| 1145 | `FFB enhancements:` | `力反馈增强效果` |
| 1146 | `Curbs: %.0f%%` | `路肩 %.0f%%` |
| 1146 | `Adds vibrations when driving over curbs` | `压过路肩时增加振动` |
| 1147 | `Road: %.0f%%` | `路面 %.0f%%` |
| 1147 | `Adds more vibrations for bumps in road surface` | `遇到颠簸路面时增加振动` |
| 1148 | `Slips: %.0f%%` | `打滑 %.0f%%` |
| 1148 | `Adds vibrations when car is slipping` | `车辆打滑时增加振动` |
| 1149 | `Adds vibrations when ABS is in action` | `ABS 介入时增加振动` |
| 1151 | `Understeer: %.0f%%` | `转向不足 %.0f%%` |
| 1151 | `Fake effect reducing FFB when car is understeering` | `转向不足时模拟力反馈减弱的效果` |
| 1155 | `FFB gyro:` | `力反馈陀螺效应` |
| 1160 | `Low speed FFB reduction:` | `低速力反馈衰减` |
| 1161 | `Speed threshold: %.0f km/h` | `车速阈值 %.0f km/h` |
| 1161 | `When driving slower than this, FFB will be lowered to prevent unnatural vibrations` | `低于此车速时减弱力反馈，避免异常振动` |
| 1162 | `Force multiplier: %.0f%%` | `力度倍率 %.0f%%` |
| 1162 | `Multiplier applied to FFB when driving slower than threshold` | `车速低于阈值时的力反馈倍率` |
| 1165 | `FFB damper:` | `力反馈阻尼` |
| 1166 | `Gain: %.0f%%` | `增益 %.0f%%` |
| 1166 | `Adds stiffness to wheel when car is not moving fast (when car is stationary, gets cancelled out by low speed FFB reduction)` | `低速时增加方向盘阻力，停车时会被低速力反馈衰减抵消` |
| 1167 | `Min level: %.0f%%` | `最低水平 %.0f%%` |
| 1167 | `Amount of damping remaining for cars driving faster` | `车速较高时保留的阻尼量` |
| 1171 | `FFB post-processing:` | `力反馈后处理` |
| 1173 | `Range compression: %.0f%%` | `范围压缩 %.0f%%` |
| 1173 | `Set higher to compress force and make small forces easier to feel` | `调高可压缩力度范围，让微弱的力更容易感知` |
| 1175 | `Use car steer assist` | `使用车辆转向辅助` |
| 1175 | `Automatically convert STEER_ASSIST into range compression on cars that use STEER_ASSIST` | `对使用 STEER_ASSIST 的车辆自动将该参数转换为范围压缩` |
| 1188 | `OpenVR controller axis:` | `OpenVR 控制器轴` |
| 1206 | `Unknown input method: ` | `未知输入方式 ` |
| 1215 | `FFB Tweaks module is disabled. Click here to enable it and get more options:` | `FFB Tweaks 模块未启用。点击下方按钮启用更多选项。` |
| 1216 | `Enable FFB Tweaks` | `启用 FFB Tweaks` |
| 1220 | `Hold Shift when moving slider for more precision. Hold Ctrl and click on a slider to edit it. Please be careful if you are using a direct drive wheel, do not input crazy values.` | `按住 Shift 拖动滑块可微调，按住 Ctrl 点击滑块可直接输入数值。使用直驱方向盘时请谨慎，切勿设置极端数值。` |
| 1221 | `KEYBOARD` | `按住 Shift 拖动滑块可微调，按住 Ctrl 点击滑块可直接输入数值。比赛中可按 Ctrl+M 切换鼠标转向。` |
| 1224 | `Hold Shift when moving slider for more precision. Hold Ctrl and click on a slider to edit it.` | `按住 Shift 拖动滑块可微调，按住 Ctrl 点击滑块可直接输入数值。` |
| 1234 | `Show hidden options` | `显示隐藏选项` |
| 1235 | `Hidden options are experimental and are not meant to be changed for most cases` | `隐藏选项属于实验功能，通常无需修改` |
| 1237 | `Show disclaimer` | `显示注意事项` |
| 1238 | `Please be careful when setting up direct drive wheel even if disclaimer is hidden` | `即使隐藏了提示，设置直驱方向盘时也请保持谨慎` |
| 1240 | `Higher precision` | `更高精度` |
| 1241 | `For some really fine tuning` | `用于精细调整` |
| 1244 | `A few tips:` | `使用技巧` |
| 1245 | `• When app is opened, FFB settings reload automatically when configuration files change. You can use this app, but you can also use original launcher or Content Manager to edit FFB;` | `• 窗口打开时，配置文件一旦变更就会自动重新加载力反馈设置。也可在原版启动器或 Content Manager 中修改力反馈。` |
| 1246 | `• Use “Create new curve…” in curve lists to generate new LUT curve using WheelCheck.` | `• 在曲线列表选择「用 WheelCheck 创建曲线…」，即可使用 WheelCheck 生成新的 LUT 曲线。` |
