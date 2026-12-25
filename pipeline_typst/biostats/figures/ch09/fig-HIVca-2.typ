#import "../_vec_common.typ": *
// HIV 突变数据对应分析：Dim1 vs Dim3
#fig(720, 480, 11 / 720, P => {
  draw.rect(P(55, 30), P(680, 370), fill: white, stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(330, 30), P(330, 370), stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  draw.line(P(55, 215), P(680, 215), stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  let purple = rgb("#8a2be2")
  for k in range(190) {
    let x = 290 + 85 * calc.sin(k * 0.69) * calc.sin(k * 0.13) + 40 * calc.cos(k * 0.41)
    let y = 190 - 40 * calc.sin(k * 0.57) - 22 * calc.cos(k * 0.27)
    draw.circle(P(x, y), radius: 2.0pt, fill: purple, stroke: none)
  }
  for (s, x, y) in (("215E", 255, 70), ("68G", 130, 225), ("214D", 145, 145), ("211G", 120, 300),
    ("165L", 160, 260), ("178V", 175, 300), ("173V", 190, 325), ("172V", 205, 330),
    ("69G", 250, 90), ("19N", 285, 100), ("21F", 300, 115), ("227L", 350, 100),
    ("228H", 320, 135), ("190S", 275, 160), ("17B", 360, 190), ("18C", 395, 195)) {
    t(P, x, y, s, size: 8pt, fill: purple)
  }
  t(P, 350, 400, [Dim1 (20.2%)], size: 9pt, anchor: "center")
  t(P, 25, 200, [Dim3 (8.5%)], size: 9pt, anchor: "center", rot: -90deg)
  for (x, s) in ((90, [-0.5]), (210, [0.0]), (330, [0.5]), (490, [1.0]), (630, [1.5])) {
    t(P, x, 380, s, size: 8pt, anchor: "center")
  }
  for (y, s) in ((70, [0.6]), (130, [0.3]), (215, [0.0]), (315, [-0.3])) {
    t(P, 45, y, s, size: 8pt, anchor: "end")
  }
})
