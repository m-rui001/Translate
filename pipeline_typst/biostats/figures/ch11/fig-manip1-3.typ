// ============================================================
// ch11 图 11.5(c)：变色龙舌捕食瞬间的扫描电镜（SEM）图像
// 原图 fig-manip1-3.jpeg（746×507）：灰底灰度照片，左侧为伸出的长舌
// （L，表面覆瓦状舌乳头），中部偏上为羽状/丛状乳突簇（P），
// 右上为头部眼区（S 指向眼/眼睑），右下为密布圆鳞的喉部（E）；
// 左下角有 “Magn 120x”、比例尺 200 µm 与署名 “E. Perez”。
// 电镜照片，以矢量灰阶形状 + 鳞片/刺状线条作示意近似。
// ============================================================
#set page(width: 746pt, height: 507pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let white = rgb(245, 245, 245)

// 平滑曲线
#let curve(pts, paint, w) = {
  let q = ()
  for p in pts { q += (P(p.at(0), p.at(1)),) }
  draw.catmull(..q, stroke: (paint: paint, thickness: w, cap: "round"))
}
// 椭圆
#let oval(cx, cy, rx, ry, fill, stroke: none, w: 0pt) = {
  let pts = ()
  for i in range(20) {
    let t = i / 20 * 2 * calc.pi
    pts += (P(cx + rx * calc.cos(t), cy + ry * calc.sin(t)),)
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}
// 尖刺：从 (x0,y0) 到 (x1,y1) 的白色锥形线
#let spike(x0, y0, x1, y1, w: 2.4pt, col: white) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: col, thickness: w, cap: "round"))
}
// 圆鳞：灰色圆盘 + 亮边 + 暗中心
#let scale(x, y, r, base: rgb(170, 170, 170)) = {
  draw.circle(P(x, y), radius: r, fill: rgb(212, 212, 212), stroke: 0.9pt + rgb(104, 104, 104))
  draw.circle(P(x - r * 0.16, y - r * 0.16), radius: r * 0.55, fill: base, stroke: none)
  draw.circle(P(x - r * 0.30, y - r * 0.30), radius: r * 0.2, fill: rgb(236, 236, 236), stroke: none)
}
// 舌面小乳头（斜向短叶片）
#let papilla(x, y, ang, len, col: rgb(176, 176, 176)) = {
  let a = ang * calc.pi / 180
  let dx = len / 2 * calc.cos(a)
  let dy = len / 2 * calc.sin(a)
  draw.line(P(x - dx, y - dy), P(x + dx, y + dy),
    stroke: (paint: rgb(104, 104, 104), thickness: 3.4pt, cap: "round"))
  draw.line(P(x - dx, y - dy - 1), P(x + dx, y + dy - 1),
    stroke: (paint: col, thickness: 2.0pt, cap: "round"))
}

