// =====================================================================
// 图 5-16 —— 温度与不同载体 δ¹⁸O 记录的关系示意
// 原图：figures/ch5_fig16.png（946×493）
// 左侧温度计（红→蓝）；三个向上箭头表示 δ¹⁸O 富集，
// 一个向下箭头表示海洋碳酸盐（有孔虫壳）中 δ¹⁸O 的相反响应。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 946
#let H = 493
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 15.40cm, height: 8.15cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let arrup(x, y0, y1, w: 14) = {
  draw.line(P(x, y0), P(x, y1 + 22), stroke: st(ink, 7pt))
  pl(((x, y1), (x - w, y1 + 30), (x + w, y1 + 30)), fill: ink, stroke: none, close: true)
}
#let arrowdown(x, y0, y1, w: 14) = {
  draw.line(P(x, y0), P(x, y1 - 22), stroke: st(ink, 7pt))
  pl(((x, y1), (x - w, y1 - 30), (x + w, y1 - 30)), fill: ink, stroke: none, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 温度计：从顶部红色到底部蓝色的线性渐变
  for i in range(24) {
    let f = i / 23.0
    let r = 225
    let g = int(calc.round(40 + 140 * f))
    let b = int(calc.round(40 + 170 * f))
    rect(100, 105 + i * 13.0, 180, 105 + i * 13.0 + 13.2, fill: rgb(r, g, b), stroke: none)
  }
  // 温度计外框与箭头头部
  draw.rect(P(100, 105), P(180, 417), stroke: st(ink, 2.4pt), fill: none)
  pl(((138, 42), (92, 112), (184, 112)), fill: rgb("#d93030"), stroke: st(ink, 2.4pt), close: true)
  txt(138, 26, [更暖], size: 16pt)
  txt(138, 452, [更冷], size: 16pt)
  txt(20, 265, [温度], size: 20pt, angle: 90deg, weight: "bold")

  // 箭头一：极地冰盖 δ18O
  arrup(300, 385, 72)
  txt(300, 30, [δ¹⁸O], size: 18pt)
  txt(300, 62, [富集], size: 17pt)
  txt(372, 265, [极地冰 δ¹⁸O], size: 15pt, angle: 90deg)
  txt(406, 265, [冰盖], size: 15pt, angle: 90deg)

  // 箭头二：陆地碳酸盐（洞穴堆积物）
  arrup(545, 385, 72)
  txt(545, 30, [δ¹⁸O], size: 18pt)
  txt(545, 62, [富集], size: 17pt)
  txt(615, 265, [陆地 δ¹⁸O], size: 15pt, angle: 90deg)
  txt(648, 265, [碳酸盐], size: 15pt, angle: 90deg)
  txt(682, 265, [（洞穴沉积物）], size: 15pt, angle: 90deg)

  // 箭头三：海洋碳酸盐（有孔虫壳），方向相反
  arrowdown(785, 118, 405)
  txt(785, 440, [δ¹⁸O], size: 18pt)
  txt(785, 472, [富集], size: 17pt)
  txt(850, 265, [海洋 δ¹⁸O], size: 15pt, angle: 90deg)
  txt(884, 265, [碳酸盐], size: 15pt, angle: 90deg)
  txt(918, 265, [（有孔虫壳）], size: 15pt, angle: 90deg)
})
