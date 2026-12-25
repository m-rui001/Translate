// =====================================================================
// 图 12.22  B_perp 平面（(X,Y) 平面）中自旋沿直线电子轨迹的运动
//            从 s=0 的纵向到 s=1.5 m 的横向
// 原图：fig_12_21.png（256×184 px）：螺旋线 + 若干自旋矢量箭头
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(256, 184, wcm: 8.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")

#context canvas({
  rect(0, 0, 256, 184, fill: white, stroke: none)
  let cx = 128
  let cy = 94
  // 坐标轴
  ln((20, cy), (236, cy), stroke: 0.8pt, mark: (end: "stealth", scale: 0.4, fill: ink))
  ln((cx, 172), (cx, 14), stroke: 0.8pt, mark: (end: "stealth", scale: 0.4, fill: ink))
  txt(238, cy + 8, [Y], size: 8pt)
  txt(cx + 6, 12, [Z], size: 8pt)
  // 螺旋轨迹：从中心沿 +Y 方向旋转展开
  let pts = ()
  for i in range(0, 181) {
    let t = i / 180
    let r = 62 * t
    let ang = t * 7 * calc.pi
    pts.push((cx + r * calc.sin(ang), cy - r * calc.cos(ang) * 0.72 + 20 * t))
  }
  curve(pts, stroke: st(rgb("#1f4fa8"), 1.2pt))
  // 自旋矢量（在若干相位处垂直于轨迹的箭头，模拟进动）
  for i in range(0, 9) {
    let t = i / 9
    let r = 62 * t
    let ang = t * 7 * calc.pi
    let px = cx + r * calc.sin(ang)
    let py = cy - r * calc.cos(ang) * 0.72 + 20 * t
    let dx = 14 * calc.cos(ang)
    let dy = 12 * calc.sin(ang)
    arr((px, py), (px + dx, py + dy), col: rgb("#c02020"), t: 0.6pt)
  }
  circle(cx, cy, 2.5, fill: ink, stroke: none)
  txt(cx + 8, cy + 26, [s = 0], size: 6pt)
  txt(cx + 60, 170, [s = 1.5 m], size: 6pt)
  txt(cx + 74, cy - 30, [自旋], size: 6.5pt, fill: rgb("#c02020"))
})
