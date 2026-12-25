// 图 6.15 理想波导中前四阶简正模态的振幅-深度分布（Mode 1-4）
#set page(width: 11cm, height: (11 * 530 / 594) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 594
#let H = 530
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(210)
#let blue = rgb("#1f5fa8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 100
  let x1 = 556
  let y0 = 26
  let y1 = 408
  // 深度轴 0..100 m（顶部 0，底部 100）
  let dy(d) = y0 + d / 100 * (y1 - y0)
  // 四条水平虚线（海面、海底、层界）
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.9pt + ink)
  for d in (0, 50, 100) {
    draw.line(P(x0, dy(d)), P(x1, dy(d)), stroke: (paint: luma(150), thickness: 0.6pt, dash: (5pt, 4pt)))
  }
  for d in (0, 25, 50, 75, 100) {
    draw.line(P(x0, dy(d)), P(x0 - 6, dy(d)), stroke: 0.6pt + ink)
    draw.content(P(x0 - 10, dy(d)), anchor: "east", text(size: 10pt, fill: ink)[#d])
  }
  draw.content(P(34, (y0 + y1) / 2), anchor: "center", text(size: 12pt, fill: ink, rotate(-90deg, reflow: true)[深度 [m]]))
  draw.content(P(x0 - 80, y0 - 12), anchor: "west", text(size: 10pt, fill: ink)[a])
  // 4 个模态：各占 x 区间，竖直零线，sin(nπz/H) 曲线
  let colw = (x1 - x0) / 4
  for n in range(1, 5) {
    let cx = x0 + (n - 0.5) * colw
    let zero = cx
    draw.line(P(zero, y0), P(zero, y1), stroke: 0.5pt + luma(150))
    // 节点深度 z = k*H/n
    for k in range(1, n) {
      let z = k * 100 / n
      draw.line(P(zero - 6, dy(z)), P(zero + 6, dy(z)), stroke: 0.8pt + ink)
    }
    let pts = ()
    for i in range(0, 301) {
      let d = i / 300 * 100
      let amp = calc.sin(d / 100 * n * calc.pi) * 0.82
      pts.push(P(zero + amp * colw * 0.42, dy(d)))
    }
    draw.line(..pts, stroke: 2.0pt + blue)
    // 标注 Mode n（交错排布，避免相邻标签粘连）
    let ly = if calc.rem(n, 2) == 1 { y1 + 22 } else { y1 + 40 }
    draw.content(P(cx, ly), anchor: "center", text(size: 8.5pt, fill: ink)[Mode #n])
  }
  // 顶部压力释放面 / 底部刚性面标注
  draw.content(P(x1 - 8, y0 - 10), anchor: "east", text(size: 9.4pt, fill: ink)[海面 (p = 0)])
  draw.content(P(x1 - 4, y1 + 66), anchor: "east", text(size: 9.4pt, fill: ink)[海底])
  // 右侧小图：模态色散示意
  draw.content(P(20, 490), anchor: "west", text(size: 9.4pt, fill: ink)[注：各模态在深度方向呈正弦驻波，节点数随阶数增加。])
})
