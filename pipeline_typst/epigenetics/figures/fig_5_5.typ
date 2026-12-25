// 图 5.5：配子发生与早期胚胎发育过程中的 DNA 甲基化动态（a）及受精卵免疫荧光（b）
// 说明：b 中显微图为矢量示意近似；曲线按原图走势采样绘制。
#set page(width: 13cm, height: (13 * 1082 / 1403) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1403
#let H = 1082
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")

// 平滑阶跃
#let ss(t) = {
  let c = calc.min(1.0, calc.max(0.0, t))
  3 * c * c - 2 * c * c * c
}

// 采样折线
#let plot-fn(f, x1, x2, col, lw: 5.5pt, n: 220) = {
  let pts = ()
  for i in range(n + 1) {
    let x = x1 + (x2 - x1) * i / n
    pts.push(P(x, f(x)))
  }
  draw.line(..pts, stroke: (paint: col, thickness: lw, cap: "round", join: "round"))
}

// 黑色曲线：生殖细胞去甲基化→成熟期再甲基化→维持高位
#let kblack(x) = {
  if x < 290 { 270 }
  else if x < 350 { 270 + 310 * ss((x - 290) / 60) }
  else if x < 430 { 580 }
  else if x < 660 { 580 - 310 * ss((x - 430) / 230) }
  else { 270 }
}

// 红色曲线：受精后逐渐去甲基化（随细胞分裂稀释）→胚胎再甲基化
#let kred(x) = {
  if x < 660 { kblack(x) }
  else if x < 735 { 270 }
  else if x < 1030 { 270 + 160 * ss((x - 735) / 180) }
  else if x < 1110 { 430 + 160 * ss((x - 1030) / 80) }
  else if x < 1170 { 590 }
  else { 590 - 310 * ss((x - 1170) / 220) }
}

