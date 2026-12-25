// =====================================================================
// 图 5.4 —— 损伤概率 × 伤害严重度的风险矩阵（S/H/M/L 四级）
// 原图：figures/fig05-04.png（922×660 px）
// 行：可预见寿命内损伤概率（>50% … <1/1000000，高→低，左侧黑色
//   渐变楔形）；列：伤害严重度 1–4；格内为 S/H/M/L 风险等级；
//   底部图例：S–serious risk、H–high risk、M–medium risk、L–low risk。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 922
#let H = 660
#let u = 14.0 / W
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#111111")
#let lw = (paint: ink, thickness: 1.4pt)
#let th = (paint: ink, thickness: 1.1pt)

#let txt(x, y, body, size: 9.5pt, anchor: "center", style: "normal") = {
  draw.content(P(x, y), anchor: anchor, text(size: size, style: style, fill: ink, body))
}
#let ln(a, b, s: lw) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外框与表头
  draw.rect(P(10, 10), P(910, 492), fill: none, stroke: lw)
  // 左侧两行表头
  txt(228, 32, [产品可预见寿命期内], size: 10pt, style: "italic")
  txt(228, 58, [发生损伤的概率], size: 10pt, style: "italic")
  // 右侧表头
  txt(677, 27, [伤害严重程度], size: 10pt, style: "italic")
  ln((447, 47), (908, 47), s: th)
  ln((447, 10), (447, 492), s: th)
  for x in (562, 677, 793) {
    ln((x, 47), (x, 492), s: th)
  }
  for (cx, lab) in ((504, "1"), (620, "2"), (735, "3"), (851, "4")) {
    txt(cx, 74, lab, size: 9.5pt, style: "italic")
  }
  // 数据行横线与行标签列
  ln((10, 96), (908, 96), s: th)
  let ybs = (96, 145, 194, 244, 293, 343, 392, 442, 491)
  for yy in ybs.slice(1) {
    ln((216, yy), (908, yy), s: th)
  }
  ln((216, 96), (216, 492), s: th)

  // 左侧概率等级（高→低）与渐变楔形
  let probs = (
    "> 50 %", "> 1/10", "> 1/100", "> 1/1000",
    "> 1/10000", "> 1/100000", "> 1/1000000", "< 1/1000000",
  )
  for i in range(8) {
    let cy = (ybs.at(i) + ybs.at(i + 1)) / 2
    txt(330, cy, probs.at(i), size: 9.5pt, style: "italic")
  }
  txt(40, 116, [高], size: 10pt, style: "italic")
  txt(48, 322, [低], size: 10pt, style: "italic")
  // 黑色楔形（上宽下尖）
  draw.line(P(88, 132), P(126, 132), P(106, 316), close: true, fill: ink, stroke: none)

  // 矩阵等级（行 = 概率，列 = 严重度 1..4）
  let grades = (
    ("H", "S", "S", "S"),
    ("M", "S", "S", "S"),
    ("M", "S", "S", "S"),
    ("L", "H", "S", "S"),
    ("L", "M", "H", "S"),
    ("L", "L", "M", "H"),
    ("L", "L", "L", "M"),
    ("L", "L", "L", "L"),
  )
  let cxs = (504, 620, 735, 851)
  for i in range(8) {
    let cy = (ybs.at(i) + ybs.at(i + 1)) / 2
    for j in range(4) {
      txt(cxs.at(j), cy, grades.at(i).at(j), size: 10pt, style: "italic")
    }
  }

  // 底部图例框
  draw.rect(P(10, 500), P(910, 649), fill: none, stroke: lw)
  let legends = (
    ("S – serious risk", 530),
    ("H – high risk", 558),
    ("M – medium risk", 586),
    ("L – low risk", 614),
  )
  for (txtv, yy) in legends {
    txt(28, yy, txtv, size: 10pt, anchor: "west", style: "italic")
  }
})
