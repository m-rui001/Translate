// =====================================================================
// 图 2.7 —— 增长曲线 L(t) 及其导数 dL/dt
// 原图：figures/fig2.7.png（1038×905），顶部为重复的图 2.6 与英文图注，已裁去；
//       仅保留下方左右两幅曲线图（裁剪起点 y0 = 600，保留高度 240）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1038
#let H0 = 600          // 顶部裁剪掉的像素高度
#let H = 240
#let k = kit(W, H, wcm: 14.0)
#let u = k.u
// 裁剪后的像素坐标（原图 y 减去 H0）
#let P(x, y) = (x * u, -(y - H0) * u)

// 基于裁剪坐标重写的小工具
#let arr(a, b, t: 1pt, scale: 0.8, both: false) = {
  let m = if both { (start: "stealth", end: "stealth", scale: scale, fill: ink) } else { (end: "stealth", scale: scale, fill: ink) }
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(ink, t), mark: m)
}
#let txt(x, y, body, size: 13pt) = {
  draw.content(P(x, y), anchor: "center", text(size: size, fill: ink, body))
}
#let curve(pts, stroke: st(ink, 1.5pt)) = {
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
}

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#let dot = (1.4pt, 3.2pt)

// 左图：L(t) 曲线及 ΔL、Δt
#let curveL = ((54, 836), (68, 800), (85, 760), (105, 722), (130, 692),
  (155, 676), (185, 669), (220, 666), (300, 668), (380, 670))
// 右图：L(t) 及切线、dL、dt
#let curveR = ((642, 836), (655, 795), (675, 745), (700, 700), (725, 672),
  (750, 660), (785, 653), (830, 651), (900, 652), (960, 655))

#context canvas({
  draw.rect(P(0, H0), P(W, H0 + H), fill: white, stroke: none)

  // ================= 左图 =================
  arr((54, 836), (54, 620), t: 1.8pt, scale: 1.0)
  arr((54, 836), (422, 836), t: 1.8pt, scale: 1.0)
  txt(20, 622, [L], size: 16pt)
  txt(414, 844, [t], size: 16pt)

  curve(curveL, stroke: st(ink, 2.0pt))

  // 虚线辅助：L1、L2 水平线与 t1、t2 竖直线
  draw.line(P(60, 671), P(185, 671), stroke: st(ink, 0.9pt, dash: dot))
  draw.line(P(60, 700), P(185, 700), stroke: st(ink, 0.9pt, dash: dot))
  draw.line(P(118, 700), P(118, 836), stroke: st(ink, 0.9pt, dash: dot))
  draw.line(P(157, 671), P(157, 836), stroke: st(ink, 0.9pt, dash: dot))

  // ΔL 双向箭头与标注
  arr((62, 671), (62, 700), t: 1.3pt, scale: 0.75, both: true)
  txt(92, 678, [ΔL], size: 14pt)
  // Δt 双向箭头与标注
  arr((118, 768), (157, 768), t: 1.3pt, scale: 0.75, both: true)
  txt(138, 754, [Δt], size: 14pt)

  // 轴标 L2、L1、t1、t2
  txt(26, 664, [L#sub[2]], size: 13pt)
  txt(26, 700, [L#sub[1]], size: 13pt)
  txt(119, 862, [t#sub[1]], size: 13pt)
  txt(158, 862, [t#sub[2]], size: 13pt)

  // ================= 右图 =================
  arr((642, 836), (642, 620), t: 1.8pt, scale: 1.0)
  arr((642, 836), (1005, 836), t: 1.8pt, scale: 1.0)
  txt(618, 638, [L], size: 16pt)
  txt(994, 844, [t], size: 16pt)

  curve(curveR, stroke: st(ink, 2.0pt))

  // 切线（过曲线上一点）
  draw.line(P(708, 718), P(782, 648), stroke: st(ink, 1.5pt))
  // 求导点 (740, 666) 处的虚线
  draw.line(P(642, 666), P(760, 666), stroke: st(ink, 0.9pt, dash: dot))
  draw.line(P(718, 666), P(718, 836), stroke: st(ink, 0.9pt, dash: dot))
  draw.line(P(748, 666), P(748, 836), stroke: st(ink, 0.9pt, dash: dot))

  // dL 竖直箭头
  arr((652, 668), (652, 702), t: 1.4pt, scale: 0.75)
  txt(662, 683, [dL], size: 14pt)
  // dt 水平箭头
  arr((718, 725), (748, 725), t: 1.4pt, scale: 0.75)
  txt(726, 745, [dt], size: 14pt)
})
