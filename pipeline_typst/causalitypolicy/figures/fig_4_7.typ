// ============================================================
// fig_4_7 Stata 命令输出（原图 1134×668，矢量文本重绘）
// 按原图逐行复刻命令、统计表与系数表（等宽字体，保留列对齐）。
// ============================================================
#set page(width: 16.00cm, height: 9.43cm, margin: (left: 0.32cm, right: 0.32cm, top: 0.16cm, bottom: 0.16cm))
#set text(font: ("Courier New", "Noto Sans SC"), size: 9.50pt, lang: "en")
#set par(first-line-indent: 0pt, leading: 0.28em, justify: false)
#show raw: set text(font: ("Courier New", "Noto Sans SC"), size: 9.50pt)
```
. cem age (19.5 24.5 34.5 44.5) educ black hispan, treatment(treat)
(using the scott break method for imbalance)

Matching Summary:
---------------
Number of strata: 188
Number of matched strata: 47

            0        1
    All  15992      185
Matched  7781      185
Unmatched  8211        0

Multivariate L1 distance: .43109143

Univariate imbalance:
           L1       mean      min      25%      50%      75%      max
    age   .22288   -.53236        1        0        0       -2       -7
   educ   .0274    -.0274        0        0        0        0        0
  black  4.0e-15   -5.7e-15       0        0        0        0        0
 hispan  1.1e-15   -3.3e-16       0        0        0        0        0
```