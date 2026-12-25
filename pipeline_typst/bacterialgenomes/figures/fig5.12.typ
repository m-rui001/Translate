// =====================================================================
// 图 5.12 —— 通过水平基因转移演化出的转录因子
// 原图：pipeline_typst/bacterialgenomes/figures/fig5.12.png（1361×1028）
// 六张饼图：(1) 调控因子类型；(2–5) 四类调控因子的演化历史；
// (6) 谱系内重复与 (7) HGT 类型。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1361
#set page(width: W * 1cm, height: 1028 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 配色
#let cPurple = rgb("#a9a4d9")
#let cCrimson = rgb("#a41e4d")
#let cPale = rgb("#fbf9dd")
#let cGray = rgb("#d9d9d9")
#let cGreen = rgb("#6aa93b")
#let cYellow = rgb("#f2de1a")
#let cCyan = rgb("#6ec6e8")
#let cIce = rgb("#e3f2f7")

// 通用饼图：按给定顺序从 12 点方向顺时针绘制扇区
#let pie(cx, cy, r, slices) = {
  let total = 0.0
  for s in slices { total += s.at(0) }
  let a0 = -90.0
  for s in slices {
    let val = s.at(0)
    let col = s.at(1)
    let sweep = val / total * 360.0
    if sweep > 0.01 {
      let n = calc.max(2, int(sweep) + 1)
      let verts = (P(cx, cy),)
      for k in range(n + 1) {
        let a = (a0 + sweep * k / n) * 1deg
        verts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
      }
      draw.line(..verts, close: true, fill: col, stroke: 0.5pt + rgb("#555555"))
    }
    a0 += sweep
  }
}

