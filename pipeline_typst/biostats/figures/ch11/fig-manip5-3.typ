// ============================================================
// ch11 图 11.6(c)：变色龙舌 SEM 图像的转置（transpose）效果
// 原图 fig-manip5-3.png（746×507）：左右白色留白，中间竖向暗色条带
// （x≈198..558）为旋转 90° 的电镜图：舌竖直向上（L 在顶端），
// 左侧为羽状乳突簇（P），中部为眼/头部（S），下部为圆鳞喉部（E）；
// 原左下角的放大倍数、比例尺与署名随之转到右侧并竖排。
// 电镜照片，以矢量灰阶形状作示意近似。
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
#let scale(x, y, r, base: rgb(170, 170, 170)) = {
  draw.circle(P(x, y), radius: r, fill: rgb(212, 212, 212), stroke: 0.9pt + rgb(104, 104, 104))
  draw.circle(P(x - r * 0.16, y - r * 0.16), radius: r * 0.55, fill: base, stroke: none)
  draw.circle(P(x - r * 0.30, y - r * 0.30), radius: r * 0.2, fill: rgb(236, 236, 236), stroke: none)
}
// 竖向标注（自下而上阅读，逆时针旋转 90°）
#let vtext(x, y, s, size: 15pt, weight: "regular") = {
  draw.content(P(x, y), anchor: "west",
    text(size: size, fill: white, weight: weight, font: "Arial", rotate(-90deg, reflow: true, s)))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(746, 507), fill: white, stroke: none)

  // ===== 中央暗色电镜条带 =====
  draw.rect(P(198, 0), P(558, 507), fill: rgb(52, 52, 52), stroke: none)
  oval(250, 430, 55, 80, rgb(72, 72, 72))
  oval(520, 160, 45, 90, rgb(62, 62, 62))
  oval(500, 420, 60, 70, rgb(46, 46, 46))
  for i in range(230) {
    let x = 199 + calc.rem(i * 137.508, 358)
    let y = calc.rem(i * 91.74 + 11, 505) + 1
    let r = 0.6 + 0.8 * calc.abs(calc.sin(i * 2.3))
    let c = if calc.rem(i, 3) == 0 { rgb(76, 76, 76) } else if calc.rem(i, 3) == 1 { rgb(40, 40, 40) } else { rgb(92, 92, 92) }
    draw.circle(P(x, y), radius: r, fill: c, stroke: none)
  }

  // ===== 竖直向上的长舌（顶端 x≈350 → 喉部 x≈400） =====
  let web = ((336, 0), (368, 0), (378, 46), (392, 104), (404, 160), (416, 212),
    (428, 262), (436, 300), (392, 304), (380, 256), (368, 200), (356, 142),
    (348, 86), (338, 40))
  let qt = ()
  for p in web { qt += (P(p.at(0), p.at(1)),) }
  draw.line(..qt, close: true, fill: rgb(206, 206, 206), stroke: none)
  // 舌面亮脊与暗带
  draw.catmull(P(352, 2), P(362, 60), P(378, 130), P(396, 200), P(414, 270), P(424, 300),
    stroke: (paint: rgb(244, 244, 244), thickness: 17pt, cap: "round"))
  draw.catmull(P(346, 10), P(356, 76), P(370, 144), P(386, 216), P(400, 280),
    stroke: (paint: rgb(160, 160, 160), thickness: 8pt, cap: "round"))
  // 舌面横向瓦状小乳头
  for i in range(16) {
    let y = 8 + i * 18
    let xmid = 350 + (y / 300) * 62
    for j in range(3) {
      let xx = xmid - 13 + j * 13 + 3 * calc.sin(i * 1.3 + j)
      let yy = y + 4 * calc.sin(i * 0.8 + j)
      draw.line(P(xx - 6, yy), P(xx + 6, yy + 2), stroke: (paint: rgb(108, 108, 108), thickness: 3.2pt, cap: "round"))
      draw.line(P(xx - 6, yy - 1), P(xx + 6, yy + 1), stroke: (paint: rgb(176, 176, 176), thickness: 1.8pt, cap: "round"))
    }
  }
  // 舌两侧的刺状细丝
  for i in range(13) {
    let y = 4 + i * 23
    let xl = 338 + (y / 300) * 58
    let xr = 370 + (y / 300) * 62
    spike(xl, y, xl - 14 - 12 * calc.abs(calc.sin(i * 1.7)), y + 10 + 8 * calc.abs(calc.sin(i * 2.2)), w: 2.2pt)
    spike(xr, y, xr + 12 + 14 * calc.abs(calc.cos(i * 1.9)), y - 8 - 6 * calc.abs(calc.sin(i * 1.5)), w: 2.2pt)
  }
  // 顶端伸出的几根细丝
  spike(336, 6, 310, 0, w: 2.2pt)
  spike(340, 14, 322, 0, w: 2.0pt)
  spike(362, 18, 380, 0, w: 2.0pt)

  // ===== 左侧 P：羽状乳突簇 =====
  for i in range(42) {
    let a = calc.pi * 0.5 + (i - 20.5) * 0.13
    let r0 = 8 + 5 * calc.abs(calc.sin(i * 2.1))
    let r1 = 30 + 18 * calc.abs(calc.sin(i * 1.6 + 0.4))
    let x0 = 306 + r0 * calc.cos(a) * 0.4
    let y0 = 232 + r0 * calc.sin(a)
    let x1 = 306 - 26 - 34 * calc.abs(calc.cos(i * 1.3)) * 0.8
    let y1 = 232 + (i - 20.5) * 2.6
    spike(x0, y0, x1 - 12 * calc.abs(calc.sin(i * 2.6)), y1, w: 2.4pt + 0.8pt * calc.abs(calc.sin(i * 1.9)))
  }
  oval(306, 232, 26, 28, rgb(200, 200, 200))
  oval(312, 236, 14, 16, rgb(160, 160, 160))

  // ===== 眼睛与头部（中下部） =====
  // 头部圆顶（左侧浅灰球体）
  draw.circle(P(408, 286), radius: 36, fill: rgb(196, 196, 196), stroke: 1pt + rgb(120, 120, 120))
  draw.circle(P(410, 288), radius: 26, fill: rgb(170, 170, 170), stroke: 0.8pt + rgb(130, 130, 130))
  // 眼球
  draw.circle(P(430, 344), radius: 32, fill: rgb(232, 232, 232), stroke: 1.2pt + rgb(120, 120, 120))
  draw.circle(P(430, 344), radius: 26, fill: rgb(242, 242, 242), stroke: 0.8pt + rgb(150, 150, 150))
  draw.circle(P(430, 346), radius: 13, fill: rgb(110, 110, 110), stroke: 1.4pt + rgb(70, 70, 70))
  draw.circle(P(430, 346), radius: 7, fill: rgb(34, 34, 34), stroke: none)
  draw.circle(P(426, 342), radius: 3, fill: rgb(236, 236, 236), stroke: none)
  // 头部与喉部之间的暗折痕
  draw.catmull(P(388, 380), P(430, 392), P(470, 386), P(500, 372),
    stroke: (paint: rgb(44, 44, 44), thickness: 7pt, cap: "round"))

  // ===== E：下部圆鳞喉部 =====
  let throat = ((392, 392), (430, 404), (480, 398), (540, 384), (558, 384), (558, 507), (396, 507))
  let qth = ()
  for p in throat { qth += (P(p.at(0), p.at(1)),) }
  draw.line(..qth, close: true, fill: rgb(96, 96, 96), stroke: none)
  for row in range(10) {
    for col in range(11) {
      let x = 384 + col * 16 + (calc.rem(row, 2)) * 8
      let y = 402 + row * 12.5
      if x > 392 and x < 556 and y > 398 + (x - 392) * 0.05 and y < 505 {
        scale(x, y, 6.6, base: rgb(146, 146, 146))
      }
    }
  }
  // 喉部左缘长刺
  for s in ((392, 400, 320, 360), (396, 430, 300, 420), (402, 460, 310, 470),
    (410, 486, 330, 500), (552, 390, 600, 360), (556, 430, 610, 420),
    (440, 388, 430, 340), (470, 390, 480, 330)) {
    spike(s.at(0), s.at(1), s.at(2), s.at(3), w: 2.8pt)
  }
  // 右侧浅灰大刺/突起（鳞片边缘）
  for s in ((540, 400, 600, 380), (546, 430, 606, 436), (548, 460, 600, 480),
    (520, 390, 560, 340), (528, 386, 584, 352)) {
    spike(s.at(0), s.at(1), s.at(2), s.at(3), w: 4.2pt)
  }

  // ===== 旋转后的标注 L / P / S / E =====
  // 顶端 L（横排旋转 90°）与箭头
  draw.content(P(350, 40), anchor: "center",
    text(size: 42pt, fill: white, weight: "bold", font: "Arial", rotate(-90deg, reflow: true, "L")))
  draw.line(P(350, 54), P(364, 94), stroke: 4.6pt + white,
    mark: (end: "stealth", scale: 0.55, fill: white))
  // 左侧 P 与箭头
  draw.content(P(244, 236), anchor: "center",
    text(size: 28pt, fill: white, weight: "bold", font: "Arial", rotate(-90deg, reflow: true, "P")))
  draw.line(P(262, 226), P(300, 232), stroke: 4pt + white,
    mark: (end: "stealth", scale: 0.5, fill: white))
  draw.line(P(262, 240), P(300, 248), stroke: 4pt + white,
    mark: (end: "stealth", scale: 0.5, fill: white))
  // 中部偏左 S 与箭头
  draw.content(P(318, 324), anchor: "center",
    text(size: 26pt, fill: white, weight: "bold", font: "Arial", rotate(-90deg, reflow: true, "S")))
  draw.line(P(334, 336), P(374, 362), stroke: 4pt + white,
    mark: (end: "stealth", scale: 0.5, fill: white))
  draw.line(P(340, 330), P(380, 356), stroke: 3.4pt + white)
  // 下部 E（旋转的横向方向）
  draw.content(P(456, 430), anchor: "center",
    text(size: 36pt, fill: white, weight: "bold", font: "Arial", rotate(-90deg, reflow: true, "E")))

  // ===== 右侧竖排的放大倍数 / 比例尺 / 署名 =====
  vtext(512, 86, "Magn", size: 15pt)
  vtext(530, 100, "120x", size: 15pt)
  vtext(526, 172, "E. Perez", size: 13.5pt)
  // 竖向比例尺（200 µm）
  draw.line(P(512, 230), P(512, 96), stroke: 2.8pt + white)
  draw.line(P(505, 230), P(519, 230), stroke: 2.8pt + white)
  draw.line(P(505, 96), P(519, 96), stroke: 2.8pt + white)
  vtext(508, 286, "200 µm", size: 15pt)

  // 条带边缘细线
  draw.line(P(198, 0), P(198, 507), stroke: 0.8pt + rgb(90, 90, 90))
  draw.line(P(558, 0), P(558, 507), stroke: 0.8pt + rgb(90, 90, 90))
})
