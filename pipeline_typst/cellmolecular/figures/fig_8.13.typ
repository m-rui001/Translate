// =====================================================================
// 图 8.13 —— 染色质抽提（A Chromatin Extraction）
// 原图：figures/fig_8.13.jpeg（1194×884）
// 分离间期细胞核 → 低盐抽提 → 得 10 nm 染色质丝（核小体串珠）。
// 原图为电镜照片组合，重绘以灰阶纹理与串珠链近似示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1194
#let H = 884
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ellipse, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.ellipse, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 1.84pt, lang: "zh", region: "cn")

#let bluec = rgb("#1a1ad0")

// 灰阶电镜纹理面板
#let emfill(x0, y0, x1, y1, seed) = {
  rect(x0, y0, x1, y1, fill: rgb("#b8b8b8"), stroke: st(rgb("#707070"), 1.2pt))
  for i in range(220) {
    let px = x0 + 4 + calc.rem(i * 71 + seed * 37, 991) / 991 * (x1 - x0 - 8)
    let py = y0 + 4 + calc.rem(i * 103 + seed * 53, 983) / 983 * (y1 - y0 - 8)
    let r = 2 + calc.rem(i * 7, 5) * 1.4
    let g = 80 + calc.rem(i * 19 + seed, 130)
    circle(px, py, r, fill: rgb(g, g, g), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(590, 34, [染色质提取], size: 9.65pt, weight: "bold")

  // ---------------- 间期核电镜面板 ----------------
  emfill(435, 100, 845, 340, 3)
  // 核仁暗区与深色异染色质块
  ellipse(600, 225, 82, 52, fill: rgb("#4a4a4a"))
  txt(600, 225, [n], size: 5.52pt, weight: "bold", fill: rgb("#202020"))
  for (x, y, rx, ry) in ((640, 150, 26, 18), (720, 165, 20, 14), (760, 260, 28, 16),
                         (660, 290, 24, 14), (500, 170, 20, 12), (525, 285, 22, 13)) {
    ellipse(x, y, rx, ry, fill: rgb("#404040"))
  }

  // 右侧说明
  draw.content(P(1000, 152), anchor: "center", text(size: 8.73pt, weight: "bold")[
    Fractionate \ interphase \ nuclei
  ])

  // 左侧 “dissect” nuclei
  txt(65, 395, [“剖析”细胞核], size: 8.73pt, weight: "bold", anchor: "west")

  // 箭头：核 → 10 nm 丝
  ln((645, 360), (285, 510), stroke: st(ink, 5pt), mark: (end: "stealth", scale: 0.8, fill: ink))

  // 低盐抽提
  txt(690, 465, [低盐提取], size: 8.73pt, weight: "bold")

  // ---------------- 10 nm 染色质丝 ----------------
  txt(55, 578, [10 nm细丝], size: 9.65pt, weight: "bold", anchor: "west")

  emfill(25, 620, 485, 880, 7)
  // 串珠链（深色圆点沿波浪路径）
  let bead = ()
  for i in range(34) {
    let x = 40 + i * 13
    let y = 700 + 55 * calc.sin(i * 0.42) + i * 1.6
    bead.push((x, y))
    circle(x, y, 7.5, fill: rgb("#252525"))
  }
  poly(bead, stroke: st(rgb("#3a3a3a"), 1.4pt))
  // 左下两个小菱形标记（原图小框）
  for (x, y) in ((118, 832), (168, 828)) {
    poly(((x - 18, y), (x, y - 18), (x + 18, y), (x, y + 18)),
         stroke: st(ink, 2pt), close: true)
  }

  // 右下蓝色斜体说明
  draw.content(P(650, 712), anchor: "center", text(size: 9.19pt, weight: "bold", style: "italic", fill: bluec)[
    Nucleosomes \ ‘beads-on-a-string’
  ])
})
