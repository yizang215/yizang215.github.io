+++
title = '物理化学核心公式与课程资料下载'
date = '2026-12-18T20:00:00+08:00'
draft = false
summary = '整理相平衡、化学动力学与表面物理化学的核心公式速览，并归档保留习题课必答题 PDF 与课程演示文稿下载。'
tags = ['物理化学', '资料下载', '课程笔记']
categories = ['学习笔记']
math = true
[cover]
  image = 'images/study-room.jpg'
  alt = '古风书房窗景插画'
+++

这篇笔记把原网站保留下来的物理化学课程资料整理归档，同时顺手把「相平衡、化学动力学基础、表面物理化学」三块常用公式放在一起方便速查。

## 一、核心公式速览

### 1. 相平衡（吉布斯相律）

多相平衡体系的自由度数 $f$ 由独立组分数 $C$ 与相数 $P$ 决定：

$$
f = C - P + 2
$$

若体系仅受温度和压力影响且存在 $R$ 个独立化学反应、$R'$ 个独立浓度限制条件，则 $C = S - R - R'$。单组分两相平衡的克拉佩龙方程为：

$$
\frac{\mathrm{d}p}{\mathrm{d}T} = \frac{\Delta_{\text{trs}} H_{\text{m}}}{T \, \Delta_{\text{trs}} V_{\text{m}}}
$$

### 2. 化学动力学基础

反应速率常数与温度的关系由阿伦尼乌斯（Arrhenius）方程描述：

$$
k = A \exp\!\left(-\frac{E_a}{RT}\right), \qquad \ln\frac{k_2}{k_1} = \frac{E_a}{R}\left(\frac{1}{T_1} - \frac{1}{T_2}\right)
$$

对于简单一级反应 $A \to P$，积分速率方程与半衰期分别为 $\ln\frac{c_0}{c} = kt$ 与 $t_{1/2} = \frac{\ln 2}{k}$（与初始浓度无关）。

### 3. 表面物理化学

弯曲液面两侧的拉普拉斯（Young-Laplace）附加压力为：

$$
\Delta p = \gamma \left(\frac{1}{R_1} + \frac{1}{R_2}\right) \xrightarrow{\text{球形液滴/气泡}} \Delta p = \frac{2\gamma}{r}
$$

曲率对蒸气压的影响由开尔文（Kelvin）方程给出：

$$
RT \ln \frac{p_r}{p_0} = \frac{2\gamma M}{\rho r}
$$

{{< callout type="note" title="使用提示" >}}
公式中的表观半径 $r$ 对凸面（液滴）取正值，蒸气压升高；对凹面（弯液面、毛细管）取负值，蒸气压降低。
{{< /callout >}}

## 二、课程资料下载

以下两份文件来自原网站留存附件，已整理为规范路径，点击卡片即可在浏览器中预览或直接下载：

{{< download file="physchem-phase-kinetics-surface-exercises.pdf" title="《相平衡、化学动力学基础、表面物理化学》习题课必答题" desc="PDF 文档 · 约 176 KB · 点击在线预览或保存" type="PDF" >}}

{{< download file="ZA.pptx" title="课程演示文稿（ZA.pptx）" desc="PowerPoint 源文件 · 约 6.7 MB · 点击下载到本地" type="PPTX" >}}
