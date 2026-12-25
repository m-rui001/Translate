// fig9_1：老人手捧《CAPITALISM'S CRISES》阅读的黑白照片（CeTZ 示意重绘）
// 原图 596×684 px；背景墙与木门、人物白发眼镜、刺绣领口上衣、摊开的书与手部按原图位置绘制。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 11cm, height: 12.6242cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en")
#let W = 596
#let H = 684
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  // 白色底板
  draw.rect(P(0, 0), P(W, H), fill: rgb(236, 236, 236), stroke: none)

  // ── 背景：左墙、木门、右墙 ──
  draw.rect(P(0, 0), P(130, H), fill: rgb(238, 238, 238), stroke: none)
  draw.rect(P(130, 0), P(188, 330), fill: rgb(78, 78, 78), stroke: none)
  draw.rect(P(188, 0), P(440, 330), fill: rgb(108, 108, 108), stroke: none)
  // 门板内框
  draw.rect(P(210, 20), P(400, 300), fill: rgb(92, 92, 92), stroke: 3pt + rgb(70, 70, 70))
  draw.rect(P(242, 60), P(370, 280), fill: rgb(84, 84, 84), stroke: none)
  // 门把手
  draw.circle(P(200, 290), radius: 9 * u, fill: rgb(180, 180, 180), stroke: 1.5pt + rgb(70, 70, 70))
  // 右墙
  draw.rect(P(440, 0), P(W, 360), fill: rgb(196, 196, 196), stroke: none)
  // 左侧门框边
  draw.rect(P(130, 0), P(152, 340), fill: rgb(60, 60, 60), stroke: none)
  // 左下角深色衣角
  draw.line(P(0, 300), P(70, 300), P(100, 400), P(60, 520), P(0, 540), fill: rgb(44, 44, 44), stroke: none, close: true)

  // ── 人物上衣（深灰、宽肩）──
  draw.line(P(10, 520), P(100, 420), P(190, 330), P(300, 300), P(470, 300), P(540, 360), P(596, 480), P(596, 684), P(0, 684), P(0, 580), fill: rgb(64, 64, 64), stroke: none, close: true)
  // 肩部高光
  draw.line(P(20, 520), P(110, 425), P(190, 340), P(230, 350), P(120, 470), P(40, 590), fill: rgb(90, 90, 90), stroke: none, close: true)
  draw.line(P(465, 300), P(540, 360), P(590, 470), P(560, 520), P(490, 400), fill: rgb(86, 86, 86), stroke: none, close: true)

  // 领口刺绣（V 形两条白色花纹带）
  let vee = ((266, 298), (300, 420), (452, 298))
  for (dx, dy) in ((0, 0), (-9, 14), (9, -10), (-18, 28)) {
    draw.line(P(vee.at(0).at(0) + dx, vee.at(0).at(1) + dy), P(300 + dx, 420 + dy), P(vee.at(2).at(0) + dx, vee.at(2).at(1) + dy), stroke: 2.6pt + rgb(225, 225, 225))
  }
  // 白色小绣点
  for i in range(9) {
    let t = i / 8
    let x = 276 + 20 * t
    let y = 310 + 100 * t
    draw.circle(P(x, y), radius: 2.2 * u, fill: rgb(235, 235, 235), stroke: none)
    draw.circle(P(452 - 20 * t, 310 + 100 * t), radius: 2.2 * u, fill: rgb(235, 235, 235), stroke: none)
  }
  // 右袖口白色花纹
  draw.bezier(P(520, 600), P(545, 570), P(575, 580), P(566, 620), stroke: 3pt + rgb(232, 232, 232))
  draw.bezier(P(540, 640), P(566, 618), P(590, 636), P(582, 664), stroke: 3pt + rgb(232, 232, 232))
  draw.circle(P(556, 600), radius: 5 * u, fill: none, stroke: 2.5pt + rgb(232, 232, 232))

  // ── 头发（白发，向后梳）──
  draw.circle(P(338, 126), radius: (112 * u, 66 * u), fill: rgb(242, 242, 240), stroke: none)
  draw.circle(P(252, 210), radius: (38 * u, 60 * u), fill: rgb(234, 234, 232), stroke: none)
  draw.circle(P(442, 190), radius: (30 * u, 56 * u), fill: rgb(228, 228, 226), stroke: none)
  // 发丝灰纹
  for i in range(10) {
    let t = i / 9
    draw.line(P(258 + 170 * t, 96 + 14 * calc.sin(t * 4)), P(268 + 170 * t, 140), stroke: 1pt + rgb(210, 210, 208))
  }

  // ── 面部 ──
  draw.circle(P(350, 232), radius: (82 * u, 96 * u), fill: rgb(176, 176, 174), stroke: none)
  // 额头皱纹
  for i in range(4) {
    draw.line(P(300 + i * 4, 160 + i * 12), P(350, 156 + i * 12), P(402 - i * 4, 162 + i * 12), stroke: 1pt + rgb(130, 130, 128))
  }
  // 脸颊阴影与皱纹
  draw.line(P(286, 250), P(300, 290), P(330, 312), stroke: 1pt + rgb(124, 124, 122))
  draw.line(P(414, 250), P(400, 292), P(372, 314), stroke: 1pt + rgb(120, 120, 118))
  draw.line(P(344, 300), P(350, 316), P(360, 298), stroke: 1.2pt + rgb(110, 110, 108))
  draw.line(P(326, 330), P(350, 338), P(376, 330), stroke: 1.4pt + rgb(100, 100, 98))

  // ── 眼镜（细框椭圆双镜片）──
  draw.circle(P(308, 238), radius: (34 * u, 17 * u), fill: none, stroke: 1.8pt + rgb(92, 92, 92))
  draw.circle(P(392, 238), radius: (34 * u, 17 * u), fill: none, stroke: 1.8pt + rgb(92, 92, 92))
  draw.line(P(342, 238), P(358, 236), stroke: 1.8pt + rgb(92, 92, 92))
  draw.line(P(274, 232), P(250, 224), stroke: 1.4pt + rgb(92, 92, 92))
  draw.line(P(426, 232), P(446, 228), stroke: 1.4pt + rgb(92, 92, 92))
  // 镜片后的眼睛（下垂）
  draw.line(P(288, 244), P(306, 248), P(324, 242), stroke: 2pt + rgb(52, 52, 50))
  draw.line(P(376, 242), P(392, 248), P(410, 244), stroke: 2pt + rgb(52, 52, 50))

  // ── 摊开的书 ──
  // 左页（水平摊开）
  draw.line(P(0, 566), P(118, 522), P(282, 520), P(286, 684), P(0, 684), fill: rgb(240, 240, 238), stroke: 1.2pt + rgb(140, 140, 138), close: true)
  // 左页折影与页面阴影
  draw.line(P(0, 566), P(118, 522), P(282, 520), P(280, 540), P(0, 590), fill: rgb(216, 216, 214), stroke: none, close: true)
  // 左页文字行（细灰线示意密集印刷文字）
  for i in range(8) {
    let y = 578 + i * 12
    draw.line(P(34, y), P(268, y - 10), stroke: 0.5pt + rgb(120, 120, 118))
  }
  // 右页（竖立封面）
  draw.line(P(282, 520), P(330, 360), P(410, 338), P(430, 520), P(420, 580), P(280, 684), fill: rgb(242, 242, 240), stroke: 1.2pt + rgb(130, 130, 128), close: true)
  // 封面文字（倾斜排列）
  let cover = (
    (302, 506, "资本主义的", -36),
    (336, 542, "危机", -36),
  )
  for (x, y, s, ang) in cover {
    draw.content(P(x, y), anchor: "center", text(size: 8.2pt, weight: "bold", fill: rgb(40, 40, 40), rotate(ang * 1deg, reflow: true, s)))
  }
  // 书脊暗线
  draw.line(P(280, 518), P(286, 684), stroke: 2pt + rgb(170, 170, 168))

  // ── 手部（左页下方的手与右下方握书的手指）──
  // 左下角手
  draw.line(P(0, 606), P(42, 600), P(48, 684), P(0, 684), fill: rgb(188, 188, 186), stroke: 1pt + rgb(120, 120, 118), close: true)
  for i in range(4) {
    draw.line(P(4 + i * 10, 612), P(6 + i * 10, 660), stroke: 1pt + rgb(130, 130, 128))
  }
  // 右下握书的手
  draw.line(P(206, 616), P(360, 590), P(420, 600), P(470, 640), P(460, 684), P(220, 684), fill: rgb(172, 172, 170), stroke: 1pt + rgb(110, 110, 108), close: true)
  for i in range(4) {
    draw.line(P(230 + i * 40, 626), P(232 + i * 40, 678), stroke: 1.6pt + rgb(112, 112, 110))
  }
  // 手腕/袖口
  draw.line(P(420, 610), P(520, 592), P(560, 650), P(500, 684), P(440, 684), fill: rgb(192, 192, 190), stroke: none, close: true)
  draw.line(P(470, 600), P(490, 660), stroke: 1.4pt + rgb(90, 90, 88))
})
