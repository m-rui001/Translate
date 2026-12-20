#import "../template.typ": *
// ============================================================
//  学习指南：研究设计（对应原书附录第 133—142 页）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1f2a30")
#let teal = rgb("#17546e")
#let ac = rgb("#2f8f7f")
#let amber = rgb("#b46a1c")
#let colA = rgb("#5b8aa8")
#let colB = rgb("#c99a2e")
#let colC = rgb("#c0563b")
#let colD = rgb("#5f8b5a")

#let sgbox(title, body, fill: rgb("#f7fafb"), marker: "▸") = block(
  width: 100%, breakable: false, above: 0.7em, below: 0.7em,
  fill: fill, stroke: (left: 2.8pt + ac), inset: (left: 11pt, right: 10pt, top: 8pt, bottom: 8pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #set text(size: 9.5pt)
  #if title != none [
    #text(size: 10.5pt, weight: "bold", fill: teal)[#marker #title]
    #v(0.28em)
  ]
  #body
]

#let tag(n, body, fill: rgb("#e8f3ea")) = block(width: 100%, fill: fill, inset: (left: 9pt, right: 9pt, top: 5pt, bottom: 5pt), radius: 2pt)[
  #set par(first-line-indent: 0pt)
  #text(size: 10pt, weight: "bold", fill: teal)[#n]
  #h(0.4em)
  #text(size: 9.5pt, body)
]

#let hcell(body) = table.cell(fill: c-soft, align: center + horizon, text(size: 8pt, weight: "bold", fill: c-main-d, body))
#let lcell(body) = table.cell(fill: c-soft2, align: left + horizon, text(size: 8pt, weight: "bold", fill: c-main-d, body))
#let ccell(body, col) = table.cell(fill: col, align: center + horizon, text(size: 9.5pt, weight: "bold", fill: white, body))

#let tbl22(caption: none) = block(width: 100%)[
  #align(center, block(width: 78%)[
    #set text(size: 8pt)
    #table(
      columns: (24%, 25%, 25%, 26%),
      align: center + horizon,
      stroke: tstroke-full,
      inset: (x: 3.5pt, y: 3.2pt),
      [], [], hcell([疾病 +]), hcell([疾病 −]),
      lcell([暴露 +]), ccell([A], colA), ccell([B], colB),
      lcell([暴露 −]), ccell([C], colC), ccell([D], colD),
    )
    #if caption != none [
      #v(0.25em)
      #text(size: 7.6pt, fill: luma(75), caption)
    ]
  ])
]

= 学习指南：研究设计

#block(width: 100%, fill: c-soft, inset: 9pt, radius: 2pt)[
  #set par(first-line-indent: 0pt)
  #text(size: 9.3pt)[本指南以视觉化方式总结第 2—3 章的研究设计与关联测量。先从 2×2 表出发，再按“发病率与风险 → 相对危险度 → 队列研究 → 病例对照研究”的顺序梳理。]
]

== 1　发病率、风险与相关测量

#tag([1], [*发病率（Incidence）＝疾病的已知风险*])
#formula[$ "发病率" = frac("病例数", "某时点处于风险中的人数") times "乘数" $]

#sgbox([1A　相对危险度（Risk Ratio, RR）], [
  #formula[$ "RR" = frac(A/(A+B), C/(C+D)) $]
  RR 是队列研究中最先选择的关联测量。
])

#sgbox([1B　相对危险度降低（Relative Risk Reduction, RRR）], [
  #formula[$ "RRR" = 1 - "RR" $]
])

#tbl22(caption: [先建立 2×2 表：A＝暴露且患病；B＝暴露未患病；C＝未暴露患病；D＝未暴露未患病。])

== 2　风险差、归因风险与临床测量

#sgbox([1C　风险差（RD）＝归因风险（AR）], [
  #formula[$ "RD" = "AR" = frac(A, A+B) - frac(C, C+D) $]
], fill: rgb("#f7f9fb"))

#sgbox([1D　归因风险百分比（AR%）], [
  #formula[$ "AR（%）" = frac(frac(A, A+B) - frac(C, C+D), frac(A, A+B)) times 100 $]
], fill: rgb("#fbf6ee"))

#sgbox([1E　绝对危险度降低（Absolute Risk Reduction, ARR）], [
  #formula[$ "ARR" = abs(frac(C, C+D) - frac(A, A+B)) #h(1.1em) "或" #h(1.1em) frac("RR" - 1, "RR") $]
], fill: rgb("#eef6f0"))

#sgbox([1F　需治疗人数（Number Needed to Treat, NNT）], [
  #formula[$ "NNT" = frac(1, "ARR") $]
], fill: rgb("#f7f9fb"))

