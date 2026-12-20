#import "../template.typ": *
// ============================================================
//  学习指南：流行病学中的测量（对应原书附录第 131—132 页）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1f2a30")
#let teal = rgb("#17546e")
#let ac = rgb("#2f8f7f")
#let colA = rgb("#5b8aa8")
#let colB = rgb("#c99a2e")
#let colC = rgb("#c0563b")
#let colD = rgb("#5f8b5a")

#let sgbox(title, body, fill: rgb("#f7fafb")) = block(
  width: 100%, breakable: false, above: 0.75em, below: 0.75em,
  fill: fill, stroke: (left: 2.6pt + ac), inset: (left: 11pt, right: 10pt, top: 8pt, bottom: 8pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #set text(size: 9.6pt)
  #text(size: 10.4pt, weight: "bold", fill: teal)[#title]
  #v(0.3em)
  #body
]

#let hcell(body) = table.cell(fill: c-soft, align: center + horizon, text(size: 8pt, weight: "bold", fill: c-main-d, body))
#let lcell(body) = table.cell(fill: c-soft2, align: left + horizon, text(size: 8pt, weight: "bold", fill: c-main-d, body))
#let ccell(body, col) = table.cell(fill: col, align: center + horizon, text(size: 10pt, weight: "bold", fill: white, body))

= 学习指南：流行病学中的测量

#block(width: 100%, fill: c-soft, inset: 9pt, radius: 2pt)[
  #set par(first-line-indent: 0pt)
  #text(size: 9.4pt)[本指南以视觉化方式总结第 2 章的核心测量。2×2 表用于计算各项流行病学测量；$+$ 表示“有”，$-$ 表示“无”。]
]

#sgbox([2×2 表：用于计算各项测量], {
  align(center, block(width: 82%)[
    #set text(size: 8.4pt)
    #table(
      columns: (22%, 26%, 26%, 26%),
      align: center + horizon,
      stroke: tstroke-full,
      inset: (x: 4pt, y: 4pt),
      [], [], hcell([疾病 +]), hcell([疾病 −]),
      lcell([暴露 +]), ccell([A], colA), ccell([B], colB),
      lcell([暴露 −]), ccell([C], colC), ccell([D], colD),
    )
    #v(0.3em)
    #align(center)[#text(size: 8pt, fill: luma(75))[$+$＝有；$-$＝无。]]
  ])
})

#sgbox([发病率（Incidence）＝疾病的已知风险], [
  公式：$ "发病率" = frac("病例数", "某时点处于风险中的人数") times "乘数" $。

  常用乘数：100,000；1,000；100。

  处于风险中的人数：可采用平均人口数或人时（还有其他选项）。
], fill: rgb("#eef6f0"))

#sgbox([Kaplan-Meier 曲线], [
  Kaplan-Meier 法是计算*累积发病率*与*累积生存率*的一种方法。

  #align(center, canvas({
    import draw: *
    let x0 = 0.7
    let y0 = 0.3
    let w = 8.2
    let h = 2.5
    draw.line((x0, y0), (x0 + w, y0), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.3, fill: ink))
    draw.line((x0, y0), (x0, y0 + h), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.3, fill: ink))
    // 累积生存（下阶梯红线）
    let surv = ((0, 1.0), (2, 1.0), (2, 0.84), (4, 0.84), (4, 0.66), (6, 0.66), (6, 0.42), (8, 0.42), (8, 0.15), (10, 0.15))
    draw.line(..surv.map(((t, v)) => (x0 + t / 10 * w, y0 + v * h)), stroke: 1.5pt + rgb("#b23a3a"))
    // 累积发病（上阶梯蓝线）
    let inc = ((0, 0.0), (2, 0.0), (2, 0.16), (4, 0.16), (4, 0.34), (6, 0.34), (6, 0.58), (8, 0.58), (8, 0.85), (10, 0.85))
    draw.line(..inc.map(((t, v)) => (x0 + t / 10 * w, y0 + v * h)), stroke: 1.5pt + rgb("#2b6ca3"))
    draw.content((x0 + w / 2, y0 - 0.35), text(size: 7.2pt)[时间 →])
    draw.content((x0 + 5.6, y0 + 0.82 * h), text(size: 7pt, fill: rgb("#b23a3a"))[累积生存率（下阶梯）])
    draw.content((x0 + 5.6, y0 + 0.25 * h), text(size: 7pt, fill: rgb("#2b6ca3"))[累积发病率（上阶梯）])
  }))
], fill: rgb("#f7f9fb"))

#sgbox([患病率（Prevalence）＝疾病负担], [
  公式：$ "患病率" = frac("患病人数", "总人口") $。

  可以表示为百分比。

  分母＝所关注的全部人群。
], fill: rgb("#fbf6ee"))
