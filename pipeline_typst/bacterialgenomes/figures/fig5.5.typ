// =====================================================================
// 图 5.5 —— 大肠杆菌中各种 σ 因子的靶标（regulon 重叠）
// 原图：pipeline_typst/bacterialgenomes/figures/fig5.5.png（1194×711）
// 中心小网络为 7 个 σ 因子 regulon 的交叠；周围圆圈/椭圆表示各组合
// （D/S、D、D/S/H、D/S/N、D/H、D/N、D/E、S/H、S/F、S/E、S/N、N/H、F/E、N/F……）
// 圆的面积代表该 regulon 组合所含基因数；灰色半透明楔形连接中心与外围圆。
// 右侧为 σ 因子图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1194
#set page(width: W * 1cm, height: 711 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 外围圆：(cx, cy, r, 标签, 标签位置)
#let circles = (
  (232, 492, 178, "D/S", (66, 604)),
  (748, 352, 176, "D", (872, 526)),
  (298, 168, 26, "D/H", (150, 248)),
  (400, 112, 50, "D/S/H", (360, 46)),
  (486, 110, 20, "D/S/N", (512, 68)),
  (544, 86, 8, "D/S/F", (520, 100)),
  (560, 58, 10, "D/S/E", (556, 36)),
  (588, 42, 7, "D/N/H", (612, 32)),
  (604, 47, 7, "D/H/F", (636, 48)),
  (620, 54, 7, "D/H/E", (656, 62)),
  (640, 60, 8, "D/F/E", (674, 74)),
  (662, 68, 8, "D/S/H/F", (702, 86)),
  (686, 76, 7, "D/S/H/E", (734, 96)),
  (710, 84, 7, "D/S/N/E", (762, 108)),
  (466, 468, 44, "S", (562, 552)),
  (392, 492, 22, "H", (400, 562)),
  (340, 502, 14, "N", (336, 578)),
  (306, 510, 10, "E", (288, 588)),
  (270, 514, 8, "F", (258, 588)),
)

// 连接楔形（中心 455,330 至外围圆中心）
#let wedges = (
  (455, 330, 232, 492, 180), (455, 330, 748, 352, 190),
  (455, 330, 298, 168, 42), (455, 330, 400, 112, 78), (455, 330, 486, 110, 36),
  (455, 330, 560, 58, 16), (455, 330, 588, 42, 12), (455, 330, 604, 47, 12),
  (455, 330, 620, 54, 12), (455, 330, 640, 60, 12), (455, 330, 662, 68, 12),
  (455, 330, 686, 76, 12), (455, 330, 710, 84, 12),
  (455, 330, 466, 468, 60), (455, 330, 392, 492, 34), (455, 330, 340, 502, 22),
  (455, 330, 306, 510, 16), (455, 330, 270, 514, 12),
)

#let central = (
  ("H", 402, 300), ("N", 434, 258), ("S", 470, 258), ("D", 486, 300),
  ("Fe²⁺", 416, 332), ("F", 428, 368), ("E", 452, 382),
)

#context canvas({
  draw.rect(P(0, 0), P(1194, 711), fill: white, stroke: none)

  // 灰色半透明楔形（近似为从中心到外围圆的粗线）
  for w in wedges {
    let wcol = rgb(180, 180, 180, 40%)
    draw.line(P(w.at(0), w.at(1)), P(w.at(2), w.at(3)), stroke: w.at(4) * 0.5pt + wcol)
  }
  // 外围圆
  for c in circles {
    draw.circle(P(c.at(0), c.at(1)), radius: c.at(2) * u * 1cm, fill: rgb(248, 248, 250), stroke: 1.2pt + rgb("#9a9ab0"))
    draw.content(P(..c.at(4)), text(size: 9pt, weight: "bold")[#(c.at(3))], anchor: "center")
  }
  // 中心小网络
  let cx = 448
  let cy = 322
  // 中心节点内部连线
  for (i, j) in ((0, 1), (0, 5), (0, 4), (1, 2), (1, 4), (2, 3), (2, 4), (2, 6), (3, 4), (3, 6), (4, 5), (4, 6), (5, 6), (0, 2)) {
    let a = central.at(i)
    let b = central.at(j)
    draw.line(P(a.at(1), a.at(2)), P(b.at(1), b.at(2)), stroke: 1pt)
  }
  for n in central {
    draw.circle(P(n.at(1), n.at(2)), radius: 12pt, fill: rgb("#9aa0d0"), stroke: 0.8pt + rgb("#556099"))
    draw.content(P(n.at(1), n.at(2)), text(size: 7pt, weight: "bold")[#(n.at(0))], anchor: "center")
  }

  // 右侧图例
  let lx = 1030
  let ly = 268
  let entries = (
    "D: σ⁷⁰ regulon", "S: σ³⁸ regulon", "H: σ³² regulon",
    "N: σ⁵⁴ regulon", "E: σ²⁴ regulon", "F: σ²⁸ regulon", "I: σ¹⁹ regulon",
  )
  for e in entries {
    draw.content(P(lx, ly), text(size: 10pt)[#e], anchor: "west")
    ly += 25
  }
})
