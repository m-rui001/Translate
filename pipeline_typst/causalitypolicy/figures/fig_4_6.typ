// ============================================================
// fig_4_6 Stata 命令输出（原图 1134×698，矢量文本重绘）
// 按原图逐行复刻命令、统计表与系数表（等宽字体，保留列对齐）。
// ============================================================
#set page(width: 16.00cm, height: 9.85cm, margin: (left: 0.32cm, right: 0.32cm, top: 0.16cm, bottom: 0.16cm))
#set text(font: ("Courier New", "Noto Sans SC"), size: 9.50pt, lang: "en")
#set par(first-line-indent: 0pt, leading: 0.28em, justify: false)
#show raw: set text(font: ("Courier New", "Noto Sans SC"), size: 9.50pt)
```
. cem age educ black hispan, treatment(treat)

Matching Summary:
---------------
Number of strata: 495
Number of matched strata: 73

            0        1
    All  15992      185
Matched  4942      183
Unmatched 11050        2

Multivariate L1 distance: .34363655

Univariate imbalance:
           L1       mean      min      25%      50%      75%      max
    age   .14045    .06542        1        0        0        1       -1
   educ   .03644   -.03644        0        0        0        0        0
  black  5.4e-15   6.3e-15        0        0        0        0        0
 hispan  3.2e-15   4.6e-16        0        0        0        0        0
```