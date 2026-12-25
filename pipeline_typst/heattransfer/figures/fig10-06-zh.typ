// =====================================================================
// 图 10.6 —— 三种典型几何的角系数（view factor）示例
// 原图：figures/fig10-06-zh.png（1207×884）
// 说明：左：两无限大平行板 F1-2 = F2-1 = 1；
//       中：无限长条带与上方小圆 F1-2 = 1/2, F2-1 → 0；
//       右：无限大半平面与竖直小面 F1-2 = 1/2, F2-1 → 0。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1207
#let H = 884
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.0pt, lang: "zh", region: "cn")

// 带斜线阴影的竖直线（左侧为物体）
#let hatchv(x, y0, y1, dir: 1) = {
  draw.line(P(x, y0), P(x, y1), stroke: st(ink, 2.0pt))
  for y in range(y0, y1, step: 12) {
    pl(((x, y), (x + 10 * dir, y + 12)), stroke: st(ink, 0.7pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：两无限大平行板 =================
  hatchv(110, 90, 640, dir: -1)
  hatchv(195, 90, 640, dir: 1)
  // 双向箭头
  for x in (110, 195) {
    arr((x, 130), (x, 75), t: 2.0pt, scale: 0.7)
    arr((x, 600), (x, 655), t: 2.0pt, scale: 0.7)
    txt(x, 50, [至 $infinity$], size: 7pt)
    txt(x, 680, [至 $infinity$], size: 7pt)
  }
  txt(82, 360, [1], size: 8pt)
  txt(220, 360, [2], size: 8pt)
  txt(155, 735, [$F_(1-2) = F_(2-1) = 1$], size: 8pt)

  // ================= 中：无限长条带与上方小圆 =================
  // 圆形截面 1（带斜线阴影的圆）
  draw.circle(P(605, 285), radius: 72 * u, fill: white, stroke: st(ink, 2.0pt))
  for i in range(-3, 4) {
    pl(((565 + i * 22, 225), (645 + i * 22, 345)), stroke: st(ink, 0.7pt))
  }
  txt(605, 290, [1], size: 8pt)
  // 水平无限长条带 2
  draw.line(P(285, 455), P(830, 455), stroke: st(ink, 2.0pt))
  for x in range(300, 820, step: 14) {
    pl(((x, 455), (x + 9, 468)), stroke: st(ink, 0.7pt))
  }
  arr((320, 455), (255, 455), t: 2.0pt, scale: 0.7)
  arr((795, 455), (860, 455), t: 2.0pt, scale: 0.7)
  txt(350, 490, [2], size: 8pt)
  txt(560, 600, [$F_(1-2) = 1/2, quad F_(2-1) -> 0$], size: 8.6pt)

  // ================= 右：无限大半平面与竖直小面 =================
  // 竖直面 2
  draw.line(P(1140, 100), P(1140, 650), stroke: st(ink, 2.0pt))
  for y in range(105, 645, step: 12) {
    pl(((1140, y), (1152, y + 12)), stroke: st(ink, 0.7pt))
  }
  arr((1140, 150), (1140, 80), t: 2.0pt, scale: 0.7)
  txt(1140, 55, [至 $infinity$], size: 7pt)
  txt(1172, 360, [2], size: 8pt)
  // 水平小面 1
  draw.line(P(1010, 660), P(1140, 660), stroke: st(ink, 2.0pt))
  for x in range(1015, 1135, step: 14) {
    pl(((x, 660), (x + 9, 673)), stroke: st(ink, 0.7pt))
  }
  txt(1075, 700, [1], size: 8pt)
  txt(1085, 760, [$F_(1-2) = 1/2$], size: 8.6pt)
  txt(1085, 830, [$F_(2-1) -> 0$], size: 8.6pt)
})
