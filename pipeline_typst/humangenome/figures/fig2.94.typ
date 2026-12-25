// =====================================================================
// 图 2.94 —— 黑白历史照片：因纽特男子坐在皮划艇（kayak）中，手持木桨
// 回望镜头；身穿毛皮连帽大衣；艇舷上放着长刀/鱼叉。画面外侧有黑色
// 胶片边框（圆角、右侧带刻痕）。
// 原图：figures/fig2.94.png（640×512 px）
// 说明：照片以灰阶色块矢量示意近似，保留构图、桨与人物姿态、胶片边框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 640
#let H = 512
#let u = 13.0 / W
#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f4f4f4"), stroke: none)

  // ---------- 黑色胶片边框 ----------
  draw.rect(P(16, 8), P(632, 502), fill: none, stroke: 9pt + rgb("#141414"))
  draw.rect(P(30, 26), P(612, 486), fill: rgb("#d9d8d5"), stroke: 1.6pt + rgb("#1c1c1c"))
  // 右侧胶片齿孔/刻痕
  for i in range(0, 3) {
    draw.line(P(613, 210 + i * 14), P(627, 212 + i * 14), stroke: 1.4pt + rgb("#e8e8e8"))
  }

  // ---------- 天空（强曝光，灰白渐变） ----------
  draw.line(P(34, 30), P(608, 30), P(608, 340), P(34, 340), close: true, fill: rgb("#c9c9c8"), stroke: none)
  for i in range(0, 7) {
    let t = i / 7
    draw.rect(P(34, 30 + t * 250), P(608, 60 + t * 250), fill: rgb("#dcdcda").transparentize(t * 45%), stroke: none)
  }
  draw.circle(P(500, 90), radius: 110 * u, fill: rgb("#e7e7e5").transparentize(35%), stroke: none)

  // ---------- 远山/海平线 ----------
  draw.line(P(34, 330), P(220, 318), P(420, 322), P(608, 315), P(608, 346), P(34, 356), close: true, fill: rgb("#a9a9a7"), stroke: none)

  // ---------- 皮划艇 ----------
  // 艇身（斜向横贯画面下方，左高右低）
  draw.line(P(36, 330), P(180, 322), P(360, 348), P(560, 366), P(606, 380), P(602, 432), P(470, 438), P(300, 424), P(150, 428), P(36, 414), close: true, fill: rgb("#9a9892"), stroke: 0.8pt + rgb("#5a5852"))
  // 艇舷上缘与蒙皮质感
  draw.line(P(36, 344), P(210, 336), P(410, 362), P(606, 384), stroke: 4pt + rgb("#6f6b62"))
  // 艇身斑点/磨损
  for (x, y, rx, ry) in ((90, 380, 20, 6), (150, 400, 24, 5), (250, 396, 26, 6), (420, 408, 30, 7), (520, 410, 26, 6), (120, 350, 18, 4)) {
    draw.circle(P(x, y), radius: (rx * u, ry * u), fill: rgb("#b8b5ac").transparentize(45%), stroke: none)
  }
  // 座舱开口（深色椭圆弧）
  draw.circle(P(284, 340), radius: (74 * u, 26 * u), fill: rgb("#2c2b28"), stroke: 1.2pt + rgb("#1e1d1b"))
  draw.line(P(214, 336), P(222, 316), P(300, 306), P(356, 322), P(356, 350), stroke: 2pt + rgb("#4a4740"))

  // 艇舷上的刀/鱼叉（横向木柄与刀鞘）
  draw.line(P(52, 356), P(150, 352), P(196, 360), P(190, 370), P(120, 370), P(54, 366), close: true, fill: rgb("#c2b9a3"), stroke: 0.6pt + rgb("#5a5448"))
  draw.line(P(66, 364), P(80, 380), stroke: 1.8pt + rgb("#3a352c"))
  draw.line(P(150, 360), P(178, 372), stroke: 1.4pt + rgb("#5a5448"))

  // ---------- 划桨（斜向长杆） ----------
  draw.line(P(152, 156), P(256, 274), P(340, 396), stroke: 6pt + rgb("#6a5f4c"))
  draw.line(P(152, 156), P(256, 274), P(340, 396), stroke: 1.0pt + rgb("#3a3328"))
  // 桨叶上端
  draw.line(P(140, 146), P(154, 154), P(150, 166), P(136, 156), close: true, fill: rgb("#8a7a5c"), stroke: 0.5pt + rgb("#3a3328"))

  // ---------- 人物（毛皮连帽大衣，侧身回望） ----------
  // 大衣（浅灰，宽大）
  draw.line(P(294, 170), P(360, 190), P(456, 236), P(506, 300), P(528, 372), P(516, 428), P(450, 436), P(384, 412), P(334, 372), P(310, 320), P(296, 254), close: true, fill: rgb("#c9c5ba"), stroke: 0.8pt + rgb("#7a7568"))
  // 毛皮纹理
  for i in range(0, 16) {
    let xx = 330 + calc.rem(i * 37, 160)
    let yy = 230 + calc.rem(i * 53, 170)
    draw.line(P(xx, yy), P(xx + 14, yy + 8), stroke: 0.8pt + rgb("#a39e90"))
    draw.line(P(xx + 14, yy + 8), P(xx + 26, yy + 4), stroke: 0.8pt + rgb("#a39e90"))
  }
  // 帽兜（毛边）
  draw.line(P(300, 186), P(314, 154), P(358, 148), P(404, 170), P(420, 208), P(402, 240), P(350, 250), P(310, 230), close: true, fill: rgb("#d2cec2"), stroke: 0.8pt + rgb("#7a7568"))
  // 帽内脸部（较暗）
  draw.line(P(330, 186), P(360, 176), P(392, 190), P(396, 226), P(374, 250), P(344, 246), P(326, 222), close: true, fill: rgb("#6f6658"), stroke: 0.6pt + rgb("#3f3a30"))
  // 五官（阴影与高光）
  draw.line(P(336, 200), P(352, 198), stroke: 2pt + rgb("#3a352c"))
  draw.line(P(364, 198), P(382, 202), stroke: 2pt + rgb("#3a352c"))
  draw.line(P(356, 202), P(356, 224), P(350, 230), stroke: 1.4pt + rgb("#3a352c"))
  draw.line(P(344, 236), P(360, 240), P(376, 236), stroke: 1.2pt + rgb("#3a352c"))
  // 鬓发（深色）
  draw.line(P(322, 190), P(336, 182), P(348, 198), P(350, 230), P(336, 244), stroke: 4pt + rgb("#2e2a22"))
  draw.line(P(388, 188), P(400, 204), P(398, 234), P(382, 246), stroke: 4pt + rgb("#2e2a22"))
  // 手（握桨，深色手套）
  draw.line(P(280, 260), P(312, 254), P(326, 274), P(308, 292), P(284, 286), close: true, fill: rgb("#3a342a"), stroke: 0.6pt + rgb("#1e1a14"))
  draw.line(P(300, 330), P(330, 340), P(336, 368), P(310, 374), P(292, 356), close: true, fill: rgb("#3a342a"), stroke: 0.6pt + rgb("#1e1a14"))

  // 前景艇影
  draw.line(P(360, 440), P(600, 436), P(600, 450), P(380, 452), close: true, fill: rgb("#6f6d68").transparentize(45%), stroke: none)
})
