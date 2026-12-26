#import "../template.typ": *
// ============================================================
//  学习指南：诊断与筛查（对应原书附录第 143—156 页）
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
#let bluec = rgb("#2b6ca3")
#let redc = rgb("#b23a3a")

#let sgbox(title, body, fill: rgb("#f7fafb")) = block(
  width: 100%, breakable: false, above: 0.7em, below: 0.7em,
  fill: fill, stroke: (left: 2.8pt + ac), inset: (left: 11pt, right: 10pt, top: 8pt, bottom: 8pt), radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #set text(size: 9.4pt)
  #if title != none [
    #text(size: 10.4pt, weight: "bold", fill: teal)[#title]
    #v(0.28em)
  ]
  #body
]

#let hcell(body) = table.cell(fill: c-soft, align: center + horizon, text(size: 7.8pt, weight: "bold", fill: c-main-d, body))
#let lcell(body) = table.cell(fill: c-soft2, align: left + horizon, text(size: 7.8pt, weight: "bold", fill: c-main-d, body))
#let ccell(body, col) = table.cell(fill: col, align: center + horizon, text(size: 9pt, weight: "bold", fill: white, body))
#let tcell(body) = table.cell(align: center + horizon, text(size: 8pt, body))

// 曲线面板：显示健康（未患病）与患病两条分布及截断值
#let bellpanel(cut, title, note: none, show_zones: true) = canvas({
  import draw: *
  let x0 = 0.55
  let y0 = 0.55
  let w = 6.6
  let h = 2.05
  let gauss(mu, sig, x) = calc.exp(-0.5 * ((x - mu) / sig) * ((x - mu) / sig))
  // 坐标轴
  draw.line((x0, y0), (x0 + w, y0), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.3, fill: ink))
  draw.line((x0, y0), (x0, y0 + h), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.3, fill: ink))
  let pts(mu) = range(0, 201).map(k => {
    let x = k / 200 * 10
    (x0 + x / 10 * w, y0 + gauss(mu, 0.85, x) * h * 0.86)
  })
  draw.line(..pts(3.2), stroke: 1.1pt + bluec)
  draw.line(..pts(6.8), stroke: 1.1pt + redc)
  // 截断线
  draw.line((x0 + cut / 10 * w, y0), (x0 + cut / 10 * w, y0 + h * 0.98), stroke: (paint: ink, thickness: 1.0pt, dash: "dashed"))
  draw.content((x0 + 1.5, y0 + h * 0.85), text(size: 6.6pt, fill: bluec)[未患病（健康）])
  draw.content((x0 + 5.55, y0 + h * 0.85), text(size: 6.6pt, fill: redc)[患病])
  draw.content((x0 + w / 2, y0 + h + 0.26), text(size: 7.6pt, weight: "bold", fill: teal)[#title])
  if show_zones {
    draw.content((x0 + 1.6, y0 - 0.28), text(size: 6.8pt, fill: bluec)[← 检测阴性：排除])
    draw.content((x0 + 5.2, y0 - 0.28), text(size: 6.8pt, fill: redc)[检测阳性：纳入 →])
  }
  if note != none {
    draw.content((x0 + w / 2, y0 - 0.72), box(width: 8.3cm, align(center, text(size: 6.6pt, fill: luma(65), note))), anchor: "center")
  }
})

