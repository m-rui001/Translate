// =====================================================================
// 图 11.28 —— 厚度为 dz 的微元层内组分 1 的质量分数与通量平衡
// 原图：figures/fig11-28.png（809×655）
// 说明：截面面积 A，左端 x_(1,z)、右端 x_(1,z+dz)；进入/离开微元的
//       对流通量 f12 A dz 与压力通量 (p1 + dp1/dz dz)A。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 809
#let H = 655
#let wcm = 9.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: 9.75cm, height: 7.78cm, margin: (left: 0.01cm, top: 0.08cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.6pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 渐变紫色微元层 =================
  let bands = ("#c9a6e0", "#d1b0e6", "#d8baeb", "#dec4ef", "#e4cef2", "#e9d7f4",
    "#eedff6", "#f2e6f8", "#f5ecfa", "#f8f2fb", "#faf6fc")
  for (i, c) in bands.enumerate() {
    let x0 = 130 + i * (360 / 11)
    rect(x0, 0, x0 + 360 / 11 + 2, 620, fill: rgb(c), stroke: none)
  }
  // 两侧虚线边界
  draw.line(P(132, 0), P(132, 635), stroke: st(ink, 3.0pt, dash: (14pt, 8pt)))
  draw.line(P(490, 0), P(490, 635), stroke: st(ink, 3.0pt, dash: (14pt, 8pt)))
  // 底部 x 轴
  arr((0, 635), (790, 635), t: 3.0pt, scale: 0.8)

  // ================= 顶部分布线 =================
  draw.line(P(135, 25), P(490, 147), stroke: st(ink, 3.0pt))
  draw.circle(P(132, 25), radius: 10 * u, fill: ink, stroke: none)
  draw.circle(P(490, 147), radius: 10 * u, fill: ink, stroke: none)
  txt(10, 22, [$x_(1,z)$], size: 12pt)
  txt(530, 155, [$x_(1,z + d z)$], size: 12pt)

  // ================= 左右通量箭头 =================
  // 左侧进入箭头
  arr((0, 270), (130, 270), t: 2.8pt, scale: 0.8)
  // 左侧流出箭头（f12 A dz）
  arr((265, 447), (0, 447), t: 2.8pt, scale: 0.8)
  draw.circle(P(305, 447), radius: 10 * u, fill: ink, stroke: none)
  txt(250, 505, [$f_(12) A d z$], size: 12pt)
  // 右侧进入箭头
  arr((680, 270), (495, 270), t: 2.8pt, scale: 0.8)
  txt(470, 355, [$(p_1 + frac(d p_1, d z) d z) A$], size: 12pt)

  // Area = A 标注
  draw.circle(P(490, 545), radius: 10 * u, fill: ink, stroke: none)
  pl(((490, 548), (535, 580), (620, 580)), stroke: st(ink, 2.6pt))
  txt(625, 580, [面积 = $A$], size: 12pt, anchor: "west")
})
