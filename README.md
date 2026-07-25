# TeamSpeak 3 简体中文翻译

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

TeamSpeak 3 客户端的简体中文翻译包。

## 手动安装

将 `qm/` 下所有 `_zh.qm` 文件复制到 TeamSpeak 3 安装目录下的 `translations/` 文件夹。

安装后重启 TeamSpeak 3，在设置中选择中文语言即可。

选择路径：Tools→Options→Application→Language→Chinese

## 从源码构建

需要安装 Qt5 工具链（Linux为例）：

```bash
# Arch Linux
sudo pacman -S qt5-tools
# Debian/Ubuntu
sudo apt install qttools5-dev-tools
# Fedora
sudo dnf install qt5-linguist
```

```bash
make build    # 编译 .ts → .qm
make install  # 安装到 /opt/teamspeak3/translations/，如路径不一致请手动复制
make clean    # 清理 .qm 编译产物
```

## 翻译模块

| 模块 | 字符串数 | 说明 |
|------|----------|------|
| lagos | 3483 | 主界面（菜单/对话框/状态提示/设置等） |
| permissions | 498 | 权限系统描述 |
| ts_core_errors | 190 | 核心错误信息 |
| error_report | 5 | 错误报告对话框 |
| package_installer | 28 | 插件安装器 |
| update | 29 | 更新程序 |
| qt | 2341 | Qt 框架标准控件（按钮/对话框等） |
| **合计** | **6574** | |

基于 TeamSpeak Client 3.6.2 / Qt 5.15.8。Qt 翻译合并自 qt5-translations 5.15.19。

## 翻译说明

翻译由 AI 批量生成初稿后经人工校对完成。

如发现翻译不当之处，欢迎提交 Issue 或 Pull Request。

## 目录结构

```
ts3-zh_CN/
├── ts/           # 可编辑的翻译源文件 (.ts)
├── qm/           # 编译好的翻译文件 (.qm)，可直接使用
├── scripts/      # 构建和安装脚本
├── Makefile      # 构建入口
└── LICENSE       # MIT 许可证
```

## 许可证

MIT © TS3-zh_CN Contributors

本翻译为社区贡献，与 TeamSpeak Systems GmbH 无关。
