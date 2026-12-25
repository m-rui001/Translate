// 图 4.21  中心区束流轨迹与电极/间隙（虚线轮廓与粒子轨道）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 7.20cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.5pt)
#let W = 213
#let H = 139
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
// 点划线轨迹
#let dotline(pts, col: rgb("#222")) = draw.line(..pts, stroke: (paint: col, thickness: 0.6pt, dash: "dash-dotted"))
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 上方/下方电极块文字
  draw.content(P(48, 16), anchor: "center", text(4.5pt)[扇形 ...])
  draw.content(P(120, 14), anchor: "center", text(4.5pt)[TRIMOINE ...])
  // 中心两条主弧（点划）
  let arc(cx, cy, r, a0, a1, n) = {
    let pts = ()
    for k in range(n + 1) {
      let a = (a0 + (a1 - a0) * k / n) * calc.pi / 180
      pts.push(P(cx + r * calc.cos(a), cy - r * calc.sin(a)))
    }
    pts
  }
  dotline(arc(106, 100, 46, 40, 160, 24))
  dotline(arc(106, 100, 62, 45, 150, 24))
  dotline(arc(106, 100, 78, 50, 140, 24))
  // 水平注入线
  draw.line(P(4, 76), P(116, 76), stroke: (paint: rgb("#222"), thickness: 0.7pt, dash: "dash-dotted"))
  // 斜向引出线
  draw.line(P(96, 56), P(170, 20), stroke: (paint: rgb("#222"), thickness: 0.6pt, dash: "dash-dotted"))
  draw.line(P(60, 70), P(130, 36), stroke: (paint: rgb("#222"), thickness: 0.6pt, dash: "dash-dotted"))
  // 右侧间隙竖线
  draw.line(P(170, 30), P(170, 132), stroke: (paint: rgb("#222"), thickness: 0.5pt, dash: "dashed"))
  draw.line(P(104, 82), P(104, 134), stroke: (paint: rgb("#222"), thickness: 0.5pt, dash: "dashed"))
  // 坐标与标注
  draw.content(P(10, 100), anchor: "west", text(4.5pt)[$Y$])
  draw.content(P(10, 126), anchor: "west", text(4.5pt)[$X$])
  draw.content(P(146, 90), anchor: "center", text(4pt)[狭缝])
  draw.content(P(184, 76), anchor: "west", text(4pt)[0.5 cm])
  draw.content(P(120, 110), anchor: "center", text(4pt)[中心区])
})
