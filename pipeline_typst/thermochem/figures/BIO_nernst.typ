// BIO_nernst：能斯特（Walther Nernst）黑白肖像（CeTZ 示意重绘）
// 原图 352×480 px；人物中分短发、圆框夹鼻眼镜（含垂绳）、浓密八字胡、深色礼服与浅色领结按原图位置绘制。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 8cm, height: 10.9091cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en")
#let W = 352
#let H = 480
#let u = 8 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  // 灰白底
  draw.rect(P(0, 0), P(W, H), fill: rgb(246, 246, 246), stroke: none)

  // ── 深色礼服 ──
  draw.line(P(0, 370), P(40, 320), P(120, 300), P(180, 340), P(250, 300), P(320, 315), P(352, 350), P(352, 480), P(0, 480), fill: rgb(46, 46, 48), stroke: none, close: true)
  // 左右翻领与肩部灰阶
  draw.line(P(0, 372), P(42, 322), P(96, 340), P(140, 400), P(96, 470), P(0, 470), fill: rgb(62, 62, 64), stroke: none, close: true)
  draw.line(P(250, 305), P(318, 316), P(352, 352), P(352, 470), P(230, 470), P(240, 380), fill: rgb(56, 56, 58), stroke: none, close: true)
  // 翻领折线
  draw.line(P(70, 330), P(120, 390), P(100, 460), stroke: 1.3pt + rgb(28, 28, 30))
  draw.line(P(275, 315), P(240, 390), P(262, 460), stroke: 1.3pt + rgb(28, 28, 30))

  // ── 白色衬衫领与领结 ──
  draw.line(P(115, 268), P(180, 320), P(240, 268), P(250, 360), P(190, 440), P(120, 400), fill: rgb(228, 228, 226), stroke: none, close: true)
  // 领结（网格纹浅灰）
  draw.line(P(150, 330), P(190, 316), P(212, 340), P(196, 420), P(160, 400), fill: rgb(206, 206, 204), stroke: none, close: true)
  for i in range(6) {
    draw.line(P(152 + i * 8, 332 - i * 2), P(160 + i * 8, 404 - i * 4), stroke: 0.55pt + rgb(150, 150, 148))
    draw.line(P(150, 344 + i * 10), P(206, 330 + i * 10), stroke: 0.55pt + rgb(150, 150, 148))
  }
  // 衣领阴影线
  draw.line(P(118, 268), P(150, 320), P(190, 340), stroke: 1pt + rgb(120, 120, 118))
  draw.line(P(242, 268), P(212, 320), P(190, 340), stroke: 1pt + rgb(120, 120, 118))

  // ── 颈部 ──
  draw.line(P(140, 245), P(240, 245), P(235, 330), P(150, 330), fill: rgb(170, 168, 164), stroke: none, close: true)
  draw.line(P(150, 280), P(230, 286), stroke: 1.4pt + rgb(140, 138, 134))

  // ── 头发（中分、贴头）──
  draw.circle(P(186, 92), radius: (96 * u, 52 * u), fill: rgb(74, 72, 70), stroke: none)
  draw.circle(P(126, 128), radius: (36 * u, 44 * u), fill: rgb(62, 60, 58), stroke: none)
  draw.circle(P(252, 122), radius: (30 * u, 42 * u), fill: rgb(68, 66, 64), stroke: none)
  // 中分发缝
  draw.line(P(184, 42), P(180, 92), stroke: 2pt + rgb(160, 158, 154))

  // ── 面部 ──
  draw.circle(P(188, 175), radius: (66 * u, 88 * u), fill: rgb(196, 194, 190), stroke: none)
  // 额头高光
  draw.circle(P(188, 128), radius: (50 * u, 30 * u), fill: rgb(220, 218, 214), stroke: none)
  // 左耳
  draw.circle(P(120, 188), radius: (11 * u, 20 * u), fill: rgb(176, 174, 170), stroke: none)
  // 脸侧阴影
  draw.circle(P(244, 190), radius: (14 * u, 48 * u), fill: rgb(164, 162, 158), stroke: none)
  // 额头皱纹
  draw.line(P(158, 122), P(188, 118), P(218, 122), stroke: 0.8pt + rgb(168, 166, 162))

  // ── 眉毛 ──
  draw.line(P(152, 162), P(176, 156), P(198, 162), stroke: 2.4pt + rgb(72, 70, 68))
  draw.line(P(218, 160), P(240, 154), P(262, 160), stroke: 2.4pt + rgb(72, 70, 68))

  // ── 夹鼻眼镜（双圆镜片 + 鼻梁架 + 垂绳）──
  draw.circle(P(177, 176), radius: (20 * u, 18 * u), fill: rgb(230, 230, 230).transparentize(40%), stroke: 1.6pt + rgb(70, 70, 72))
  draw.circle(P(250, 172), radius: (20 * u, 18 * u), fill: rgb(230, 230, 230).transparentize(40%), stroke: 1.6pt + rgb(70, 70, 72))
  draw.line(P(197, 174), P(208, 170), P(230, 172), stroke: 1.4pt + rgb(70, 70, 72))
  // 镜片后眼睛
  draw.circle(P(177, 177), radius: (7 * u, 5 * u), fill: rgb(70, 68, 66), stroke: none)
  draw.circle(P(250, 173), radius: (7 * u, 5 * u), fill: rgb(70, 68, 66), stroke: none)
  // 眼镜垂绳（自左镜框垂至胸前打结）
  draw.bezier(P(158, 190), P(150, 260), P(162, 340), P(172, 400), stroke: 1.2pt + rgb(60, 60, 62))
  draw.bezier(P(172, 400), P(176, 420), P(186, 400), P(178, 378), stroke: 1.2pt + rgb(60, 60, 62))
  draw.line(P(168, 400), P(196, 414), stroke: 1pt + rgb(60, 60, 62))

  // ── 鼻子 ──
  draw.line(P(206, 172), P(208, 212), P(200, 226), stroke: 1.3pt + rgb(150, 148, 144))
  draw.circle(P(194, 228), radius: (7 * u, 5 * u), fill: rgb(120, 118, 114), stroke: none)
  draw.circle(P(214, 228), radius: (7 * u, 5 * u), fill: rgb(120, 118, 114), stroke: none)

  // ── 浓密八字胡（向两侧翘起）──
  draw.line(P(142, 238), P(180, 228), P(210, 226), P(240, 228), P(270, 244), P(262, 264), P(210, 260), P(158, 264), fill: rgb(42, 42, 44), stroke: none, close: true)
  for i in range(14) {
    let t = i / 13
    draw.line(P(150 + 112 * t, 240 + 6 * calc.sin(t * 3.14)), P(152 + 112 * t, 258), stroke: 0.8pt + rgb(86, 84, 82))
  }
  // 下唇小胡与下巴
  draw.line(P(180, 272), P(210, 268), P(240, 272), stroke: 2pt + rgb(78, 76, 74))
  draw.line(P(186, 292), P(210, 298), P(234, 292), stroke: 1.2pt + rgb(140, 138, 134))
})
