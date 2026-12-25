// ============================================================
// 图 36-5：偏折场重建算法伪代码（849×331 像素）
// 圆角框中 6 个编号步骤，含 repeat/until convergence 循环。
// ============================================================
#set page(width: 849pt, height: 331pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), lang: "en", size: 16pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

// 单行：行号 + 文本
#let step(y, n, body) = {
  if n != none {
    draw.content(P(30, y), anchor: "east", text(size: 16pt)[#n])
  }
  draw.content(P(46, y), anchor: "west", text(size: 16pt)[#body])
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 331), fill: white, stroke: none)
  // 圆角边框
  draw.rect(P(18, 16), P(820, 312), fill: white, stroke: 1.4pt + black, radius: 4pt)

  step(44, 1, [Compute deflection vectors $bold(d)_((x,y,z))^"out" - bold(d)_((x,y,z))^"in"$;])
  step(76, 2, [Set initial estimate $tilde(∇) n = bold(0)$;])
  step(108, none, [repeat])
  step(140, 3, [Compute curved ray paths $c$;])
  step(172, 4, [Construct matrix $bold(S)$;])
  step(204, 5, [Solve linear system $bold(S) n_((x,y,z)) = bold(d)_((x,y,z))^"out" - bold(d)_((x,y,z))^"in"$;])
  step(236, none, [until convergence;])
  step(268, 6, [Integrate $tilde(∇) n$ to recover $n$;])
  // 行间浅灰竖线
  draw.line(P(70, 124), P(70, 250), stroke: 0.8pt + rgb(180, 180, 180))
  draw.line(P(96, 132), P(96, 156), stroke: 0.8pt + rgb(180, 180, 180))
  draw.line(P(110, 190), P(110, 220), stroke: 0.8pt + rgb(180, 180, 180))
  draw.line(P(110, 226), P(110, 250), stroke: 0.8pt + rgb(180, 180, 180))
  draw.line(P(110, 256), P(110, 276), stroke: 0.8pt + rgb(180, 180, 180))
})