#sgbox([1G　需伤害人数（Number Needed to Harm, NNH）], [
  #formula[$ "NNH" = frac(1, "AR") $]
], fill: rgb("#fbf6ee"))

#sgbox([#2　发病率的替代指标：罹患率（Attack Rate）], [
  #formula[$ "罹患率" = frac("吃了该食物并患病的人数", "吃了该食物的总人数") times 100 $]
  #text(size: 8.6pt, fill: luma(80))[常用于食源性暴发调查。]
], fill: rgb("#f2f8f4"))

#sgbox([#3　Kaplan-Meier 法], [
  Kaplan-Meier 法是计算*累积发病率*与*累积生存率*的一种方法。

  #align(center, canvas({
    import draw: *
    let x0 = 0.7
    let y0 = 0.3
    let w = 8.4
    let h = 2.1
    draw.line((x0, y0), (x0 + w, y0), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.3, fill: ink))
    draw.line((x0, y0), (x0, y0 + h), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.3, fill: ink))
    let surv = ((0, 1.0), (2, 1.0), (2, 0.84), (4, 0.84), (4, 0.66), (6, 0.66), (6, 0.42), (8, 0.42), (8, 0.15), (10, 0.15))
    draw.line(..surv.map(((t, v)) => (x0 + t / 10 * w, y0 + v * h)), stroke: 1.4pt + rgb("#b23a3a"))
    let inc = ((0, 0.0), (2, 0.0), (2, 0.16), (4, 0.16), (4, 0.34), (6, 0.34), (6, 0.58), (8, 0.58), (8, 0.85), (10, 0.85))
    draw.line(..inc.map(((t, v)) => (x0 + t / 10 * w, y0 + v * h)), stroke: 1.4pt + rgb("#2b6ca3"))
  }))
], fill: rgb("#f7f9fb"))

== 3　患病率相关测量

#sgbox([#4　患病率（Prevalence）], [
  #formula[$ "患病率" = frac("现患病例数", "总人口") $]
], fill: rgb("#eef6f0"))

#sgbox([3A　患病率比（Prevalence Rate Ratio, PRR）], [
  #formula[$ "PRR" = frac(A/(A+B), C/(C+D)) $]
], fill: rgb("#eef6f0"))

#sgbox([3B　人群归因风险（Population Attributable Risk, PAR）], [
  #formula[$ "PAR" = frac("AR", frac("暴露总数", "总人口")) #h(1.1em) "更简单地，" #h(1.1em) "PAR" approx abs("ARR") times "患病率" $]
], fill: rgb("#fbf6ee"))

#sgbox([3C　人群归因风险百分比（PAR%）], [
  #formula[$ "PAR（%）" = frac("AR", (A+B) times (frac(A+C, N))) times 100 $]
], fill: rgb("#fbf6ee"))

#pagebreak()

== 4　关联测量：相对危险度

#sgbox([关联测量（Measures of Association）：相对危险度], [
  #formula[$ "RR" = frac(A/(A+B), C/(C+D)) = frac("暴露组风险", "非暴露组风险") $]

  *解释*：RR 大于 1 表示暴露组患病风险高于非暴露组；等于 1 表示无差异；小于 1 表示暴露组风险更低。

  *用途*：队列研究中作为首选的关联测量，因为队列研究按暴露分组并前瞻或回顾地观察结局。
], fill: rgb("#f7f9fb"))

#sgbox([RR 计算的要点], [
  #glist(
    [先确认 2×2 表的行是暴露、列是结局。],
    [暴露组风险＝$A\/(A+B)$；非暴露组风险＝$C\/(C+D)$。],
    [RR 是两个风险的比值，解释时必须说明比较对象。],
  )
])

#tbl22()

== 5　队列研究（Cohort Study）

#sgbox([记忆法：COHORT 中的两个 O], [
  队列（Cohort）中的两个字母“O”是“亲戚”（A and O are related? 原文记为“the O and O are alike so they are relatives”）。

  把两个“O”想象成一双眼睛：

  #glist(
    [*前瞻性队列研究*（prospective cohort）：向前看（look forward）。],
    [*回顾性队列研究*（retrospective cohort）：向后看（look back）。],
  )

  *目标*：从了解暴露开始，寻找疾病是否发生。
], fill: rgb("#eef6f0"))

