// =====================================================================
// 图 6.8 —— 小型石/陶饰件与纺轮等（灰绿石质小件两排，共 17 件）
// 原图：figures/fig_6.8.jpg（1055×378）
// 说明：两排灰绿/灰色石质小件照片的矢量示意：有圆饼、椭圆、枣核形、
//       窄条形与梨形等；表面斑驳、穿孔/裂纹以深浅灰块表示。
//       底部黑色线段比例尺与 10 mm 标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1055
#let H = 378
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let dk = rgb("#3c403c")
#let md = rgb("#5e645e")
#let lg = rgb("#8a908a")
#let ln = (paint: rgb("#2e302e"), thickness: 0.5pt)

// 小件石质：不规则闭合多边形，灰绿底 + 亮斑/暗斑/裂纹，圆形类加高光
#let stone(cx, cy, rx, ry, seed: 1, tone: 0, hole: false) = {
  let pts = ()
  for k in range(11) {
    let a = k * 360deg / 11
    let r1 = 1 + 0.11 * calc.sin(k * 2.1 + seed * 1.3)
    let r2 = 1 + 0.09 * calc.cos(k * 1.7 + seed * 2.1)
    pts.push(P(cx + rx * r1 * calc.cos(a), cy + ry * r2 * calc.sin(a)))
  }
  let base = if tone == 0 { md } else if tone == 1 { dk } else { lg }
  draw.line(..pts, close: true, fill: base, stroke: ln)
  // 左上亮斑
  draw.line(P(cx - rx * 0.6, cy - ry * 0.3), P(cx - rx * 0.2, cy - ry * 0.7),
    P(cx + rx * 0.25, cy - ry * 0.5), P(cx - rx * 0.1, cy - ry * 0.15), close: true,
    fill: if tone == 2 { rgb("#a8aea8") } else { lg }, stroke: none)
  // 右下暗斑
  draw.line(P(cx - rx * 0.2, cy + ry * 0.5), P(cx + rx * 0.5, cy + ry * 0.25),
    P(cx + rx * 0.65, cy + ry * 0.55), P(cx, cy + ry * 0.8), close: true, fill: dk, stroke: none)
  // 斑驳小点与裂纹
  for i in range(5) {
    let a = i * 72deg + seed * 20deg
    draw.circle(P(cx + rx * 0.42 * calc.cos(a), cy + ry * 0.4 * calc.sin(a)), radius: (2 + i) * u,
      fill: rgb("#2e322e"), stroke: none)
  }
  if hole {
    draw.circle(P(cx, cy), radius: rx * 0.22 * u, fill: rgb("#1e1e1c"), stroke: none)
    draw.circle(P(cx, cy), radius: rx * 0.13 * u, fill: rgb("#6e6e68"), stroke: none)
  }
  // 裂纹（细线）
  draw.line(P(cx - rx * 0.3, cy - ry * 0.5), P(cx, cy), P(cx + rx * 0.2, cy + ry * 0.4),
    stroke: (paint: rgb("#262826"), thickness: 0.35pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上排 =================
  // 左上 4 枚圆饼
  stone(28, 44, 20, 17, seed: 1, tone: 2)
  stone(76, 42, 21, 18, seed: 2, tone: 2)
  stone(38, 88, 21, 17, seed: 3, tone: 1)
  stone(88, 86, 21, 18, seed: 4, tone: 2, hole: true)
  // 左中 2 枚竖椭圆（枣核形）
  stone(182, 54, 22, 44, seed: 5, tone: 1)
  stone(230, 54, 22, 45, seed: 6, tone: 1)
  // 中 2 枚大椭圆（带裂纹/孔）
  stone(286, 52, 26, 46, seed: 7, tone: 1)
  stone(348, 56, 28, 46, seed: 8, tone: 0, hole: true)
  // 右：单枚 + 两窄条 + 大圆 + 大椭圆
  stone(530, 62, 24, 42, seed: 9, tone: 0)
  stone(600, 54, 15, 42, seed: 10, tone: 1)
  stone(640, 54, 16, 43, seed: 11, tone: 1)
  stone(766, 58, 42, 44, seed: 12, tone: 0)
  stone(912, 60, 62, 50, seed: 13, tone: 1)

  // ================= 下排 =================
  // 左：圆 + 两梨形 + 两窄椭圆 + 两水滴
  stone(36, 234, 26, 30, seed: 20, tone: 0)
  stone(104, 236, 24, 32, seed: 21, tone: 1)
  stone(150, 236, 25, 34, seed: 22, tone: 1)
  stone(190, 232, 21, 46, seed: 23, tone: 2)
  stone(236, 232, 17, 44, seed: 24, tone: 2)
  stone(288, 236, 24, 40, seed: 25, tone: 0, hole: true)
  stone(344, 236, 28, 44, seed: 26, tone: 0, hole: true)
  // 右：大圆 + 大梨形 + 六枚窄条
  stone(524, 234, 44, 40, seed: 27, tone: 1)
  stone(636, 236, 34, 44, seed: 28, tone: 0)
  stone(740, 238, 16, 46, seed: 29, tone: 1)
  stone(778, 238, 16, 46, seed: 30, tone: 1)
  stone(818, 238, 17, 46, seed: 31, tone: 1)
  stone(860, 238, 15, 46, seed: 32, tone: 1)
  stone(902, 238, 16, 46, seed: 33, tone: 1)
  stone(968, 240, 26, 46, seed: 34, tone: 1, hole: true)

  // ================= 比例尺 10 mm =================
  // 黑色横条（左段）
  draw.line(P(250, 360), P(680, 360), stroke: (paint: rgb("#111111"), thickness: 5pt))
  // 标注
  draw.content(P(716, 348), text(size: 11pt)[10 mm], anchor: "west")
})
