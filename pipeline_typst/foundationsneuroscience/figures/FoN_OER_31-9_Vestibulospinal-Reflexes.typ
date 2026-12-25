// ============================================================
//  图：前庭脊髓反射（FoN_OER_31-9_Vestibulospinal-Reflexes，1281x~600）
//  脑干前庭核发出内侧与外侧前庭脊髓束，下行至颈、胸、腰髓，
//  分别终止于相应节段，调节躯体姿势与平衡。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 600 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 脊髓横切面（灰色外圈 + 蓝色蝴蝶状灰质）
#let spinal(cx, cy, w, h) = {
  draw.circle(P(cx, cy), radius: (w * u, h * u), fill: rgb("#cccccc"), stroke: 2pt + black)
  // 中央灰质蝴蝶（左右两半）
  draw.bezier(P(cx - w * 0.28, cy - h * 0.5), P(cx - w * 0.1, cy - h * 0.35), P(cx - w * 0.2, cy - h * 0.42), P(cx - w * 0.15, cy - h * 0.4), stroke: 1.6pt + black)
  draw.bezier(P(cx - w * 0.1, cy - h * 0.35), P(cx - w * 0.05, cy), P(cx - w * 0.06, cy - h * 0.15), P(cx - w * 0.05, cy - h * 0.05), stroke: 1.6pt + black)
  draw.bezier(P(cx - w * 0.05, cy), P(cx - w * 0.25, cy + h * 0.4), P(cx - w * 0.1, cy + h * 0.2), P(cx - w * 0.18, cy + h * 0.32), stroke: 1.6pt + black)
  draw.bezier(P(cx - w * 0.25, cy + h * 0.4), P(cx - w * 0.28, cy + h * 0.2), P(cx - w * 0.3, cy + h * 0.3), P(cx - w * 0.3, cy + h * 0.25), stroke: 1.6pt + black)
  draw.bezier(P(cx + w * 0.28, cy - h * 0.5), P(cx + w * 0.1, cy - h * 0.35), P(cx + w * 0.2, cy - h * 0.42), P(cx + w * 0.15, cy - h * 0.4), stroke: 1.6pt + black)
  draw.bezier(P(cx + w * 0.1, cy - h * 0.35), P(cx + w * 0.05, cy), P(cx + w * 0.06, cy - h * 0.15), P(cx + w * 0.05, cy - h * 0.05), stroke: 1.6pt + black)
  draw.bezier(P(cx + w * 0.05, cy), P(cx + w * 0.25, cy + h * 0.4), P(cx + w * 0.1, cy + h * 0.2), P(cx + w * 0.18, cy + h * 0.32), stroke: 1.6pt + black)
  draw.bezier(P(cx + w * 0.25, cy + h * 0.4), P(cx + w * 0.28, cy + h * 0.2), P(cx + w * 0.3, cy + h * 0.3), P(cx + w * 0.3, cy + h * 0.25), stroke: 1.6pt + black)
  // 填充：用两个蓝色椭圆近似灰质
  draw.circle(P(cx - w * 0.13, cy - h * 0.2), radius: (w * 0.14 * u, h * 0.22 * u), fill: rgb("#7fb0dc"), stroke: 1.2pt + black)
  draw.circle(P(cx + w * 0.13, cy - h * 0.2), radius: (w * 0.14 * u, h * 0.22 * u), fill: rgb("#7fb0dc"), stroke: 1.2pt + black)
  draw.circle(P(cx - w * 0.16, cy + h * 0.22), radius: (w * 0.16 * u, h * 0.18 * u), fill: rgb("#7fb0dc"), stroke: 1.2pt + black)
  draw.circle(P(cx + w * 0.16, cy + h * 0.22), radius: (w * 0.16 * u, h * 0.18 * u), fill: rgb("#7fb0dc"), stroke: 1.2pt + black)
  draw.circle(P(cx, cy), radius: (w * 0.04 * u, h * 0.06 * u), fill: rgb("#7fb0dc"), stroke: 1pt + black)
  // 纵裂
  draw.line(P(cx, cy - h), P(cx, cy - h * 0.55), stroke: 2pt + black)
  draw.line(P(cx, cy + h), P(cx, cy + h * 0.55), stroke: 2pt + black)
}
// 红点（终止核）
#let term(x, y) = draw.circle(P(x, y), radius: 0.075, fill: rgb("#c0302a"), stroke: 1.4pt + black)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 600), fill: white, stroke: none)

  // ---------- 脑干（顶部） ----------
  draw.bezier(P(380, 90), P(410, 30), P(385, 60), P(400, 45), stroke: 2pt + black)
  draw.bezier(P(410, 30), P(460, 40), P(430, 30), P(448, 35), stroke: 2pt + black)
  draw.bezier(P(460, 40), P(500, 30), P(478, 35), P(490, 32), stroke: 2pt + black)
  draw.bezier(P(500, 30), P(520, 90), P(515, 50), P(520, 70), stroke: 2pt + black)
  draw.bezier(P(520, 90), P(450, 105), P(495, 100), P(470, 105), stroke: 2pt + black)
  draw.bezier(P(450, 105), P(380, 90), P(415, 105), P(398, 100), stroke: 2pt + black)
  // 脑干下部（延髓）
  draw.bezier(P(420, 105), P(430, 160), P(422, 130), P(427, 150), stroke: 2pt + black)
  draw.bezier(P(430, 160), P(480, 160), P(455, 170), P(470, 166), stroke: 2pt + black)
  draw.bezier(P(480, 160), P(490, 105), P(488, 135), P(490, 120), stroke: 2pt + black)
  // 前庭核（橙色点）
  for (x, y) in ((432, 140), (440, 150), (478, 140), (470, 152)) {
    draw.circle(P(x, y), radius: 0.06, fill: rgb("#e8a030"), stroke: 1.2pt + black)
  }

  // ---------- 三个脊髓切面 ----------
  spinal(455, 250, 150, 70)
  spinal(455, 380, 150, 70)
  spinal(455, 510, 150, 70)
  // 终止红点
  term(430, 235)
  term(480, 235)
  term(430, 370)
  term(480, 370)
  term(430, 505)

  // ---------- 下行束 ----------
  // 内侧前庭脊髓束（黄色，中线附近，止于颈/胸）
  let yel = rgb("#f0c030")
  draw.line(P(452, 160), P(452, 230), stroke: 4pt + yel)
  draw.line(P(452, 230), P(430, 235), stroke: 3pt + yel)
  draw.line(P(452, 230), P(452, 370), stroke: 4pt + yel)
  draw.line(P(452, 370), P(430, 370), stroke: 3pt + yel)
  // 外侧前庭脊髓束（橙色，偏外，下行至腰）
  let org = rgb("#e88a3a")
  draw.line(P(478, 160), P(478, 505), stroke: 4pt + org)
  draw.line(P(478, 235), P(480, 235), stroke: 3pt + org)
  draw.line(P(478, 370), P(480, 370), stroke: 3pt + org)
  draw.line(P(478, 505), P(430, 505), stroke: 3pt + org)
  // 中线虚线
  for i in range(10) {
    draw.line(P(452, 180 + i * 40), P(452, 190 + i * 40), stroke: 1.4pt + rgb("#888888"))
  }

  // ---------- 标签 ----------
  T(P(580, 140), [前庭核], size: 14pt, anchor: "start")
  T(P(580, 235), [颈段脊髓], size: 14pt, anchor: "start")
  T(P(580, 370), [胸段脊髓], size: 14pt, anchor: "start")
  T(P(580, 510), [腰段脊髓], size: 14pt, anchor: "start")
  T(P(330, 290), [内侧], size: 13pt, anchor: "end")
  T(P(330, 318), [前庭脊髓束], size: 13pt, anchor: "end")
  draw.line(P(335, 300), P(450, 300), stroke: 1.6pt + black)
  T(P(330, 440), [外侧], size: 13pt, anchor: "end")
  T(P(330, 468), [前庭脊髓束], size: 13pt, anchor: "end")
  draw.line(P(335, 450), P(478, 450), stroke: 1.6pt + black)
})
