// 图 13.8：圆柱腔体横截面周向模态（左：n=1,2,3 的变形圆；右：8 叶周向模态）
#set page(width: 14cm, height: 6.91cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 796
#let H = 393
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#let circle(cx, cy, r, stroke: 1.6pt + ink, dash: none, n: 80) = {
  let pts = range(0, n).map(i => {
    let a = i * 2 * calc.pi / n
    P(cx + r * calc.cos(a), cy + r * calc.sin(a))
  })
  draw.line(..pts, close: true, stroke: if dash == none { stroke } else { (paint: ink, thickness: 1.2pt, dash: dash) })
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左图：n=1、2、3 模态 =====
  let cx = 165
  let cy = 185
  circle(cx, cy, 24)
  circle(cx, cy, 102)
  circle(cx, cy, 150)
  // 虚线变形圆（偏心/椭圆化）
  let ell(cx0, cy0, rx, ry, rot: 0deg) = range(0, 80).map(i => {
    let a = i * 360deg / 80
    let x = rx * calc.cos(a)
    let y = ry * calc.sin(a)
    P(cx0 + x * calc.cos(rot) - y * calc.sin(rot), cy0 + x * calc.sin(rot) + y * calc.cos(rot))
  })
  draw.line(..ell(138, 190, 150, 132, rot: 12deg), close: true, stroke: (paint: ink, thickness: 1.2pt, dash: (6pt, 4pt)))
  draw.line(..ell(175, 180, 122, 100, rot: 35deg), close: true, stroke: (paint: ink, thickness: 1.2pt, dash: (6pt, 4pt)))
  draw.content(P(214, 190), anchor: "west", text(size: 12pt, fill: ink)[$n = 1$])
  draw.content(P(262, 178), anchor: "west", text(size: 12pt, fill: ink)[$n = 2$])
  draw.content(P(318, 188), anchor: "west", text(size: 12pt, fill: ink)[$n = 3$])

  // ===== 右图：8 叶周向模态（实线变形轮廓与虚线参考圆） =====
  let cx2 = 610
  let cy2 = 185
  circle(cx2, cy2, 148, dash: (6pt, 4pt))
  let lobe = range(0, 241).map(i => {
    let a = i * 2 * calc.pi / 240
    let r = 132 + 16 * calc.cos(8 * a)
    P(cx2 + r * calc.cos(a), cy2 + r * calc.sin(a))
  })
  draw.line(..lobe, close: true, stroke: 2.4pt + ink)
  // 圆心符号（⊕）
  draw.circle(P(cx2, cy2), radius: 9 * u, stroke: 1.4pt + ink)
  draw.line(P(cx2 - 9, cy2), P(cx2 + 9, cy2), stroke: 1.4pt + ink)
  draw.line(P(cx2, cy2 - 9), P(cx2, cy2 + 9), stroke: 1.4pt + ink)
  // 顶部弧线箭头与 θ 标记
  let arc = range(0, 21).map(i => {
    let a = (-150deg + i / 20 * 120deg)
    P(cx2 + 165 * calc.cos(a), cy2 - 100 + 165 * calc.sin(a) * 0.35)
  })
  draw.line(..arc, stroke: 1.4pt + ink)
  draw.line(arc.first(), P(510, 45), stroke: 1.4pt + ink)
  draw.line(arc.last(), P(710, 45), stroke: 1.4pt + ink)
})
