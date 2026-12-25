// =====================================================================
// 图 8.12 —— 染色质：常染色质与异染色质的可逆化学修饰
// 原图：figures/fig_8.12.png（1337×801）
// 上：Euchromatin（松散、蛋白少）；下：Heterochromatin（浓缩、蛋白多，
// 核仁 n 为特例）；右侧蓝色双向箭头示甲基化/磷酸化/乙酰化可逆调控。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1337
#let H = 801
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, poly, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.08pt, lang: "zh", region: "cn")

#let purple = rgb("#7a3fa0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(668, 40, [染色质], size: 10.94pt, weight: "bold")

  // 上方：常染色质说明
  draw.content(P(65, 78), anchor: "north-west", text(size: 8.34pt, weight: "bold")[
    #text(fill: purple)[常染色质：]  more dispersed, less condensed, associated
  ])
  txt(210, 140, [蛋白质更少；DNA更松散], size: 8.34pt, weight: "bold", anchor: "west")

  // ---------------- 中间左侧：电镜照片示意 ----------------
  rect(0, 310, 380, 588, fill: rgb("#b0b0b0"), stroke: st(rgb("#808080"), 1pt))
  // 灰度纹理：用深浅灰色斑点/块模拟细胞核切片
  for i in range(110) {
    let px = 8 + calc.rem(i * 59, 363)
    let py = 318 + calc.rem(i * 83 + 11, 262)
    let g = 90 + calc.rem(i * 23, 120)
    circle(px, py, 6 + calc.rem(i * 7, 12), fill: rgb(g, g, g))
  }
  // 深色异染色质团块
  for (x, y, rx, ry) in ((120, 480, 55, 40), (265, 450, 35, 24), (240, 520, 30, 25), (45, 400, 38, 28)) {
    draw.circle(P(x, y), radius: (rx * u, ry * u), fill: rgb("#4a4a4a"))
  }
  // 核仁 n
  txt(152, 482, [n], size: 5.73pt, weight: "bold", fill: white)

  // ---------------- 黑色箭头（指示常/异染色质区域） ----------------
  // 上方箭头：文字 → 松散区
  ln((310, 165), (75, 430), stroke: st(ink, 4pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  ln((300, 165), (210, 400), stroke: st(ink, 4pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  // 下方箭头：异染色质文字 ←/→ 颗粒区
  ln((265, 700), (150, 510), stroke: st(ink, 4pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  ln((285, 700), (310, 405), stroke: st(ink, 4pt), mark: (end: "stealth", scale: 0.7, fill: ink))

  // ---------------- 蓝色双向箭头 ----------------
  ln((484, 190), (484, 655), stroke: st(rgb("#1a3ae0"), 4pt),
     mark: (start: "stealth", end: "stealth", scale: 0.7, fill: rgb("#1a3ae0")))
  ln((520, 655), (520, 190), stroke: st(rgb("#1a3ae0"), 4pt),
     mark: (start: "stealth", end: "stealth", scale: 0.7, fill: rgb("#1a3ae0")))

  // 右侧说明（斜体）
  draw.content(P(545, 330), anchor: "north-west", text(size: 7.81pt, weight: "bold", style: "italic")[
    Reversible chemical modifications of \ chromatin proteins & DNA include \ methylation, phosphorylation, acetylation
  ])

  // ---------------- 下方：异染色质说明 ----------------
  draw.content(P(65, 700), anchor: "north-west", text(size: 7.81pt, weight: "bold")[
    #text(fill: purple)[异染色质：]  more condensed, associated with more
  ])
  txt(15, 748, [蛋白质；核仁（n）是异染色质的特殊情况。], size: 7.81pt, weight: "bold", anchor: "west")
})
