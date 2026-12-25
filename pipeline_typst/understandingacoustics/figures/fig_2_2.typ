// 图 2.2：声阻抗测量仪器（矢量重绘：圆筒、表盘、刻度尺 R_p、旋钮 0–10 与接线柱）
#set page(width: 14cm, height: 7.89cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1100
#let H = 620
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(35)
#let metal = luma(175)
#let dark = luma(70)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 主体圆筒
  draw.rect(P(120, 215), P(820, 400), fill: metal, stroke: 2pt + ink)
  draw.rect(P(120, 215), P(820, 240), fill: luma(205), stroke: none)
  draw.rect(P(120, 375), P(820, 400), fill: luma(150), stroke: none)
  draw.line(P(120, 215), P(820, 215), stroke: 2pt + ink)
  draw.line(P(120, 400), P(820, 400), stroke: 2pt + ink)
  // 左端大喇叭口
  draw.line(P(20, 130), P(120, 215), P(120, 400), P(20, 480), close: true, fill: luma(160), stroke: 2pt + ink)
  draw.circle(P(22, 305), radius: (22 * u, 175 * u), fill: luma(90), stroke: 2pt + ink)
  draw.circle(P(22, 305), radius: (10 * u, 90 * u), fill: luma(40), stroke: 1.4pt + ink)
  // 圆筒上的表盘
  draw.circle(P(370, 320), radius: 78 * u, fill: luma(230), stroke: 2.4pt + ink)
  draw.circle(P(370, 320), radius: 62 * u, fill: white, stroke: 1.4pt + ink)
  for k in range(0, 13) {
    let a = 200deg + k * 14deg
    draw.line(P(370 + 52 * calc.cos(a), 320 - 52 * calc.sin(a)), P(370 + 62 * calc.cos(a), 320 - 62 * calc.sin(a)), stroke: 1.4pt + ink)
  }
  draw.line(P(370, 320), P(370 + 48 * calc.cos(65deg), 320 - 48 * calc.sin(65deg)), stroke: 2.4pt + ink)
  draw.circle(P(370, 320), radius: 6 * u, fill: ink, stroke: none)
  // 刻度尺 R_p（顶部细长板）
  draw.rect(P(480, 170), P(690, 200), fill: luma(225), stroke: 1.6pt + ink)
  for k in range(0, 15) {
    draw.line(P(490 + k * 14, 170), P(490 + k * 14, 184), stroke: 1.2pt + ink)
  }
  draw.content(P(540, 140), anchor: "center", text(size: 18pt, style: "italic", fill: ink)[R_p])
  // 顶部圆盘/夹具
  draw.rect(P(700, 120), P(800, 215), fill: luma(140), stroke: 2pt + ink)
  draw.circle(P(750, 120), radius: (50 * u, 16 * u), fill: luma(185), stroke: 2pt + ink)
  // 右侧接线柱箱体
  draw.rect(P(820, 180), P(1040, 500), fill: luma(120), stroke: 2.4pt + ink)
  draw.rect(P(840, 205), P(1020, 470), fill: luma(210), stroke: 1.6pt + ink)
  // 两列旋钮（左侧小旋钮、右侧档位圆点与数字）
  for k in range(0, 6) {
    let y = 250 + k * 38
    draw.circle(P(880, y), radius: 11 * u, fill: dark, stroke: 1.2pt + ink)
  }
  let labels = ("0", "2", "4", "6", "8", "10")
  for (k, s) in labels.enumerate() {
    let y = 250 + k * 38
    draw.circle(P(970, y), radius: 9 * u, fill: luma(230), stroke: 1.6pt + ink)
    draw.content(P(990, y), anchor: "west", text(size: 14pt, fill: ink)[#s])
  }
  // 底部提手
  draw.line(P(280, 400), P(280, 455), P(560, 455), P(560, 400), stroke: 3pt + ink)
  draw.line(P(300, 430), P(540, 430), stroke: 2pt + ink)
  // 右下铭牌
  draw.rect(P(560, 480), P(790, 540), fill: luma(225), stroke: 1.4pt + ink)
  draw.content(P(675, 510), anchor: "center", text(size: 12pt, fill: ink)[阻抗测量系统])
})
