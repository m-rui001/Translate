// =====================================================================
//  图 ch08_fig11 —— 九神经元（A–I）网络的通信路径：左为原始蓝色通路，
//  右为优化后被高亮（白/黄/灰）的关键通信链路
//  原图：figures/ch08_fig11.png（685×328），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 328, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 328 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let teal = rgb("#2fa3b8")
#let dendc = rgb("#c86a5a")

#let neuron(cx, cy) = {
  for k in range(12) {
    let a = k * 30deg + 8deg
    let r0 = 11
    let r1 = 21 + 6 * calc.sin(k * 2.7)
    let x0 = cx + r0 * calc.cos(a)
    let y0 = cy - r0 * calc.sin(a)
    let x1 = cx + r1 * calc.cos(a)
    let y1 = cy - r1 * calc.sin(a)
    draw.line(P(x0, y0), P(x1, y1), stroke: st(dendc, 1.7pt))
    let a2 = a + 24deg
    draw.line(P((x0 + x1) / 2, (y0 + y1) / 2), P((x0 + x1) / 2 + 7 * calc.cos(a2), (y0 + y1) / 2 - 7 * calc.sin(a2)), stroke: st(dendc, 1.2pt))
  }
  circle(cx, cy, 12, fill: teal, stroke: none)
  circle(cx, cy, 4.2, fill: ink, stroke: none)
}

#let tag(x, y, s) = {
  ellipse(x, y, 9.5, 9, fill: white, stroke: st(ink, 0.9pt))
  txt(x, y, s, size: 10.5pt, style: "italic")
}

// 画一组 3×3 神经元网络通路（局部坐标偏移 ox）
#let net(ox, optimized: false) = {
  let nn = (
    (38, 26, "A"), (138, 36, "D"), (238, 38, "G"),
    (42, 160, "B"), (132, 168, "E"), (232, 170, "H"),
    (40, 255, "C"), (132, 270, "F"), (238, 272, "I"),
  )
  // 主蓝色通路（网格状）
  let main-blue = st(teal, 3.6pt)
  // 竖向连接（三列）
  draw.catmull(P(ox + 38, 40), P(ox + 34, 100), P(ox + 42, 150), stroke: main-blue)
  draw.catmull(P(ox + 42, 172), P(ox + 38, 220), P(ox + 40, 245), stroke: main-blue)
  draw.catmull(P(ox + 132, 50), P(ox + 124, 100), P(ox + 132, 158), stroke: main-blue)
  draw.catmull(P(ox + 132, 180), P(ox + 126, 230), P(ox + 132, 258), stroke: main-blue)
  draw.catmull(P(ox + 232, 52), P(ox + 224, 108), P(ox + 232, 160), stroke: main-blue)
  draw.catmull(P(ox + 232, 182), P(ox + 226, 232), P(ox + 238, 260), stroke: main-blue)
  // 横向连接
  let hconn(y, x0, x1) = { draw.catmull(P(ox + x0, y), P(ox + (x0 + x1) / 2, y - 8), P(ox + x1, y), stroke: main-blue) }
  hconn(34, 50, 126)
  hconn(38, 150, 226)
  hconn(162, 54, 120)
  hconn(170, 144, 220)
  hconn(262, 52, 120)
  hconn(272, 144, 226)
  // 末梢分支（向右延伸出网络）
  draw.catmull(P(ox + 250, 46), P(ox + 278, 42), P(ox + 302, 44), stroke: main-blue)
  draw.catmull(P(ox + 244, 178), P(ox + 278, 186), P(ox + 304, 184), stroke: main-blue)
  draw.catmull(P(ox + 250, 280), P(ox + 280, 274), P(ox + 304, 272), stroke: main-blue)

  // 优化后的高亮链路
  if optimized {
    // 白：B 右上通向 D
    draw.catmull(P(ox + 54, 148), P(ox + 96, 130), P(ox + 110, 92), P(ox + 128, 54), stroke: st(rgb("#f4f4f4"), 3.6pt))
    // 黄褐：E 向下通向 F
    draw.catmull(P(ox + 138, 180), P(ox + 150, 214), P(ox + 140, 246), stroke: st(rgb("#d9c84a"), 3.4pt))
    // 灰：G 向右/下、H 向右、D→G、F→I 等
    draw.catmull(P(ox + 250, 48), P(ox + 282, 44), P(ox + 306, 48), P(ox + 312, 78), stroke: st(rgb("#8a8a8a"), 3.4pt))
    draw.catmull(P(ox + 150, 40), P(ox + 180, 52), P(ox + 214, 52), stroke: st(rgb("#8a8a8a"), 3.2pt))
    draw.catmull(P(ox + 252, 180), P(ox + 280, 190), P(ox + 300, 196), stroke: st(rgb("#8a8a8a"), 3.2pt))
    draw.catmull(P(ox + 250, 272), P(ox + 278, 276), P(ox + 300, 272), stroke: st(rgb("#c9c9c9"), 3.2pt))
    draw.catmull(P(ox + 62, 168), P(ox + 84, 200), P(ox + 92, 230), stroke: st(rgb("#c9c9c9"), 3.2pt))
  } else {
    // 左侧：路径上的小椭圆/环状标注（白色填充、青色边）
    for (x, y, rx, ry, rot) in ((96, 100, 14, 6, -40), (86, 210, 10, 5, 80), (186, 46, 12, 6, 20),
      (176, 210, 12, 6, -50), (282, 52, 12, 6, 20), (286, 186, 12, 6, -10), (288, 268, 12, 6, 10),
      (176, 262, 12, 6, 0), (60, 112, 12, 5, -30)) {
      draw.circle(P(ox + x, y), radius: (rx * u, ry * u), fill: white, stroke: st(teal, 2.0pt))
      draw.line(P(ox + x - rx * 0.5, y), P(ox + x + rx * 0.5, y), stroke: st(teal, 1.4pt))
    }
  }
  // 神经元
  for (x, y, lab) in nn {
    neuron(ox + x, y)
  }
  // 标签及引线
  let ltag(x, y, lab, tx, ty) = {
    tag(ox + x, y, lab)
    ln((ox + x, y + 8), (ox + tx, ty), stroke: st(ink, 0.7pt))
  }
  ltag(10, 8, "A", 30, 20)
  ltag(12, 118, "B", 32, 152)
  ltag(10, 232, "C", 30, 248)
  ltag(112, 14, "D", 132, 30)
  ltag(110, 128, "E", 126, 160)
  ltag(110, 238, "F", 126, 262)
  ltag(212, 14, "G", 232, 32)
  ltag(210, 128, "H", 228, 162)
  ltag(212, 240, "I", 232, 264)
}

#context canvas({
  draw.rect(P(0, 0), P(W, 328), fill: white, stroke: none)
  net(4, optimized: false)
  net(340, optimized: true)
})
