#import "../_vec_common.typ": *
// 嵌套性 MST 置换检验直方图
#fig(640, 400, 10.5 / 640, P => {
  gpanel(P, 70, 20, 625, 340, xg: (110, 170, 230, 290, 350, 410, 470, 530, 610), yg: (35, 105, 180, 255, 325))
  let vals = (0.03, 0.05, 0.08, 0.14, 0.27, 0.36, 0.5, 0.72, 1.0, 0.94, 0.7, 0.78, 0.5, 0.42, 0.62, 0.54, 0.3, 0.16, 0.1, 0.08, 0.04, 0.01, 0.0, 0.0, 0.02)
  for (i, v) in vals.enumerate() {
    let xa = 95 + i * 21
    draw.rect(P(xa, 320), P(xa + 21, 320 - v * 280), fill: rgb("#555555"), stroke: none)
  }
  draw.line(P(565, 320), P(565, 280), stroke: (paint: rgb("#e01b1b"), thickness: 2.4pt))
  draw.circle(P(565, 262), radius: 5pt, fill: rgb("#e01b1b"), stroke: none)
  t(P, 350, 385, [纯边数量], size: 10pt, anchor: "center")
  for (x, s) in ((115, [220]), (275, [240]), (440, [260]), (595, [280]), (620, [300])) { t(P, x, 362, s, size: 8pt, anchor: "center") }
  for (y, s) in ((320, [0]), (255, [25]), (180, [50]), (105, [75]), (35, [100])) { t(P, 64, y, s, size: 8pt, anchor: "end") }
})
