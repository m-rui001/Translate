// ============================================================
//  图：嗅上皮（FoN_OER_33-2_Olfactory-Epithelium，1281x~550）
//  自上而下：筛板（嗅觉受体神经元轴突上行至嗅球）、基细胞、
//  嗅觉受体神经元（绿）、支持细胞（粉）、黏液层、嗅纤毛与气味分子。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 550 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 550), fill: white, stroke: none)

  let oc = 2pt + black
  // ---------- 右半：组织剖面 ----------
  let x0 = 380
  let x1 = 560
  // 顶部：筛板（米黄）
  draw.rect(P(x0, 30), P(x1, 100), fill: rgb("#d8c090"), stroke: oc)
  // 轴突束（黄色，自下向上穿过筛板）
  for i in range(5) {
    let x = x0 + 25 + i * 32
    draw.rect(P(x - 5, 30), P(x + 5, 100), fill: rgb("#f0d040"), stroke: 1.4pt + black)
    // 上行箭头
    draw.line(P(x, 30), P(x, 10), stroke: 1.6pt + black)
    draw.line(P(x - 6, 18), P(x, 10), stroke: 1.6pt + black)
    draw.line(P(x + 6, 18), P(x, 10), stroke: 1.6pt + black)
  }
  // 上皮层（浅蓝底）
  draw.rect(P(x0, 100), P(x1, 390), fill: rgb("#c8e0f0"), stroke: oc)
  // 支持细胞（粉色柱，交替）
  for i in range(4) {
    let x = x0 + 20 + i * 45
    draw.bezier(P(x, 100), P(x + 18, 100), P(x + 18, 100), P(x + 18, 100), stroke: oc)
    draw.rect(P(x, 100), P(x + 18, 340), fill: rgb("#f0c0c8"), stroke: 1.4pt + black)
    draw.circle(P(x + 9, 210), radius: 0.055, fill: rgb("#d8a0a8"), stroke: 1pt + black)
  }
  // 嗅觉受体神经元（绿色，胞体圆 + 树突向下至纤毛 + 轴突向上）
  for i in range(3) {
    let x = x0 + 42 + i * 45
    draw.circle(P(x, 180), radius: (14 * u, 20 * u), fill: rgb("#7ac070"), stroke: 1.6pt + black)
    draw.line(P(x, 200), P(x, 350), stroke: 2pt + rgb("#3a8a3a"))
    draw.line(P(x, 160), P(x, 100), stroke: 2pt + rgb("#3a8a3a"))
  }
  // 基细胞（紫色，底部小圆）
  for i in range(4) {
    let x = x0 + 28 + i * 45
    draw.circle(P(x, 360), radius: (9 * u, 12 * u), fill: rgb("#c0a0d0"), stroke: 1.4pt + black)
  }
  // 黏液层（浅粉底）
  draw.rect(P(x0, 390), P(x1, 480), fill: rgb("#f4d8d0"), stroke: oc)
  // 嗅纤毛（黑色波浪线，向下伸入黏液）
  for i in range(24) {
    let x = x0 + 8 + i * 7
    draw.bezier(P(x, 360), P(x + 2, 420), P(x + 3, 390), P(x - 2, 420), stroke: 1.2pt + black)
  }
  // 气味分子（黑色小点，漂浮在黏液中）
  for (x, y) in ((410, 450), (430, 465), (460, 440), (490, 470), (510, 445), (470, 460), (530, 465), (440, 450), (500, 460)) {
    draw.circle(P(x, y), radius: 0.028, fill: black, stroke: none)
  }

  // ---------- 标签与引线 ----------
  let labText(x, y, s) = T(P(x, y), s, size: 13pt, anchor: "end")
  T(P(330, 75), [筛], size: 13pt, anchor: "end")
  T(P(330, 103), [板], size: 13pt, anchor: "end")
  draw.line(P(340, 90), P(x0, 75), stroke: 1.6pt + black)
  T(P(330, 175), [基底细胞], size: 13pt, anchor: "end")
  draw.line(P(340, 180), P(430, 360), stroke: 1.6pt + black)
  T(P(330, 250), [嗅], size: 13pt, anchor: "end")
  T(P(330, 278), [感受器神经元], size: 13pt, anchor: "end")
  draw.line(P(340, 260), P(452, 185), stroke: 1.6pt + black)
  T(P(330, 340), [支持细胞], size: 13pt, anchor: "end")
  draw.line(P(340, 345), P(490, 300), stroke: 1.6pt + black)
  T(P(330, 420), [黏液层], size: 13pt, anchor: "end")
  draw.line(P(340, 425), P(x0, 435), stroke: 1.6pt + black)
  T(P(330, 490), [嗅纤毛], size: 13pt, anchor: "end")
  draw.line(P(340, 495), P(460, 420), stroke: 1.6pt + black)
  T(P(330, 545), [气味分子], size: 13pt, anchor: "end")
  draw.line(P(340, 540), P(440, 465), stroke: 1.6pt + black)

  // 顶部"To olfactory bulb"
  T(P(470, 20), [至嗅], size: 12pt)
  T(P(470, 48), [球], size: 12pt)
})