// 示例用 2×2 表
#let extable(tp, fp, fn, tn, dis_tot, nodis_tot, grand) = table(
  columns: (19%, 22%, 22%, 18%, 19%),
  align: center + horizon,
  stroke: tstroke-full,
  inset: (x: 3.5pt, y: 3pt),
  table.cell(colspan: 5, fill: c-soft, text(size: 7.6pt, weight: "bold", fill: c-main-d)[金标准 → 可靠且有效]),
  [], hcell([+]), hcell([−]), hcell([合计]), [],
  lcell([其他检查\ 或工具（+）]), ccell([#tp], colA), ccell([#fp], colB), tcell([#(tp + fp)]), [],
  lcell([其他检查\ 或工具（−）]), ccell([#fn], colC), ccell([#tn], colD), tcell([#(fn + tn)]), [],
  [*合计*], tcell([#dis_tot]), tcell([#nodis_tot]), tcell([#grand]), [],
)

#let prevalence_table() = block(width: 100%)[
  #set par(first-line-indent: 0pt)
  #set text(size: 7.8pt)
  #table(
    columns: (32%, 17%, 17%, 17%, 17%),
    align: center + horizon,
    stroke: tstroke-full,
    inset: (x: 3pt, y: 3pt),
    table.cell(colspan: 5, fill: c-soft, text(size: 7.8pt, weight: "bold", fill: c-main-d)[若敏感性为 80%、特异性为 87%]),
    [患病率], [0%], [10%], [80%], [100%],
    [PPV], [0%], [41%], [96%], [100%],
    [NPV], [100%], [98%], [52%], [0%],
  )
]

= 学习指南：诊断与筛查

#block(width: 100%, fill: c-soft, inset: 9pt, radius: 2pt)[
  #set par(first-line-indent: 0pt)
  #text(size: 9.3pt)[本指南以视觉化方式总结第 4 章的筛查试验评价：先判断试验本身有多好（敏感性与特异性），再判断试验在“我的人群”中表现如何（预测值与患病率）。]
]

== 1　筛查试验与 2×2 表

#sgbox([筛查试验（Screening Tests）], [
  #grid(columns: (1fr, 1fr), column-gutter: 1.0em)[
    #extable("A", "B", "C", "D", "A+C", "B+D", "A+B+C+D")
  ]
  #v(0.3em)
  #glist(
    [*真阳性（TP）*：实际为阳性，试验结果与之一致。],
    [*假阳性（FP）*：实际为阴性，但试验结果不一致（试验说阳性）。],
    [*假阴性（FN）*：实际为阳性，但试验结果不一致（试验说阴性）。],
    [*真阴性（TN）*：实际为阴性，试验结果与之一致。],
  )

  *A）试验有多好？* 敏感性（Sensitivity）与特异性（Specificity）。
], fill: rgb("#f7f9fb"))

== 2　敏感性：SnNOUT

#sgbox([1）敏感性——试验善于发现患病者吗？], [
  当需要*排除疾病*时非常重要！*敏感性 → SnNOUT*（高敏感性试验阴性 → 排除疾病）。

  如果敏感性高，我们就能自信地认为试验准确捕捉了所有阳性者，因此阴性结果不太可能其实是阳性——可以*排除*疾病。

  #formula[$ "敏感性" = frac("TP", "TP" + "FN") = frac(A, A + C) $]

  #align(center, canvas({
    import draw: *
    let x0 = 0.7
    let y0 = 0.45
    let w = 8.0
    let h = 2.0
    draw.line((x0, y0), (x0 + w, y0), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.3, fill: ink))
    draw.line((x0, y0), (x0, y0 + h), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.3, fill: ink))
    draw.rect((x0 + 0.05, y0 + 0.05), (x0 + w - 0.1, y0 + h * 0.92), fill: rgb("#eef6fb"), stroke: none)
    draw.circle((x0 + w * 0.35, y0 + h * 0.52), radius: 0.26, fill: colA, stroke: none)
    draw.content((x0 + w * 0.35, y0 + h * 0.52), text(size: 7pt, weight: "bold", fill: white)[TP])
    draw.circle((x0 + w * 0.78, y0 + h * 0.52), radius: 0.26, fill: colC, stroke: none)
    draw.content((x0 + w * 0.78, y0 + h * 0.52), text(size: 7pt, weight: "bold", fill: white)[FN])
    draw.content((x0 + w / 2, y0 + h + 0.25), text(size: 7.6pt, weight: "bold", fill: teal)[所有患病者（A＋C）])
  }))
], fill: rgb("#eef6fb"))

