// =====================================================================
// 图 1.6 —— 不确定性知识生成的语境与循环（演绎、归纳、组合、聚合、测量、使用）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig01-06.png（799×535 px）
// 画面：灰色横带内含两个白色圆，上方文字为“直觉、灵感、想法、理论、知识”“先验”；
// 下方为“使用（vi）？”“测量（i）”与“真实世界或网络世界”；左右为综合/分析
// 与 B、A、C 语境；圆周上标注 (ii) 聚合、(iii) 归纳、(iv) 演绎、(v) 组合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 799
#set page(width: 14cm, height: 535 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let bg = rgb("#d9d9d9")

// 带箭头的弧线
#let arc-arrow(x, y, r, a0, a1) = {
  let pts = ()
  for i in range(0, 21) {
    let t = a0 + (a1 - a0) * i / 20
    pts.push(P(x + r * calc.cos(t * 1deg), y + r * calc.sin(t * 1deg)))
  }
  draw.line(..pts, stroke: 1.1pt + ink)
  let t = a1 * 1deg
  let ex = x + r * calc.cos(t)
  let ey = y + r * calc.sin(t)
  let dx = -calc.sin(t)
  let dy = calc.cos(t)
  let s = if a1 > a0 { 1 } else { -1 }
  draw.line(P(ex + 14 * s * dx, ey + 14 * s * dy),
            P(ex + 5 * s * dx - 8 * dy, ey + 5 * s * dy + 8 * dx),
            P(ex + 5 * s * dx + 8 * dy, ey + 5 * s * dy - 8 * dx),
            close: true, fill: ink, stroke: none)
}

#canvas({
  draw.rect(P(0, 0), P(799, 535), fill: white, stroke: none)
  // 灰色横带
  draw.rect(P(0, 207), P(799, 282), fill: bg, stroke: none)

  // 左圆（A 语境）
  draw.circle(P(112, 244), radius: 58 * u, fill: white, stroke: 1.3pt + ink)
  // 右圆（C 语境）
  draw.circle(P(688, 244), radius: 58 * u, fill: white, stroke: 1.3pt + ink)
  // 中央圆（B 语境）
  draw.circle(P(400, 244), radius: 150 * u, fill: white, stroke: 1.3pt + ink)
  draw.circle(P(400, 244), radius: 130 * u, fill: white, stroke: 0.9pt + ink)

  // 三个语境标签
  draw.content(P(112, 310), text(size: 11pt)[语境 A], anchor: "center")
  draw.content(P(430, 310), text(size: 11pt)[语境 B], anchor: "center")
  draw.content(P(688, 310), text(size: 11pt)[语境 C], anchor: "center")
  draw.content(P(400, 215), text(size: 11pt, style: "italic")[B], anchor: "center")

  // 中央圆内的循环标注
  draw.content(P(330, 195), text(size: 8.5pt)[(iv) 演绎], anchor: "center")
  draw.content(P(472, 195), text(size: 8.5pt)[(iii) 归纳], anchor: "center")
  draw.content(P(320, 245), text(size: 8.5pt)[组合 (v)], anchor: "center")
  draw.content(P(482, 245), text(size: 8.5pt)[聚合 (ii)], anchor: "center")
  draw.content(P(400, 352), text(size: 8.5pt)[(vi) 使用], anchor: "center")

  // 上下文字
  draw.content(P(400, 68), text(size: 10.5pt)[直觉、灵感、], anchor: "center")
  draw.content(P(400, 100), text(size: 10.5pt)[想法、理论、知识], anchor: "center")
  draw.content(P(400, 155), text(size: 10pt)[先验], anchor: "center")
  draw.content(P(400, 360), text(size: 10.5pt)[技术 经济], anchor: "center")
  draw.content(P(400, 400), text(size: 10.5pt)[真实世界或网络世界], anchor: "center")
  draw.content(P(400, 448), text(size: 10pt)[(i) 测量], anchor: "center")

  // 左右竖排文字
  draw.content(P(22, 250), text(size: 10pt, rotate(-90deg, reflow: true)[综合]), anchor: "center")
  draw.content(P(60, 370), text(size: 10pt, rotate(-90deg, reflow: true)[分析]), anchor: "center")
  // 左右竖直方向箭头
  draw.line(P(22, 210), P(22, 140), stroke: 1.0pt + ink)
  draw.line(P(22, 290), P(22, 360), stroke: 1.0pt + ink)

  // 圆内小弧线（示意循环）
  arc-arrow(400, 244, 82, 250, 200)
  arc-arrow(400, 244, 82, 110, 160)
  arc-arrow(400, 244, 100, 20, 340)

  // 下方连接小箭头
  draw.line(P(400, 356), P(400, 342), stroke: 1.0pt + ink)
  draw.line(P(400, 100), P(400, 122), stroke: 1.0pt + ink)
})
