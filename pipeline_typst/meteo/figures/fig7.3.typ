// =====================================================================
// 图 7.3 —— 一维浅水方程空间中心差分的相速度与群速度（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig7.3.png（847×320 px）
//
// 左图：比值随归一化波数 kΔx/π 的变化；右图：随每波长网格数 L/Δx 的变化。
// 蓝/红为非交错网格的相速度与群速度，橙/绿为交错网格的相速度与群速度。
// 黑线为解析解（无色散，C_D/c = C_Dg/c = 1）。曲线按原图逐列量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 847
#let H = 320
#let u = 11.2 / W
#set page(width: 11.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let rtext(angle, body) = text(rotate(angle, reflow: true, body))
#let c-ink = rgb("#1a1a1a")

#let pLgreen = (
    (92, 27), (106, 27), (120, 27), (134, 27), (148, 27), (162, 30),
    (176, 30), (190, 31), (204, 35), (218, 34), (232, 36), (246, 38),
    (260, 40), (274, 42), (288, 47), (302, 46), (316, 49), (330, 51),
    (344, 54), (358, 56), (372, 60), (386, 62), (400, 65),
)
#let pLorange = (
    (92, 31), (106, 28), (120, 28), (134, 30), (148, 35), (162, 36),
    (176, 40), (190, 43), (204, 48), (218, 51), (232, 58), (246, 63),
    (260, 68), (274, 74), (288, 80), (302, 88), (316, 94), (330, 101),
    (344, 105), (358, 117), (372, 122), (386, 130), (400, 138),
)
#let pLblue = (
    (92, 27), (106, 27), (120, 30), (134, 32), (190, 48), (204, 54),
    (218, 61), (232, 65), (246, 71), (260, 78), (274, 86), (288, 94),
    (302, 97), (316, 104), (330, 110), (344, 115), (358, 123), (372, 129),
    (386, 135), (400, 140),
)
#let pLred = (
    (92, 30), (106, 34), (120, 39), (134, 47), (148, 59), (162, 70),
    (176, 80), (190, 93), (204, 110), (218, 122), (232, 137), (246, 156),
    (260, 168), (274, 182), (288, 196), (302, 209), (316, 222), (330, 233),
    (344, 243), (358, 253), (372, 257), (386, 263), (400, 264),
)
#let pRgreen = (
    (479, 60), (493, 49), (507, 41), (521, 36), (535, 34), (549, 34),
    (563, 30), (577, 29), (591, 29), (605, 30), (619, 27), (633, 27),
    (647, 27), (661, 27), (675, 27), (689, 28), (745, 29), (759, 29),
    (773, 29), (787, 29), (801, 29), (815, 29),
)
#let pRorange = (
    (479, 128), (493, 92), (507, 71), (521, 61), (535, 50), (549, 45),
    (563, 41), (577, 38), (591, 36), (605, 34), (619, 33), (633, 32),
    (647, 34), (661, 32), (675, 30), (689, 29), (703, 29), (717, 31),
    (731, 27), (745, 28), (759, 28), (773, 28), (787, 29), (801, 33),
    (815, 27),
)
#let pRblue = (
    (479, 130), (493, 102), (507, 84), (521, 68), (535, 58), (549, 50),
    (563, 46), (577, 44), (591, 40), (605, 37), (619, 35), (689, 31),
    (703, 30), (717, 32), (731, 29), (745, 29), (815, 29),
)
#let pRred = (
    (479, 249), (493, 218), (507, 179), (521, 140), (535, 114), (549, 101),
    (563, 84), (577, 74), (591, 67), (605, 61), (619, 56), (633, 52),
    (647, 48), (661, 46), (675, 45), (689, 44), (703, 40), (717, 39),
    (731, 40), (745, 39), (759, 40), (773, 35), (787, 34), (801, 33),
    (815, 33),
)

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标框 ----
  draw.rect(P(88, 25), P(415, 266), stroke: 1pt + c-ink)
  draw.rect(P(475, 25), P(823, 266), stroke: 1pt + c-ink)

  // ---- 解析解黑线 ----
  draw.line(P(88, 25), P(415, 25), stroke: 1pt + c-ink)
  draw.line(P(475, 25), P(823, 25), stroke: 1pt + c-ink)

  // ---- 曲线 ----
  draw.line(..pLgreen.map(((x, y)) => P(x, y)), stroke: 1.2pt + rgb("#2ca02c"))
  draw.line(..pLorange.map(((x, y)) => P(x, y)), stroke: 1.2pt + rgb("#ff7f0e"))
  draw.line(..pLblue.map(((x, y)) => P(x, y)), stroke: 1.2pt + rgb("#1f77b4"))
  draw.line(..pLred.map(((x, y)) => P(x, y)), stroke: 1.2pt + rgb("#d62728"))
  draw.line(..pRgreen.map(((x, y)) => P(x, y)), stroke: 1.2pt + rgb("#2ca02c"))
  draw.line(..pRorange.map(((x, y)) => P(x, y)), stroke: 1.2pt + rgb("#ff7f0e"))
  draw.line(..pRblue.map(((x, y)) => P(x, y)), stroke: 1.2pt + rgb("#1f77b4"))
  draw.line(..pRred.map(((x, y)) => P(x, y)), stroke: 1.2pt + rgb("#d62728"))

  // ---- 刻度与标签 ----
  for i in range(1, 11) {
    let x = 88 + (415 - 88) * i / 10
    draw.content(P(x, 282), text(size: 7.5pt)[#if i == 10 [1.0] else [.#i]])
  }
  for i in range(2, 11) {
    let x = 475 + (823 - 475) * (i - 2) / 8
    draw.content(P(x, 282), text(size: 7.5pt)[#i])
  }
  let yl = ("1.0", ".8", ".6", ".4", ".2", "0", "-.2", "-.4", "-.6", "-.8", "-1.0")
  for i in range(0, 11) {
    let y = 25 + (266 - 25) * i / 10
    draw.content(P(78, y), text(size: 7.5pt)[#yl.at(i)], anchor: "east")
  }
  draw.content(P(250, 306), text(size: 9pt)[$k Delta x \/ pi$])
  draw.content(P(648, 306), text(size: 9pt)[$L \/ Delta x$])
  draw.content(P(46, 145), rtext(-90deg, text(size: 9pt)[$C_D \/ c$]))
  draw.content(P(432, 145), rtext(-90deg, text(size: 9pt)[$C_D \/ c$]))
  // 曲线文字标注
  draw.content(P(200, 64), text(size: 7pt, fill: rgb("#2ca02c"))[stag])
  draw.content(P(330, 88), text(size: 7pt, fill: rgb("#2ca02c"))[CD/c])
  draw.content(P(178, 88), text(size: 7pt, fill: rgb("#ff7f0e"))[CDg/c])
  draw.content(P(228, 125), text(size: 7pt, fill: rgb("#d62728"))[CDg/c])
  draw.content(P(360, 150), text(size: 7pt, fill: rgb("#1f77b4"))[CD/c])
  draw.content(P(560, 62), text(size: 7pt, fill: rgb("#2ca02c"))[stag])
  draw.content(P(642, 82), text(size: 7pt, fill: rgb("#2ca02c"))[CD/c])
  draw.content(P(510, 140), text(size: 7pt, fill: rgb("#2ca02c"))[stag])
  draw.content(P(560, 120), text(size: 7pt, fill: rgb("#ff7f0e"))[CDg/c])
  draw.content(P(520, 270), text(size: 7pt, fill: rgb("#d62728"))[CDg/c])
  draw.content(P(555, 292), text(size: 7pt, fill: rgb("#d62728"))[stag])
})
