// ============================================================
//  图：白质与灰质（FoN_OER_17-4_White-and-Gray-Matter，1281x573）
//  大脑冠状切面：外层灰质（细胞体，棕色）与内部白质（轴突，浅色）；
//  左侧标注 White matter (axons)，右侧标注 Gray matter (cell bodies)。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 573 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 573), fill: white, stroke: none)

  // ---------- 脑切面外形（米色白质基底 + 棕色灰质外缘） ----------
  // 外层灰质（沿皮质轮廓的宽棕色带）
  let cx = 690
  let cy = 300
  // 脑整体轮廓：近似椭圆，两侧带颞叶凸起
  draw.circle(P(cx, cy), radius: (330 * u, 215 * u), fill: rgb("#d8c8b0"), stroke: 2.4pt + black)
  draw.rect(P(cx - 330, cy + 20), P(cx + 330, cy + 190), radius: 0.9, fill: rgb("#d8c8b0"), stroke: 2.4pt + black)
  // 皮质沟（自外缘向内的白色/浅色沟壑，形成脑回）
  for i in range(19) {
    let a = -170deg + i * 18deg
    let x0 = cx + calc.cos(a) * 325
    let y0 = cy + calc.sin(a) * 210
    let x1 = cx + calc.cos(a) * 250
    let y1 = cy + calc.sin(a) * 150
    let mx = (x0 + x1) / 2 + calc.sin(a) * 18
    let my = (y0 + y1) / 2 - calc.cos(a) * 18
    draw.bezier(P(x0, y0), P(mx - 12, my - 12), P(mx + 12, my + 12), P(x1, y1), stroke: 9pt + rgb("#f4efe6"))
    draw.bezier(P(x0, y0), P(mx - 12, my - 12), P(mx + 12, my + 12), P(x1, y1), stroke: 5pt + rgb("#c9b89a"))
    draw.bezier(P(x0, y0), P(mx - 12, my - 12), P(mx + 12, my + 12), P(x1, y1), stroke: 1pt + rgb("#8a7a5a"))
  }
  // 底部颞叶沟
  for i in range(8) {
    let x = cx - 280 + i * 75
    draw.bezier(P(x, cy + 180), P(x + 20, cy + 100), P(x + 10, cy + 150), P(x + 5, cy + 120), stroke: 8pt + rgb("#f4efe6"))
    draw.bezier(P(x, cy + 180), P(x + 20, cy + 100), P(x + 10, cy + 150), P(x + 5, cy + 120), stroke: 1pt + rgb("#8a7a5a"))
  }
  // 中央纵裂与脑室（白色）
  draw.line(P(cx, 85), P(cx, 190), stroke: 10pt + rgb("#f4efe6"))
  draw.circle(P(cx - 55, 300), radius: (32 * u, 52 * u), fill: rgb("#f4efe6"), stroke: 1.6pt + black)
  draw.circle(P(cx + 55, 300), radius: (32 * u, 52 * u), fill: rgb("#f4efe6"), stroke: 1.6pt + black)
  draw.bezier(P(cx - 55, 260), P(cx, 240), P(cx - 25, 250), P(cx + 25, 250), stroke: 8pt + rgb("#f4efe6"))
  // 深部灰质核团（棕色小块）
  for (gx, gy) in ((cx - 110, 320), (cx + 110, 320), (cx - 40, 370), (cx + 40, 370)) {
    draw.circle(P(gx, gy), radius: (28 * u, 22 * u), fill: rgb("#b9a27a"), stroke: 1.2pt + rgb("#6b5a3a"))
  }

  // ---------- 标注与箭头 ----------
  T(P(110, 300), [白质], size: 11pt)
  T(P(110, 335), [(轴突)], size: 11pt)
  ARR(P(240, 310), P(430, 310), stroke: 2pt + black, scale: 0.55)

  T(P(1090, 470), [灰质], size: 11pt)
  T(P(1090, 505), [(细胞胞体)], size: 11pt)
  ARR(P(1050, 450), P(985, 380), stroke: 2pt + black, scale: 0.55)
  ARR(P(1045, 470), P(880, 390), stroke: 2pt + black, scale: 0.55)
})
