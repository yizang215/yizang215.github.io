+++
title = '清阅 PureReader：零广告纯本地离线 Android 全格式电子书阅读器'
date = '2026-12-13T21:37:00+08:00'
draft = false
summary = '基于 Kotlin + Jetpack Compose + 自研 Canvas/StaticLayout 翻页引擎打造的零广告、零联网权限 Android 本地电子书阅读器，支持 TXT/EPUB/PDF/MD/HTML/FB2 与多级嵌套文件夹导入。'
tags = ['Android', 'Kotlin', '开源项目', '阅读器']
categories = ['项目']
math = false
[cover]
  image = 'images/pure-reader-cover.jpg'
  alt = '夜间赏灯插画封面'
+++

**清阅 PureReader** 是一款专为 Android 打造的零广告、零埋点、零联网权限全功能本地电子书阅读器，基于 Kotlin + Jetpack Compose 与自研 `Canvas` / `StaticLayout` 翻页引擎实现。

{{< download file="https://github.com/yizang215/pure-reader/releases/download/v1.2.3/PureReader-v1.2.3.apk" title="清阅 PureReader v1.2.3（Android APK）" desc="GitHub Releases 官方构建 · 约 10.2 MB · 零联网权限" type="APK" >}}

## 核心特性

1. **真正纯净离线**
   - `AndroidManifest.xml` 不声明 `android.permission.INTERNET` 权限，无任何广告 SDK、无开屏弹窗、无后台遥测。
2. **多格式支持与多级嵌套文件夹导入**
   - **文件夹套文件夹原样还原**：支持直接选取大文件夹整夹导入，原样建立多级 `parent_id` 嵌套书架文件夹树；提供面包屑导航、递归封面拼贴、批量极速移动与整棵子树移除。
   - **TXT**：自动探测 UTF-8 / UTF-8 BOM / GB18030 / GBK / Big5 / UTF-16 编码，智能识别中英文章节、序章/楔子/番外与卷+章复合结构，过滤伪目录，并支持自定义正则实时预览重分章。
   - **EPUB**：兼容 EPUB 2（`toc.ncx`）与 EPUB 3（`nav.xhtml`），提取封面、作者、目录与内嵌插图。
   - **PDF**：基于原生 `PdfRenderer` 高清渲染，支持双指/双击缩放、页码拖动与夜间反色护眼滤镜。
   - **Markdown / HTML / FB2**：按标题或 `<section>` 结构自动提取正文与章节目录。
3. **完备阅读体验与高度自定义**
   - **5 种翻页模式**：仿真卷页、覆盖滑页、平移翻页、无动画、上下滚动（含可调速自动滚屏）。
   - **点击与物理键**：标准 / 左手单手 / 全屏下一页点击区域映射，支持音量键上下翻页。
   - **精细排版控制**：字号、系统/自定义导入 `.ttf`/`.otf`/`.ttc` 字体、字重加粗、行间距、段间距、字间距、页边距、首行缩进与两端对齐。
   - **护眼主题与自定义配色**：内置 6 套浅/深色主题（纸白、暖羊皮、护眼绿、浅灰纸、夜色灰、AMOLED 纯黑），支持 RGB 精细自定义与独立亮度调节。
   - **辅助与数据掌控**：全书/本章双模式进度条拖动与跳转撤销、关键词搜索、书签管理、系统 TTS 听书朗读（高亮/语速/音调/定时停止）、近 7 天阅读统计及本地 JSON 备份恢复。

## 工程结构

- `app/src/main/java/com/purereader/app/data/`：模型定义、SQLite 持久化（`ReaderDatabase`）与偏好配置（`ReaderPreferences`）。
- `app/src/main/java/com/purereader/app/engine/`：编码识别、章节切分、EPUB/PDF/MD/HTML/FB2 解析、智能扫描、像素级分页器（`TextPaginator`）、TTS 与备份管理。
- `app/src/main/java/com/purereader/app/ui/`：书架、智能导入、自研 `ReaderPageView` 翻页视图、文本/PDF 阅读器、设置与统计页面。

## 开源仓库与下载

- 源码仓库：[yizang215/pure-reader](https://github.com/yizang215/pure-reader)
- 全部版本下载：[GitHub Releases](https://github.com/yizang215/pure-reader/releases)
