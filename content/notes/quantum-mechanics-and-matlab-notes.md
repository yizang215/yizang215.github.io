+++
title = '量子力学一维势阱与 MATLAB 数值求解笔记'
date = '2026-12-16T18:30:00+08:00'
draft = false
summary = '以一维无限深势阱为例，对照解析本征值与 MATLAB 有限差分数值求解写法。'
tags = ['量子力学', 'MATLAB', 'Simulink', '仿真']
categories = ['学习笔记']
math = true
[cover]
  image = 'images/ink-landscape.jpg'
  alt = '水墨山水人物插画'
+++

整理量子力学数值求解时的常见模板：先写清解析解作为基准，再用有限差分矩阵在 MATLAB 中验证前几阶本征态与本征能量。

## 1. 定态薛定谔方程与解析解

设粒子质量为 $m$，被限制在宽度为 $a$ 的一维无限深方势阱 $0 < x < a$ 中（阱内 $V(x)=0$，边界 $\psi(0)=\psi(a)=0$），定态薛定谔方程为：

$$
-\frac{\hbar^2}{2m}\frac{\mathrm{d}^2 \psi(x)}{\mathrm{d}x^2} = E\psi(x)
$$

其归一化本征波函数与能级解析解为：

$$
\psi_n(x) = \sqrt{\frac{2}{a}}\sin\!\left(\frac{n\pi x}{a}\right), \qquad E_n = \frac{n^2 \pi^2 \hbar^2}{2ma^2} \quad (n = 1, 2, 3, \dots)
$$

## 2. MATLAB 有限差分离散与验证

在无量纲化单位（$\hbar = 1,\; m = 1,\; a = 1$）下，将二阶导数用中心差分近似，哈密顿算符直接对应一个三对角对称矩阵：

```matlab
% 一维无限深势阱有限差分本征求解（无量纲单位 hbar=1, m=1, a=1）
N = 400;
x = linspace(0, 1, N + 2)';
dx = x(2) - x(1);
xi = x(2:end-1);

% 构造动能矩阵 T = -0.5 * d^2/dx^2
e = ones(N, 1);
L = spdiags([e, -2*e, e], -1:1, N, N) / (dx^2);
H = -0.5 * L;

[V, D] = eigs(H, 4, 'smallestabs');
E_num = diag(D);
E_exact = ((1:4)'.^2 * pi^2) / 2;

table((1:4)', E_num, E_exact, abs(E_num - E_exact), ...
    'VariableNames', {'n', '数值解', '解析解', '绝对误差'})
```

{{< callout type="tip" title="精度与绘图习惯" >}}
当网格点数 $N = 400$ 时，基态能量的截断误差在 $10^{-5}$ 量级；若绘制波函数对比图，建议统一将中文标注设为仿宋、数字与公式字体设为 Times New Roman，保证论文或笔记插图风格一致。
{{< /callout >}}
