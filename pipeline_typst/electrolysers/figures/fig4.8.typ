// 图 4.8：二元电解质离子在多孔电极中输运的示意（x = 0 为反应前沿 / 入口）。
// 上框：过电位 η/b 沿 x/L 的衰减；下框：归一化浓度 c/c₀ 与电流 i/i₀ 的衰减。
// 左侧纵轴在中部用折断符号省略，表示上下两段使用了不同量纲的纵轴。
// 原图 890 × 851 px
#set page(width: 12cm, height: 12 * 851 / 890 * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans", "Noto Sans SC"), size: 27pt, lang: "zh", region: "cn")
#set math.equation(numbering: none)
#show math.equation: set text(font: "DejaVu Sans")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 890
#let H = 851
#let CW = 12
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-lblue = rgb("#bcd6ed")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 曲线 1：η/b 随 x/L 衰减（上框） ============
  let eta-pts = ((334, 72), (345, 85), (360, 99), (380, 116), (400, 132), (420, 146),
    (450, 165), (480, 182), (510, 196), (540, 209), (570, 220), (600, 228),
    (630, 236), (660, 241), (690, 246), (720, 248), (750, 250), (770, 250))
  draw.line(..eta-pts.map(((x, y)) => P(x, y)), stroke: 3.6pt + c-lblue)

  // ============ 曲线 2：c/c₀ 随 x/L 衰减（下框，衰减较慢） ============
  let c-pts = ((334, 390), (337, 408), (340, 419), (345, 435), (350, 450), (355, 465),
    (360, 479), (380, 535), (400, 583), (420, 619), (450, 654), (480, 677),
    (510, 694), (540, 707), (570, 718), (600, 726), (630, 732), (660, 736),
    (690, 739), (720, 741), (770, 742))
  draw.line(..c-pts.map(((x, y)) => P(x, y)), stroke: 3.6pt + c-lblue)

  // ============ 曲线 3：i/i₀ 随 x/L 衰减（下框，衰减更快） ============
  let i-pts = ((334, 405), (337, 435), (340, 458), (345, 495), (350, 517), (355, 538),
    (360, 558), (380, 626), (400, 662), (420, 682), (450, 701), (480, 712),
    (510, 720), (540, 726), (570, 731), (600, 735), (630, 739), (660, 741),
    (700, 742), (770, 742))
  draw.line(..i-pts.map(((x, y)) => P(x, y)), stroke: 3.6pt + c-lblue)

  // ============ 断轴外框（左轴带锯齿折断） ============
  let frame = ((332.5, 46.5), (775.5, 46.5), (775.5, 745.5), (332.5, 745.5),
    (332.5, 298.5), (358, 285), (305, 265), (332.5, 254))
  draw.line(..frame.map(((x, y)) => P(x, y)), close: true, fill: none, stroke: 1.1pt + c-ink)

  // ============ 文字与标注 ============
  // 纵轴刻度：1（上框）与 0（下框）
  draw.content(P(298, 386), text(size: 19pt)[$1$], anchor: "center")
  draw.content(P(287, 753), text(size: 19pt)[$0$], anchor: "center")
  // 曲线名称
  draw.content(P(544, 162), text(size: 24pt)[$eta \/ b$], anchor: "center")
  draw.content(P(460, 582), text(size: 24pt)[$c \/ c_0$], anchor: "center")
  draw.content(P(392, 714), text(size: 24pt)[$i \/ i_0$], anchor: "center")
  // 横轴标题 x/L 与向右箭头
  draw.content(P(493, 798), text(size: 24pt)[$x \/ L$], anchor: "center")
  draw.line(P(540, 792), P(646, 792), stroke: 2.2pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.75)))
})
