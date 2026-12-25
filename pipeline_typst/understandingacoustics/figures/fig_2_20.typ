// 图 2.20：左为共振腔-放大器耦合示意；右为两位歌手的黑白照片（矢量重绘）
#set page(width: 14cm, height: 5.16cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 952
#let H = 350
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let dark = luma(30)
#let gray = luma(170)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左：共振腔与放大器示意 =====
  // 外框
  draw.rect(P(8, 8), P(222, 322), stroke: 2pt + ink)
  // 左壁两个电阻（锯齿线）
  let resistor(y0) = {
    let pts = range(0, 13).map(i => {
      let y = y0 + i * 5
      P(8 + (if i == 0 or i == 12 { 0 } else if calc.rem(i, 2) == 1 { -10 } else { 10 }), y)
    })
    draw.line(..pts, stroke: 2pt + ink)
  }
  resistor(34)
  resistor(248)
  // 右壁小孔（小矩形）
  for k in range(0, 5) {
    draw.rect(P(214, 44 + k * 22), P(230, 58 + k * 22), stroke: 1.4pt + ink)
  }
  // 内部剖面线腔体
  draw.rect(P(70, 55), P(190, 262), stroke: 1.8pt + ink)
  for k in range(0, 10) {
    for j in range(0, 4) {
      draw.line(P(78 + k * 11, 68 + j * 50), P(86 + k * 11, 74 + j * 50), stroke: 1.2pt + ink)
    }
  }
  // 腔体左侧的 L 形通道（空白区域盖住剖面线）
  draw.rect(P(70, 95), P(122, 132), fill: white, stroke: 1.8pt + ink)
  draw.rect(P(70, 195), P(122, 232), fill: white, stroke: 1.8pt + ink)
  // 三根竖直弹簧线
  for x in (88, 100, 112) {
    draw.line(P(x, 132), P(x, 195), stroke: 1.8pt + ink)
  }
  // 左侧输入管
  draw.line(P(8, 118), P(70, 118), stroke: 2pt + ink)
  draw.line(P(8, 130), P(70, 130), stroke: 2pt + ink)
  draw.line(P(8, 212), P(70, 212), stroke: 2pt + ink)
  draw.line(P(8, 224), P(70, 224), stroke: 2pt + ink)
  // 输出与反馈连线到放大器
  draw.line(P(190, 280), P(300, 280), P(300, 195), stroke: 2pt + ink)
  draw.line(P(300, 195), P(356, 195), stroke: 2pt + ink)
  // 放大器三角形
  draw.line(P(356, 168), P(356, 222), P(432, 195), close: true, stroke: 2pt + ink)
  draw.line(P(432, 195), P(470, 195), stroke: 2pt + ink)
  // 从放大器输出的反馈线回到腔体右上
  draw.line(P(432, 195), P(432, 310), P(110, 310), P(110, 262), stroke: 1.4pt + ink)

  // ===== 右：歌手照片（矢量重绘）=====
  draw.rect(P(470, 8), P(944, 342), fill: dark, stroke: 2pt + ink)
  // 左侧歌手（长发、深色上衣）
  draw.circle(P(560, 120), radius: 46 * u, fill: luma(225), stroke: 1.2pt + ink)  // 头部
  draw.line(P(520, 105), P(475, 280), P(520, 300), P(560, 180), close: true, fill: luma(60), stroke: 1pt + ink)  // 长发
  draw.line(P(542, 100), P(548, 230), P(575, 230), P(580, 100), close: true, fill: luma(70), stroke: none)  // 发
  draw.rect(P(535, 185), P(600, 340), fill: luma(55), stroke: 1pt + ink)  // 上身
  draw.circle(P(572, 115), radius: 5 * u, fill: ink, stroke: none)  // 眼睛
  // 麦克风（斜向细杆与球头）
  draw.line(P(600, 160), P(668, 118), stroke: 2.4pt + luma(220))
  draw.circle(P(672, 116), radius: 9 * u, fill: luma(200), stroke: 1pt + ink)
  // 右侧歌手（白色蓬松头发）
  draw.circle(P(700, 98), radius: 48 * u, fill: luma(235), stroke: 1.2pt + ink)  // 白色蓬发
  draw.circle(P(705, 122), radius: 30 * u, fill: luma(215), stroke: 1pt + ink)  // 面部
  draw.circle(P(716, 116), radius: 4.5 * u, fill: ink, stroke: none)
  draw.rect(P(655, 170), P(735, 340), fill: luma(150), stroke: 1pt + ink)  // 上身
  // 右侧歌手抬起的手臂
  draw.line(P(730, 185), P(810, 130), P(870, 115), P(878, 145), P(820, 170), P(740, 225), close: true, fill: luma(205), stroke: 1pt + ink)
  draw.line(P(738, 188), P(808, 128), stroke: 2pt + ink)
  // 麦克风与手
  draw.line(P(680, 150), P(675, 190), stroke: 2pt + luma(220))
  draw.ellipse(P(680, 142), radius: (10 * u, 14 * u), fill: luma(200), stroke: 1pt + ink)
  // 佩戴的珠串/饰品（小圆点）
  for k in range(0, 10) {
    draw.circle(P(690 + (k % 3) * 8, 190 + k * 12), radius: 3 * u, fill: luma(230), stroke: none)
  }
})
