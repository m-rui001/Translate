// ============================================================
//  图：下行脊髓束（FoN_OER_38-4_Descending-Spinal-Tracts，1281x~480）
//  脊髓横切面：红——外侧束（皮质脊髓侧束、红核脊髓束）；
//  蓝——腹内侧束（皮质脊髓前束、前庭脊髓束、网状脊髓束、顶盖脊髓束）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 480 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 480), fill: white, stroke: none)

  let oc = 2.4pt + black
  let red = rgb("#d04a3a")
  let blu = rgb("#5a9ad0")
  // 脊髓轮廓（灰）
  draw.circle(P(400, 220), radius: (300 * u, 180 * u), fill: rgb("#d8d8d8"), stroke: oc)
  draw.circle(P(400, 220), radius: (150 * u, 100 * u), fill: rgb("#cccccc"), stroke: none)
  // 灰质蝴蝶轮廓（浅灰）
  draw.bezier(P(330, 120), P(400, 170), P(350, 140), P(380, 160), stroke: 2pt + black)
  draw.bezier(P(400, 170), P(470, 120), P(420, 160), P(450, 140), stroke: 2pt + black)
  draw.bezier(P(470, 120), P(480, 180), P(480, 140), P(482, 165), stroke: 2pt + black)
  draw.bezier(P(480, 180), P(420, 190), P(460, 180), P(440, 186), stroke: 2pt + black)
  draw.bezier(P(420, 190), P(420, 220), P(415, 205), P(418, 213), stroke: 2pt + black)
  draw.bezier(P(420, 220), P(480, 280), P(450, 240), P(475, 265), stroke: 2pt + black)
  draw.bezier(P(480, 280), P(460, 330), P(478, 305), P(470, 325), stroke: 2pt + black)
  draw.bezier(P(460, 330), P(400, 345), P(440, 345), P(420, 348), stroke: 2pt + black)
  draw.bezier(P(400, 345), P(340, 330), P(380, 348), P(360, 340), stroke: 2pt + black)
  draw.bezier(P(340, 330), P(320, 280), P(325, 320), P(320, 300), stroke: 2pt + black)
  draw.bezier(P(320, 280), P(380, 220), P(340, 250), P(365, 232), stroke: 2pt + black)
  draw.bezier(P(380, 220), P(380, 190), P(372, 205), P(375, 195), stroke: 2pt + black)
  draw.bezier(P(380, 190), P(320, 180), P(365, 185), P(340, 180), stroke: 2pt + black)
  draw.bezier(P(320, 180), P(330, 120), P(315, 150), P(320, 135), stroke: 2pt + black)
  // 中央管
  draw.circle(P(400, 220), radius: 0.045, fill: white, stroke: 1.6pt + black)
  draw.line(P(400, 60), P(400, 150), stroke: 2pt + black)
  // 纵裂
  draw.line(P(400, 290), P(400, 390), stroke: 2pt + black)

  // 红：外侧束（左右）
  for x in (230, 570) {
    draw.circle(P(x, 140), radius: (40 * u, 26 * u), fill: red, stroke: 1.8pt + black)
    draw.circle(P(x, 190), radius: (26 * u, 16 * u), fill: red, stroke: 1.8pt + black)
  }
  // 蓝：腹内侧束（左右）
  for x in (340, 460) {
    draw.circle(P(x, 290), radius: (32 * u, 18 * u), fill: blu, stroke: 1.8pt + black)
    draw.circle(P(x, 330), radius: (28 * u, 14 * u), fill: blu, stroke: 1.8pt + black)
  }
  for x in (260, 540) {
    draw.circle(P(x, 290), radius: (30 * u, 14 * u), fill: blu, stroke: 1.8pt + black)
  }
  for x in (385, 415) {
    draw.circle(P(x, 260), radius: (12 * u, 22 * u), fill: blu, stroke: 1.6pt + black)
  }

  // 标签（右侧）
  T(P(680, 105), [皮质脊髓侧束], size: 13pt, anchor: "start")
  draw.line(P(675, 110), P(610, 140), stroke: 1.8pt + black)
  T(P(680, 185), [红核脊髓], size: 13pt, anchor: "start")
  draw.line(P(675, 190), P(596, 190), stroke: 1.8pt + black)
  T(P(680, 285), [皮质脊髓前束], size: 13pt, anchor: "start")
  draw.line(P(675, 290), P(420, 265), stroke: 1.8pt + black)
  T(P(680, 335), [前庭脊髓], size: 13pt, anchor: "start")
  draw.line(P(675, 340), P(490, 330), stroke: 1.8pt + black)
  T(P(160, 420), [网状脊髓], size: 13pt)
  draw.line(P(230, 405), P(255, 300), stroke: 1.8pt + black)
  T(P(400, 420), [顶盖脊髓], size: 13pt)
  draw.line(P(400, 405), P(385, 285), stroke: 1.8pt + black)

  // 括号
  draw.line(P(930, 100), P(950, 100), P(950, 200), P(930, 200), stroke: 2.4pt + black)
  T(P(980, 140), [外侧束], size: 14pt, anchor: "start")
  draw.line(P(930, 270), P(950, 270), P(950, 360), P(930, 360), stroke: 2.4pt + black)
  T(P(980, 305), [腹内侧束], size: 14pt, anchor: "start")
})
