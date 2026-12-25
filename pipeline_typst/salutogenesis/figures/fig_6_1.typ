// =====================================================================
// 图 6.1 —— 健康生成研究的三个国际机构（CeTZ 手工重绘）
// 原图 1500×1144 px；三圆 Venn 图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15.0
#let PW = 1500
#let PH = 1144
#let U = W / PW
#let P(x, y) = (x * U, -y * U)
#set page(width: W * 1cm, height: PH * U * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let blue = rgb("#4A81B8")
  let green = rgb("#3C9A4E")
  draw.circle(P(785, 300), radius: 345 * U, stroke: stroke(paint: blue, thickness: 1.5pt), fill: none)
  draw.circle(P(420, 760), radius: 400 * U, stroke: stroke(paint: blue, thickness: 1.5pt), fill: none)
  draw.circle(P(1120, 760), radius: 380 * U, stroke: stroke(paint: blue, thickness: 1.5pt), fill: none)
  let para(x, y, w, body, sz: 9.2pt, align_: left) = draw.content(
    P(x, y), block(width: w * U * 1cm, text(size: sz, style: "italic")[#body]), anchor: "north-west",
  )
  draw.content(P(785, 125), text(size: 13pt, weight: "bold", style: "italic")[全球工作组\ 健康生成 IUHPE], anchor: "center")
  para(500, 200, 560, [• 推进和推广健康生成科学（哲学、理论、方法论、证据）\ • 为健康促进和 IUHPE 的科学基础做出贡献])
  draw.content(P(400, 660), text(size: 12pt, weight: "bold", style: "italic")[健康生成中心\ @ 苏黎世大学], anchor: "center")
  para(70, 740, 500, [• 推进和传播积极的健康生成理念\ • 在有目标的组织中促进工作的健康与意义])
  draw.content(P(1100, 690), text(size: 12pt, weight: "bold", style: "italic")[健康生成理论与研究学会\ （STARS）], anchor: "center")
  para(850, 770, 560, [• 推进和推广健康生成科学（哲学、理论、方法论、证据）\ • 连接不同学科的学者——开放的会员资格与知识交流])
  draw.content(P(760, 600), text(size: 18pt, weight: "bold", fill: green)[健康生成], anchor: "center")
  draw.content(P(610, 485), text(size: 13pt, weight: "bold", style: "italic")[主持], anchor: "center")
  draw.content(P(900, 485), text(size: 13pt, weight: "bold", style: "italic")[治理], anchor: "center")
  draw.content(P(780, 790), text(size: 13pt, weight: "bold", style: "italic")[托管], anchor: "center")
})
