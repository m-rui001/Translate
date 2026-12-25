// ============================================================
// 图 2.35：紫色细菌与绿色细菌混合培养试管照片示意
// 原图 2.35.jpg（438×344）：左侧为玻璃试管（管壁有白色反光条），
// 管内为紫黑/黄绿交错缠绕的菌体；右侧两条带箭头的引线，
// 分别标注 “purple bacteria”（上）与 “green bacteria”（下）。
// 照片类图像，以矢量色块/曲线作示意近似。
// ============================================================
#set page(width: 438pt, height: 344pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

// 椭圆（多边形近似）
#let oval(cx, cy, rx, ry, fill, stroke: none, w: 0pt) = {
  let pts = ()
  for i in range(28) {
    let t = i / 28 * 2 * calc.pi
    pts += (P(cx + rx * calc.cos(t), cy + ry * calc.sin(t)),)
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}
// 椭圆路径（供曲线填充）
#let blob(cx, cy, rx, ry, fill, rot: 0deg) = {
  let a = rot.rad()
  let pts = ()
  for i in range(24) {
    let t = i / 24 * 2 * calc.pi
    let x = rx * calc.cos(t)
    let y = ry * calc.sin(t)
    pts += (P(cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a)),)
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}

#context canvas(length: 1pt, {
  // 白底
  draw.rect(P(0, 0), P(438, 344), fill: white, stroke: none)

  // ===== 试管外轮廓（占据 x 约 10..300，y 0..344） =====
  // 管壁淡灰蓝轮廓与高光
  draw.rect(P(8, 0), P(300, 344), fill: rgb(216, 216, 226), stroke: none)
  // 管内深色菌液主体
  draw.rect(P(16, 0), P(292, 344), fill: rgb(62, 54, 82), stroke: none)
  // 管内底色：紫黑与暗紫斑块
  for b in (
    (60, 40, 42, 34, rgb(48, 40, 70)), (160, 60, 46, 40, rgb(72, 60, 96)),
    (220, 120, 40, 48, rgb(44, 36, 64)), (90, 140, 50, 40, rgb(70, 58, 92)),
    (170, 210, 52, 46, rgb(58, 48, 80)), (80, 260, 46, 40, rgb(46, 38, 68)),
    (220, 290, 44, 38, rgb(66, 54, 88)), (120, 320, 58, 30, rgb(50, 42, 72)),
    (40, 190, 28, 40, rgb(82, 66, 102)), (270, 210, 24, 50, rgb(42, 34, 62)),
  ) {
    blob(b.at(0), b.at(1), b.at(2), b.at(3), b.at(4))
  }
  // 黄绿色菌体条带（呈弯曲、交错的斑块状）
  let greens = (
    (104, 34, 30, 9, rgb(160, 176, 84), 24deg), (130, 66, 26, 8, rgb(176, 190, 96), -18deg),
    (74, 96, 24, 8, rgb(150, 168, 78), 40deg), (150, 118, 32, 9, rgb(176, 190, 98), 155deg),
    (110, 156, 28, 8, rgb(158, 174, 84), 30deg), (186, 162, 26, 8, rgb(170, 186, 92), 60deg),
    (72, 206, 26, 9, rgb(154, 172, 80), 12deg), (140, 222, 32, 9, rgb(176, 192, 98), 168deg),
    (212, 234, 26, 8, rgb(162, 178, 86), 140deg), (112, 272, 30, 9, rgb(170, 186, 92), 22deg),
    (176, 296, 30, 9, rgb(160, 176, 84), 10deg), (62, 310, 22, 8, rgb(150, 166, 78), 35deg),
    (236, 184, 22, 7, rgb(168, 182, 88), 80deg), (52, 160, 18, 7, rgb(148, 164, 76), 60deg),
    (204, 86, 22, 7, rgb(166, 180, 86), 70deg), (132, 190, 20, 6, rgb(150, 166, 78), 100deg),
    (92, 56, 18, 7, rgb(146, 162, 74), 70deg), (246, 256, 20, 7, rgb(158, 174, 84), 110deg),
    (150, 324, 24, 7, rgb(156, 172, 82), 5deg), (86, 236, 20, 6, rgb(146, 162, 74), 80deg),
  )
  for g in greens { blob(g.at(0), g.at(1), g.at(2), g.at(3), g.at(4), rot: g.at(5)) }
  // 少量红棕色菌斑
  for b in ((132, 100, 16, 7, rgb(132, 84, 76), 35deg), (106, 180, 18, 7, rgb(140, 88, 80), -25deg),
    (156, 258, 16, 6, rgb(126, 80, 72), 15deg), (62, 96, 12, 6, rgb(120, 76, 70), 60deg)) {
    blob(b.at(0), b.at(1), b.at(2), b.at(3), b.at(4), rot: b.at(5))
  }

  // 玻璃管反光：两条竖向白色高光带 + 左缘弧形亮边
  draw.line(P(64, 0), P(70, 344), stroke: (paint: rgb(240, 240, 246), thickness: 7pt, cap: "round"))
  draw.line(P(94, 0), P(92, 344), stroke: (paint: rgb(228, 228, 236), thickness: 3pt, cap: "round"))
  draw.line(P(200, 0), P(206, 344), stroke: (paint: rgb(236, 236, 242), thickness: 5pt, cap: "round"))
  draw.line(P(272, 0), P(270, 344), stroke: (paint: rgb(206, 206, 216), thickness: 3pt, cap: "round"))
  draw.line(P(18, 0), P(18, 344), stroke: (paint: rgb(180, 180, 192), thickness: 4pt, cap: "round"))
  // 试管右边界
  draw.line(P(298, 0), P(298, 344), stroke: 1.4pt + rgb(150, 150, 162))

  // ===== 右侧标注与引线 =====
  // 上方：purple bacteria
  draw.line(P(310, 30), P(246, 30), stroke: 1.6pt + black,
    mark: (end: "stealth", scale: 0.55, fill: black))
  draw.content(P(326, 30), anchor: "west", text(size: 14pt, fill: black)[紫色细菌])
  // 下方：green bacteria
  draw.line(P(318, 302), P(244, 302), stroke: 1.6pt + black,
    mark: (end: "stealth", scale: 0.55, fill: black))
  draw.content(P(320, 302), anchor: "west", text(size: 14pt, fill: black)[绿色细菌])
})
