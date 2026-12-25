// =====================================================================
// 图 12.73  B_perp 平面内的旋转运动：从 s=0 纵向到 s=50 cm 处 30° 到 X 轴
//            （场为最佳值两倍时的细矢量系列与最佳值时的粗矢量）
// 原图：fig_12_66.png（213×143 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 143, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 143, fill: white, stroke: none)
  let cx = 70
  let cy = 82
  let R = 46
  // 坐标平面（X 向右、Y 向上）与圆弧
  ln((16, cy), (204, cy), stroke: 0.7pt, mark: (end: "stealth", scale: 0.4, fill: ink))
  ln((cx, 132), (cx, 14), stroke: 0.7pt, mark: (end: "stealth", scale: 0.4, fill: ink))
  txt(204, cy + 8, [X], size: 7pt)
  txt(cx + 6, 14, [Y], size: 7pt)
  // 单位圆（Larmor 进动）
  circle(cx, cy, R, fill: none, stroke: st(rgb("#888888"), 0.6pt, dash: "dashed"))
  // 从 Y 轴（纵向）向 X 轴旋转 30° 的矢量系列
  for j in range(0, 9) {
    let ang = 90deg - j * 30deg / 8
    let px = cx + R * calc.cos(ang)
    let py = cy - R * calc.sin(ang)
    if j == 0 or j == 8 {
      arr((cx, cy), (px, py), col: rgb("#c02020"), t: 1.2pt)
    } else {
      arr((cx, cy), (px, py), col: rgb("#1f4fa8"), t: 0.35pt)
    }
  }
  // 额外细矢量（场强为两倍时）
  for j in range(0, 14) {
    let ang = 90deg - j * 60deg / 14
    let px = cx + R * 0.85 * calc.cos(ang)
    let py = cy - R * 0.85 * calc.sin(ang)
    arr((cx, cy), (px, py), col: rgb("#c02020"), t: 0.3pt)
  }
  txt(cx + 14, 22, [30°], size: 6.5pt)
  txt(20, 132, [s = 0 → 50 cm], size: 6pt)
  txt(cx - 2, cy + 10, [Z], size: 6pt)
})
