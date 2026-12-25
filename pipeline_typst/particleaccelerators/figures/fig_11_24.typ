// =====================================================================
// 图 11.22  穿过 FFAG 单元四极透镜的 12 条周期轨道横向偏移（左/上）
//            与硬边模型中沿轨道经历的磁场（右/下）
// 原图：fig_11_24.png（326×111 px，两个上下排列的窄面板）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(326, 111, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 326, 111, fill: white, stroke: none)
  // --- 上：12 条轨道的横向偏移 ---
  let x0 = 20
  let x1 = 320
  let ya0 = 8
  let ya1 = 52
  rect(x0, ya0, x1, ya1, fill: none, stroke: 0.5pt)
  for j in range(0, 12) {
    let amp = 2 + j * 1.6
    let pts = ()
    for i in range(0, 25) {
      let t = i / 24
      let y = ya1 - 22 - amp * (1 - 2 * t) * calc.sin(calc.pi * (0.15 + 0.7 * t)) * (0.4 + 0.6 * calc.sin(calc.pi * t))
      pts.push((x0 + t * (x1 - x0), y))
    }
    curve(pts, stroke: st(if calc.even(j) { rgb("#1f4fa8") } else { rgb("#c02020") }, 0.5pt))
  }
  txt(x0, ya0 + 6, [轨道偏移], size: 4.5pt, anchor: "left")

  // --- 下：硬边场模型 ---
  let yb0 = 60
  let yb1 = 105
  rect(x0, yb0, x1, yb1, fill: none, stroke: 0.5pt)
  for j in range(0, 12) {
    let amp = 5 + j * 1.5
    let pts = (
      (x0, yb0 + 22), (x0 + 60, yb0 + 22), (x0 + 78, yb0 + 22 - amp * 0.25),
      (x0 + 105, yb0 + 22 - amp), (x0 + 145, yb0 + 22 - amp), (x0 + 170, yb0 + 22 + amp * 0.4),
      (x0 + 210, yb0 + 22 + amp * 0.4), (x0 + 230, yb0 + 22 - amp * 0.7), (x0 + 270, yb0 + 22 - amp * 0.7),
      (x0 + 290, yb0 + 22), (x1, yb0 + 22),
    )
    curve(pts, stroke: st(if calc.even(j) { rgb("#1f4fa8") } else { rgb("#c02020") }, 0.5pt))
  }
  txt(x0, yb0 + 6, [B(s)], size: 4.5pt, anchor: "left")
})
