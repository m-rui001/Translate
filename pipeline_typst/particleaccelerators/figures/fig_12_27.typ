// =====================================================================
// 图 12.28  通过扩束器束流线的轨迹：左=水平面，右=垂直平面
//            （注意两图纵轴比例不同；OH 在水平偏移大、垂直偏移小处）
// 原图：fig_12_27.png（327×105 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(327, 105, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.5pt, lang: "en")

#let panel(x0, x1, scale, label) = {
  let y0 = 12
  let y1 = 88
  let cy = (y0 + y1) / 2
  rect(x0, y0, x1, y1, fill: none, stroke: 0.5pt)
  ln((x0, cy), (x1, cy), stroke: st(ink, 0.4pt, dash: "dashed"))
  // 多条轨迹：从左侧小束斑出发，经 OH/OV 后展开为扇形
  let cols = (rgb("#c02020"), rgb("#2a4ac0"), rgb("#2a9a3a"), rgb("#c07a10"), rgb("#8a3a8a"))
  for j in range(0, 5) {
    let ang = (j - 2) * 0.35
    let pts = ()
    for i in range(0, 21) {
      let t = i / 20
      let xx = x0 + t * (x1 - x0)
      let yy = cy - (5 * t * (if t > 0.45 { (t - 0.45) / 0.55 } else { 0 }) * scale * calc.cos(ang) * 4
           + 4 * scale * calc.sin(ang * 1.6) * t)
      pts.push((xx, yy))
    }
    curve(pts, stroke: st(if j == 0 { rgb("#c02020") } else { ink }, 0.55pt))
  }
  // 磁铁小框（沿轴）
  for i in range(0, 7) {
    let xx = x0 + 20 + i * (x1 - x0 - 30) / 7
    rect(xx, cy - 12, xx + 6, cy + 12, fill: rgb("#d0d0d0"), stroke: st(ink, 0.5pt))
  }
  txt((x0 + x1) / 2, 6, label, size: 5pt)
  txt(x1 - 2, y1 + 4, [s (m)], size: 4.5pt, anchor: "right")
}

#context canvas({
  rect(0, 0, 327, 105, fill: white, stroke: none)
  panel(14, 158, 1.0, [水平])
  panel(182, 322, 0.45, [垂直])
  txt(4, 50, [Y (m)], size: 4.5pt, angle: -90deg)
  txt(172, 50, [Z (m)], size: 4.5pt, angle: -90deg)
})
