// 图 3.5 —— 正文截图：基因型距离计算示例 + 144 个个体的层次聚类辐射树
// 原图 874×1183
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 874
#let H = 1183
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let bl = rgb("#2a2aa8")
  // 顶部文字
  txt(2, 16, "They computed genotype distances between each pair of individuals,", size: 8.9pt, anchor: "west")
  txt(2, 40, "like this:", size: 8.9pt, anchor: "west")
  // 计算示例
  let hd = ("Segoe Print", "Comic Sans MS")
  txt(140, 85, "GENOTYPE 1", size: 7.1pt, anchor: "west", font: hd)
  txt(140, 130, "GENOTYPE 2", size: 7.1pt, anchor: "west", font: hd)
  txt(65, 190, "Σ |DIFFERENCE|", size: 7.1pt, anchor: "west", font: hd)
  ln((70, 215), (230, 215), stroke: st(o, 1pt))
  txt(145, 230, "L", size: 7.1pt, font: hd)
  // SNP 标尺
  ln((325, 95), (650, 95), stroke: st(o, 1.2pt))
  txt(470, 90, "SNP 位点", size: 7.1pt, font: hd)
  let g1 = "0 0 2 1 1 2 0 1 2 1"
  let g2 = "1 2 2 1 1 1 2 2 2 1"
  let diff = "1+2+0+0+0+1+2+1+0+0"
  txt(325, 120, g1, size: 8.6pt, fill: bl, font: hd)
  txt(325, 150, g2, size: 8.6pt, fill: bl, font: hd)
  ln((325, 168), (720, 168), stroke: st(bl, 0.8pt))
  ln((325, 180), (325, 270), stroke: st(bl, 0.8pt))
  ln((720, 180), (720, 270), stroke: st(bl, 0.8pt))
  txt(325, 230, diff, size: 8.6pt, fill: bl)
  txt(690, 230, "/10 = 0.7", size: 10pt, fill: bl, anchor: "west")
  // 正文
  let lines = (
    "Next, they used a statistical method called hierarchical clustering to fit",
    "the pairwise distances between the 144 individuals. This results in a graph",
    "that clusters pairs of individuals with shorter genetic distances closer together,",
    "and pairs of individuals with greater genetic distances further apart. The",
    "total line distance between any two individuals in the graph is roughly",
    "proportional to the genetic distance between them:",
  )
  for (i, t) in lines.enumerate() {
    txt(2, 300 + i * 24, t, size: 8.9pt, anchor: "west")
  }
  // 图例
  let leg(x, y, sym, lab) = {
    if sym == "tri" {
      pl(((x - 6, y + 7), (x, y - 7), (x + 6, y + 7)), stroke: st(ink, 0.8pt), close: true)
    } else if sym == "sq" {
      rect(x - 6, y - 6, x + 6, y + 6, stroke: st(ink, 0.8pt))
    } else if sym == "dia" {
      pl(((x, y - 7), (x + 7, y), (x, y + 7), (x - 7, y)), stroke: st(ink, 0.8pt), close: true)
    } else if sym == "x" {
      circle(x, y, 6, stroke: st(ink, 0.8pt)); ln((x - 4, y - 4), (x + 4, y + 4), stroke: st(ink, 0.7pt)); ln((x - 4, y + 4), (x + 4, y - 4), stroke: st(ink, 0.7pt))
    } else if sym == "o" {
      circle(x, y, 6, stroke: st(ink, 0.8pt)); ln((x, y - 4), (x, y + 4), stroke: st(ink, 0.7pt))
    } else {
      circle(x, y, 6, stroke: st(ink, 0.8pt)); ln((x - 3, y), (x + 3, y), stroke: st(ink, 0.7pt))
    }
    txt(x + 14, y, lab, size: 6.1pt, anchor: "west")
  }
  // 五组图例（位置照原图）
  leg(315, 500, "tri", "Northern European")
  leg(315, 525, "tri", "Italian (Trino)")
  txt(385, 550, "Italian (Trino)", size: 6.1pt)
  leg(570, 480, "sq", "Australian")
  leg(570, 510, "sq", "New Guinean - highlands")
  leg(570, 540, "sq", "New Guinean - coastal")
  leg(570, 570, "sq", "Melanesian")
  leg(210, 1010, "dia", "Mbuti Pygmy - Zaire")
  leg(210, 1035, "dia", "Biaka Pygmy - C.A.R.")
  leg(210, 1060, "dia", "Mandenka - Senegal")
  leg(640, 1000, "o", "Chinese")
  leg(640, 1025, "o", "Japanese")
  leg(640, 1050, "o", "Cambodian")
  // 辐射树（144 个体，按 5 大区域扇形分组）
  let cx = 430
  let cy = 760
  // 从中心到各叶的辐射线
  let groups = (
    ("cnt", 135, "European", (215, 300)),   // 角度范围
    ("cnt", 60, "Oceanian", (300, 345)),
    ("cnt", 40, "Asian", (345, 415)),
    ("cnt", 55, "African", (160, 250)),
  )
  // 中心节点连线
  ln((405, 745), (440, 760), stroke: st(o, 1.5pt))
  // European 三角形
  for i in range(18) {
    let a = (196 + i * 5.6) * 1deg
    let r = 180 + 90 * calc.rem(i * 37, 11) / 11
    if calc.rem(i, 2) == 0 {
      ln((cx + 30 * calc.cos(a), cy - 30 * calc.sin(a)), (cx + r * calc.cos(a), cy - r * calc.sin(a)), stroke: st(o, 0.6pt))
    } else {
      ln((cx - 10, cy + 8), (cx + r * calc.cos(a), cy - r * calc.sin(a)), stroke: st(o, 0.6pt))
    }
    let x = cx + r * calc.cos(a); let y = cy - r * calc.sin(a)
    pl(((x - 5, y + 6), (x, y - 6), (x + 5, y + 6)), stroke: st(ink, 0.7pt), close: true)
  }
  // African 菱形
  for i in range(55) {
    let a = (168 + i * 1.48) * 1deg
    let r = 150 + 120 * calc.rem(i * 41, 13) / 13
    ln((cx + 10 * calc.cos(a + 0.2deg), cy - 10 * calc.sin(a + 0.2deg)), (cx + r * calc.cos(a), cy - r * calc.sin(a)), stroke: st(o, 0.5pt))
    let x = cx + r * calc.cos(a); let y = cy - r * calc.sin(a)
    pl(((x, y - 6), (x + 6, y), (x, y + 6), (x - 6, y)), stroke: st(ink, 0.7pt), close: true)
  }
  // Oceanian 方块
  for i in range(28) {
    let a = (300 + i * 1.55) * 1deg
    let r = 170 + 90 * calc.rem(i * 29, 11) / 11
    ln((cx + 40 * calc.cos(a), cy - 40 * calc.sin(a)), (cx + r * calc.cos(a), cy - r * calc.sin(a)), stroke: st(o, 0.6pt))
    let x = cx + r * calc.cos(a); let y = cy - r * calc.sin(a)
    rect(x - 5, y - 5, x + 5, y + 5, stroke: st(ink, 0.7pt))
  }
  // Asian 圆圈
  for i in range(40) {
    let a = (346 + i * 1.7) * 1deg
    let r = 160 + 110 * calc.rem(i * 31, 13) / 13
    ln((cx + 5 * calc.cos(a), cy - 5 * calc.sin(a)), (cx + r * calc.cos(a), cy - r * calc.sin(a)), stroke: st(o, 0.5pt))
    let x = cx + r * calc.cos(a); let y = cy - r * calc.sin(a)
    circle(x, y, 6, stroke: st(ink, 0.7pt))
    ln((x, y - 4), (x, y + 4), stroke: st(ink, 0.8pt))
  }
  // 中心小标签 A B C D E H G
  for (dx, dy, lab) in ((-55, 15, "A"), (-5, -28, "B"), (10, -75, "C"), (45, -70, "D"), (55, 0, "E"), (10, 20, "F"), (35, 25, "G"), (0, 35, "H")) {
    txt(cx + dx, cy + dy, lab, size: 6pt)
  }
  // 大区文字
  txt(245, 590, "European", size: 10pt, angle: -40deg)
  txt(600, 590, "Oceanian", size: 10pt, angle: 40deg)
  txt(555, 930, "Asian", size: 10pt, angle: -60deg)
  txt(185, 850, "African", size: 10pt, angle: 90deg)
})