== 3　特异性：SpPIN

#sgbox([2）特异性——试验善于在没有疾病时正确识别吗？], [
  当需要*纳入疾病*时非常重要！*特异性 → SpPIN*（高特异性试验阳性 → 纳入疾病）。

  如果特异性高，我们就能自信地认为试验准确捕捉了所有阴性者，因此阳性结果不太可能其实是阴性——可以*纳入*疾病。

  #formula[$ "特异性" = frac("TN", "TN" + "FP") = frac(D, B + D) $]

  #align(center, canvas({
    import draw: *
    let x0 = 0.7
    let y0 = 0.45
    let w = 8.0
    let h = 2.0
    draw.line((x0, y0), (x0 + w, y0), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.3, fill: ink))
    draw.line((x0, y0), (x0, y0 + h), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.3, fill: ink))
    draw.rect((x0 + 0.05, y0 + 0.05), (x0 + w - 0.1, y0 + h * 0.92), fill: rgb("#f3f8f2"), stroke: none)
    draw.circle((x0 + w * 0.28, y0 + h * 0.52), radius: 0.26, fill: colB, stroke: none)
    draw.content((x0 + w * 0.28, y0 + h * 0.52), text(size: 7pt, weight: "bold", fill: white)[FP])
    draw.circle((x0 + w * 0.68, y0 + h * 0.52), radius: 0.26, fill: colD, stroke: none)
    draw.content((x0 + w * 0.68, y0 + h * 0.52), text(size: 7pt, weight: "bold", fill: white)[TN])
    draw.content((x0 + w / 2, y0 + h + 0.25), text(size: 7.6pt, weight: "bold", fill: teal)[所有未患病者（B＋D）])
  }))
], fill: rgb("#f2f8f2"))

== 4　敏感性与特异性的权衡

#sgbox([3）敏感性与特异性之间的关系], [
  需要平衡。截断值（cutoff）定在哪里，决定了哪些人落在“检测阴性（排除）”一侧、哪些人落在“检测阳性（纳入）”一侧。

  #align(center, bellpanel(5.0, [平衡的截断值], note: [两条曲线之间的截断值：既有一些假阳性，也有一些假阴性，两者达到“恰到好处”的平衡。]))
], fill: rgb("#f7f9fb"))

== 5　最大化敏感性

#sgbox([把截断值向左移：捕获所有病例], [
  在理想情况下，我们希望敏感性和特异性都达到 100%，但通常必须平衡两者。上图中两者都不是 100%，但假阳性与假阴性数量达到平衡。

  如果我们想捕获所有病例，就把截断值向左移到健康者峰值左侧——这样会得到更多假阳性（FP）。

  #align(center, bellpanel(2.4, [最大化敏感性：截断值向左移], note: [检测阳性者中存在假阳性，但能排除所有未患病者；几乎所有患病者都被纳入阳性。]))
], fill: rgb("#eef6e9"))

#sgbox([什么时候最大化敏感性？], [
  #glist(
    [当试验的假阳性代价较小，或需要尽可能发现所有阳性者时。例如快速 HIV 检测：初筛可能假阳性，但随后对所有阳性者进行更准确的血液检测确认。],
    [当初始检测几乎无害、且后续可以核实诊断时：早孕试纸、流感筛查、尿路感染筛查。],
    [如果首要目标是“不要漏掉任何病例”，而不是“避免过度诊断”，就偏向高敏感性。],
  )
], fill: rgb("#f7f9fb"))

