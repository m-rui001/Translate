// 图 10.1：国际分娩倡议（ICI）标志（中文图注；英文标志重绘）
// 原图：figures/fig10_1_logo.png（550×253 px）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 11
#let PW = 550
#let PH = 253
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let teal = rgb(45, 170, 195)
#let blue = rgb(45, 125, 190)
#let green = rgb(150, 195, 75)
#let orange = rgb(235, 165, 45)
#let ink = rgb(70, 70, 70)
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  // 标志左部：抽象人物/环抱曲线
  let pts1 = range(0, 31).map(i => {
    let t = i / 30 * calc.pi
    (150 + 115 * calc.cos(t), 135 - 95 * calc.sin(t))
  })
  draw.line(..pts1.map(p => P(p.at(0), p.at(1))), stroke: 12pt + blue)
  let pts2 = range(0, 41).map(i => {
    let t = (i / 40) * 2 * calc.pi
    (150 + 128 * calc.cos(t) * 0.95, 150 + 80 * calc.sin(t))
  })
  draw.line(..pts2.map(p => P(p.at(0), p.at(1))), stroke: 11pt + teal)
  // 绿色椭圆（母亲腹部）与上方绿色/橙色弧
  draw.circle(P(155, 155), radius: (46 * u, 58 * u), fill: green, stroke: none)
  let pts3 = range(0, 31).map(i => {
    let t = calc.pi * 0.15 + i / 30 * calc.pi * 0.8
    (170 + 105 * calc.cos(t), 195 + 75 * calc.sin(t))
  })
  draw.line(..pts3.map(p => P(p.at(0), p.at(1))), stroke: 12pt + green)
  // 橙色人物（头与舒展的身体/手臂）
  draw.circle(P(205, 22), radius: 15 * u, fill: orange, stroke: none)
  draw.line(P(170, 62), P(230, 48), P(265, 78), stroke: 9pt + orange)
  draw.line(P(175, 80), P(145, 65), stroke: 8pt + orange)
  draw.line(P(205, 55), P(225, 95), stroke: 8pt + orange)
  // 左下方蓝绿色环带
  let pts4 = range(0, 31).map(i => {
    let t = calc.pi * 0.9 + i / 30 * calc.pi * 0.55
    (150 + 135 * calc.cos(t), 160 + 85 * calc.sin(t))
  })
  draw.line(..pts4.map(p => P(p.at(0), p.at(1))), stroke: 10pt + blue)

  // 右侧文字
  draw.content(P(285, 62), text(size: 21pt, fill: ink, weight: "light")[国际], anchor: "west")
  draw.content(P(285, 108), text(size: 21pt, fill: ink, weight: "light")[分娩], anchor: "west")
  draw.content(P(285, 154), text(size: 21pt, fill: ink, weight: "light")[倡议], anchor: "west")
  draw.content(P(285, 196), text(size: 8.6pt, fill: black, weight: "bold")[安全且受尊重的 12 项步骤], anchor: "west")
  draw.content(P(285, 215), text(size: 8.6pt, fill: black, weight: "bold")[母婴—家庭产科照护], anchor: "west")
})
