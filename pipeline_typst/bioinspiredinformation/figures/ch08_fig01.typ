// =====================================================================
//  图 ch08_fig01 —— 网络端口定义：(左) 单口网络 N 的电压 u 与电流 i；
//  (右) 双口网络 N 的端对 a、b
//  原图：figures/ch08_fig01.png（685×231），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 231, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 231 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 16pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, 231), fill: white, stroke: none)

  // ================= 左：单口网络 =================
  rect(78, 4, 305, 226, stroke: st(ink, 4.4pt))
  txt(192, 115, [𝒩], size: 46pt, style: "italic")
  // 端口引线
  circle(20, 17, 3.2, fill: white, stroke: st(ink, 1.6pt))
  arr((24, 17), (74, 17), col: ink, t: 1.6pt, scale: 0.35)
  txt(48, 4, [i], size: 17pt, style: "italic")
  circle(20, 210, 3.2, fill: white, stroke: st(ink, 1.6pt))
  ln((24, 210), (74, 210), stroke: st(ink, 1.6pt))
  // 电压 u
  arr((20, 26), (20, 198), col: ink, t: 1.6pt, scale: 0.35, both: true)
  txt(6, 112, [u], size: 17pt, style: "italic")
  txt(20, 219, [R], size: 15pt, style: "italic")

  // ================= 右：双口网络 =================
  rect(452, 4, 680, 226, stroke: st(ink, 4.4pt))
  txt(566, 115, [𝒩], size: 46pt, style: "italic")
  // 上端口 a
  txt(396, 10, [a], size: 17pt, style: "italic")
  circle(411, 17, 3.2, fill: white, stroke: st(ink, 1.6pt))
  arr((415, 17), (448, 17), col: ink, t: 1.6pt, scale: 0.35)
  // 下端口 b（箭头指向端口）
  txt(396, 202, [b], size: 17pt, style: "italic")
  circle(411, 210, 3.2, fill: white, stroke: st(ink, 1.6pt))
  arr((448, 210), (415, 210), col: ink, t: 1.6pt, scale: 0.35)
  txt(392, 118, [R], size: 16pt, style: "italic")
})
