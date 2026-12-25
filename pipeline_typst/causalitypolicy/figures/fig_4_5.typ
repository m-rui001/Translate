// ============================================================
// fig_4_5 Stata 命令输出（原图 1134×404，矢量文本重绘）
// 按原图逐行复刻命令、统计表与系数表（等宽字体，保留列对齐）。
// ============================================================
#set page(width: 16.00cm, height: 5.70cm, margin: (left: 0.32cm, right: 0.32cm, top: 0.16cm, bottom: 0.16cm))
#set text(font: ("Courier New", "Noto Sans SC"), size: 9.04pt, lang: "en")
#set par(first-line-indent: 0pt, leading: 0.28em, justify: false)
#show raw: set text(font: ("Courier New", "Noto Sans SC"), size: 9.04pt)
```
. imb age educ black hispan, treatment(treat)
(using the scott break method for L1 distance)

Multivariate L1 distance: .89338487

Univariate imbalance:
           L1       mean        min        25%        50%        75%        max
    age   .34379   -7.409          1         -4         -6        -13         -7
   educ   .43776   -1.6816         4         -2         -1         -1         -2
  black   .76971    .76971         0          1          1          1          0
 hispan   .01258   -.01258         0          0          0          0          0
```