// =====================================================================
// 图 13.12  SPES III Elbeck 谱仪示意图：不同动量组在焦面上汇聚
// 原图：fig_13_11.png（213×138 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 138, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 138, fill: white, stroke: none)
  // 磁场区：蓝色点阵（磁铁有效区域，向上弯的长条）
  for i in range(0, 26) {
    for j in range(0, 16) {
      let x = 54 + i * 3.2
      let y = 18 + j * 4.2 + 12 * calc.sin((i - 10) / 20 * calc.pi)
      if y < 130 { circle(x, y, 0.7, fill: rgb("#6a8fd0"), stroke: none) }
    }
  }
  // 从目标出发的多动量轨迹：经磁场偏转后在右侧焦面会聚
  for j in range(0, 5) {
    let pts = ((8, 66), (26, 64 - j * 1.5), (48, 56 - j * 2.5), (80, 40 + j * 5), (118, 40 + j * 9),
               (152, 46 + j * 11), (184, 54 + j * 9))
    curve(pts, stroke: st(if j == 2 { rgb("#c02020") } else { rgb("#1f3a8a") }, 0.75pt))
  }
  // 焦面
  ln((178, 26), (188, 96), stroke: st(ink, 1.2pt))
  txt(192, 60, [焦平面], size: 5pt, angle: -90deg)
  circle(8, 66, 1.8, fill: ink, stroke: none)
  txt(8, 80, [cible], size: 5pt)
  txt(95, 130, [SPES III "Elbeck"], size: 5.5pt)
})
