// =====================================================================
// 图 6.6 —— (a) 并联机构试验台照片、集成传感元件与监测（灰度示意近似）；
//             (b) 试件有限元网格（表面三角网格示意近似）
// 原图：figures/fig06-06.png（998×527）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 998
#let H = 527
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let pi = calc.pi
#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 照片试验台（灰度近似）============
  draw.rect(P(8, 64), P(330, 430), fill: rgb("#f2f2f2"), stroke: none)
  // 上方横梁与导轨
  draw.rect(P(8, 64), P(330, 84), fill: rgb("#c8c8c8"), stroke: none)
  draw.rect(P(8, 76), P(330, 92), fill: rgb("#9a9a9a"), stroke: none)
  // 两侧立柱（背景）
  draw.rect(P(160, 92), P(178, 330), fill: rgb("#cccccc"), stroke: none)
  draw.rect(P(204, 92), P(222, 330), fill: rgb("#d4d4d4"), stroke: none)
  // 上平台（黑色横梁）
  draw.rect(P(96, 96), P(268, 124), fill: rgb("#3f3f3f"), stroke: none)
  draw.rect(P(130, 88), P(170, 100), fill: rgb("#555555"), stroke: none)
  draw.rect(P(196, 88), P(236, 100), fill: rgb("#555555"), stroke: none)
  // 中央竖直主轴 + 黑色滑块
  draw.rect(P(176, 124), P(192, 430), fill: rgb("#6e6e6e"), stroke: none)
  draw.rect(P(160, 198), P(208, 250), fill: rgb("#3a3a3a"), stroke: none)
  draw.rect(P(150, 258), P(218, 300), fill: rgb("#444444"), stroke: none)
  draw.rect(P(168, 300), P(200, 410), fill: rgb("#c4c4c4"), stroke: none)
  // 六根支链（灰色斜杆）
  for (a, b) in (((112, 118), (158, 268)), ((130, 118), (166, 240)), ((232, 118), (208, 268)),
      ((250, 118), (202, 240)), ((120, 118), (170, 286)), ((246, 118), (198, 286))) {
    ln(a, b, t: 5.5pt, paint: rgb("#9a9a9a"))
    ln(a, b, t: 2pt, paint: rgb("#d0d0d0"))
  }
  // 下平台/底板
  draw.rect(P(64, 400), P(300, 430), fill: rgb("#8a8a8a"), stroke: none)
  draw.rect(P(30, 430), P(330, 456), fill: rgb("#2f2f2f"), stroke: none)
  // 中央传感元件圈出（小方块 + 虚线引线到放大框）
  draw.rect(P(176, 382), P(192, 398), fill: rgb("#222222"), stroke: st(0.8pt, white))
  draw.line(P(192, 386), P(352, 150), stroke: (paint: rgb("#555555"), thickness: 0.8pt, dash: (6pt, 4pt)))
  draw.line(P(330, 170), P(352, 150), stroke: st(0.8pt, rgb("#555555")))
  txt(168, 500, [(a)], size: 13pt)

  // ---------- 上方放大框：传感元件 ----------
  draw.rect(P(356, 22), P(656, 122), fill: rgb("#f6f6f6"), stroke: (paint: rgb("#888888"), thickness: 0.8pt, dash: (7pt, 5pt)))
  // 中央杆（浅灰渐变，两端较亮）
  for k in range(16) {
    let t = k / 15
    let g = int(176 + 48 * calc.sin(t * 180deg))
    draw.rect(P(366, 62 + t * 26), P(646, 62 + (t + 1 / 15) * 26 + 0.5), fill: rgb(g, g, g), stroke: none)
  }
  // 深色传感环与白点
  draw.rect(P(446, 60), P(474, 88), fill: rgb("#2e2e2e"), stroke: none)
  draw.rect(P(512, 60), P(538, 88), fill: rgb("#3a3a3a"), stroke: none)
  draw.circle(P(580, 78), radius: 7 * u, fill: white, stroke: st(1pt, black))
  draw.line(P(580, 88), P(580, 148), stroke: st(0.8pt, black))
  txt(505, 162, [传感器元件（优化任务）], size: 13pt, style: "italic")

  // ---------- 中下：放大杆段 + 监测示意 ----------
  // 斜置圆杆（左上到右下）
  for k in range(10) {
    let t = k / 9
    let yy = 222 + t * 34
    let g = int(190 + 30 * calc.sin(t * 180deg))
    draw.rect(P(366, yy), P(648, yy + 4.5), fill: rgb(g, g, g), stroke: none)
  }
  // 传感环（黑环带）与白点
  draw.rect(P(452, 220), P(486, 258), fill: rgb("#333333"), stroke: none)
  draw.rect(P(490, 222), P(504, 256), fill: rgb("#cfcfcf"), stroke: none)
  draw.circle(P(469, 239), radius: 7 * u, fill: white, stroke: st(1pt, black))
  draw.line(P(469, 231), P(469, 206), stroke: st(0.8pt, black))
  // 右侧电子模块（黑条）
  draw.rect(P(550, 232), P(636, 252), fill: rgb("#3f3f3f"), stroke: none)
  draw.rect(P(558, 220), P(630, 234), fill: rgb("#b8b8b8"), stroke: st(0.5pt, rgb("#777777")))
  // 无线波纹
  for r in (16, 26, 36) {
    let pts = ()
    for i in range(11) {
      let a = -50deg + i * 100deg / 10
      pts.push(P(500 + r * calc.cos(a), 266 + r * calc.sin(a)))
    }
    draw.line(..pts, stroke: st(1.2pt, black))
  }
  // 仪表（condition monitoring）
  draw.circle(P(414, 356), radius: 26 * u, fill: rgb("#f4f4f4"), stroke: st(1pt, black))
  for a in range(-150, 151, step: 30) {
    let x1 = 414 + 20 * calc.cos(a * 1deg)
    let y1 = 356 + 20 * calc.sin(a * 1deg)
    let x2 = 414 + 24 * calc.cos(a * 1deg)
    let y2 = 356 + 24 * calc.sin(a * 1deg)
    ln((x1, y1), (x2, y2), t: 0.7pt)
  }
  draw.line(P(414, 356), P(428, 338), stroke: st(1.4pt, black))
  draw.circle(P(414, 356), radius: 3 * u, fill: black, stroke: none)
  txt(458, 388, [98 %], size: 10pt)
  txt(414, 424, [状态监测], size: 13pt, style: "italic")
  draw.line(P(444, 376), P(480, 310), stroke: st(0.8pt, black))
  // 载荷历程小图
  draw.rect(P(540, 302), P(656, 398), fill: white, stroke: st(0.6pt, rgb("#cccccc")))
  let pts = ()
  for i in range(0, 90) {
    let x = 544 + i * 1.1
    let y = 360 - 22 * calc.abs(calc.sin(i * 0.35)) * (0.5 + 0.5 * calc.sin(i * 0.12)) - 4 * calc.sin(i * 0.8)
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: st(0.6pt, rgb("#666666")))
  draw.rect(P(628, 324), P(650, 388), fill: rgb("#dcdcdc"), stroke: none)
  draw.line(P(628, 354), P(650, 354), stroke: st(0.8pt, black))
  txt(594, 424, [载荷历程], size: 13pt, style: "italic")

  // ============ (b) 有限元网格试件（灰度示意）============
  // 外形：上下端盖（宽）中间收腰（哑铃形）
  let outline = ((780, 40), (870, 28), (950, 40), (962, 86), (920, 108), (900, 160), (894, 260),
    (906, 370), (932, 400), (920, 450), (860, 468), (800, 452), (782, 410), (800, 360),
    (812, 260), (804, 160), (782, 116), (770, 78))
  draw.line(..outline.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#b4b4b4"), stroke: st(0.8pt, rgb("#666666")))
  // 上下端盖椭圆柱面（明暗横带）
  let band(y0, y1, x0, x1) = {
    for k in range(8) {
      let t = k / 7
      let g = int(170 + 40 * calc.sin(t * 180deg))
      draw.rect(P(x0, y0 + t * (y1 - y0)), P(x1, y0 + (t + 1 / 7) * (y1 - y0) + 0.5), fill: rgb(g, g, g), stroke: none)
    }
  }
  band(42, 86, 790, 948)
  band(396, 446, 792, 926)
  // 中部收腰柱面明暗
  for k in range(12) {
    let t = k / 11
    let g = int(172 + 34 * calc.sin(t * 180deg))
    draw.rect(P(800, 108 + t * 260), P(906, 108 + (t + 1 / 11) * 260 + 0.5), fill: rgb(g, g, g), stroke: none)
  }
  // 三角网格线
  let rows = 11
  for j in range(rows) {
    let y = 46 + j * 39
    let xl = if y < 110 { 784 + (110 - y) * 0.9 } else if y < 380 { 806 + 10 * calc.sin((y - 110) / 270 * pi) } else { 800 - (y - 380) * 0.15 }
    let xr = if y < 110 { 950 - (110 - y) * 0.6 } else if y < 380 { 900 - 8 * calc.sin((y - 110) / 270 * pi) } else { 922 + (y - 380) * 0.15 }
    // 横向点数
    let n = 8
    for i in range(n) {
      let xa = xl + (xr - xl) * i / n
      let xb = xl + (xr - xl) * (i + 0.55) / n
      let xc = xl + (xr - xl) * (i + 1) / n
      ln((xa, y), (xb, y + 18), t: 0.35pt, paint: rgb("#777777"))
      ln((xb, y + 18), (xc, y), t: 0.35pt, paint: rgb("#777777"))
      ln((xa, y), (xc, y), t: 0.25pt, paint: rgb("#888888"))
    }
  }
  txt(866, 500, [(b)], size: 13pt)
})