#sgbox([100% 敏感性意味着什么？], [
  #align(center, bellpanel(3.3, [100% 敏感性], note: [截断值放在健康曲线的右缘：左侧全部检测阴性（确实无病），右侧全部检测阳性（包括所有患病者）。]))
  #v(0.3em)
  #glist(
    [只有假阳性，没有假阴性。],
    [如果检测结果为阳性（+），可能是假阳性（有机会其实为阴性）；如果检测结果为阴性（−），则*肯定*为阴性。],
    [适用于必须识别所有病例的情形（如脑震荡筛查）：正确识别患病比确定“没有患病”更重要。],
    [记忆：*SnNOUT*——高敏感性试验阴性可排除疾病。],
  )
], fill: rgb("#eef6e9"))

== 6　最大化特异性

#sgbox([把截断值向右移：确认患病], [
  把截断值向右移到患病者曲线右侧——这样会漏掉一些患病者（FN），但没有假阳性（FP）。

  #align(center, bellpanel(7.6, [最大化特异性：截断值向右移], note: [只有真正患病者才落在阳性一侧；未患病者不会因假阳性而被误判。]))
], fill: rgb("#fbf4e8"))

#sgbox([什么时候最大化特异性？], [
  #glist(
    [当非常需要“确定某人确实患有疾病/存在结局”时。例如致死性疾病，或妊娠期梅毒：假阳性可能造成比漏诊更大的伤害。],
    [如果假阳性会导致严重心理或身体伤害（如产前诊断、不可逆治疗），就偏向高特异性。],
    [核心目标：*纳入*疾病（rule disease IN）。],
  )
], fill: rgb("#f7f9fb"))

#sgbox([100% 特异性意味着什么？], [
  #align(center, bellpanel(6.7, [100% 特异性], note: [截断值放在患病曲线的左缘：右侧全部检测阳性（确实患病），左侧全部检测阴性（包括所有未患病者）。]))
  #v(0.3em)
  #glist(
    [只有假阴性，没有假阳性。],
    [如果检测结果为阴性（−），可能是假阴性（有机会其实为阳性）；如果检测结果为阳性（+），则*肯定*为阳性。],
    [记忆：*SpPIN*——高特异性试验阳性可纳入疾病。],
  )
], fill: rgb("#fbf4e8"))

#sgbox([两者都低会怎样？], [
  敏感性更高 → 特异性更低；特异性更高 → 敏感性更低。

  如果敏感性和特异性都低，试验既无效也不可靠——不要使用。

  如果错误诊断会伤害人们（例如宫内检测出生缺陷），平衡两者就至关重要。
], fill: rgb("#f7f9fb"))

== 7　预测值：试验在“我的人群”中表现如何？

#sgbox([B）预测值需要本地患病率信息], [
  阳性预测值（PPV）与阴性预测值（NPV）取决于本地患病率。

  *1）阳性预测值（PPV）*——我的患者检测结果为阳性，他真的有病吗？

  #formula[$ "PPV" = frac("TP", "TP" + "FP") = frac(A, A + B) $]

  如果特异性升高，PPV 也会升高，因为 TN 增加。

  *2）阴性预测值（NPV）*——我的患者检测结果为阴性，他真的没有病吗？

  #formula[$ "NPV" = frac("TN", "TN" + "FN") = frac(D, C + D) $]
], fill: rgb("#f7f9fb"))

#sgbox([患病率对 PPV 与 NPV 的影响], [
  #glist(
    [如果患病率*高*：PPV *高*，NPV *低*。],
    [如果患病率*低*：PPV *低*，NPV *高*。],
  )
  #v(0.3em)
  #align(center, block(width: 88%)[
    #set text(size: 8pt)
    #table(
      columns: (32%, 17%, 17%, 17%, 17%),
      align: center + horizon,
      stroke: tstroke-full,
      inset: (x: 3pt, y: 3.5pt),
      table.cell(colspan: 5, fill: c-soft, text(size: 7.8pt, weight: "bold", fill: c-main-d)[若敏感性为 80%、特异性为 87%]),
      [患病率], [0%], [10%], [80%], [100%],
      [PPV], [0%], [41%], [96%], [100%],
      [NPV], [100%], [98%], [52%], [0%],
    )
  ])
], fill: rgb("#fbf6ee"))

