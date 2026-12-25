// 图 8.1 世界各地狗吠声拟声词示意地图（灰度矢量重绘，简化大陆轮廓）
#set page(width: 14cm, height: 8.42cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1013
#let H = 609
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let land = luma(245)
#let lnd = luma(120)

// 多边形闭合路径
#let poly(..args, fill: none, stroke: 0.8pt + lnd) = draw.line(..args.pos().map(((x, y)) => P(x, y)), close: true, fill: fill, stroke: stroke)

// 对话气泡 + 粗体文字
#let bubble(cx, cy, rx, ry, text-s, size: 12pt) = {
  let pts = ()
  for i in range(40) {
    let a = i * 9deg
    pts.push(P(cx + calc.cos(a) * rx, cy + calc.sin(a) * ry))
  }
  draw.line(..pts, close: true, fill: white, stroke: 2.2pt + ink)
  draw.content(P(cx, cy), anchor: "center", text(size: size, weight: "bold", fill: ink)[#text-s])
}

// 简化狗剪影
#let dog(cx, cy, s: 1.0, flip: false) = {
  let d = if flip { -1 } else { 1 }
  // 身体
  draw.line(..(P(cx - 22 * s * d, cy + 4 * s), P(cx - 14 * s * d, cy - 16 * s), P(cx + 14 * s * d, cy - 18 * s), P(cx + 32 * s * d, cy - 8 * s), P(cx + 38 * s * d, cy + 8 * s), P(cx + 20 * s * d, cy + 20 * s), P(cx - 16 * s * d, cy + 20 * s)), close: true, fill: luma(55), stroke: none)
  // 头
  draw.circle(P(cx + 34 * s * d, cy - 22 * s), radius: 14 * s * u, fill: luma(55), stroke: none)
  // 吻
  draw.line(..(P(cx + 44 * s * d, cy - 22 * s), P(cx + 62 * s * d, cy - 14 * s), P(cx + 42 * s * d, cy - 8 * s)), close: true, fill: luma(55), stroke: none)
  // 耳
  draw.line(..(P(cx + 26 * s * d, cy - 32 * s), P(cx + 20 * s * d, cy - 48 * s), P(cx + 38 * s * d, cy - 34 * s)), close: true, fill: luma(40), stroke: none)
  // 腿
  for k in range(3) {
    draw.line(P(cx + (-14 + k * 16) * s * d, cy + 18 * s), P(cx + (-16 + k * 16) * s * d, cy + 40 * s), stroke: 4.2pt + luma(50))
  }
  // 竖耳狗（另一种，用于西班牙/日本等）
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 简化大陆轮廓 =====
  // 北美洲
  poly((42, 112), (100, 90), (170, 96), (210, 110), (230, 150), (214, 200), (180, 240), (160, 300), (180, 360), (200, 440), (170, 452), (130, 420), (95, 350), (55, 300), (20, 240), (10, 180), (26, 140))
  // 格陵兰
  poly((250, 60), (320, 48), (356, 86), (320, 140), (270, 130), (244, 100))
  // 南美洲
  poly((230, 380), (290, 356), (320, 380), (330, 420), (316, 470), (286, 540), (262, 580), (246, 560), (270, 500), (236, 440))
  // 欧洲
  poly((392, 92), (470, 80), (520, 100), (512, 150), (470, 180), (430, 200), (400, 180), (386, 140))
  // 非洲
  poly((420, 220), (500, 210), (560, 240), (590, 300), (580, 360), (540, 430), (500, 470), (470, 440), (480, 370), (450, 320), (430, 280))
  // 亚洲
  poly((520, 120), (600, 70), (700, 60), (790, 80), (840, 120), (870, 180), (850, 240), (800, 280), (740, 300), (700, 340), (650, 320), (600, 280), (560, 240), (530, 190))
  // 俄罗斯北部
  poly((530, 110), (620, 56), (720, 60), (700, 120), (640, 150), (560, 160))
  // 印度
  poly((700, 300), (760, 300), (750, 360), (720, 390), (700, 360))
  // 东南亚/印尼
  poly((780, 340), (860, 320), (900, 350), (880, 400), (820, 390), (790, 380))
  // 澳大利亚
  poly((810, 460), (880, 440), (920, 470), (910, 520), (850, 530), (810, 500))
  // 日本
  poly((880, 230), (900, 210), (915, 240), (925, 290), (905, 310), (890, 280))

  // 国家/地区中文标签
  let lab(x, y, s, anchor: "center") = draw.content(P(x, y), anchor: anchor, text(size: 9.4pt, fill: ink)[#s])
  lab(120, 150, "北美洲")
  lab(400, 222, "西班牙")
  lab(535, 170, "法国")
  lab(640, 110, "俄罗斯")
  lab(730, 340, "印度尼西亚")
  lab(895, 300, "日本")
  lab(420, 350, "尼日利亚")
  lab(230, 410, "巴西")
  // 巴西旁边黑色海豹状图案（原图黑色涂鸦）
  draw.line(..(P(250, 360), P(272, 348), P(300, 352), P(318, 366), P(300, 372), P(266, 372)), close: true, fill: luma(25), stroke: none)
  draw.line(P(300, 366), P(340, 362), stroke: 2.4pt + luma(35))

  // 狗剪影
  dog(170, 225, s: 1.0)
  dog(435, 190, s: 0.85, flip: true)
  dog(420, 290, s: 0.9, flip: true)
  dog(690, 315, s: 1.0)
  dog(875, 265, s: 0.8, flip: true)

  // 气泡与拟声词
  bubble(315, 66, 125, 28, "GUAU GUAU", size: 15pt)
  bubble(560, 100, 80, 24, "OUAF OUAF", size: 15pt)
  bubble(768, 92, 115, 28, "GAHF GAHF", size: 15pt)
  bubble(275, 148, 118, 28, "BOW WOW", size: 15pt)
  bubble(240, 282, 108, 26, "WAI WAI", size: 15pt)
  bubble(534, 236, 86, 26, "GUK GUK", size: 15pt)
  bubble(765, 194, 105, 27, "WAN WAN", size: 15pt)

  // 气泡引线
  draw.line(P(255, 172), P(190, 208), stroke: 3pt + ink)
  draw.line(P(232, 260), P(195, 250), stroke: 2.4pt + ink)
  draw.line(P(488, 216), P(448, 232), stroke: 2.4pt + ink)
  draw.line(P(518, 104), P(456, 150), stroke: 3pt + ink)
  draw.line(P(500, 122), P(430, 150), stroke: 3pt + ink)
  draw.line(P(840, 118), P(890, 222), stroke: 2.6pt + ink)
  draw.line(P(818, 216), P(876, 244), stroke: 3pt + ink)

  // 底部大椭圆提示框
  let bp = ()
  for i in range(40) {
    let a = i * 9deg
    bp.push(P(514 + calc.cos(a) * 198, 502 + calc.sin(a) * 74))
  }
  draw.line(..bp, close: true, fill: white, stroke: 2.2pt + ink)
  draw.content(P(514, 458), anchor: "center", text(size: 11pt, fill: ink)[试一试!])
  draw.content(P(514, 494), anchor: "center", text(size: 11pt, fill: ink)[大声说出所有词语。你认为哪些词语听起来最像])
  draw.content(P(514, 530), anchor: "center", text(size: 11pt, fill: ink)[狗的吠叫声？])
})
