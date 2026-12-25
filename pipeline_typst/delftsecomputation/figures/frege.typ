// frege：弗雷格半身肖像（CeTZ 示意重绘）
// 原图 458×619 px，暖灰色老照片；人物（谢顶短发、浓密大胡须、深色礼服与白衬衫）按原图比例用灰阶色块近似。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 9cm, height: 12.1657cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en")
#let W = 458
#let H = 619
#let u = 9 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  // 暖灰底色
  draw.rect(P(0, 0), P(W, H), fill: rgb(244, 241, 234), stroke: none)

  // ── 礼服外套（深灰）──
  draw.line(P(20, 420), P(115, 353), P(215, 360), P(318, 380), P(425, 372), P(452, 470), P(440, 610), P(30, 610), fill: rgb(58, 58, 60), stroke: none, close: true)
  // 左肩与翻领高光
  draw.line(P(55, 420), P(120, 360), P(160, 385), P(140, 480), P(90, 520), fill: rgb(74, 74, 76), stroke: none, close: true)
  // 外套中心暗部
  draw.line(P(150, 470), P(330, 450), P(360, 610), P(150, 610), fill: rgb(46, 46, 48), stroke: none, close: true)

  // ── 白衬衫前襟 ──
  draw.line(P(205, 425), P(290, 440), P(280, 610), P(170, 610), fill: rgb(232, 230, 224), stroke: none, close: true)
  // 衬衫浅阴影
  draw.line(P(205, 440), P(228, 450), P(215, 610), P(178, 610), fill: rgb(205, 203, 198), stroke: none, close: true)

  // ── 颈部（被胡须遮住一部分）──
  draw.line(P(175, 300), P(275, 300), P(290, 430), P(175, 430), fill: rgb(150, 148, 144), stroke: none, close: true)

  // ── 头发（谢顶、两侧短发）──
  draw.circle(P(225, 152), radius: (88 * u, 52 * u), fill: rgb(72, 70, 68), stroke: none)
  draw.circle(P(150, 190), radius: (34 * u, 46 * u), fill: rgb(64, 62, 60), stroke: none)
  draw.circle(P(298, 185), radius: (28 * u, 42 * u), fill: rgb(66, 64, 62), stroke: none)
  // 头顶稀疏发旋
  draw.line(P(175, 112), P(225, 100), P(275, 110), stroke: 3pt + rgb(112, 110, 106))

  // ── 面部 ──
  draw.circle(P(226, 212), radius: (64 * u, 84 * u), fill: rgb(196, 192, 186), stroke: none)
  // 额头高光
  draw.circle(P(228, 168), radius: (44 * u, 26 * u), fill: rgb(216, 212, 206), stroke: none)
  // 左耳
  draw.circle(P(160, 238), radius: (10 * u, 18 * u), fill: rgb(178, 174, 168), stroke: none)
  // 右侧脸暗部
  draw.circle(P(280, 225), radius: (14 * u, 46 * u), fill: rgb(170, 166, 160), stroke: none)
  // 眉
  draw.line(P(190, 202), P(214, 196), P(232, 200), stroke: 1.8pt + rgb(80, 78, 76))
  draw.line(P(246, 200), P(266, 196), P(286, 202), stroke: 1.8pt + rgb(80, 78, 76))
  // 眼窝与眼睛
  draw.circle(P(208, 213), radius: (14 * u, 8 * u), fill: rgb(120, 116, 112), stroke: none)
  draw.circle(P(262, 212), radius: (14 * u, 8 * u), fill: rgb(118, 114, 110), stroke: none)
  draw.circle(P(208, 213), radius: (6 * u, 5 * u), fill: rgb(58, 56, 54), stroke: none)
  draw.circle(P(262, 212), radius: (6 * u, 5 * u), fill: rgb(56, 54, 52), stroke: none)
  // 鼻梁与鼻翼
  draw.line(P(236, 205), P(232, 240), P(240, 252), stroke: 1.3pt + rgb(160, 156, 150))
  draw.line(P(222, 252), P(236, 258), P(250, 252), stroke: 1.4pt + rgb(110, 106, 102))

  // ── 大胡须（浓密、向两侧展开）──
  draw.circle(P(232, 312), radius: (78 * u, 62 * u), fill: rgb(66, 64, 62), stroke: none)
  draw.circle(P(178, 330), radius: (40 * u, 52 * u), fill: rgb(60, 58, 56), stroke: none)
  draw.circle(P(286, 330), radius: (42 * u, 54 * u), fill: rgb(62, 60, 58), stroke: none)
  draw.circle(P(232, 380), radius: (62 * u, 46 * u), fill: rgb(52, 50, 48), stroke: none)
  // 八字胡与胡须纹理
  for i in range(26) {
    let t = i / 25
    let x = 170 + 130 * t
    let y = 285 + 10 * calc.sin(t * 6)
    draw.line(P(x, y), P(x + 4, y + 26), stroke: 1.1pt + rgb(104, 100, 96))
  }
  for i in range(30) {
    let x = 168 + i * 4.6
    let y = 330 + calc.rem(i * 13, 30)
    draw.line(P(x, y), P(x - 2, y + 30), stroke: 0.9pt + rgb(88, 85, 82))
  }
  // 上唇小胡子（灰色）
  draw.line(P(204, 272), P(232, 266), P(262, 272), stroke: 2.4pt + rgb(112, 108, 104))
})
