// =====================================================================
// 图 13.7  偶极磁极上的匀场极片：减小间隙高度，从而按 X 的函数
//           修改 B_y Δl（弧形极面、径向布设的多块极片）
// 原图：fig_13_6.png（886×404 px，单色线图）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(886, 404, wcm: 13)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")

// 以 (cx, cy) 为圆心、半径 r 画圆弧上的点
#let arcpt(cx, cy, r, deg) = (cx + r * calc.cos(deg * 1deg), cy - r * calc.sin(deg * 1deg))

#context canvas({
  rect(0, 0, 886, 404, fill: white, stroke: none)
  let cx = 443
  let cy = 560
  // 磁铁圆弧极面：外弧 Ri=160、内弧 Ro=430，张角 38°..142°
  let plist(r, a0, a1) = {
    let out = ()
    for i in range(0, 61) {
      let a = a0 + (a1 - a0) * i / 60
      out.push(arcpt(cx, cy, r, a))
    }
    out
  }
  curve(plist(420, 32, 148), stroke: st(ink, 1.2pt))
  curve(plist(160, 32, 148), stroke: st(ink, 1.2pt))
  // 中间参考弧（虚线）
  curve(plist(300, 32, 148), stroke: st(gray, 0.7pt, dash: "dashed"))
  // 沿径向的端边
  for a in (32, 148) {
    ln(arcpt(cx, cy, 160, a), arcpt(cx, cy, 420, a), stroke: 0.8pt)
  }
  // 三组匀场极片：内、外极面各一组，用剖面线填充
  for a0 in (68, 90, 112) {
    for (rin, rout) in ((160, 200), (380, 420)) {
      let q = (
        arcpt(cx, cy, rout, a0 - 2.2),
        arcpt(cx, cy, rout, a0 + 2.2),
        arcpt(cx, cy, rin, a0 + 2.2),
        arcpt(cx, cy, rin, a0 - 2.2),
      )
      pl(q, fill: rgb("#c8c8c8"), stroke: 0.7pt, close: true)
      // 剖面线
      let r0 = rin
      let r1 = rout
      for j in range(0, 5) {
        let a = a0 - 2.0 + j * 1.0
        ln(arcpt(cx, cy, r0, a), arcpt(cx, cy, r1, a), stroke: st(gray, 0.4pt))
      }
    }
  }
  // X 坐标轴（从极面中心指向右方）
  arr((cx, 30), (cx + 260, 30), col: ink, t: 0.9pt)
  txt(cx + 268, 30, [X], size: 8pt)
  txt(cx - 300, 40, [B_y Δl], size: 7pt)
  txt(cx + 150, 250, [aimant], size: 6pt)
  txt(cx, 392, [截面 du dipôle (EFB courbe)], size: 6pt)
})
