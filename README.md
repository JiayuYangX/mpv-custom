# mpv-custom

项目为 [mpv](https://mpv.io/) 播放器的个人配置文件，采用 [ModernZ](https://github.com/Samillion/ModernZ) 作为 OSC，脚本和设置参考自 [mpv-config](https://github.com/dyphire/mpv-config)，滤镜和着色器来源于 [mpv_PlayKit（原 mpv-lazy）](https://github.com/hooke007/mpv_PlayKit)。

![示意图1](pic1.jpg)

![示意图2](pic2.jpg)

## 使用方法

从 Release 中下载配置文件压缩包。安装 mpv 后，将压缩包中的 portable_config 解压到播放器根目录。

## 控制界面（OSC）

采用 [ModernZ](https://github.com/Samillion/ModernZ) 替换内置 OSC；略作修改。

## 设置及按键绑定

播放器设置见 [~/mpv.conf](https://github.com/JiayuYangX/mpv-custom/blob/main/mpv.conf)。

右键菜单及快捷键见 [~/input.conf](https://github.com/JiayuYangX/mpv-custom/blob/main/input.conf)。

## 脚本

### 第三方脚本（来自多个开源项目，可能有所修改）

- [mpv-menu-plugin](https://github.com/tsl0922/mpv-menu-plugin)：为播放器添加右键菜单
- [thumbfast](https://github.com/po5/thumbfast)：进度条略缩图预览
- [evafast](https://github.com/po5/evafast)：提供长按快进功能
- [input-event](https://github.com/natural-harmonia-gropius/input-event)：提供更加丰富的输入行为，如长按、双击等
- [pause-indicator](https://gist.github.com/torque/9dbc69543118347d2e5f43239a7e609a)：在界面中央显示播放/暂停图标
- [dynamic-crop](https://github.com/Ashyni/mpv-scripts/)：动态裁剪黑边
- [mpv-file-browser](https://github.com/CogentRedTester/mpv-file-browser)：提供 OSC 界面文件浏览功能
- [clipshot](https://github.com/ObserverOfTime/mpv-scripts/blob/master/clipshot.lua)：将截图复制到剪贴板
- [osd-bar](https://github.com/422658476/MPV-EASY-Player/blob/master/portable-data/scripts/osd-bar.lua)：窗口模式和定位时在底部显示 OSD 进度条
- [sub-fastwhisper](https://github.com/dyphire/mpv-sub-fastwhisper)：AI 语音生成字幕 + 翻译（须自行安装 [Faster-Whisper](https://github.com/Purfview/whisper-standalone-win) 并填写程序路径，以及用于翻译的大模型 API Key）
- [sub-assrt](https://github.com/dyphire/mpv-sub-assrt)：从射手网搜索和下载字幕（由于未使用 uosc，功能可能受限）
- [uosc_danmaku](https://github.com/Tony15246/uosc_danmaku)：加载弹弹play弹幕（由于未使用 uosc，功能可能受限）
- [mpvMatroska](https://github.com/hubblec4/mpvMatroska)：解析 MKV 文件结构并增强播放体验；本配置仅取部分依赖文件来读取 EditionString

### 特色脚本（自行编写，为本项目特别适配）

- [sub-secondary-adjust](https://github.com/JiayuYangX/mpv-custom/blob/main/scripts/sub-secondary-adjust.lua)：动态调整主次字幕位置，实现类似于双行字幕的效果
- [osd-msg](https://github.com/JiayuYangX/mpv-custom/blob/main/scripts/osd-msg.lua)：提供了一些可自定义格式的 OSD 消息，修复了默认消息或调用属性扩展信息更新滞后的问题
- [edition-title](https://github.com/JiayuYangX/mpv-custom/blob/main/scripts/mpvMatroska/edition-title.lua)：集成于 mpvMatroska 中，实现读取 MKV 视频版本标题的功能

### 内置脚本修改

- [stats.lua](https://github.com/JiayuYangX/mpv-custom/blob/main/scripts/stats.lua)：统计信息汉化；修改自 [mpv-stats-zh](https://github.com/FinnRaze/mpv-stats-zh) 和 [mpv_PlayKit 的汉化版本](https://github.com/hooke007/mpv_PlayKit/blob/main/portable_config/scripts/stats.lua)
- [select.lua](https://github.com/JiayuYangX/mpv-custom/blob/main/scripts/select.lua)：选择菜单汉化；直接修改自 mpv 最新源代码

脚本位于 [~/scripts](https://github.com/JiayuYangX/mpv-custom/tree/main/scripts) 目录，脚本设置位于 [~/script-opts](https://github.com/JiayuYangX/mpv-custom/tree/main/script-opts) 目录。

## 着色器

着色器文件位于 [~/shaders](https://github.com/JiayuYangX/mpv-custom/tree/main/shaders) 目录，均来自 [mpv_PlayKit](https://github.com/hooke007/mpv_PlayKit/tree/main/portable_config/shaders)。

## VapourSynth 滤镜（自行配置）

滤镜文件位于 [~/vs](https://github.com/JiayuYangX/mpv-custom/tree/main/vs) 目录。须配合 mpv_PlayKit 的 vsNV 补丁包使用（下载链接：<https://github.com/hooke007/mpv_PlayKit/releases>）。

### 配置方案一

直接解压 vsNV 补丁包到播放器根目录，已内置 Python 运行环境和 VapourSynth 及其必要插件

### 配置方案二

1. 自行安装 [Python](https://www.python.org) 和 [VapourSynth](https://www.vapoursynth.com/)
2. 安装 [k7sfunc](https://pypi.org/project/k7sfunc/) `pip install k7sfunc`
3. 将 vsNV 补丁包里 vs-plugins 中的所有文件解压到 VapourSynth 安装目录下的 plugins 文件夹中