== 8　示例 1：患病率为 0%

#sgbox([示例 1], [
  你有 1000 名患者，本地患病率为 0%。敏感性为 80%，特异性为 87%。

  #glist(
    [1000 × 0%＝0 名患者患病＝A＋C],
    [1000 − 0＝1000 名患者未患病＝B＋D],
    [1000 × 0.87＝870 名真阴性（TN）],
    [1000 − 870＝130 名假阳性（FP）],
  )

  #align(center, extable(0, 130, 0, 870, 0, 1000, 1000))
  #v(0.25em)
  #formula[$ "PPV" = frac(A, A+B) = frac(0, 130) = 0% $]
  #formula[$ "NPV" = frac(D, C+D) = frac(870, 870) = 1 = 100% $]

  你的试验正确识别了 870 名阴性患者；但由于没有患病者，阳性结果全部为假阳性。
], fill: rgb("#f7f9fb"))

== 9　示例 2：患病率为 10%

#sgbox([示例 2], [
  你有 1000 名患者，本地患病率为 10%。敏感性为 80%，特异性为 87%。

  #glist(
    [1000 × 10%＝100 名患者患病＝A＋C],
    [1000 − 100＝900 名患者未患病＝B＋D],
    [900 × 0.87＝783 名真阴性（TN）],
    [900 − 783＝117 名假阳性（FP）],
    [已知敏感性为 80%：100 × 0.80＝80 名真阳性（TP）；100 − 80＝20 名假阴性（FN）],
  )

  你的试验正确识别了 783 名阴性患者，但“漏掉”（误判为阳性）了 117 名阴性患者；正确识别了 80 名阳性患者，但漏掉了 20 名阳性患者。

  #align(center, extable(80, 117, 20, 783, 100, 900, 1000))
  #v(0.25em)
  #formula[$ "PPV" = frac(A, A+B) = frac(80, 80+117) = frac(80, 197) approx 0.41 = 41% $]
  #formula[$ "NPV" = frac(D, C+D) = frac(783, 20+783) = frac(783, 803) approx 0.98 = 98% $]
], fill: rgb("#f7f9fb"))

== 10　示例 3：患病率为 80%

#sgbox([示例 3], [
  你有 1000 名患者，本地患病率为 80%。敏感性为 80%，特异性为 87%。

  #glist(
    [1000 × 80%＝800 名患者患病＝A＋C],
    [1000 − 800＝200 名患者未患病＝B＋D],
    [200 × 0.87＝174 名真阴性（TN）],
    [200 − 174＝26 名假阳性（FP）],
    [已知敏感性为 80%：800 × 0.80＝640 名真阳性（TP）；800 − 640＝160 名假阴性（FN）],
  )

  你的试验正确识别了 174 名阴性患者，但“漏掉”了 26 名阴性患者；正确识别了 640 名阳性患者，但漏掉了 160 名阳性患者。

  #align(center, extable(640, 26, 160, 174, 800, 200, 1000))
  #v(0.25em)
  #formula[$ "PPV" = frac(A, A+B) = frac(640, 666) approx 0.96 = 96% $]
  #formula[$ "NPV" = frac(D, C+D) = frac(174, 334) approx 0.52 = 52% $]
], fill: rgb("#f7f9fb"))

== 11　小结：同样敏感性与特异性，不同患病率

#sgbox([预测值随患病率变化], [
  #align(center, prevalence_table())
  #v(0.3em)
  #glist(
    [敏感性 80%、特异性 87% 固定不变，但当患病率从 0% 上升到 100% 时，PPV 从 0% 升至 100%，NPV 从 100% 降至 0%。],
    [因此在临床中解释一项检查的阳性或阴性结果时，必须结合本地患病率（验前概率）。],
  )
], fill: rgb("#fbf6ee"))
