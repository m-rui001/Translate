// =====================================================================
//  图 ch08_fig10 —— 四个耦合神经元（A、B、C、D）在网络中的通信路径：
//  左为原始路径，右为优化通信（optimized communication）后的路径（延时 4τ）
//  原图：figures/ch08_fig10.png（685×227），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 227, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 227 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let teal = rgb("#2fa3b8")
#let dendc = rgb("#c86a5a")

// 神经元：胞体 + 红色树突 + 黑色核
#let neuron(cx, cy) = {
  for k in range(12) {
    let a = k * 30deg + 8deg
    let r0 = 13
    let r1 = 26 + 8 * calc.sin(k * 2.7)
    let x0 = cx + r0 * calc.cos(a)
    let y0 = cy - r0 * calc.sin(a)
    let x1 = cx + r1 * calc.cos(a)
    let y1 = cy - r1 * calc.sin(a)
    draw.line(P(x0, y0), P(x1, y1), stroke: st(dendc, 2.0pt))
    let a2 = a + 22deg
    draw.line(P((x0 + x1) / 2, (y0 + y1) / 2), P((x0 + x1) / 2 + 9 * calc.cos(a2), (y0 + y1) / 2 - 9 * calc.sin(a2)), stroke: st(dendc, 1.4pt))
  }
  circle(cx, cy, 14, fill: teal, stroke: none)
  circle(cx, cy, 5, fill: ink, stroke: none)
}

// 白底椭圆标签
#let tag(x, y, s) = {
  ellipse(x, y, 11, 10, fill: white, stroke: st(ink, 1.0pt))
  txt(x, y, s, size: 12pt, style: "italic")
}

// 路径上的 t 形小刻度
#let tick(x, y) = {
  ln((x, y - 5), (x, y + 5), stroke: st(ink, 1.2pt))
  ln((x, y), (x + 5, y), stroke: st(ink, 1.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, 227), fill: white, stroke: none)

  // ================= 左网络 =================
  draw.catmull(P(122, 40), P(160, 24), P(196, 40), P(214, 28), P(238, 26), P(252, 36), stroke: st(teal, 4.0pt))
  draw.catmull(P(200, 30), P(210, 44), P(226, 46), stroke: st(teal, 3.0pt))
  draw.catmull(P(282, 58), P(300, 80), P(292, 108), P(278, 122), P(274, 140), stroke: st(teal, 4.0pt))
  draw.catmull(P(212, 168), P(180, 184), P(150, 196), P(120, 184), P(96, 176), stroke: st(teal, 4.0pt))
  draw.catmull(P(72, 148), P(86, 118), P(80, 92), P(100, 72), P(106, 64), stroke: st(teal, 4.0pt))
  draw.catmull(P(84, 104), P(106, 110), P(112, 96), P(108, 84), stroke: st(teal, 3.0pt))
  tick(166, 26)
  tick(298, 94)
  tick(152, 192)
  tick(88, 106)
  tick(110, 72)
  neuron(108, 50)
  neuron(268, 44)
  neuron(68, 166)
  neuron(225, 156)
  tag(58, 16, [B])
  tag(248, 30, [C])
  tag(36, 122, [A])
  tag(222, 132, [D])
  ln((62, 22), (94, 40), stroke: st(ink, 0.8pt))
  ln((252, 34), (264, 38), stroke: st(ink, 0.8pt))
  ln((42, 130), (58, 156), stroke: st(ink, 0.8pt))
  ln((222, 142), (224, 150), stroke: st(ink, 0.8pt))
  txt(154, 188, [4$τ$], size: 14pt, style: "italic")

  // ================= 中间：优化箭头 =================
  arr((322, 104), (462, 104), col: rgb("#444444"), t: 1.6pt, scale: 0.45)
  txt(392, 82, [优化后], size: 14pt)
  txt(392, 122, [通信], size: 14pt)

  // ================= 右网络 =================
  let ox = 356
  draw.catmull(P(ox + 122, 40), P(ox + 162, 26), P(ox + 200, 38), P(ox + 228, 28), P(ox + 250, 34), stroke: st(teal, 4.0pt))
  draw.catmull(P(ox + 196, 34), P(ox + 208, 48), P(ox + 226, 48), P(ox + 232, 36), stroke: st(teal, 3.0pt))
  draw.catmull(P(ox + 284, 58), P(ox + 302, 82), P(ox + 292, 108), P(ox + 280, 122), P(ox + 276, 138), stroke: st(teal, 4.0pt))
  draw.catmull(P(ox + 212, 170), P(ox + 180, 188), P(ox + 150, 198), P(ox + 120, 184), P(ox + 98, 178), stroke: st(teal, 4.0pt))
  draw.line(P(ox + 148, 196), P(ox + 118, 184), stroke: st(rgb("#b0b0b0"), 4.0pt))
  draw.catmull(P(ox + 72, 148), P(ox + 86, 118), P(ox + 80, 92), P(ox + 100, 70), P(ox + 106, 64), stroke: st(teal, 4.0pt))
  draw.catmull(P(ox + 84, 104), P(ox + 106, 110), P(ox + 112, 96), P(ox + 108, 84), stroke: st(teal, 3.0pt))
  tick(ox + 168, 28)
  tick(ox + 300, 94)
  tick(ox + 154, 194)
  tick(ox + 88, 106)
  tick(ox + 110, 72)
  neuron(ox + 108, 50)
  neuron(ox + 268, 44)
  neuron(ox + 68, 166)
  neuron(ox + 225, 156)
  tag(ox + 58, 16, [B])
  tag(ox + 248, 30, [C])
  tag(ox + 36, 122, [A])
  tag(ox + 222, 132, [D])
  ln((ox + 62, 22), (ox + 94, 40), stroke: st(ink, 0.8pt))
  ln((ox + 252, 34), (ox + 264, 38), stroke: st(ink, 0.8pt))
  ln((ox + 42, 130), (ox + 58, 156), stroke: st(ink, 0.8pt))
  ln((ox + 222, 142), (ox + 224, 150), stroke: st(ink, 0.8pt))
  txt(ox + 164, 200, [4$τ$], size: 15pt, style: "italic")
})
