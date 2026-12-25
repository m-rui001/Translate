// 图 3.8 —— 按样本分组着色的计数条形图（原图 800×640，ggplot 风格）
// 8 根柱使用 样本组 默认色相，右侧带 分组 图例。
#import "/figures/_vec_common.typ": *
#let W = 800
#let H = 640
#let u = 10 / W
#let groups = (
  ("E3.25", 36, rgb("#C4A5DE")),
  ("E3.25 (FGF4-KO)", 17, rgb("#F5B86A")),
  ("E3.5 (EPI)", 11, rgb("#A9C7E8")),
  ("E3.5 (FGF4-KO)", 8, rgb("#F0942B")),
  ("E3.5 (PE)", 11, rgb("#B5D99C")),
  ("E4.5 (EPI)", 4, rgb("#4B8FC7")),
  ("E4.5 (FGF4-KO)", 10, rgb("#D73027")),
  ("E4.5 (PE)", 4, rgb("#3FA34D")),
)

#fig(W, H, u, P => {
  let px0 = 65
  let px1 = 640
  let py0 = 35
  let py1 = 540
  let xc(i) = 110 + i * 67
  let y(v) = py1 - v / 36.5 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (xc(0), xc(1), xc(2), xc(3), xc(4), xc(5), xc(6), xc(7)), yg: (y(0), y(10), y(20), y(30)))
  for (i, (lab, v, col)) in groups.enumerate() {
    box(P, xc(i) - 25, y(v), xc(i) + 25, y(0), fill: col, paint: none)
    t(P, xc(i), py1 + 12, lab, size: 6.6pt, anchor: "center", rot: 90deg)
  }
  for v in (0, 10, 20, 30) { t(P, px0 - 8, y(v), str(v), size: 9.5pt, anchor: "end") }
  t(P, 350, 625, "样本组", size: 12pt, anchor: "center")
  t(P, 22, 290, "n", size: 12pt, anchor: "center", rot: 90deg)
  // 图例
  let lx = 655
  let ly = 90
  t(P, lx + 10, ly - 16, "分组", size: 10.5pt, anchor: "start")
  for (i, (lab, v, col)) in groups.enumerate() {
    let yy = ly + i * 32
    box(P, lx, yy, lx + 32, yy + 26, fill: col, paint: none, radius: 3pt)
    t(P, lx + 40, yy + 18, lab, size: 7.2pt, anchor: "start")
  }
}, size: 8pt)
