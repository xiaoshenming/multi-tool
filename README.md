# 多功能工具箱

Noctalia Shell 插件，集成快捷键速查和智能风扇控制。

## 功能

### 快捷键速查
- 解析 niri 配置，展示所有快捷键绑定
- 10 个分类标签：系统控制、音量、亮度、媒体、窗口、工作区、布局、截图、网络、其他
- 支持搜索过滤

### 智能风扇控制
- 通过 nbfc 控制风扇转速，6 档预设 + 自定义滑块
- 实时显示 CPU/GPU 温度、风扇转速
- 实时显示 GPU 功耗、利用率、显存使用（nvidia-smi）
- 状态栏、桌面小部件、控制中心快捷入口

## 依赖

- [nbfc-linux](https://github.com/nbfc-linux/nbfc-linux) — 风扇控制
- nvidia-smi — GPU 信息读取（可选，仅 NVIDIA 显卡）

## 许可证

[Unlicense](https://unlicense.org/) — 公共领域，随意使用。
