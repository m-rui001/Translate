// =====================================================================
// 图 14.11  螺线管上粒子轨迹的水平(Y)与垂直(Z)投影（L=1m，
//            上游/下游各延伸 1m 以计入边缘场衰减）
// 原图：fig_14_10.png（326×105 px，两个并排面板）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(326, 105, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.5pt, lang: "en")

#context canvas({
  rect(0, 0, 326, 105, fill: white, stroke: none)
  // 左面板：水平/垂直投影
  let x0 = 26
  let x1 = 156
  let y0 = 14
  let y1 = 86
  let X(s) = x0 + (s + 1) / 3 * (x1 - x0)
  let Y(v) = (y0 + y1) / 2 - v * 30
  rect(x0, y0, x1, y1, fill: none, stroke: 0.5pt)
  ln((X(-1), Y(0)), (X(2), Y(0)), stroke: st(gray, 0.3pt, dash: "dashed"))
  // 螺线管区域 s∈[0,1]
  rect(X(0), y0, X(1), y1, fill: rgb("#f0f4fa"), stroke: st(rgb("#9ab"), 0.4pt))
  // 彩色轨迹
  let cols = (rgb("#c02020"), rgb("#1f4fa8"), rgb("#2a8a3a"))
  for j in range(0, 6) {
    let y0s = 0.5 * (if calc.rem(j, 2) == 0 { 1 } else { -1 }) * (0.2 + 0.16 * calc.floor(j / 2))
    let pts = ()
    for i in range(0, 61) {
      let s = -1 + i * 3 / 60
      let ry = if s < 0 or s > 1 { y0s * (1 - 0.3 * (if s < 0 { -s } else { s - 1 })) }
               else { 0.5 * calc.sin((s + 0.12) * calc.pi * 1.55 + j * 0.2) * (0.5 + 0.2 * j) }
      pts.push((X(s), Y(ry * 0.45)))
    }
    curve(pts, stroke: st(cols.at(calc.rem(j, 3)), 0.5pt))
  }
  txt((x0 + x1) / 2, y1 + 8, [s (m)], size: 4.5pt)
  txt((x0 + x1) / 2, 6, [Y, Z (m) 随 s (m) 变化], size: 4.8pt)
  txt(x0 + 2, y0 + 8, [L = 1 m], size: 4.2pt, anchor: "left")

  // 右面板：B_z(s) 场形
  let bx0 = 190
  let bx1 = 318
  let by0 = 14
  let by1 = 86
  let BX(s) = bx0 + (s + 1) / 3 * (bx1 - bx0)
  let BY(b) = by1 - b * (by1 - by0)
  rect(bx0, by0, bx1, by1, fill: none, stroke: 0.5pt)
  let prof = ()
  for i in range(0, 61) {
    let s = -1 + i * 3 / 60
    let b = if s < 0 { 0.02 }
            else if s < 0.2 { 0.02 + 0.27 * s / 0.2 }
            else if s < 0.8 { 0.29 }
            else if s < 1.0 { 0.29 - 0.27 * (s - 0.8) / 0.2 }
            else { 0.02 }
    prof.push((BX(s), BY(b)))
  }
  curve(prof, stroke: st(rgb("#1f4fa8"), 0.8pt))
  txt((bx0 + bx1) / 2, by1 + 8, [s (m)], size: 4.5pt)
  txt((bx0 + bx1) / 2, 6, [B_z(s) (T)], size: 4.8pt)
})
