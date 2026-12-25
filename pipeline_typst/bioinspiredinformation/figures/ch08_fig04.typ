// =====================================================================
//  图 ch08_fig04 —— 波数字神经元模型（Wave Digital Neuron Model）网络：
//  三个 WDNM 块经中心散射结互连（端口权值 0、−1、+√0.3）；
//  左上插图 (i) 为权值图元示意
//  原图：figures/ch08_fig04.png（685×487），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 487, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 487 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, lang: "zh", region: "cn")

#let lav = rgb("#dcd6ec")
#let graybg = rgb("#d9d9d9")
#let blue = rgb("#2f5f9f")
#let grayc = rgb("#a6a6a6")

#let wdnm(x0, y0, x1, y1, bg) = {
  rect(x0, y0, x1, y1, fill: bg, stroke: st(ink, 2.4pt))
  txt((x0 + x1) / 2 - 2, (y0 + y1) / 2 - 20, [波数字], size: 16pt)
  txt((x0 + x1) / 2 - 2, (y0 + y1) / 2, [神经元模型], size: 16pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, 487), fill: white, stroke: none)

  // ================= 左上插图 (i) =================
  rect(1, 1, 172, 148, stroke: st(ink, 1.2pt), fill: white)
  txt(152, 22, [(i)], size: 16pt)
  circle(60, 28, 22, fill: grayc, stroke: none)
  arr((60, 50), (60, 78), col: ink, t: 1.4pt, scale: 0.35)
  txt(14, 80, [−1], size: 16pt)
  circle(60, 102, 22, fill: blue, stroke: none)
  circle(128, 104, 18, fill: grayc, stroke: none)
  arr((82, 100), (108, 103), col: ink, t: 1.4pt, scale: 0.35)
  txt(84, 84, [+0.3], size: 16pt)
  txt(650, 20, [(ii)], size: 16pt)

  // ================= 三个 WDNM 块 =================
  wdnm(0, 316, 152, 462, lav)
  wdnm(222, 2, 370, 148, graybg)
  wdnm(528, 318, 682, 462, graybg)

  // 中心散射结
  rect(218, 314, 368, 462, stroke: st(ink, 2.4pt), fill: white)
  draw.line(P(250, 372), P(338, 372), stroke: st(ink, 1.8pt))
  draw.line(P(250, 384), P(338, 384), stroke: st(ink, 1.8pt))

  // 左 ↔ 中心
  arr((152, 338), (218, 338), t: 1.4pt, scale: 0.35)
  arr((368, 436), (152, 436), t: 1.4pt, scale: 0.35)
  ln((248, 430), (248, 442), stroke: st(ink, 1.4pt))

  // 上 ↔ 中心
  // 中心 → 上：端口 0
  arr((238, 314), (238, 148), t: 1.4pt, scale: 0.35)
  circle(238, 238, 9, fill: white, stroke: st(ink, 1.4pt))
  txt(214, 238, [0], size: 16pt)
  // 上 → 中心：端口 −1
  arr((342, 148), (342, 314), t: 1.4pt, scale: 0.35)
  circle(348, 238, 9, fill: white, stroke: st(ink, 1.4pt))
  txt(366, 238, [−1], size: 16pt)

  // 中心 → 右：端口 +√0.3
  arr((368, 334), (532, 334), t: 1.4pt, scale: 0.35)
  circle(446, 328, 9, fill: white, stroke: st(ink, 1.4pt))
  txt(446, 304, [+$sqrt(0.3)$], size: 16pt)
  // 右 → 中心：端口 0
  arr((532, 442), (368, 442), t: 1.4pt, scale: 0.35)
  circle(450, 442, 9, fill: white, stroke: st(ink, 1.4pt))
  txt(450, 468, [0], size: 16pt)
})
