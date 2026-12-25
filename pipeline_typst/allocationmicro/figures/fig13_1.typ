// fig13_1：老年男士黑白半身肖像（CeTZ 示意重绘）
// 原图 550×774 px；白发、深色礼服、白立领与胸前星形勋章按原图位置绘制，连续调照片以灰阶色块近似。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 9cm, height: 12.6655cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en")
#let W = 550
#let H = 774
#let u = 9 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  // 灰白渐变底（上部较亮、两侧略暗）
  draw.rect(P(0, 0), P(W, H), fill: rgb(246, 246, 246), stroke: none)
  draw.circle(P(120, 300), radius: 110 * u, fill: rgb(224, 224, 224), stroke: none)
  draw.circle(P(450, 340), radius: 105 * u, fill: rgb(226, 226, 226), stroke: none)

  // ── 深色礼服 ──
  draw.line(P(10, 610), P(110, 520), P(210, 465), P(300, 520), P(400, 450), P(520, 520), P(550, 590), P(550, 774), P(0, 774), fill: rgb(52, 52, 54), stroke: none, close: true)
  // 左肩亮面
  draw.line(P(14, 612), P(112, 524), P(180, 480), P(190, 560), P(90, 680), P(20, 720), fill: rgb(68, 68, 70), stroke: none, close: true)
  // 右肩亮面
  draw.line(P(400, 452), P(500, 516), P(540, 590), P(510, 660), P(420, 540), fill: rgb(64, 64, 66), stroke: none, close: true)
  // 翻领折线
  draw.line(P(120, 560), P(215, 640), P(230, 774), stroke: 1.4pt + rgb(28, 28, 30))
  draw.line(P(390, 520), P(330, 620), P(330, 774), stroke: 1.4pt + rgb(28, 28, 30))

  // ── 白色立领 ──
  draw.line(P(212, 440), P(300, 520), P(404, 440), P(404, 540), P(300, 620), P(212, 540), fill: rgb(236, 236, 234), stroke: none, close: true)
  // 领口阴影
  draw.line(P(212, 440), P(250, 500), P(300, 540), P(360, 500), P(404, 440), stroke: 1pt + rgb(170, 170, 168))
  // 领下灰色领巾
  draw.line(P(242, 505), P(300, 555), P(360, 500), P(372, 590), P(300, 640), P(236, 580), fill: rgb(170, 170, 168), stroke: none, close: true)
  for i in range(5) {
    draw.line(P(250 + i * 12, 520 + i * 4), P(264 + i * 12, 622 + i * 4), stroke: 0.6pt + rgb(130, 130, 128))
  }
  // 前襟白衬衫
  draw.line(P(280, 620), P(330, 610), P(340, 774), P(250, 774), fill: rgb(226, 226, 224), stroke: none, close: true)

  // ── 星形勋章（左胸）──
  let star-cx = 190
  let star-cy = 688
  for (r, n, rot) in ((40, 8, 0), (28, 8, 22.5)) {
    for k in range(n) {
      let a = rot + k * 360 / n
      let x1 = star-cx + r * calc.cos(a * 1deg)
      let y1 = star-cy + r * calc.sin(a * 1deg)
      let x2 = star-cx + r * 0.5 * calc.cos((a + 22.5) * 1deg)
      let y2 = star-cy + r * 0.5 * calc.sin((a + 22.5) * 1deg)
      draw.line(P(star-cx, star-cy), P(x1, y1), P(x2, y2), fill: rgb(232, 232, 228), stroke: 1pt + rgb(150, 150, 148), close: true)
    }
  }
  draw.circle(P(star-cx, star-cy), radius: 8 * u, fill: rgb(190, 190, 186), stroke: 0.8pt + rgb(120, 120, 118))

  // ── 头发（短白发，贴头）──
  draw.circle(P(300, 140), radius: (150 * u, 100 * u), fill: rgb(188, 188, 186), stroke: none)
  draw.circle(P(170, 220), radius: (45 * u, 60 * u), fill: rgb(176, 176, 174), stroke: none)
  draw.circle(P(430, 210), radius: (42 * u, 56 * u), fill: rgb(172, 172, 170), stroke: none)
  // 发丝亮纹
  for i in range(14) {
    let t = i / 13
    draw.line(P(180 + 250 * t, 124 + 10 * calc.sin(t * 5)), P(200 + 250 * t, 86), stroke: 1.8pt + rgb(224, 224, 222))
  }

  // ── 面部 ──
  draw.circle(P(300, 290), radius: (148 * u, 186 * u), fill: rgb(200, 200, 198), stroke: none)
  // 额头高光
  draw.circle(P(300, 190), radius: (108 * u, 56 * u), fill: rgb(222, 222, 220), stroke: none)
  // 两颊与下颌阴影
  draw.circle(P(190, 330), radius: (40 * u, 80 * u), fill: rgb(176, 176, 174), stroke: none)
  draw.circle(P(410, 330), radius: (38 * u, 80 * u), fill: rgb(168, 168, 166), stroke: none)
  draw.circle(P(300, 410), radius: (96 * u, 60 * u), fill: rgb(184, 184, 182), stroke: none)
  // 耳
  draw.circle(P(154, 290), radius: (18 * u, 38 * u), fill: rgb(176, 176, 174), stroke: none)
  draw.circle(P(448, 280), radius: (16 * u, 36 * u), fill: rgb(168, 168, 166), stroke: none)

  // ── 眉眼 ──
  draw.line(P(214, 256), P(252, 244), P(290, 252), stroke: 3pt + rgb(140, 140, 138))
  draw.line(P(312, 250), P(350, 242), P(386, 254), stroke: 3pt + rgb(136, 136, 134))
  draw.circle(P(252, 284), radius: (26 * u, 12 * u), fill: rgb(160, 160, 158), stroke: none)
  draw.circle(P(350, 280), radius: (26 * u, 12 * u), fill: rgb(156, 156, 154), stroke: none)
  draw.circle(P(252, 284), radius: (10 * u, 8 * u), fill: rgb(84, 84, 82), stroke: none)
  draw.circle(P(350, 280), radius: (10 * u, 8 * u), fill: rgb(80, 80, 78), stroke: none)

  // 鼻
  draw.line(P(302, 270), P(306, 330), P(292, 356), stroke: 1.5pt + rgb(150, 150, 148))
  draw.circle(P(284, 356), radius: (9 * u, 6 * u), fill: rgb(130, 130, 128), stroke: none)
  draw.circle(P(314, 356), radius: (9 * u, 6 * u), fill: rgb(130, 130, 128), stroke: none)

  // 嘴与法令纹
  draw.line(P(254, 400), P(292, 408), P(330, 404), P(354, 394), stroke: 2.2pt + rgb(108, 108, 106))
  draw.line(P(262, 346), P(246, 386), P(262, 418), stroke: 1pt + rgb(162, 162, 160))
  draw.line(P(346, 342), P(364, 384), P(348, 418), stroke: 1pt + rgb(156, 156, 154))
  // 下巴
  draw.line(P(276, 446), P(304, 456), P(332, 444), stroke: 1.2pt + rgb(156, 156, 154))
})
