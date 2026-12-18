+++
title = 'rc-bakery-trainer：逆向坍塌外部内存修改器'
date = '2026-12-15T21:00:00+08:00'
draft = false
summary = '面向《逆向坍塌：面包房行动》的 Python ctypes + IL2CPP 外部内存修改工具。'
tags = ['Python', '开源项目', '工具']
categories = ['项目']
math = false
[cover]
  image = 'images/ink-dragon.jpg'
  alt = '水墨书卷与长龙插画'
+++

**rc-bakery-trainer** 是一个面向《逆向坍塌：面包房行动》（Reverse Collapse: Code Name Bakery）的 Python ctypes + IL2CPP 外部内存读取与修改工具。

## 技术方案概览

- **语言与实现**：纯 Python 编写，基于 `ctypes` 调用 Windows 进程内存读写接口，不注入 DLL。
- **结构定位**：结合 IL2CPP 运行时结构与符号偏移定位关键数据，便于在游戏版本更新后快速核对与维护。
- **定位与边界**：仅面向单机本地游玩与技术学习研究。

## 开源仓库

完整源码、使用说明与更新记录见 GitHub 仓库：

- 仓库主页：[yizang215/rc-bakery-trainer](https://github.com/yizang215/rc-bakery-trainer)
