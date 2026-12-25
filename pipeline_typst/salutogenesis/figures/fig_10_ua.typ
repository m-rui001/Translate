// =====================================================================
// 图 10.ua（无编号插图）—— 干预研究引文与要点（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_10_ua.jpg（1002×380 px）
//
// 样式为上下蓝色粗横线夹一段蓝色斜体引文 + 三条要点。
// 坐标沿用原图像素（左上原点、y 向下）。原图 JPEG 压缩较重，
// 文字色按视觉取深蓝 #1F4E79，横线取 #6FA8DC。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let pw = 1002
#let ph = 380
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 13pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-bar = rgb("#6FA8DC")
#let c-text = rgb("#3F7BB0")
#let quote-text(body) = text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 13pt, style: "italic", fill: c-text, body)
#let bullet-text(body) = text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 13pt, style: "italic", fill: c-text, body)

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // 上下两条蓝色粗横线
  draw.rect(P(2, 3), P(998, 12), fill: c-bar, stroke: none)
  draw.rect(P(2, 366), P(998, 375), fill: c-bar, stroke: none)

  // 引文（三行，左对齐 x=8，行中心 57 / 101.5 / 144.5）
  draw.content(P(8, 57), quote-text[需要重点关注第三压力源的干预研究], anchor: "west")
  draw.content(P(8, 101.5), quote-text[评估阶段，加强反馈和学习过程], anchor: "west")
  draw.content(P(8, 144.5), quote-text[加强 GRR 并强化 SOC：], anchor: "west")

  // 下划线：位于第二行 “feedback and learning processes that” 下方
  // 该短语从 x≈235 开始，到 x≈690 结束
  draw.line(P(332, 122), P(710, 122), stroke: stroke(paint: c-text, thickness: 0.8pt))

  // 三条要点（圆点 + 文字，行中心 234 / 279 / 322）
  let ys = (234, 279, 322)
  let lines = (
    [提高获取和评估反馈的技能],
    [学会更加关注有关一个人如何应对的信号],
    [提高如何以及何时改变方向的判断力和技能],
  )
  for (i, body) in lines.enumerate() {
    draw.circle(P(30, ys.at(i) - 2), radius: 3.6 * u, fill: c-text, stroke: none)
    draw.content(P(100, ys.at(i)), bullet-text(body), anchor: "west")
  }
})
