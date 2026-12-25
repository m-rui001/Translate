// 图 3.5：红移函数 N^(2)=exp(-r0/r-r0^2/r^2) 与不同自旋下的虫洞阴影
#set page(width: 15cm, height: (15 * 760 / 1189) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1189
#let H = 760
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for ri in range(0, 2) {
    for ci in range(0, 4) {
      let ox = 60 + ci * 285
      let oy = 40 + ri * 370
      let w = 230
      let h = 250
      let cx = ox + w / 2
      let cy = oy + h / 2
      draw.rect(P(ox, oy), P(ox + w, oy + h), stroke: 0.6pt + ink)
      draw.line(P(cx - 100, cy), P(cx + 100, cy), stroke: 0.4pt + gray)
      draw.line(P(cx, cy - 110), P(cx, cy + 110), stroke: 0.4pt + gray)
      let a = ci / 3
      // 阴影区域：蓝色外缘 + 橙色内缘 + 灰色填充
      let rx = 38 + a * 30
      let ry = 46 + a * 8
      let sh = a * 12
      let pts = ()
      for j in range(0, 49) {
        let th = j / 48 * 2 * calc.pi
        let xx = rx * calc.cos(th)
        let yy = ry * calc.sin(th)
        pts.push((cx + sh + xx, cy - yy))
      }
      draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#bdbdbd"), stroke: 1.6pt + blue)
      let pts2 = ()
      for j in range(0, 49) {
        let th = j / 48 * 2 * calc.pi
        pts2.push((cx + sh + (rx - 6) * calc.cos(th), cy - (ry - 6) * calc.sin(th)))
      }
      draw.line(..pts2.map(p => P(p.at(0), p.at(1))), close: true, stroke: 1pt + orange)
      // Kerr 参考虚线圆
      draw.circle(P(cx + 6, cy), radius: 44 * u, stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
      draw.content(P(ox + w / 2, oy + h + 18), text(size: 7pt)[$a = #(calc.round(a, digits: 2))$])
      draw.content(P(ox + w - 8, oy + h - 10), anchor: "east", text(size: 5.6pt)[$N^((#(ri + 1)))$])
    }
  }
})
