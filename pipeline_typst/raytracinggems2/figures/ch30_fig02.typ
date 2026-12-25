// ============================================================
// 图 30-2：光子映射的缓冲区与屏幕空间反馈流程（849×588 像素）
// 顶部残句 "frame to generate the task buffers for the next frame."；
// 含 Photon Buffer、Caustics Buffer、Task/Feedback/Back Buffer 与相机。
// ============================================================
#set page(width: 849pt, height: 588pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gray = rgb(130, 130, 130)
#let lblue = rgb(190, 215, 240)
#let yellow = rgb(250, 215, 70)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 588), fill: white, stroke: none)
  draw.content(P(200, 28), anchor: "center", text(size: 16pt, style: "italic")[frame to generate the task buffers for the next frame.])

  // 太阳
  draw.circle(P(160, 120), radius: 20, fill: yellow, stroke: 1.4pt + rgb(200, 160, 20))
  for k in range(8) {
    let a = k * 45deg
    draw.line(P(160 + calc.cos(a) * 26, 120 + calc.sin(a) * 26), P(160 + calc.cos(a) * 38, 120 + calc.sin(a) * 38), stroke: 2pt + yellow)
  }
  // 任务缓冲区条（蓝）
  draw.rect(P(200, 140), P(310, 166), fill: lblue, stroke: 1pt + black)
  for k in range(1, 6) {
    draw.line(P(200 + k * 18, 140), P(200 + k * 18, 166), stroke: 0.8pt + black)
  }
  draw.content(P(210, 122), anchor: "west", text(size: 13pt)[任务缓冲区])
  // 绿色箭头向场景
  draw.line(P(200, 176), P(160, 260), stroke: 2pt + rgb(90, 170, 60), mark: (end: "stealth", scale: 0.6, fill: rgb(90, 170, 60)))
  // 场景地面（灰色斜面 + 橙色光子）
  draw.line(..(P(120, 300), P(360, 300), P(520, 470), P(280, 470)), close: true, fill: rgb(235, 235, 230), stroke: 1.4pt + black)
  // 半球光源/椭球
  draw.circle(P(150, 280), radius: 28, fill: rgb(200, 225, 240), stroke: 1.4pt + black)
  draw.content(P(150, 250), anchor: "center", text(size: 12pt)[Photon])
  // 橙色光子
  for (x, y) in ((210, 250), (260, 236), (300, 260), (350, 240), (390, 262), (430, 244)) {
    draw.circle(P(x, y), radius: 4, fill: rgb(245, 170, 50), stroke: none)
    draw.line(P(x - 10, y - 10), P(x + 10, y + 10), stroke: 1pt + rgb(245, 170, 50))
  }
  // Feedback Buffers 标签与箭头
  draw.line(P(310, 160), P(380, 196), stroke: 2pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.content(P(296, 190), anchor: "west", text(size: 13pt)[反馈缓冲区])
  // 右侧相机与缓冲区
  draw.line(..(P(460, 150), P(520, 126), P(540, 158), P(500, 178)), close: true, fill: rgb(220, 220, 220), stroke: 1.4pt + black)
  draw.content(P(540, 108), anchor: "west", text(size: 13pt)[相机])
  // 相机视锥（蓝）
  draw.line(P(484, 150), P(420, 250), stroke: 1pt + rgb(80, 130, 180))
  draw.line(P(520, 150), P(560, 240), stroke: 1pt + rgb(80, 130, 180))
  draw.rect(P(470, 160), P(540, 204), fill: lblue.transparentize(40%), stroke: 1pt + rgb(80, 130, 180))
  // Back Buffer、Caustics Buffer、Photon Buffer 标签
  draw.line(..(P(450, 190), P(590, 212), P(572, 250), P(440, 230)), close: true, fill: rgb(235, 235, 235), stroke: 1.4pt + black)
  draw.content(P(590, 216), anchor: "west", text(size: 13pt)[后台缓冲区])
  draw.line(..(P(470, 270), P(590, 290), P(580, 336), P(462, 316)), close: true, fill: rgb(235, 235, 235), stroke: 1.4pt + black)
  draw.content(P(588, 302), anchor: "west", text(size: 13pt)[焦散缓冲区])
  draw.rect(P(430, 360), P(510, 404), fill: rgb(245, 200, 120), stroke: 1.4pt + black)
  draw.content(P(520, 370), anchor: "west", text(size: 13pt)[光子缓冲区])
  // 光子路径
  for (x1, y1, x2, y2) in ((240, 258, 470, 300), (320, 250, 500, 320), (180, 290, 440, 380)) {
    draw.line(P(x1, y1), P(x2, y2), stroke: 1.2pt + rgb(240, 180, 60))
  }
  // 黄色圆点（光子）
  for (x, y) in ((480, 300), (510, 324), (470, 350), (530, 344)) {
    draw.circle(P(x, y), radius: 3.5, fill: rgb(245, 180, 60), stroke: none)
  }

  draw.line(P(14, 570), P(836, 570), stroke: 4pt + rgb(0, 71, 49))
})
