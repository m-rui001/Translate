// 图 2.27 水听器校准/测量链：隔音箱内水听器 → TL 8144-X 电缆 → EC6073 输入模块 → 放大器 → 分析仪器
#set page(width: 12cm, height: 11.34cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 854
#let H = 807
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let grey = luma(150)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左侧隔音箱 =====
  draw.rect(P(22, 85), P(470, 785), fill: white, stroke: 5pt + ink)
  draw.rect(P(28, 91), P(464, 779), fill: white, stroke: 0.8pt + ink)
  draw.content(P(45, 115), anchor: "west", text(size: 13pt, fill: ink)[隔声箱])
  draw.content(P(260, 142), anchor: "west", text(size: 11pt, weight: "bold", fill: ink)[TL 8144-X])
  draw.content(P(260, 168), anchor: "west", text(size: 11pt, fill: ink)[X= m cable])
  // 顶部引线与电缆
  draw.line(P(210, 190), P(210, 232), stroke: 1.0pt + ink)
  draw.line(P(210, 190), P(562, 190), stroke: 1.0pt + ink)

  // 水听器（竖直圆柱）
  draw.line(..(P(172, 262), P(248, 262), P(248, 300), P(232, 310), P(232, 470), P(188, 470), P(188, 310), P(172, 300)), close: true, fill: white, stroke: 1.0pt + ink)
  // 顶部接头
  draw.line(..(P(192, 238), P(228, 238), P(228, 262), P(192, 262)), close: true, fill: white, stroke: 1.0pt + ink)
  draw.line(P(198, 226), P(222, 226), stroke: 1.0pt + ink)
  // 中部黑色密封圈
  draw.rect(P(184, 465), P(236, 494), fill: luma(40), stroke: 1.0pt + ink)
  draw.rect(P(186, 470), P(234, 480), fill: none, stroke: 0.6pt + white)
  // 保护笼（下部）
  draw.line(..(P(160, 494), P(260, 494), P(260, 700), P(240, 735), P(210, 748), P(180, 735), P(160, 700)), close: true, fill: none, stroke: 1.2pt + ink)
  // 笼内水听器下部
  draw.line(..(P(186, 494), P(234, 494), P(234, 620), P(210, 660), P(186, 620)), close: true, fill: white, stroke: 1.0pt + ink)
  draw.line(P(210, 500), P(210, 655), stroke: 1.0pt + ink)
  draw.line(P(198, 520), P(198, 625), stroke: 0.8pt + ink)
  draw.line(P(222, 520), P(222, 625), stroke: 0.8pt + ink)
  // 左侧粗箭头（指向水听器）
  draw.line(P(290, 350), P(390, 350), stroke: 5pt + ink)
  draw.line(..(P(290, 350), P(310, 336), P(310, 364)), close: true, fill: ink, stroke: none)
  // 型号文字
  draw.content(P(270, 310), anchor: "west", text(size: 11pt, weight: "bold", fill: ink)[TC 4014])
  draw.content(P(270, 340), anchor: "west", text(size: 11pt, weight: "bold", fill: ink)[TC 4032])
  draw.content(P(270, 370), anchor: "west", text(size: 11pt, weight: "bold", fill: ink)[TC 4042])
  draw.content(P(270, 408), anchor: "west", text(size: 11pt, fill: ink)[水听器])
  // 保护笼标注
  draw.content(P(270, 650), anchor: "west", text(size: 11pt, weight: "bold", fill: ink)[TL 8085])
  draw.content(P(270, 682), anchor: "west", text(size: 11pt, fill: ink)[保护笼])
  draw.content(P(270, 714), anchor: "west", text(size: 11pt, fill: ink)[（可选）])

  // ===== 右上：EC6073 输入模块（矢量示意） =====
  draw.content(P(580, 45), anchor: "west", text(size: 11pt, weight: "bold", fill: ink)[EC6073])
  draw.content(P(580, 74), anchor: "west", text(size: 11pt, fill: ink)[输入模块])
  // 机箱（蓝灰渐变近似）
  draw.rect(P(555, 100), P(800, 285), fill: rgb("#a8b8cc"), stroke: luma(90))
  draw.line(..(P(555, 110), P(720, 95), P(800, 110), P(800, 270), P(730, 285), P(555, 270)), close: true, fill: rgb("#b8c6d8"), stroke: 0.6pt + luma(110))
  draw.line(..(P(555, 110), P(720, 95), P(720, 250), P(555, 270)), close: true, fill: rgb("#9fb2ca"), stroke: 0.5pt + luma(120))
  // 面板小字与接口
  draw.rect(P(600, 205), P(700, 245), fill: luma(175), stroke: 0.5pt + luma(90))
  draw.content(P(650, 225), anchor: "center", text(size: 4.4pt, fill: ink)[EC6073])
  draw.circle(P(568, 232), radius: 10 * u, fill: luma(150), stroke: 1pt + luma(60))
  draw.line(P(470, 210), P(558, 210), stroke: 1.4pt + ink)
  draw.line(P(470, 190), P(558, 190), stroke: 1.4pt + ink)
  draw.content(P(210, 190), anchor: "center", text(size: 8pt, fill: ink)[TL 8144-X])
  draw.circle(P(620, 130), radius: 5 * u, fill: luma(180), stroke: 0.6pt + ink)
  draw.circle(P(775, 220), radius: 4 * u, fill: luma(60), stroke: 0.5pt + ink)

  // 模块 → BNC 线 → 放大器
  draw.line(P(680, 285), P(680, 340), stroke: 1.2pt + ink)
  draw.content(P(680, 362), anchor: "center", text(size: 11pt, weight: "bold", fill: ink)[BNC–SMC–XLR 电缆])
  draw.content(P(680, 390), anchor: "center", text(size: 11pt, fill: ink)[（或类似）])
  draw.line(P(680, 402), P(680, 435), stroke: 1.2pt + ink)
  // 放大器方框
  draw.rect(P(585, 435), P(775, 495), fill: white, stroke: 1.0pt + ink)
  draw.content(P(680, 465), anchor: "center", text(size: 15pt, fill: ink)[放大器])
  draw.line(P(680, 495), P(680, 535), stroke: 1.2pt + ink)

  // 下方仪器列表方框
  draw.rect(P(520, 535), P(828, 748), fill: white, stroke: 1.0pt + ink)
  let items = ([声级计], [示波器], [数据记录仪], [动态信号分析仪], [其他前端电子设备])
  for (i, it) in items.enumerate() {
    draw.content(P(550, 575 + i * 34), anchor: "west", text(size: 11pt, fill: ink)[#it])
  }
})
