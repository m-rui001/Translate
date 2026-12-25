// ============================================================
// fig_4_3 Stata 命令输出（原图 1134×164，矢量文本重绘）
// 按原图逐行复刻命令、统计表与系数表（等宽字体，保留列对齐）。
// ============================================================
#set page(width: 16.00cm, height: 2.31cm, margin: (left: 0.32cm, right: 0.32cm, top: 0.16cm, bottom: 0.16cm))
#set text(font: ("Courier New", "Noto Sans SC"), size: 7.09pt, lang: "en")
#set par(first-line-indent: 0pt, leading: 0.28em, justify: false)
#show raw: set text(font: ("Courier New", "Noto Sans SC"), size: 7.09pt)
```
. ebalance treat age educ black hispan, targets(1 1 2 3)

Data Setup
Treatment variable:   treat
Covariate adjustment: age educ black hispan (1st order). black hispan (2nd order). hispan (3rd order).
```