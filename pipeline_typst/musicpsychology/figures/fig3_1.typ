// 图 3.1：演奏者组合 Savić 原作片段与 Soler 乐谱片段的方式（手稿乐谱示意重绘）
// 原图：figures/fig3_1.png（749×1031 px）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10
#let PW = 749
#let PH = 1031
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en")
#let pr(i, k) = {
  let v = calc.sin(i * 12.9898 + k * 78.233) * 43758.5453
  v - calc.floor(v)
}
#let red = rgb(200, 25, 25)
#let ink = rgb(45, 45, 45)
// 一组双谱表（高音 + 低音），加小节线与密集音符
#let system(y0, x0: 78, x1: 690, nnotes: 26, seed: 1, beams: true) = {
  for s in (0, 1) {
    let sy = y0 + s * 42
    for l in range(0, 5) {
      draw.line(P(x0, sy + l * 7), P(x1, sy + l * 7), stroke: 0.55pt + ink)
    }
    // 小节线
    for b in range(0, 5) {
      let bx = x0 + 20 + b * (x1 - x0 - 30) / 4
      draw.line(P(bx, sy), P(bx, sy + 28), stroke: 0.7pt + ink)
    }
    // 音符（符头 + 符干，部分带符杠）
    for k in range(0, nnotes) {
      let x = x0 + 10 + k * (x1 - x0 - 20) / nnotes
      let lvl = calc.floor(pr(k, seed + s * 9) * 8)
      let y = sy + 2 + lvl * 3.4
      draw.circle(P(x, y), radius: (3.4 * u, 2.4 * u), fill: ink, stroke: none)
      draw.line(P(x + 3, y), P(x + 3, y - 15 + 6 * pr(k, seed + 3)), stroke: 0.8pt + ink)
    }
  }
  // 左侧连谱号括号
  draw.line(P(x0 - 12, y0), P(x0 - 12, y0 + 70), stroke: 1.3pt + ink)
  draw.line(P(x0 - 12, y0), P(x0 - 5, y0), stroke: 1pt + ink)
  draw.line(P(x0 - 12, y0 + 70), P(x0 - 5, y0 + 70), stroke: 1pt + ink)
}
// 红色标注与箭头
#let rlabel(x, y, s, size: 8pt) = draw.content(P(x, y), text(size: size, fill: red, font: ("Arial", "Noto Sans SC"), weight: "bold")[#s], anchor: "center")
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  // 手稿页面浅灰边框
  draw.rect(P(8, 8), P(PW - 8, PH - 8), stroke: 0.7pt + rgb(190, 190, 190))
  // 左上角圈号 “2”
  draw.circle(P(42, 38), radius: 13 * u, stroke: 1.2pt + ink)
  draw.content(P(42, 38), text(size: 9pt, fill: ink)[2], anchor: "center")
  // 各系统谱表
  system(74, seed: 1, nnotes: 24)
  system(148, seed: 2, nnotes: 20)
  system(255, seed: 3, nnotes: 22)
  system(345, seed: 4, nnotes: 22)
  system(462, seed: 5, nnotes: 20)
  system(566, seed: 6, nnotes: 24)
  system(668, seed: 7, nnotes: 22)
  system(752, seed: 8, nnotes: 26)
  system(836, seed: 9, nnotes: 26)
  // 中部贴条/手写修改块
  draw.rect(P(135, 512), P(330, 580), fill: rgb(225, 225, 225), stroke: 0.6pt + rgb(160, 160, 160))
  for k in range(0, 8) {
    draw.circle(P(160 + k * 20, 540 + 8 * pr(k, 5)), radius: (3.2 * u, 2.2 * u), fill: ink, stroke: none)
    draw.line(P(162 + k * 20, 540), P(162 + k * 20, 525), stroke: 0.7pt + ink)
  }
  // 红色作曲家标注
  rlabel(632, 115, "SAVIĆ", size: 9pt)
  rlabel(630, 232, "SOLER", size: 9pt)
  rlabel(640, 370, "SAVIĆ", size: 9pt)
  rlabel(366, 500, "SOLER", size: 9pt)
  rlabel(640, 585, "SAVIĆ", size: 9pt)
  // 红色箭头与弧线（片段对应关系）
  draw.line(P(680, 130), P(705, 180), P(695, 215), stroke: 1.4pt + red)
  draw.line(P(695, 215), P(688, 204), stroke: 1.4pt + red)
  draw.line(P(695, 215), P(702, 203), stroke: 1.4pt + red)
  draw.line(P(348, 510), P(380, 505), stroke: 1.4pt + red)
  draw.line(P(380, 505), P(370, 500), stroke: 1.4pt + red)
  draw.line(P(380, 505), P(371, 511), stroke: 1.4pt + red)
  draw.line(P(672, 610), P(672, 760), P(668, 850), stroke: 1.4pt + red)
  draw.line(P(668, 850), P(662, 838), stroke: 1.4pt + red)
  draw.line(P(668, 850), P(674, 838), stroke: 1.4pt + red)
  // 手写小字（灰黑）
  for (x, y, s) in ((640, 170, "soler?"), (640, 390, "soler"), (660, 450, "soler"), (650, 860, "cu? 2"), (300, 700, "soler y saber")) {
    draw.content(P(x, y), text(size: 6pt, fill: rgb(90, 90, 90), font: "Times New Roman", style: "italic")[#s], anchor: "center")
  }
})