// 图例条目：色块 + 文本
#let legend-item(x, y, col, body, w: 0pt) = {
  draw.rect(P(x, y - 8), P(x + 17, y + 9), fill: col, stroke: none)
  draw.content(P(x + 25, y), body, anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(1361, 1028), fill: white, stroke: none)

  // ============ 1. Types of Regulators ============
  draw.content(P(14, 18), text(size: 10.5pt, weight: "bold")[调控因子类型], anchor: "north-west")
  pie(145, 190, 148, (
    (20, cPurple), (96, cGray), (72, cPale), (67, cCrimson),
  ))
  // 扇区数值标签
  draw.content(P(120, 100), text(size: 8.2pt)[20], anchor: "center")
  draw.content(P(205, 190), text(size: 8.2pt)[96], anchor: "center")
  draw.content(P(138, 290), text(size: 8.2pt)[72], anchor: "center")
  draw.content(P(70, 185), text(size: 8.2pt)[67], anchor: "center")
  // 图例（右侧）
  legend-item(330, 62, cPurple, text(size: 8.2pt)[全局调控因子（调控 > 32 个基因）])
  legend-item(330, 100, cCrimson, text(size: 8.2pt)[邻近调控因子])
  legend-item(330, 138, cPale, text(size: 8.2pt)[其他已表征 TF])
  legend-item(330, 176, cGray, text(size: 8.2pt)[推定（未表征）调控因子])

  // ============ 2. Evolutionary Histories ============
  draw.content(P(14, 360), text(size: 10.5pt, weight: "bold")[演化历史], anchor: "north-west")
  // 左侧图例
  legend-item(14, 402, cGreen, text(size: 8.2pt)[原生])
  legend-item(14, 434, cYellow, text(size: 8.2pt)[HGT])
  legend-item(14, 466, cPale, text(size: 8.2pt)[ORFan])
  legend-item(14, 498, cCyan, text(size: 8.2pt)[复制])

  // 四个饼图（中心约 y=575，半径 140）
  // (a) Global regulators 20/20 已检查：Native 16, HGT 3, Duplicate 1
  draw.content(P(330, 425), text(size: 8.2pt)[全局调控因子], anchor: "center")
  draw.content(P(330, 445), text(size: 8.2pt)[20/20 已检查], anchor: "center")
  pie(330, 565, 108, ((1, cCyan), (3, cYellow), (16, cGreen)))
  draw.content(P(330, 612), text(size: 8.2pt)[16], anchor: "center")
  draw.content(P(330, 630), text(size: 8.2pt)[原生], anchor: "center")
  draw.content(P(398, 550), text(size: 8.2pt)[3], anchor: "center")
  draw.content(P(402, 568), text(size: 8.2pt)[HGT], anchor: "center")
  draw.content(P(345, 492), text(size: 8.2pt)[1], anchor: "center")

  // (b) Neighbor regulators 39/67 已检查：Native 5, Duplicate 5, ORFan 2, HGT 27
  draw.content(P(620, 425), text(size: 8.2pt)[邻近调控因子], anchor: "center")
  draw.content(P(620, 445), text(size: 8.2pt)[39/67 已检查], anchor: "center")
  pie(620, 565, 108, ((5, cCyan), (2, cPale), (27, cYellow), (5, cGreen)))
  draw.content(P(620, 608), text(size: 8.2pt)[27 个 HGT], anchor: "center")
  draw.content(P(620, 626), text(size: 7.2pt)[共转移：24], anchor: "center")
  draw.content(P(620, 642), text(size: 7.2pt)[重复 HGT：17], anchor: "center")
  draw.content(P(588, 545), text(size: 8.2pt)[5], anchor: "center")
  draw.content(P(652, 535), text(size: 8.2pt)[5], anchor: "center")
  draw.content(P(695, 570), text(size: 8.2pt)[2], anchor: "center")

  // (c) Other TFs 23/72 已检查：Native 6, Duplicate 6, HGT 10, ORFan 1
  draw.content(P(890, 425), text(size: 8.2pt)[其他 TF], anchor: "center")
  draw.content(P(890, 445), text(size: 8.2pt)[23/72 已检查], anchor: "center")
  pie(890, 565, 108, ((6, cCyan), (1, cPale), (10, cYellow), (6, cGreen)))
  draw.content(P(860, 545), text(size: 8.2pt)[6], anchor: "center")
  draw.content(P(860, 562), text(size: 8.2pt)[原生], anchor: "center")
  draw.content(P(952, 538), text(size: 8.2pt)[6], anchor: "center")
  draw.content(P(955, 557), text(size: 8.2pt)[复制], anchor: "center")
  draw.content(P(972, 585), text(size: 8.2pt)[1], anchor: "center")
  draw.content(P(885, 628), text(size: 8.2pt)[10 HGT], anchor: "center")

  // (d) Putative regulators 20/96 已检查：ORFan 2, Duplicate 1, HGT 17
  draw.content(P(1150, 425), text(size: 8.2pt)[推定调控因子], anchor: "center")
  draw.content(P(1150, 445), text(size: 8.2pt)[20/96 已检查], anchor: "center")
  pie(1150, 565, 108, ((1, cCyan), (2, cPale), (17, cYellow)))
  draw.content(P(1150, 608), text(size: 8.2pt)[17 个 HGT], anchor: "center")
  draw.content(P(1150, 626), text(size: 7.2pt)[共转移：9], anchor: "center")
  draw.content(P(1150, 642), text(size: 7.2pt)[重复 HGT：7], anchor: "center")
  draw.content(P(1152, 500), text(size: 8.2pt)[1], anchor: "center")
  draw.content(P(1208, 528), text(size: 8.2pt)[2], anchor: "center")

  // ============ 3. Duplications within the E. coli Lineage ============
  draw.content(P(14, 758), text(size: 10.5pt, weight: "bold")[#emph[E. coli] 谱系内的复制], anchor: "north-west")
  draw.content(P(14, 822), text(size: 8.2pt)[调控部分相同], anchor: "north-west")
  draw.content(P(14, 842), text(size: 8.2pt)[基因与其复制副本？], anchor: "north-west")
  legend-item(14, 878, cPurple, text(size: 8.2pt)[是])
  legend-item(14, 908, cCrimson, text(size: 8.2pt)[否])
  legend-item(14, 938, cGray, text(size: 8.2pt)[非复制])
  draw.content(P(14, 970), text(size: 8.2pt)[未表征调控因子], anchor: "north-west")
  draw.content(P(14, 990), text(size: 8.2pt)[未计入], anchor: "north-west")
  // 饼图：Yes 6, No 6, Not a duplication 70
  pie(550, 885, 105, ((6, cPurple), (70, cGray), (6, cCrimson)))
  draw.content(P(562, 840), text(size: 8.2pt)[6], anchor: "center")
  draw.content(P(520, 835), text(size: 8.2pt)[6], anchor: "center")
  draw.content(P(550, 945), text(size: 8.2pt)[70], anchor: "center")

  // ============ 4. Types of HGT ============
  draw.content(P(742, 742), text(size: 10.5pt, weight: "bold")[HGT 类型], anchor: "north-west")
  legend-item(742, 782, cPurple, text(size: 7.6pt)[共转移且重复 HGT])
  legend-item(742, 816, cCrimson, text(size: 7.6pt)[仅共转移])
  legend-item(742, 850, cPale, text(size: 7.6pt)[仅重复 HGT])
  legend-item(742, 884, cIce, text(size: 7.6pt)[其他 HGT])
  legend-item(742, 918, cGray, text(size: 7.6pt)[非 HGT])
  // 饼图：Both 18, Co-transfer only 20, Repeated only 10, Other HGT 9, 非 HGT 45
  pie(1130, 878, 108, ((18, cPurple), (45, cGray), (9, cIce), (10, cPale), (20, cCrimson)))
  draw.content(P(1128, 826), text(size: 8.2pt)[18], anchor: "center")
  draw.content(P(1048, 862), text(size: 8.2pt)[20], anchor: "center")
  draw.content(P(1078, 928), text(size: 8.2pt)[10], anchor: "center")
  draw.content(P(1130, 944), text(size: 8.2pt)[9], anchor: "center")
  draw.content(P(1210, 880), text(size: 8.2pt)[45], anchor: "center")
})
