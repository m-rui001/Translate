// ============================================================
// fig_4_2 Stata 命令输出（原图 1134×678，矢量文本重绘）
// 按原图逐行复刻命令、统计表与系数表（等宽字体，保留列对齐）。
// ============================================================
#set page(width: 16.00cm, height: 9.57cm, margin: (left: 0.32cm, right: 0.32cm, top: 0.16cm, bottom: 0.16cm))
#set text(font: ("Courier New", "Noto Sans SC"), size: 9.50pt, lang: "en")
#set par(first-line-indent: 0pt, leading: 0.28em, justify: false)
#show raw: set text(font: ("Courier New", "Noto Sans SC"), size: 9.50pt)
```
. ebalance treat age educ black hispan, targets(1 1 2 3)

Before matching:
              Treated   Control    Diff.       t     p>|t|
      age       25.816   33.424   -7.608     -2.52   0.012
     educ       10.345   10.119    0.226      0.32   0.746
    black        0.791    0.106    0.685     13.79   0.000
   hispan        0.059    0.143   -0.084     -2.47   0.014

After matching:
              Treated   Control    Diff.       t     p>|t|
      age       25.816   26.225   -0.409     -0.29   0.771
     educ       10.345   10.373   -0.028     -0.08   0.939
    black        0.791    0.787    0.004      0.10   0.918
   hispan        0.059    0.054    0.005      0.24   0.809


Treated units: 185    total of weights: 185
Control units: 15,992  total of weights: 185
   _webal: successful convergence on 1 dimension
```