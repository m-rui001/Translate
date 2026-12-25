// 图：危地马拉奶牛场土壤测试报告示例（西班牙语表单）
// 原图：figures/p305_1.jpg（429×358 px）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 11
#let PW = 429
#let PH = 358
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 4.2pt, lang: "es")
#let ink = rgb(25, 25, 25)
#let lbl(x, y, s, sz: 4.1pt, w: "regular") = draw.content(P(x, y), text(size: sz, fill: ink, weight: w)[#s], anchor: "west")
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  // 标题
  draw.content(P(235, 14), text(size: 7pt, fill: ink, weight: "bold")[土壤分析报告], anchor: "center")
  // 左侧信息
  lbl(8, 26, "客户"); draw.rect(P(62, 25), P(126, 28), fill: black, stroke: none)
  lbl(8, 34.5, "负责人"); draw.rect(P(62, 33.5), P(118, 36.5), fill: black, stroke: none)
  lbl(8, 43, "地块"); lbl(62, 43, "0")
  lbl(8, 51.5, "位置"); lbl(62, 51.5, ".")
  lbl(8, 60, "客户参考"); lbl(62, 60, "PIEDRONA")
  lbl(8, 68.5, "作物"); lbl(62, 68.5, "BRACHIARIA -Brachiaria sp. (26)")
  // 右侧信息
  lbl(303, 26, "序号"); lbl(379, 26, ": 118001")
  lbl(303, 34.5, "样品编码"); lbl(379, 34.5, ": 20.08.24.01.04")
  lbl(303, 43, "接收日期"); lbl(379, 43, ": 24/08/2020")
  lbl(303, 51.5, "报告日期"); lbl(379, 51.5, ": 04/09/2020")
  lbl(303, 60, "顾问"); lbl(379, 60, ": 农业接收处")

  // 上半表头
  draw.rect(P(44, 75), P(214, 91), stroke: 0.7pt + ink)
  draw.rect(P(225, 75), P(340, 91), stroke: 0.7pt + ink)
  draw.content(P(129, 83), text(size: 6pt, fill: ink, weight: "bold")[土壤参数], anchor: "center")
  draw.content(P(282, 83), text(size: 6pt, fill: ink, weight: "bold")[适宜范围], anchor: "center")

  // 土壤参数行
  let params = (
    ("pH", "5.89", "5.50 — 7.20"),
    ("Concentración de Sales (C.S.)", "0.02 dS/m", "0.2 — 0.8"),
    ("Materia Orgánica (M.O.)", "4.57 %", "2.0 — 4.0"),
    ("C.I.Ce", "5.0 meq/100 ml", "5.0 — 15.0"),
    ("Saturación K", "2.63 %", "4% — 6%"),
    ("Saturación Ca", "70.70 %", "60% — 80%"),
    ("Saturación Mg", "25.19 %", "10% — 20%"),
    ("Saturación Al+H", "0.00 %", "< 20%"),
    ("Saturación Na", "1.48 %", "< 5%"),
  )
  for (k, (nm, val, rng)) in params.enumerate() {
    let y = 99 + k * 10.5
    lbl(72, y, nm)
    lbl(184, y, val)
    lbl(339, y, rng)
  }

  // 下半表头（元素/浓度/等级/范围/用量）
  let hy0 = 197
  let hy1 = 232
  for (x0, x1) in ((17, 126), (126, 162), (162, 276), (276, 320), (320, 378)) {
    draw.rect(P(x0, hy0), P(x1, hy1), stroke: 0.7pt + ink)
  }
  draw.content(P(71.5, 215), text(size: 5.6pt, weight: "bold")[元素], anchor: "center")
  draw.content(P(144, 214), text(size: 4.0pt, weight: "bold")[浓度#linebreak()ppm#linebreak() (p/v)], anchor: "center")
  draw.line(P(162, 211), P(276, 211), stroke: 0.5pt + ink)
  for (x0, x1) in ((162, 200), (200, 238), (238, 276)) {
    draw.line(P(x0, 211), P(x0, hy1), stroke: 0.5pt + ink)
  }
  draw.content(P(219, 204), text(size: 4.2pt, weight: "bold")[等级], anchor: "center")
  draw.content(P(181, 222), text(size: 4.0pt)[低], anchor: "center")
  draw.content(P(219, 222), text(size: 4.0pt)[适宜], anchor: "center")
  draw.content(P(257, 222), text(size: 4.0pt)[高], anchor: "center")
  draw.content(P(298, 214), text(size: 4.0pt, weight: "bold")[适宜范围#linebreak() ppm (w/v)], anchor: "center")
  draw.content(P(349, 214), text(size: 4.2pt, weight: "bold")[剂量#linebreak() 千克/公顷 \*], anchor: "center")

  // 元素行：(养分名, 符号, 数值, X 数量, 适宜范围, 用量)
  let elems = (
    ("Fósforo", "P", "< 10.0", 1, "30 - 75", "160 P2O5"),
    ("Potasio", "K", "51.6", 3, "150 - 300", "140 K2O"),
    ("Calcio", "Ca", "712.3", 8, "1000 - 2000", ""),
    ("Magnesio", "Mg", "152.3", 13, "100 - 250", ""),
    ("Azufre", "S", "< 5.0", 4, "10 - 100", "60 S"),
    ("Boro", "B", "0.6", 10, "1 - 5", "3 B2O3"),
    ("Cobre", "Cu", "2.5", 10, "1 - 7", ""),
    ("Hierro", "Fe", "52.6", 9, "40 - 250", ""),
    ("Manganeso", "Mn", "11.1", 10, "10 - 250", ""),
    ("Zinc", "Zn", "0.8", 3, "2 - 25", "4 Zn"),
    ("Aluminio", "Al", "< 8.0", 1, "< 20% Sat Al", ""),
    ("Sodio", "Na", "< 50.0", 7, "< 5% Sat Na", ""),
  )
  for (k, (nm, sym, val, nx, rng, dose)) in elems.enumerate() {
    let y = 240 + k * 8.4
    lbl(22, y, nm)
    lbl(90, y, sym)
    lbl(145, y, val)
    // 等级列中的 X 标记
    for j in range(0, nx) {
      let x = 165 + j * 8.2
      draw.content(P(x, y), text(size: 3.6pt, fill: ink)[X], anchor: "west")
    }
    lbl(303, y, rng)
    lbl(332, y, dose)
  }
  // 红色框：标出需要补充的养分用量列
  draw.rect(P(318, 187), P(381, 251.5), stroke: 2.4pt + rgb(205, 20, 30))
  // 脚注
  draw.line(P(14, 344), P(410, 344), stroke: 0.5pt + ink)
  lbl(18, 351, "\*\* No se tiene datos del rango adecuado para este elemento.", sz: 3.8pt)
  lbl(250, 351, "\* Kg/Ha x 1.34 = lb/ac", sz: 3.8pt)
})
