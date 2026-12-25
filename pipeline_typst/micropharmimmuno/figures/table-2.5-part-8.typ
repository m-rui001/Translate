// 表 2.5 第 8 项 —— 杆菌链（粉红色，斜向排列）
// 原图：table-2.5-part-8.jpeg（123×165）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink
#import "_shapes.typ": gold, gold-d, gold-l, coccus, oval, ribbon

#let W = 123
#let H = 165
#let k = kit(W, H, wcm: 4.2)
#let (P, circle, pl, curve, rect) = (k.P, k.circle, k.pl, k.curve, k.rect)
#set page(width: 4.2cm, height: H * k.u * 1cm, margin: 0pt)
#let fill = rgb("#e8b4a8")
#let edge = rgb("#7a2a22")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 三个首尾相接的杆状菌（自左下向右上弯折）
  for (x0, y0, x1, y1) in ((30, 148, 34, 106), (36, 90, 70, 55), (72, 52, 80, 18)) {
    let dx = x1 - x0
    let dy = y1 - y0
    let l = calc.sqrt(dx * dx + dy * dy)
    let nx = -dy / l
    let ny = dx / l
    let hw = 10
    let pts = ((x0 + nx * hw, y0 + ny * hw), (x1 + nx * hw, y1 + ny * hw),
               (x1 - nx * hw, y1 - ny * hw), (x0 - nx * hw, y0 - ny * hw))
    // 圆头矩形：外描边 + 内填充
    draw.line(P(x0, y0), P(x1, y1), stroke: (paint: edge, thickness: 20 * k.u * 1cm, cap: "round"))
    draw.line(P(x0, y0), P(x1, y1), stroke: (paint: fill, thickness: 16 * k.u * 1cm, cap: "round"))
    draw.line(P(x0 + nx * 3, y0 + ny * 3), P(x1 + nx * 3, y1 + ny * 3), stroke: (paint: rgb("#ffffff55"), thickness: 3 * k.u * 1cm, cap: "round"))
  }
})
