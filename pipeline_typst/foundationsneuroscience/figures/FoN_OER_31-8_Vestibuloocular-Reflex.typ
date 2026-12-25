// ============================================================
//  图：前庭眼反射（FoN_OER_31-8_Vestibuloocular-Reflex，1281x~550）
//  头向右转时，左侧水平半规管兴奋，经前庭核、外展核与动眼核
//  （内侧纵束）兴奋右侧外直肌与左侧内直肌，抑制拮抗肌，使双眼反向转动。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 550 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 眼球：cx,cy 中心，r 半径；irisR 虹膜（向侧看）
#let eye(cx, cy, r, irisR: true) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#f4f4f4"), stroke: 2pt + black)
  // 虹膜/瞳孔（粉色）
  draw.bezier(P(cx - 20, cy), P(cx, cy - 24), P(cx - 10, cy - 22), P(cx - 4, cy - 24), stroke: 2pt + black)
  draw.bezier(P(cx, cy - 24), P(cx + 20, cy), P(cx + 4, cy - 24), P(cx + 10, cy - 22), stroke: 2pt + black)
  draw.bezier(P(cx + 20, cy), P(cx, cy + 24), P(cx + 10, cy + 22), P(cx + 4, cy + 24), stroke: 2pt + black)
  draw.bezier(P(cx, cy + 24), P(cx - 20, cy), P(cx - 4, cy + 24), P(cx - 10, cy + 22), stroke: 2pt + black)
  draw.circle(P(cx, cy), radius: 14 * u, fill: rgb("#e8a0a8"), stroke: 1.6pt + black)
  // 眼睑（上下弧线）
  draw.bezier(P(cx - r, cy - 10), P(cx, cy - r - 12), P(cx - r / 2, cy - r - 2), P(cx - r / 4, cy - r - 10), stroke: 2pt + black)
  draw.bezier(P(cx, cy - r - 12), P(cx + r, cy - 10), P(cx + r / 4, cy - r - 10), P(cx + r / 2, cy - r - 2), stroke: 2pt + black)
  draw.bezier(P(cx - r, cy + 10), P(cx, cy + r + 12), P(cx - r / 2, cy + r + 2), P(cx - r / 4, cy + r + 10), stroke: 2pt + black)
  draw.bezier(P(cx, cy + r + 12), P(cx + r, cy + 10), P(cx + r / 4, cy + r + 10), P(cx + r / 2, cy + r + 2), stroke: 2pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 550), fill: white, stroke: none)

  // ---------- 双眼 ----------
  eye(340, 130, 58)
  eye(450, 130, 58)
  // 头转动与眼转动弧箭头
  draw.bezier(P(310, 30), P(480, 30), P(370, 20), P(430, 20), stroke: 2.2pt + black)
  ARR(P(310, 30), P(295, 35), stroke: 2.2pt + black, scale: 0.4)
  ARR(P(480, 30), P(495, 35), stroke: 2.2pt + black, scale: 0.4)
  T(P(395, 20), [头转动], size: 13pt)
  draw.bezier(P(360, 75), P(450, 75), P(395, 68), P(425, 68), stroke: 2pt + black)
  ARR(P(360, 75), P(348, 78), stroke: 2pt + black, scale: 0.35)
  ARR(P(450, 75), P(462, 78), stroke: 2pt + black, scale: 0.35)
  T(P(405, 62), [眼转动], size: 12pt)

  // 眼动方向箭头：左眼红向下（抑制），右眼蓝向上（兴奋）
  draw.line(P(300, 110), P(300, 165), stroke: 2.4pt + rgb("#c0302a"))
  draw.line(P(295, 155), P(300, 165), stroke: 2.4pt + rgb("#c0302a"))
  draw.line(P(305, 155), P(300, 165), stroke: 2.4pt + rgb("#c0302a"))
  draw.line(P(470, 165), P(470, 110), stroke: 2.4pt + rgb("#2a5ad0"))
  draw.line(P(465, 120), P(470, 110), stroke: 2.4pt + rgb("#2a5ad0"))
  draw.line(P(475, 120), P(470, 110), stroke: 2.4pt + rgb("#2a5ad0"))
  T(P(270, 110), [抑制], size: 13pt, anchor: "end")
  T(P(490, 110), [兴奋], size: 13pt, anchor: "start")

  // ---------- 核团（3 行 × 2 列，中线虚线） ----------
  let nuc = ((265, 185), (445, 185), (265, 270), (445, 270), (265, 355), (445, 355))
  for (x, y) in nuc {
    draw.circle(P(x, y), radius: 26 * u, fill: white, stroke: 2.2pt + black)
  }
  // 中线虚线
  for i in range(9) {
    draw.line(P(360, 170 + i * 28), P(360, 184 + i * 28), stroke: 1.6pt + black)
  }
  // ---------- 半规管（左下） ----------
  draw.circle(P(120, 330), radius: 48 * u, fill: white, stroke: 2pt + black)
  draw.circle(P(120, 330), radius: 32 * u, fill: white, stroke: 2pt + black)
  draw.circle(P(120, 330), radius: 14 * u, fill: white, stroke: 2pt + black)
  // 旋转箭头
  draw.bezier(P(150, 295), P(185, 340), P(170, 300), P(182, 318), stroke: 2pt + black)
  ARR(P(185, 340), P(180, 352), stroke: 2pt + black, scale: 0.35)

  // ---------- 通路 ----------
  let blue = rgb("#2a7ad0")
  let red = rgb("#c0302a")
  let gray = rgb("#888888")
  // 半规管 -> 左前庭核（蓝，兴奋）
  draw.bezier(P(160, 355), P(235, 360), P(195, 360), P(215, 360), stroke: 2.6pt + blue)
  ARR(P(235, 360), P(240, 358), stroke: 2.6pt + blue, scale: 0.4)
  // 左前庭核 -> 右外展核（蓝，经中线）
  draw.bezier(P(280, 345), P(360, 330), P(320, 330), P(350, 330), stroke: 2.6pt + blue)
  draw.bezier(P(360, 330), P(430, 280), P(390, 320), P(415, 295), stroke: 2.6pt + blue)
  ARR(P(430, 280), P(440, 275), stroke: 2.6pt + blue, scale: 0.4)
  // 右外展核 -> 右眼（经外直肌，蓝）
  draw.bezier(P(465, 250), P(495, 200), P(480, 230), P(490, 210), stroke: 2.6pt + blue)
  ARR(P(495, 200), P(490, 175), stroke: 2.6pt + blue, scale: 0.4)
  // 右外展核 -> 左动眼核（蓝，经左 MLF）
  draw.bezier(P(430, 255), P(360, 225), P(390, 245), P(370, 230), stroke: 2.6pt + blue)
  draw.bezier(P(360, 225), P(290, 195), P(325, 215), P(305, 200), stroke: 2.6pt + blue)
  ARR(P(290, 195), P(282, 190), stroke: 2.6pt + blue, scale: 0.4)
  // 左动眼核 -> 左眼（蓝）
  draw.bezier(P(265, 165), P(315, 160), P(290, 160), P(305, 160), stroke: 2.6pt + blue)
  ARR(P(315, 160), P(330, 155), stroke: 2.6pt + blue, scale: 0.4)
  // 抑制通路（红虚线）：左前庭核 -> 左外展核；右动眼核 -> 右眼
  for i in range(5) {
    draw.line(P(265 + i * 8, 335 - i * 8), P(272 + i * 8, 328 - i * 8), stroke: 2.4pt + red)
  }
  ARR(P(305, 300), P(295, 305), stroke: 2.4pt + red, scale: 0.35)
  for i in range(4) {
    draw.line(P(440 - i * 8, 195 - i * 10), P(433 - i * 8, 202 - i * 10), stroke: 2.4pt + red)
  }
  ARR(P(410, 160), P(420, 155), stroke: 2.4pt + red, scale: 0.35)
  // 灰线：右前庭核 -> 右外展核（活动降低）
  draw.bezier(P(445, 340), P(450, 295), P(445, 320), P(448, 305), stroke: 2pt + gray)
  ARR(P(450, 295), P(450, 292), stroke: 2pt + gray, scale: 0.35)

  // ---------- 标签 ----------
  T(P(220, 200), [左内侧], size: 13pt, anchor: "end")
  T(P(220, 228), [纵], size: 13pt, anchor: "end")
  T(P(220, 256), [束], size: 13pt, anchor: "end")
  draw.line(P(225, 215), P(345, 240), stroke: 1.6pt + black)
  T(P(510, 190), [动眼核团], size: 13pt, anchor: "start")
  draw.line(P(505, 200), P(475, 195), stroke: 1.6pt + black)
  T(P(510, 275), [展核团], size: 13pt, anchor: "start")
  draw.line(P(505, 285), P(475, 280), stroke: 1.6pt + black)
  T(P(510, 360), [前庭核], size: 13pt, anchor: "start")
  draw.line(P(505, 370), P(475, 362), stroke: 1.6pt + black)
  T(P(120, 230), [左水平], size: 13pt)
  T(P(120, 258), [半规], size: 13pt)
  T(P(120, 286), [管], size: 13pt)
  draw.line(P(120, 295), P(120, 300), stroke: 1.6pt + black)

  // 图例
  draw.line(P(590, 40), P(620, 40), stroke: 2.6pt + blue)
  ARR(P(620, 40), P(630, 40), stroke: 2.6pt + blue, scale: 0.4)
  T(P(640, 50), [兴奋性投射], size: 12pt, anchor: "start")
  for i in range(4) {
    draw.line(P(590 + i * 8, 80), P(596 + i * 8, 80), stroke: 2.4pt + red)
  }
  T(P(640, 90), [抑制性投射], size: 12pt, anchor: "start")
  draw.line(P(590, 125), P(620, 125), stroke: 2.2pt + gray)
  ARR(P(620, 125), P(630, 125), stroke: 2.2pt + gray, scale: 0.4)
  T(P(640, 135), [活动降低], size: 12pt, anchor: "start")
})
