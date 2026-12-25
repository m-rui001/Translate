// =====================================================================
// 图 12.63  漏斗入口、20 m、50 m 处 π 动量直方图，及 100 m 处
//            （三角分布）μ 束动量直方图；平滑曲线为理论
// 原图：fig_12_62.png（213×147 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 147, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.2pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 147, fill: white, stroke: none)
  let x0 = 28
  let x1 = 206
  let y0 = 12
  let y1 = 122
  let X(p) = x0 + (p - 100) / 350 * (x1 - x0)
  let Y(v) = y1 - v * (y1 - y0)
  // 4 个截面的理论曲线与直方图虚线
  let sets = (
    (rgb("#1f4fa8"), 0.0, 0.95, 0.35, 60, false),
    (rgb("#c02020"), 0.35, 0.62, 0.55, 110, false),
    (rgb("#2a8a3a"), 0.65, 0.44, 0.25, 150, false),
    (ink, 0.95, 0.48, 0.15, 250, true),
  )
  for j in range(0, 4) {
    let col = sets.at(j).at(0)
    let mu = sets.at(j).at(1)
    let amp = sets.at(j).at(2)
    let sig = sets.at(j).at(3)
    let shift = sets.at(j).at(4)
    let tri = sets.at(j).at(5)
    let pts = ()
    for i in range(0, 41) {
      let p = 100 + i * 350 / 40
      let val = if tri { 0.55 * calc.max(0, 1 - calc.abs(p - 260) / 130) }
                else { amp * calc.exp(-((p - (180 + mu * 180)) * (p - (180 + mu * 180))) / (2 * (sig * 150) * (sig * 150))) }
      pts.push((X(p), Y(val)))
    }
    curve(pts, stroke: st(col, 0.8pt))
    for i in range(2, 40).filter(v => calc.rem(v, 4) == 0) {
      let p = 100 + i * 350 / 40
      let val = if tri { 0.5 * calc.max(0, 1 - calc.abs(p - 260) / 130) }
                else { amp * 0.9 * calc.exp(-((p - (180 + mu * 180)) * (p - (180 + mu * 180))) / (2 * (sig * 150) * (sig * 150))) }
      circle(X(p), Y(val), 1.4, fill: col, stroke: none)
    }
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (p, l) in ((100, [100]), (200, [200]), (300, [300]), (400, [400])) {
    ln((X(p), y1), (X(p), y1 - 4), stroke: 0.5pt)
    txt(X(p), y1 + 9, l, size: 5pt)
  }
  txt((x0 + x1) / 2, 142, [p (MeV/c)], size: 5.8pt)
  txt(8, 67, [任意单位], size: 5pt, angle: -90deg)
  txt(x0 + 3, y0 + 10, [0, 20, 50, 100 m], size: 4.8pt, anchor: "left")
})