#context canvas(length: 1pt, {
  // ===== 深灰背景 =====
  draw.rect(P(0, 0), P(746, 507), fill: rgb(136, 136, 136), stroke: none)
  // 背景明暗斑块
  oval(250, 300, 180, 90, rgb(146, 146, 146))
  oval(420, 380, 150, 70, rgb(150, 150, 150))
  oval(90, 290, 110, 60, rgb(142, 142, 142))
  oval(680, 480, 100, 40, rgb(122, 122, 122))
  oval(690, 50, 90, 50, rgb(128, 128, 128))
  // 电镜背景颗粒（确定性伪随机）
  for i in range(320) {
    let x = calc.rem(i * 137.508, 744) + 1
    let y = calc.rem(i * 91.74 + 13, 505) + 1
    let r = 0.6 + 0.9 * calc.abs(calc.sin(i * 2.3))
    let c = if calc.rem(i, 3) == 0 { rgb(118, 118, 118) } else if calc.rem(i, 3) == 1 { rgb(158, 158, 158) } else { rgb(170, 170, 170) }
    draw.circle(P(x, y), radius: r, fill: c, stroke: none)
  }

  // ===== 伸出的长舌（左→中，白亮带） =====
  // 舌体下缘阴影
  let web-low = ((0, 214), (90, 252), (190, 292), (300, 320), (400, 338), (470, 340), (500, 310), (430, 300), (330, 270), (220, 240), (110, 205), (0, 178))
  let ql = ()
  for p in web-low { ql += (P(p.at(0), p.at(1)),) }
  draw.line(..ql, close: true, fill: rgb(196, 196, 196), stroke: none)
  // 舌体主体（上缘略波状）
  let web = ((0, 128), (30, 126), (62, 134), (96, 144), (130, 158), (170, 170), (210, 178),
    (250, 190), (292, 202), (332, 216), (368, 226), (402, 238), (440, 250), (470, 264),
    (495, 282), (502, 304), (480, 328), (450, 330), (408, 326), (360, 318), (310, 306),
    (258, 292), (206, 274), (154, 254), (104, 232), (54, 208), (14, 188), (0, 172))
  let qt = ()
  for p in web { qt += (P(p.at(0), p.at(1)),) }
  draw.line(..qt, close: true, fill: rgb(240, 240, 240), stroke: none)
  // 舌面中轴的粉灰色带与高光
  curve(((4, 150), (80, 172), (160, 196), (240, 222), (320, 244), (400, 266), (466, 292), (490, 302)),
    rgb(196, 190, 190), 13pt)
  curve(((6, 140), (90, 162), (170, 184), (250, 208), (330, 230), (410, 252), (470, 276)),
    rgb(250, 250, 250), 9pt)
  // 舌面瓦状乳头（沿长度方向多排）
  for i in range(34) {
    let t = i / 33
    let x = 10 + t * 472
    let ymid = 146 + t * 148
    for j in range(3) {
      let yy = ymid - 18 + j * 17 + 4 * calc.sin(i * 1.3 + j)
      papilla(x + 6 * calc.sin(i * 0.9 + j), yy, -24, 17 + 3 * calc.sin(i + j))
    }
  }
  // 舌上下缘的刺状乳突
  for i in range(18) {
    let t = i / 17
    let x = 6 + t * 452
    let yup = 126 + t * 136
    spike(x, yup, x - 8 - 10 * calc.sin(i * 1.7), yup - 12 - 8 * calc.abs(calc.sin(i * 2.1)), w: 2.6pt)
    spike(x, yup + 8, x - 4, yup - 4, w: 2.2pt)
    let ylow = 174 + t * 156
    spike(x + 4, ylow, x - 12 - 8 * calc.cos(i * 1.9), ylow + 9 + 7 * calc.abs(calc.cos(i * 1.4)), w: 2.4pt)
  }
  // 舌尖最左端的细长裂片
  for d in ((0, 148, 34, 156), (0, 160, 28, 170), (0, 174, 32, 184), (4, 132, 40, 142)) {
    spike(d.at(0), d.at(1), d.at(2), d.at(3), w: 4.6pt)
  }

  // ===== P：中上部的羽状/丛状乳突簇 =====
  // 基部灰白团块
  oval(352, 154, 40, 46, rgb(214, 214, 214))
  oval(342, 168, 30, 32, rgb(188, 188, 188))
  // 向外放射的密集白刺
  for i in range(58) {
    let a = -calc.pi * 0.86 + i * (calc.pi * 1.72 / 57)
    let r0 = 16 + 8 * calc.abs(calc.sin(i * 2.3))
    let r1 = 42 + 28 * calc.abs(calc.sin(i * 1.7 + 0.4))
    let x0 = 350 + r0 * calc.cos(a)
    let y0 = 152 + r0 * calc.sin(a) * 0.95
    let x1 = 350 + r1 * calc.cos(a)
    let y1 = 152 + r1 * calc.sin(a) * 1.05
    spike(x0, y0, x1, y1, w: 1.8pt + 0.8pt * calc.abs(calc.sin(i * 3.1)))
    if calc.rem(i, 3) == 0 {
      spike(x0, y0, x1 + 8 * calc.cos(a + 0.5), y1 + 8 * calc.sin(a + 0.5), w: 1.4pt)
    }
  }
  // 内部深色阴影（让刺簇有体积感）
  oval(348, 152, 20, 22, rgb(198, 198, 198))
  for i in range(14) {
    let a = -calc.pi * 0.9 + i * 0.42
    let r0 = 8
    let r1 = 26 + 6 * calc.sin(i * 2.1)
    spike(350 + r0 * calc.cos(a), 156 + r0 * calc.sin(a), 350 + r1 * calc.cos(a), 156 + r1 * calc.sin(a) * 1.1, w: 2.2pt)
  }

  // ===== 头部与眼睛（右上方） =====
  // 头顶刺状突起（白色长刺，向右上方放射）
  for i in range(26) {
    let a = -calc.pi * 0.92 + i * 0.11
    let x0 = 620 + i * 4.2
    let y0 = 112 + 4 * calc.sin(i)
    let len = 42 + 36 * calc.abs(calc.sin(i * 1.3 + 0.5))
    spike(x0, y0, x0 + len * calc.cos(a) * 0.9 + 8, y0 - len * calc.abs(calc.sin(a)) - 6, w: 2.4pt + 1.2pt * calc.abs(calc.cos(i * 2.2)))
  }
  // 眼后/颅顶的圆鳞区（右侧大块）
  let crest = ((596, 122), (640, 104), (700, 100), (746, 108), (746, 250), (690, 246), (640, 230), (600, 208), (578, 178))
  let qc = ()
  for p in crest { qc += (P(p.at(0), p.at(1)),) }
  draw.line(..qc, close: true, fill: rgb(178, 178, 178), stroke: none)
  for row in range(9) {
    for col in range(10) {
      let x = 616 + col * 14.5 + (calc.rem(row, 2)) * 7
      let y = 120 + row * 13.5
      // 只画落在头顶鳞片区内的鳞片（近似边界）
      if x < 746 and y < 112 + (x - 596) * 0.42 + 12 {
        scale(x, y, 6.6, base: rgb(140, 140, 140))
      }
    }
  }
  // 眼睑与眼球
  draw.circle(P(590, 186), radius: 40, fill: rgb(226, 226, 226), stroke: 1.2pt + rgb(120, 120, 120))
  draw.circle(P(590, 186), radius: 34, fill: rgb(246, 246, 246), stroke: 1.0pt + rgb(150, 150, 150))
  // 虹膜与瞳孔
  draw.circle(P(591, 187), radius: 17, fill: rgb(118, 118, 118), stroke: 1.6pt + rgb(70, 70, 70))
  draw.circle(P(591, 187), radius: 9, fill: rgb(34, 34, 34), stroke: none)
  draw.circle(P(585, 181), radius: 4, fill: rgb(236, 236, 236), stroke: none)
  // 眼周褶皱（深灰弧）
  curve(((548, 194), (556, 216), (578, 226), (604, 224), (624, 210)), rgb(96, 96, 96), 4.5pt)
  curve(((548, 178), (554, 154), (574, 142), (602, 138)), rgb(150, 150, 150), 3pt)

  // ===== E：右下方密布圆鳞的喉部 =====
  let throat = ((472, 292), (520, 278), (574, 276), (624, 286), (680, 296), (746, 300),
    (746, 412), (690, 404), (630, 396), (574, 384), (530, 364), (494, 338), (472, 314))
  let qth = ()
  for p in throat { qth += (P(p.at(0), p.at(1)),) }
  draw.line(..qth, close: true, fill: rgb(110, 110, 110), stroke: none)
  // 圆鳞阵列（按喉部轮廓裁剪）
  for row in range(9) {
    for col in range(15) {
      let x = 486 + col * 17.5 + (calc.rem(row, 2)) * 8.5
      let y = 292 + row * 14.5
      // 判断是否位于喉部多边形内（粗略：上缘随 x 下斜，下缘随 x 上斜）
      let top = 292 - (x - 480) * 0.05
      let bot = 412 - calc.abs(x - 610) * 0.28
      if x > 486 and x < 742 and y > top and y < bot {
        let r = 7.2 + 0.8 * calc.sin(row * 1.7 + col)
        scale(x, y, r, base: rgb(150, 150, 150))
      }
    }
  }
  // 喉部上缘深色折痕
  curve(((480, 300), (520, 318), (566, 328), (620, 330), (680, 336), (746, 346)), rgb(70, 70, 70), 5pt)
  curve(((500, 286), (540, 290), (590, 286)), rgb(150, 150, 150), 3pt)

  // ===== 下方伸出的长刺（喉部/头部底缘） =====
  let low-spikes = (
    (470, 360, 392, 454), (486, 372, 430, 466), (500, 390, 470, 476),
    (514, 402, 512, 488), (528, 410, 560, 492), (540, 420, 610, 480),
    (420, 330, 330, 428), (440, 344, 360, 448), (458, 352, 400, 456),
    (540, 356, 596, 452), (560, 366, 648, 436), (580, 378, 676, 416),
  )
  for s in low-spikes {
    spike(s.at(0), s.at(1), s.at(2), s.at(3), w: 3.0pt)
  }
  // 底部大块白色高光区（下颌/喉下部）
  let jaw = ((548, 438), (620, 400), (700, 404), (746, 430), (746, 492), (650, 500), (566, 486))
  let qj = ()
  for p in jaw { qj += (P(p.at(0), p.at(1)),) }
  draw.line(..qj, close: true, fill: rgb(238, 238, 238), stroke: none)
  for i in range(12) {
    let x = 560 + i * 15
    let y = 470 - 6 * calc.sin(i * 1.1)
    spike(x, y, x - 20, y + 22 * calc.abs(calc.sin(i * 1.7 + 0.4)), w: 3.4pt)
  }

  // ===== 标注：P / S / E / L =====
  // P：竖线指向乳突簇
  draw.content(P(352, 58), anchor: "center", text(size: 30pt, fill: white, weight: "bold", font: "Arial")[P])
  draw.line(P(352, 74), P(352, 104), stroke: 4pt + white)
  // S：斜箭头指向眼部
  draw.content(P(482, 116), anchor: "center", text(size: 30pt, fill: white, weight: "bold", font: "Arial")[S])
  draw.line(P(498, 128), P(532, 150), stroke: 5pt + white,
    mark: (end: "stealth", scale: 0.55, fill: white))
  // E：喉部文字
  draw.content(P(620, 336), anchor: "center", text(size: 34pt, fill: white, weight: "bold", font: "Arial")[E])
  // L：舌面文字 + 右向箭头
  draw.content(P(58, 232), anchor: "center", text(size: 32pt, fill: white, weight: "bold", font: "Arial")[L])
  draw.line(P(86, 232), P(132, 232), stroke: 5pt + white,
    mark: (end: "stealth", scale: 0.55, fill: white))

  // ===== 左下角：放大倍数、比例尺、署名 =====
  draw.content(P(44, 462), anchor: "west", text(size: 17pt, fill: white, font: "Arial")[Magn])
  draw.content(P(44, 488), anchor: "west", text(size: 17pt, fill: white, font: "Arial")[120x])
  // 比例尺：200 µm
  draw.line(P(120, 470), P(258, 470), stroke: 3.2pt + white)
  draw.line(P(120, 464), P(120, 476), stroke: 3.2pt + white)
  draw.line(P(258, 464), P(258, 476), stroke: 3.2pt + white)
  draw.content(P(276, 468), anchor: "west", text(size: 17pt, fill: white, font: "Arial")[200 µm])
  draw.content(P(118, 488), anchor: "west", text(size: 15pt, fill: white, font: "Arial")[E. Perez])
})