#align(center, canvas({
  import draw: *
  let ink = rgb("#1f2a30")
  let teal = rgb("#17546e")
  let ac = rgb("#2f8f7f")
  // 两个 O 组成的“眼睛”
  draw.circle((3.5, 2.0), radius: 0.85, fill: rgb("#e8f3ea"), stroke: 1.4pt + teal)
  draw.circle((5.6, 2.0), radius: 0.85, fill: rgb("#fbf4e8"), stroke: 1.4pt + teal)
  draw.circle((3.5, 2.0), radius: 0.3, fill: teal, stroke: none)
  draw.circle((5.6, 2.0), radius: 0.3, fill: teal, stroke: none)
  draw.content((3.5, 3.35), text(size: 7.8pt, weight: "bold", fill: teal)[前瞻性：向前看])
  draw.line((3.5, 2.95), (3.5, 2.95), stroke: none)
  draw.line((2.9, 2.2), (4.9, 2.2), stroke: (paint: ac, thickness: 0.9pt), mark: (end: "stealth", scale: 0.35, fill: ac))
  draw.content((5.6, 3.35), text(size: 7.8pt, weight: "bold", fill: rgb("#b46a1c"))[回顾性：向后看])
  draw.line((6.2, 2.2), (4.2, 2.2), stroke: (paint: rgb("#b46a1c"), thickness: 0.9pt), mark: (end: "stealth", scale: 0.35, fill: rgb("#b46a1c")))
  draw.content((4.55, 0.55), box(width: 7.5cm, align(center, text(size: 7.6pt)[从暴露状态出发，观察疾病是否发生])), anchor: "center")
}))

== 6　队列研究中的比值比（Odds Ratio of Disease）

#sgbox([为什么队列研究也会用比值比？], [
  当结局罕见（大约 10% 及以下）时，比值比可以代替相对危险度。

  *计算疾病的比值（Odds of Disease）*：

  #formula[$ "暴露组患病比值" = frac(A, B) #h(1.1em) "非暴露组患病比值" = frac(C, D) $]
  #formula[$ "OR（疾病）" = frac(A\/B, C\/D) = frac(A times D, B times C) $]

  $frac(A times D, B times C)$ 称为*交叉乘积比*（cross-product ratio）。
], fill: rgb("#f7f9fb"))

#sgbox([注意], [
  病例对照研究中计算的是*暴露的比值比*（odds ratio of exposure），计算方式与队列研究中的疾病比值比不同，解释也不同。
], fill: rgb("#fbf4e8"))

#pagebreak()

== 7　病例对照研究（Case-Control Study）

#sgbox([记忆法：A 与 O 互相“作对”], [
  病例对照（Case-Control）中，Case 和 Control 的首字母都是 C；而 A 与 O 是“相互作对”（odds with each other）的关系，提示应使用比值比（Odds Ratio）。

  也可以记：A 在 O 之前 → 病例（cases）先于对照（controls）出现。

  #glist(
    [先选病例（患病者），再选对照（未患病者）。],
    [*目标*：从了解疾病开始，寻找最可能导致疾病的暴露。],
  )
], fill: rgb("#eef6f0"))

#sgbox([病例对照研究中的比值比：暴露的比值比], [
  在病例对照研究中计算 OR 时，我们计算的是*暴露的比值比*（odds ratio of exposure）：某一暴露与疾病相关的机会。

  #formula[$ "OR（暴露）" = frac(A\/C, B\/D) = frac(A times D, B times C) $]

  *为什么病例对照研究只能计算 OR？* 因为研究人群是按疾病状态确定的（先知道谁患病、谁未患病），无法像队列研究那样直接获得暴露组与非暴露组的发病风险；因此只能计算暴露的比值比。
], fill: rgb("#f7f9fb"))

#tbl22(caption: [病例对照研究的 2×2 表：列是疾病状态，行是暴露状态。])

#sgbox([解释 OR 的通用规则], [
  OR 小于 1（如 0.9）：病例相比对照更不可能有暴露。\
  OR 等于 1：两组之间无差异。\
  OR 大于 1（如 1.1）：病例相比对照更可能有暴露。
], fill: rgb("#fbf6ee"))

== 8　数据结构速查

#align(center, block(width: 90%)[
  #set text(size: 8.2pt)
  #table(
    columns: (20%, 26%, 27%, 27%),
    align: (left + top, left + top, left + top, left + top),
    stroke: tstroke-full,
    inset: (x: 4pt, y: 3.5pt),
    table.header(thl[设计], thl[开始于], thl[方向], thl[主要关联测量]),
    [队列研究], [按暴露状态分组], [前瞻：向前追踪；\ 回顾：回看既往记录], [相对危险度（RR）；\ 结局罕见时可用 OR（疾病）],
    [病例对照研究], [按疾病状态分组], [回看既往暴露], [比值比（OR，暴露的比值比）],
  )
])
