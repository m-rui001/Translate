// K-means 迭代第 2 步：当前中心与按最近中心着色的样本点（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10.67cm, height: 8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.67 / 640
#let X(v) = 70 + (v + 3.2) * 88
#let Y(v) = 360 - (v + 3.2) * 88
#context canvas({
  bg(u, 640, 480)
  rect(u, 52, 14, 622, 414, fill: white, stroke: 1.4pt + black)
  for v in (-2, 0, 2) {
    txt(u, X(v), 432, str(v), size: 14pt)
    txt(u, 44, Y(v), str(v), size: 14pt, anchor: "east")
    pl(u, ((X(v), 14), (X(v), 414)), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
    pl(u, ((52, Y(v)), (622, Y(v))), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  }
  txt(u, 337, 462, "x", size: 18pt); txtr(u, 22, 214, "y", size: 18pt)
  let centers = ((-0.5, 0.9), (1.0, -0.5), (0.5, -1.1))
  let cols = (rgb("#E41A1C"), rgb("#4DAF4A"), rgb("#377EB8"))
  let m = (0, 0, 0)
  // 生成 160 个样本点并归到最近中心
  for i in range(0, 160) {
    let x = -2.6 + 5.2 * rnd(i, seed: 3)
    let y = -2.6 + 5.2 * rnd(i, seed: 7)
    let best = 0; let bd = 1e9
    for k in range(3) {
      let c = centers.at(k)
      let d = (x - c.at(0)) * (x - c.at(0)) + (y - c.at(1)) * (y - c.at(1))
      if d < bd { bd = d; best = k }
    }
    dot(u, X(x), Y(y), r: 5.2, fill: cols.at(best))
  }
  for k in range(3) {
    let c = centers.at(k)
    draw.circle(P(u, X(c.at(0)), Y(c.at(1))), radius: 22 * u, fill: none, stroke: 4pt + black)
    draw.circle(P(u, X(c.at(0)), Y(c.at(1))), radius: 5 * u, fill: black, stroke: none)
  }
})