// 蓝色曲线：受精后快速去甲基化，随后再甲基化
#let kblue(x) = {
  if x < 660 { kblack(x) }
  else if x < 735 { 280 }
  else if x < 800 { 280 + 310 * ss((x - 735) / 65) }
  else if x < 1170 { 590 }
  else { 590 - 310 * ss((x - 1170) / 220) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 面板 a =================
  draw.content(P(132, 48), text(size: 11.5pt, weight: "bold", "a"), anchor: "west")
  draw.content(P(430, 92), text(size: 12pt, weight: "bold", "生殖细胞"), anchor: "center")
  draw.content(P(1120, 92), text(size: 12pt, weight: "bold", "胚胎"), anchor: "center")
  draw.content(P(290, 140), text(size: 11pt, fill: rgb("#666666"), "原始"), anchor: "center")
  draw.content(P(610, 140), text(size: 11pt, fill: rgb("#666666"), "成熟"), anchor: "center")
  draw.content(P(1170, 140), text(size: 11pt, fill: rgb("#666666"), "E5"), anchor: "center")
  draw.content(P(1330, 140), text(size: 11pt, fill: rgb("#666666"), "E10"), anchor: "center")
  draw.content(P(760, 128), text(size: 7.4pt, rotate(-90deg, reflow: true)[受精/合子]), anchor: "center")

  // 绘图区底色
  draw.rect(P(185, 180), P(1390, 600), fill: rgb("#e8dcc0"), stroke: none)

  // 曲线
  plot-fn(kblack, 185, 1390, ink, lw: 6pt)
  plot-fn(kred, 185, 1390, rgb("#d82020"), lw: 6pt)
  plot-fn(kblue, 185, 1390, rgb("#5ab0e8"), lw: 6pt)

  // 虚线（受精/合子）
  draw.line(P(735, 76), P(735, 600), stroke: (paint: ink, thickness: 1.4pt, dash: "dashed"))
  draw.line(P(805, 118), P(805, 600), stroke: (paint: ink, thickness: 1.4pt, dash: "dashed"))

  // 轴文字
  draw.content(P(152, 192), text(size: 12pt, fill: rgb("#666666"), "高"), anchor: "center")
  draw.content(P(152, 588), text(size: 12pt, fill: rgb("#666666"), "低"), anchor: "center")
  draw.content(P(126, 380), text(size: 11pt, rotate(-90deg, reflow: true)[甲基化]), anchor: "center")

  // ================= 面板 b =================
  draw.content(P(132, 642), text(size: 11.5pt, weight: "bold", "b"), anchor: "west")
  draw.content(P(400, 650), text(size: 14pt, "DIC"), anchor: "center")
  draw.content(P(670, 650), text(size: 14pt, "抗 5mC"), anchor: "center")
  draw.content(P(975, 650), text(size: 14pt, "抗 5hmC"), anchor: "center")
  draw.content(P(1310, 650), text(size: 14pt, "合并"), anchor: "center")

  // 1) DIC 明场（灰底 + 细胞轮廓）
  draw.rect(P(118, 690), P(430, 1000), fill: rgb("#a8a8a8"), stroke: none)
  draw.circle(P(282, 842), radius: 96 * u, fill: rgb("#c8c8c8"), stroke: 2pt + rgb("#555555"))
  draw.circle(P(282, 840), radius: 92 * u, fill: rgb("#d8d8d8"), stroke: none)
  // 细胞质颗粒质感（若干浅灰小点）
  for (dx, dy) in ((20, -30), (-25, 15), (35, 25), (-15, -35), (5, 40), (-45, -10), (48, -15)) {
    draw.circle(P(282 + dx, 842 + dy), radius: 6 * u, fill: rgb("#b8b8b8"), stroke: none)
  }
  // 极体
  draw.circle(P(205, 800), radius: 26 * u, fill: rgb("#c0c0c0"), stroke: 2pt + rgb("#555555"))

  // 2) anti-5mC（黑底红信号）
  draw.rect(P(445, 690), P(760, 1000), fill: rgb("#0a0a0a"), stroke: none)
  draw.circle(P(505, 760), radius: 24 * u, fill: rgb("#d02020"), stroke: none)
  draw.circle(P(598, 808), radius: 32 * u, fill: rgb("#c02020"), stroke: none)
  draw.circle(P(592, 802), radius: 14 * u, fill: rgb("#e04040"), stroke: none)
  draw.content(P(498, 735), text(size: 13pt, fill: white, "pb"), anchor: "center")
  draw.content(P(536, 865), text(size: 18pt, fill: white, "♀"), anchor: "center")

  // 3) anti-5hmC（黑底绿信号）
  draw.rect(P(775, 690), P(1085, 1000), fill: rgb("#0a0a0a"), stroke: none)
  draw.circle(P(875, 765), radius: 13 * u, fill: rgb("#3ad06a"), stroke: none)
  draw.circle(P(1010, 802), radius: (42 * u, 34 * u), fill: rgb("#28a850"), stroke: none)
  draw.circle(P(1000, 795), radius: (22 * u, 16 * u), fill: rgb("#50d078"), stroke: none)
  draw.content(P(862, 735), text(size: 13pt, fill: white, "pb"), anchor: "center")
  draw.content(P(1030, 792), text(size: 18pt, fill: white, "♂"), anchor: "center")

  // 4) merged（明场 + 红/绿叠加）
  draw.rect(P(1100, 690), P(1410, 1000), fill: rgb("#3a3a3a"), stroke: none)
  draw.circle(P(1250, 840), radius: 94 * u, fill: rgb("#8a8a8a"), stroke: 2pt + rgb("#444444"))
  draw.circle(P(1180, 765), radius: 20 * u, fill: rgb("#f0a020"), stroke: none)
  draw.circle(P(1222, 828), radius: 28 * u, fill: rgb("#e03020"), stroke: none)
  draw.circle(P(1280, 825), radius: 34 * u, fill: rgb("#40c050"), stroke: none)
  draw.circle(P(1268, 815), radius: 15 * u, fill: rgb("#80e070"), stroke: none)
  draw.content(P(1165, 728), text(size: 13pt, fill: white, "pb"), anchor: "center")
  draw.content(P(1222, 872), text(size: 18pt, fill: white, "♀"), anchor: "center")
  draw.content(P(1330, 815), text(size: 18pt, fill: white, "♂"), anchor: "center")
})
