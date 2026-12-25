// =====================================================================
// 图 11.2  Dual n-back 任务单试次示意：视觉方块与听觉字母序列
// 原图：fig_11_2.png（1087×353 px）。8 个黑底视觉屏（白十字 + 青色方块）
// 与 8 个字母格（T G P W P K H K）；时间标注 500 ms / 2500 ms；
// 事件箭头 visuospatial event（第 3、7 个屏）与 auditory-verbal event（第 5、8 个）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.5
#let u = W / 1087
#let H = 353
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let teal = rgb("#2f8f9a")

#canvas({
  draw.rect(P(0, 0), P(1087, 353), fill: white, stroke: none)
  // 左侧图标：眼睛
  draw.line(P(58, 78), P(96, 62), P(128, 78), P(96, 94), close: true, fill: white, stroke: 1.5pt + black)
  draw.circle(P(94, 78), radius: 13 * u, fill: black, stroke: none)
  draw.circle(P(92, 75), radius: 4 * u, fill: white, stroke: none)
  draw.content(P(94, 116), text(size: 12pt)[视觉], anchor: "center")
  // 耳朵图标（弧线 + 圆点）
  let ear(cx, cy) = {
    // 简化耳轮廓：外弧 + 内弧 + 耳垂
    let pts = ()
    for i in range(21) {
      let a = -2.2 + i * 4.4 / 20
      pts.push(P(cx + 22 * calc.cos(a), cy - 4 + 28 * calc.sin(a) * 0.9))
    }
    draw.line(..pts, stroke: 1.7pt + black)
    draw.line(P(cx + 2, cy + 18), P(cx - 4, cy + 28), P(cx - 12, cy + 24), stroke: 1.7pt + black)
    draw.line(P(cx - 6, cy - 8), P(cx + 6, cy - 10), P(cx + 10, cy + 2), stroke: 1.4pt + black)
    draw.circle(P(cx - 8, cy - 4), radius: 5 * u, fill: black, stroke: none)
  }
  ear(94, 178)
  draw.content(P(94, 250), text(size: 12pt)[听觉], anchor: "center")
  // 8 个视觉屏：黑底 + 白十字 + 青色方块
  let cells = ((244, [P]), (356, [W]), (468, [P]), (580, [K]), (692, [H]), (804, [K]))
  let letters = ([T], [G], [P], [W], [P], [K], [H], [K])
  // 青色方块位置（cell, dx, dy）
  let sq = ((72, 46), (78, 80), (52, 46), (70, 52), (52, 78), (54, 46), (62, 80), (76, 64))
  let x0s = 162
  let step = 111
  for i in range(8) {
    let x = x0s + i * step
    draw.rect(P(x, 44), P(x + 96, 140), fill: black, stroke: none)
    // 白色十字
    draw.line(P(x + 42, 92), P(x + 54, 92), stroke: 1.2pt + white)
    draw.line(P(x + 48, 86), P(x + 48, 98), stroke: 1.2pt + white)
    // 青色方块
    let o = sq.at(i)
    draw.rect(P(x + o.at(0), o.at(1)), P(x + o.at(0) + 16, o.at(1) + 16), fill: teal, stroke: none)
    // 下方字母格
    draw.rect(P(x, 160), P(x + 96, 252), fill: white, stroke: 1.2pt + black)
    draw.content(P(x + 48, 206), text(size: 30pt, font: ("DejaVu Serif", "Times New Roman"), letters.at(i)), anchor: "center")
  }
  // 时间标注
  draw.line(P(162, 282), P(274, 282), stroke: 1pt + black, mark: (both: "|", fill: black, scale: 0.5))
  draw.content(P(218, 266), text(size: 10pt, style: "italic")[500 毫秒], anchor: "center")
  draw.line(P(274, 282), P(384, 282), stroke: 1pt + black, mark: (both: "|", fill: black, scale: 0.5))
  draw.content(P(310, 302), text(size: 10pt, style: "italic")[2500 毫秒], anchor: "center")
  // 事件标记（上方 visuospatial，第 3、7 屏）
  for idx in (2, 6) {
    let x = x0s + idx * step + 48
    draw.line(P(x, 4), P(x, 40), stroke: 1pt + black, mark: (end: ">", fill: black, scale: 0.4))
    draw.content(P(x, 12), text(size: 10pt)[视觉空间事件], anchor: "center")
  }
  // 事件标记（下方 auditory-verbal，第 5、8 格）
  let xa1 = x0s + 4 * step + 48
  let xa2 = x0s + 7 * step + 48
  for x in (xa1, xa2) {
    draw.line(P(x, 336), P(x, 306), stroke: 1pt + black, mark: (end: ">", fill: black, scale: 0.4))
    draw.content(P(x, 348), text(size: 10pt)[听觉言语事件], anchor: "center")
  }
})
