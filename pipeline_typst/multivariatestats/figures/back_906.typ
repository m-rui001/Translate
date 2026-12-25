// 附录表格页（由原书扫描页重排的矢量 Typst 表格；数值与排版逐项对应原书）
#set page(width: 14cm, height: 17.28cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en", fill: rgb("#111111"))
#let u = 1cm * 14.0 / 833.0

#place(top + left, dx: 1.20cm, dy: 0.25cm, block(width: 12.50cm)[
#set par(leading: 0.45em, justify: false, first-line-indent: 0pt)
#text(size: 13pt, weight: "bold")[Tables of Percentage Points]
#v(4.05cm)
#text(size: 9.2pt)[Tables 1, 2, 3, 4, 5, 6 and 7 contain probabilities and percentage points that are useful for \ testing a variety of statistical hypotheses encountered in multivariate analysis.]

#v(0.35cm)
#text(size: 9.2pt)[*Table 1:* Standard normal probabilities. Table entry: probability = $integral_0^x (e^(-t^2\/2))\/(sqrt(2 pi)) dif t$]
#v(0.12cm)
#let hcell(c) = table.cell(stroke: (right: 0.35pt), inset: (x: 2pt, y: 3.4pt), c)
#let dcell(c) = table.cell(inset: (x: 2pt, y: 3.2pt), c)
#table(columns: (0.6cm, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left, right, right, right, right, right, right, right, right, right, right), stroke: none,
  table.hline(stroke: 0.6pt),
  table.header(
    hcell([$x$]),
    hcell([0.00]),
    hcell([0.01]),
    hcell([0.02]),
    hcell([0.03]),
    hcell([0.04]),
    hcell([0.05]),
    hcell([0.06]),
    hcell([0.07]),
    hcell([0.08]),
    hcell([0.09]),
  ),
  table.hline(stroke: 0.5pt),
  dcell([0.0]), dcell([0.0000]), dcell([0.0040]), dcell([0.0080]), dcell([0.0120]), dcell([0.0160]), dcell([0.0199]), dcell([0.0239]), dcell([0.0279]), dcell([0.0319]), dcell([0.0359]),
  dcell([0.1]), dcell([0.0398]), dcell([0.0438]), dcell([0.0478]), dcell([0.0517]), dcell([0.0557]), dcell([0.0596]), dcell([0.0636]), dcell([0.0675]), dcell([0.0714]), dcell([0.0753]),
  dcell([0.2]), dcell([0.0793]), dcell([0.0832]), dcell([0.0871]), dcell([0.0910]), dcell([0.0948]), dcell([0.0987]), dcell([0.1026]), dcell([0.1064]), dcell([0.1103]), dcell([0.1141]),
  dcell([0.3]), dcell([0.1179]), dcell([0.1217]), dcell([0.1255]), dcell([0.1293]), dcell([0.1331]), dcell([0.1368]), dcell([0.1406]), dcell([0.1443]), dcell([0.1480]), dcell([0.1517]),
  dcell([0.4]), dcell([0.1554]), dcell([0.1591]), dcell([0.1628]), dcell([0.1664]), dcell([0.1700]), dcell([0.1736]), dcell([0.1772]), dcell([0.1808]), dcell([0.1844]), dcell([0.1879]),
  dcell([0.5]), dcell([0.1915]), dcell([0.1950]), dcell([0.1985]), dcell([0.2019]), dcell([0.2054]), dcell([0.2088]), dcell([0.2123]), dcell([0.2157]), dcell([0.2190]), dcell([0.2224]),
  dcell([0.6]), dcell([0.2257]), dcell([0.2291]), dcell([0.2324]), dcell([0.2357]), dcell([0.2389]), dcell([0.2422]), dcell([0.2454]), dcell([0.2486]), dcell([0.2517]), dcell([0.2549]),
  dcell([0.7]), dcell([0.2580]), dcell([0.2611]), dcell([0.2642]), dcell([0.2673]), dcell([0.2704]), dcell([0.2734]), dcell([0.2764]), dcell([0.2794]), dcell([0.2823]), dcell([0.2852]),
  dcell([0.8]), dcell([0.2881]), dcell([0.2910]), dcell([0.2939]), dcell([0.2967]), dcell([0.2995]), dcell([0.3023]), dcell([0.3051]), dcell([0.3078]), dcell([0.3106]), dcell([0.3133]),
  dcell([0.9]), dcell([0.3159]), dcell([0.3186]), dcell([0.3212]), dcell([0.3238]), dcell([0.3264]), dcell([0.3289]), dcell([0.3315]), dcell([0.3340]), dcell([0.3365]), dcell([0.3389]),
  dcell([1.0]), dcell([0.3413]), dcell([0.3438]), dcell([0.3461]), dcell([0.3485]), dcell([0.3508]), dcell([0.3531]), dcell([0.3554]), dcell([0.3577]), dcell([0.3599]), dcell([0.3621]),
  dcell([1.1]), dcell([0.3643]), dcell([0.3665]), dcell([0.3686]), dcell([0.3708]), dcell([0.3729]), dcell([0.3749]), dcell([0.3770]), dcell([0.3790]), dcell([0.3810]), dcell([0.3830]),
  dcell([1.2]), dcell([0.3849]), dcell([0.3869]), dcell([0.3888]), dcell([0.3907]), dcell([0.3925]), dcell([0.3944]), dcell([0.3962]), dcell([0.3980]), dcell([0.3997]), dcell([0.4015]),
  dcell([1.3]), dcell([0.4032]), dcell([0.4049]), dcell([0.4066]), dcell([0.4082]), dcell([0.4099]), dcell([0.4115]), dcell([0.4131]), dcell([0.4147]), dcell([0.4162]), dcell([0.4177]),
  dcell([1.4]), dcell([0.4192]), dcell([0.4207]), dcell([0.4222]), dcell([0.4236]), dcell([0.4251]), dcell([0.4265]), dcell([0.4279]), dcell([0.4292]), dcell([0.4306]), dcell([0.4319]),
  table.hline(stroke: 0.6pt),
)
#align(right)[#text(size: 8.4pt)[(continued)]]
])

#place(top + left, dx: 1.20cm, dy: 15.85cm, block(width: 12.50cm)[
#set text(size: 7.2pt)
#grid(columns: (1fr, auto), [© The Author(s) 2022], [887]) #text(size: 7.2pt)[#text(style: "italic")[A. M. Mathai et al., Multivariate Statistical Analysis in the Real and Complex Domains,]#h(0.35em)#text(size: 6.6pt, fill: rgb("#1f4fa8"))[https://doi.org/10.1007/978-3-030-95864-0]]
])

