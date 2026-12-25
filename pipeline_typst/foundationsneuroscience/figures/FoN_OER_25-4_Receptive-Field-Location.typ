// ============================================================
//  图：感受野大小与分布密度（FoN_OER_25-4_Receptive-Field-Location，1281x~600）
//  左：高感受器密度、小感受野（如手）；右：低密度、大感受野（如背）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 600 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 3D 皮肤块：顶面感受野由 dots 数组给定 [(x,y,r)]（相对块左上），乳头数量 n
#let skin3d(x0, y0, w: 400, h: 330, dots: (), n-pap: 6) = {
  // 正面
  draw.rect(P(x0, y0 + 80), P(x0 + w, y0 + h), fill: rgb("#e8e8e8"), stroke: 2pt + black)
  // 顶面平行四边形
  draw.line(..(P(x0, y0 + 80), P(x0 + 60, y0), P(x0 + w + 60, y0), P(x0 + w, y0 + 80)), close: true, fill: rgb("#f4f4f4"), stroke: 2pt + black)
  // 右侧面
  draw.line(..(P(x0 + w, y0 + 80), P(x0 + w + 60, y0), P(x0 + w + 60, y0 + h - 80), P(x0 + w, y0 + h)), close: true, fill: rgb("#d8d8d8"), stroke: 2pt + black)
  // 顶面感受野（蓝色椭圆）
  for (dx, dy, r) in dots {
    draw.circle(P(x0 + 40 + dx, y0 + 30 + dy), radius: (r * u, r * 0.75 * u), fill: rgb("#a8d0e8"), stroke: 1.4pt + black)
  }
  // 表皮紫色波浪（正面顶部）— n-pap 个乳头凹陷
  let pts = (P(x0, y0 + 80), P(x0 + 30, y0 + 80))
  for i in range(n-pap) {
    let x = x0 + 30 + i * (w - 60) / n-pap
    let seg = (w - 60) / n-pap
    pts.push(P(x + seg * 0.25, y0 + 80))
    pts.push(P(x + seg * 0.5, y0 + 130))
    pts.push(P(x + seg * 0.75, y0 + 80))
    pts.push(P(x + seg, y0 + 80))
  }
  pts.push(P(x0 + w, y0 + 80))
  pts.push(P(x0 + w, y0 + 125))
  pts.push(P(x0, y0 + 125))
  draw.line(..pts, close: true, fill: rgb("#d8a0d0"), stroke: 1.6pt + black)
  // 乳头内的 Meissner 小体（蓝色盘堆）
  for i in range(n-pap) {
    let seg = (w - 60) / n-pap
    let x = x0 + 30 + i * seg + seg * 0.5
    draw.circle(P(x, y0 + 135), radius: 0.18, fill: LBLUE, stroke: 1.1pt + DBLUE)
    for j in range(2) {
      draw.line(P(x - 10, y0 + 128 + j * 7), P(x + 10, y0 + 126 + j * 7), stroke: 1pt + DBLUE)
    }
  }
  // 皮下层灰块
  for i in range(9) {
    draw.circle(P(x0 + 30 + i * (w - 60) / 8, y0 + h - 12), radius: (24 * u, 14 * u), fill: rgb("#9a9a9a"), stroke: 1pt + black)
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 600), fill: white, stroke: none)

  // 左：高密度、小感受野（手）
  T(P(270, 35), [高受体密度], size: 11pt, weight: "bold")
  T(P(270, 65), [小感受野], size: 11pt, weight: "bold")
  let small-dots = (
    (30, 20, 9), (90, 30, 8), (150, 18, 8), (200, 35, 9), (260, 20, 8), (300, 40, 8),
    (120, 50, 8), (240, 55, 9), (60, 48, 8), (330, 18, 8), (180, 48, 8),
  )
  skin3d(70, 110, w: 390, h: 330, dots: small-dots, n-pap: 7)
  T(P(265, 480), [例：手], size: 12pt)

  // 右：低密度、大感受野（背）
  T(P(890, 35), [低受体密度], size: 11pt, weight: "bold")
  T(P(890, 65), [大感受野], size: 11pt, weight: "bold")
  let big-dots = (
    (60, 30, 26), (200, 30, 28), (320, 32, 24),
  )
  skin3d(690, 110, w: 390, h: 330, dots: big-dots, n-pap: 3)
  T(P(885, 480), [例：背部], size: 12pt)
})
