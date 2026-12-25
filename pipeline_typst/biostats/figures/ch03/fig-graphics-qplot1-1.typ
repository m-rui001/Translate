// 图 3.7 —— qplot 绘制的样本分组计数条形图（原图 800×640，ggplot 风格）
// 深灰色柱（#4D4D4D），x=样本组（8 组），y=n；x 轴标签较长而相互重叠（与原图一致）。
#import "/figures/_vec_common.typ": *
#let W = 800
#let H = 640
#let u = 10 / W
#let groups = (("E3.25", 36), ("E3.25 (FGF4-KO)", 17), ("E3.5 (EPI)", 11), ("E3.5 (FGF4-KO)", 8), ("E3.5 (PE)", 11), ("E4.5 (EPI)", 4), ("E4.5 (FGF4-KO)", 10), ("E4.5 (PE)", 4))

#fig(W, H, u, P => {
  let px0 = 65
  let px1 = 660
  let py0 = 35
  let py1 = 540
  let xc(i) = 115 + i * 70
  let y(v) = py1 - v / 36.5 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (xc(0), xc(1), xc(2), xc(3), xc(4), xc(5), xc(6), xc(7)), yg: (y(0), y(10), y(20), y(30)))
  for (i, (lab, v)) in groups.enumerate() {
    box(P, xc(i) - 26, y(v), xc(i) + 26, y(0), fill: rgb("#4D4D4D"), paint: none)
    t(P, xc(i), py1 + 12, lab, size: 6.6pt, anchor: "center", rot: 90deg)
  }
  for v in (0, 10, 20, 30) { t(P, px0 - 8, y(v), str(v), size: 9.5pt, anchor: "end") }
  t(P, 360, 625, "样本组", size: 12pt, anchor: "center")
  t(P, 22, 290, "n", size: 12pt, anchor: "center", rot: 90deg)
}, size: 8pt)
