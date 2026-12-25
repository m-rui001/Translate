// =====================================================================
// 图 12.24 —— 祖辈食物供应与孙辈心血管病/糖尿病死亡相对风险（CeTZ 手工重绘）
// 原图：fig_12.24.png（1332×726 px）
// 黑底白/黄字表头 + 白底黑字数据 + 底部感叹句
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1332
#let H = 726
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let yellow = rgb("#FFFF00")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 黑色表头区
  draw.rect(P(0, 0), P(W, 290), fill: black, stroke: none)
  // 表头文字
  draw.content(P(180, 235), text(size: 7.81pt, weight: "bold", fill: white)[祖父母/外祖父母], anchor: "center")
  draw.content(P(455, 195), text(size: 7.81pt, weight: "bold", fill: white)[食物], anchor: "center")
  draw.content(P(455, 245), text(size: 7.81pt, weight: "bold", fill: white)[供应], anchor: "center")
  // Grandson
  draw.content(P(795, 52), text(size: 7.81pt, weight: "bold", fill: yellow)[孙子], anchor: "center")
  draw.content(P(795, 104), text(size: 7.81pt, weight: "bold", fill: white)[……的相对风险], anchor: "center")
  draw.content(P(795, 152), text(size: 7.81pt, weight: "bold", fill: white)[死于], anchor: "center")
  draw.content(P(795, 200), text(size: 7.81pt, weight: "bold", fill: white)[心脏病], anchor: "center")
  draw.content(P(795, 248), text(size: 7.81pt, weight: "bold", fill: white)[和糖尿病], anchor: "center")
  // Granddaughter
  draw.content(P(1115, 52), text(size: 7.81pt, weight: "bold", fill: yellow)[孙女], anchor: "center")
  draw.content(P(1115, 104), text(size: 7.81pt, weight: "bold", fill: white)[……的相对风险], anchor: "center")
  draw.content(P(1115, 152), text(size: 7.81pt, weight: "bold", fill: white)[死于], anchor: "center")
  draw.content(P(1115, 200), text(size: 7.81pt, weight: "bold", fill: white)[心脏病], anchor: "center")
  draw.content(P(1115, 248), text(size: 7.81pt, weight: "bold", fill: white)[和糖尿病], anchor: "center")
  // 数据行
  let rows = (
    ("祖父", "贫乏", "-35%", "无变化"),
    ("祖父", "丰富", "+67%", "无变化"),
    ("祖母/外祖母", "贫乏", "无变化", "-49%"),
    ("祖母/外祖母", "丰富", "无变化", "+113%"),
  )
  for (i, r) in rows.enumerate() {
    let y = 322 + i * 52
    draw.content(P(150, y), text(size: 6.9pt, weight: "bold", fill: ink, r.at(0)), anchor: "center")
    draw.content(P(455, y), text(size: 6.9pt, weight: "bold", fill: ink, r.at(1)), anchor: "center")
    draw.content(P(795, y), text(size: 6.9pt, weight: "bold", fill: ink, r.at(2)), anchor: "center")
    draw.content(P(1135, y), text(size: 6.9pt, weight: "bold", fill: ink, r.at(3)), anchor: "center")
  }
  // 底部感叹句（三行）
  draw.content(P(640, 545), text(size: 7.81pt, weight: "bold", fill: ink)[It’s as if the environment was indeed causing an #text(style: "italic")[获得性]], anchor: "center")
  draw.content(P(640, 608), text(size: 7.81pt, weight: "bold", fill: ink)[#text(style: "italic")[变化] in the grandparent that is passed not to one, but], anchor: "center")
  draw.content(P(640, 672), text(size: 7.81pt, weight: "bold", fill: ink)[经过两代……，并且以性别特异的方式！], anchor: "center")
})
