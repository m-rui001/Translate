// ============================================================
// ch11 图 11.6(a)：变色龙舌 SEM 图像的裁剪（crop）效果
// 原图 fig-manip5-1.png（746×507）：左右为白色留白，中间竖向条带
// （x≈180..567）为放大后的灰度电镜局部：斜向伸出的长舌（L 箭头），
// 舌面覆瓦状乳头与边缘刺状突起，右侧暗处为头部边缘。
// 电镜照片，以矢量灰阶形状 + 刺状线条作示意近似。
// ============================================================
#set page(width: 746pt, height: 507pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let white = rgb(245, 245, 245)

#let oval(cx, cy, rx, ry, fill, stroke: none) = {
  let pts = ()
  for i in range(20) {
    let t = i / 20 * 2 * calc.pi
    pts += (P(cx + rx * calc.cos(t), cy + ry * calc.sin(t)),)
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}
#let spike(x0, y0, x1, y1, w: 2.4pt, col: white) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: col, thickness: w, cap: "round"))
}
// 舌面小乳头
#let papilla(x, y, ang, len, col: rgb(176, 176, 176)) = {
  let a = ang * calc.pi / 180
  let dx = len / 2 * calc.cos(a)
  let dy = len / 2 * calc.sin(a)
  draw.line(P(x - dx, y - dy), P(x + dx, y + dy),
    stroke: (paint: rgb(96, 96, 96), thickness: 3.6pt, cap: "round"))
  draw.line(P(x - dx, y - dy - 1), P(x + dx, y + dy - 1),
    stroke: (paint: col, thickness: 2.1pt, cap: "round"))
}

#context canvas(length: 1pt, {
  // 白底页面
  draw.rect(P(0, 0), P(746, 507), fill: white, stroke: none)

  // ===== 中央裁剪后的暗色电镜条带 =====
  draw.rect(P(180, 0), P(567, 507), fill: rgb(44, 44, 44), stroke: none)
  // 背景明暗与颗粒
  oval(270, 420, 80, 90, rgb(52, 52, 52))
  oval(520, 160, 70, 70, rgb(48, 48, 48))
  oval(240, 70, 50, 50, rgb(38, 38, 38))
  for i in range(230) {
    let x = 181 + calc.rem(i * 137.508, 385)
    let y = calc.rem(i * 91.74 + 17, 505) + 1
    let r = 0.6 + 0.8 * calc.abs(calc.sin(i * 2.3))
    let c = if calc.rem(i, 3) == 0 { rgb(66, 66, 66) } else if calc.rem(i, 3) == 1 { rgb(34, 34, 34) } else { rgb(82, 82, 82) }
    draw.circle(P(x, y), radius: r, fill: c, stroke: none)
  }

  // ===== 斜向伸出的长舌（左上→右下，宽约 70 px） =====
  // 下缘阴影带
  let low = ((180, 250), (260, 282), (340, 308), (420, 338), (500, 370), (567, 402),
    (567, 432), (500, 400), (420, 368), (340, 338), (260, 312), (180, 284))
  let ql = ()
  for p in low { ql += (P(p.at(0), p.at(1)),) }
  draw.line(..ql, close: true, fill: rgb(150, 150, 150), stroke: none)
  // 舌体主体（灰白，表面起伏）
  let web = ((180, 205), (220, 212), (260, 224), (300, 238), (340, 250), (380, 264),
    (420, 276), (460, 290), (500, 304), (535, 318), (567, 334), (567, 392),
    (530, 376), (490, 360), (450, 348), (410, 338), (370, 326), (330, 314),
    (290, 302), (250, 290), (210, 272), (180, 260))
  let qt = ()
  for p in web { qt += (P(p.at(0), p.at(1)),) }
  draw.line(..qt, close: true, fill: rgb(212, 212, 212), stroke: none)
  // 舌面亮脊（沿上缘与中部）
  let ridge = ((182, 220), (250, 240), (330, 268), (410, 296), (490, 328), (560, 358))
  draw.catmull(..ridge.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb(244, 244, 244), thickness: 26pt, cap: "round"))
  draw.catmull(..ridge.map(p => P(p.at(0), p.at(1) + 16)), stroke: (paint: rgb(168, 168, 168), thickness: 16pt, cap: "round"))
  // 舌面瓦状乳头（沿舌长轴排列）
  for i in range(22) {
    let t = i / 21
    let x = 190 + t * 360
    let ymid = 232 + t * 128
    for j in range(3) {
      let yy = ymid - 14 + j * 15 + 4 * calc.sin(i * 1.3 + j)
      papilla(x + 5 * calc.sin(i * 0.9 + j), yy, 26, 17 + 3 * calc.sin(i + j))
    }
  }
  // 上缘和下缘的刺状突起/细丝
  for i in range(16) {
    let t = i / 15
    let x = 184 + t * 380
    let yup = 204 + t * 132
    spike(x, yup, x - 22 - 26 * calc.abs(calc.sin(i * 1.7 + 0.3)), yup - 18 - 18 * calc.abs(calc.sin(i * 2.4)), w: 2.4pt)
    let ylow = 260 + t * 138
    spike(x, ylow, x - 16 - 20 * calc.abs(calc.cos(i * 1.9)), ylow + 14 + 12 * calc.abs(calc.sin(i * 1.5 + 0.6)), w: 2.4pt)
  }
  // 上方几根游离的长刺
  spike(214, 140, 236, 208, w: 2.4pt)
  spike(232, 152, 262, 220, w: 2.0pt)
  spike(270, 160, 306, 232, w: 2.2pt)
  spike(330, 178, 372, 250, w: 2.2pt)
  // 下方几根延伸的长刺
  spike(190, 286, 240, 318, w: 2.6pt)
  spike(210, 300, 300, 360, w: 2.6pt)
  spike(250, 332, 356, 392, w: 2.4pt)
  spike(300, 356, 420, 420, w: 2.6pt)
  spike(368, 376, 500, 446, w: 2.8pt)
  spike(450, 404, 560, 442, w: 2.6pt)
  // 右下角的灰白鳞片状结构（头部边缘）
  oval(540, 430, 34, 40, rgb(150, 150, 150))
  for row in range(4) {
    for col in range(4) {
      let x = 514 + col * 14 + (calc.rem(row, 2)) * 6
      let y = 404 + row * 14
      draw.circle(P(x, y), radius: 6.2, fill: rgb(200, 200, 200), stroke: 0.9pt + rgb(96, 96, 96))
      draw.circle(P(x - 1, y - 1), radius: 3.2, fill: rgb(156, 156, 156), stroke: none)
    }
  }

  // ===== 标注 L 与白色箭头 =====
  draw.content(P(188, 352), anchor: "west",
    text(size: 46pt, fill: white, weight: "bold", font: "Arial")[L])
  draw.line(P(244, 386), P(350, 350), stroke: 5pt + white,
    mark: (end: "stealth", scale: 0.55, fill: white))

  // 条带边缘细线（与白边分界）
  draw.line(P(180, 0), P(180, 507), stroke: 0.8pt + rgb(90, 90, 90))
  draw.line(P(567, 0), P(567, 507), stroke: 0.8pt + rgb(90, 90, 90))
})
