// =====================================================================
// 图 12.41  像平面上的水平（左）与垂直（右）相空间
//            V 形大范围：常规磁四极双透镜；S 形：E×B 双透镜（二阶色差消除）
// 原图：fig_12_40.png（326×107 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(326, 107, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.8pt, lang: "en")

#context canvas({
  rect(0, 0, 326, 107, fill: white, stroke: none)
  let panel(x0, x1, shape, title) = {
    let y0 = 12
    let y1 = 92
    let cx = (x0 + x1) / 2
    let cy = (y0 + y1) / 2
    rect(x0, y0, x1, y1, fill: none, stroke: 0.5pt)
    ln((cx, y0), (cx, y1), stroke: st(ink, 0.3pt, dash: "dashed"))
    ln((x0, cy), (x1, cy), stroke: st(ink, 0.3pt, dash: "dashed"))
    // 大量散点构成 V 形或 S 形
    for i in range(0, 700) {
      let u = calc.rem(i * 37, 101) / 100
      let v = calc.rem(i * 53, 97) / 96
      let x = (u - 0.5) * 2
      let y = (v - 0.5) * 2
      let yy = if shape == "V" { 0.72 * (if x < 0 { -x } else { x }) * (if y > 0 { 1 } else { -1 }) * 0.55 + y * 0.35 }
               else { 0.6 * x * x * x * 1.2 + 0.3 * y + 0.15 * calc.sin(x * 4) }
      circle(cx + x * 42, cy - yy * 26, 0.7, fill: rgb("#222222"), stroke: none)
    }
    txt((x0 + x1) / 2, 6, title, size: 5pt)
    txt(x1 - 3, y1 - 8, shape, size: 6pt, weight: "bold", anchor: "right")
  }
  panel(12, 158, "V", [四极磁铁双合透镜])
  panel(180, 322, "S", [E×B 双合透镜])
  txt(4, 50, [Y' (mrad)], size: 4.5pt, angle: -90deg)
  txt(170, 50, [Z' (mrad)], size: 4.5pt, angle: -90deg)
  txt(85, 104, [Y (mm)], size: 4.8pt)
  txt(251, 104, [Z (mm)], size: 4.8pt)
})
