// 图 3.13 —— 完整呈现的样本分组条形图（原图 800×640，ggplot 风格）
// x 轴 样本组（8 组，标签竖排），y 轴 n；右侧图例 分组 用 8 种颜色区分各组。
#import "/figures/_vec_common.typ": *
#let W = 800
#let H = 640
#let u = 9 / W

#let groups = (
  ("E3.25", 35, rgb("#C4A5DE")),
  ("E3.25 (FGF4-KO)", 17, rgb("#F5B86A")),
  ("E3.5 (EPI)", 11, rgb("#A9C7E8")),
  ("E3.5 (FGF4-KO)", 8, rgb("#F0942B")),
  ("E3.5 (PE)", 11, rgb("#B5D99C")),
  ("E4.5 (EPI)", 4, rgb("#4B8FC7")),
  ("E4.5 (FGF4-KO)", 10, rgb("#D73027")),
  ("E4.5 (PE)", 4, rgb("#3FA34D")),
)

#fig(W, H, u, P => {
  let px0 = 55
  let px1 = 520
  let py0 = 20
  let py1 = 490
  let y(v) = 470 - v * 12.7 // 0..35
  let xc(i) = 95 + i * 52
  gpanel(P, px0, py0, px1, py1, xg: (xc(0), xc(1), xc(2), xc(3), xc(4), xc(5), xc(6), xc(7)), yg: (y(0), y(10), y(20), y(30)))
  for (i, (lab, n, col)) in groups.enumerate() {
    box(P, xc(i) - 18, y(n), xc(i) + 18, y(0), fill: col, paint: none)
    // 竖排 x 标签
    t(P, xc(i) + 6, py1 + 12, lab, size: 8pt, anchor: "end", rot: 90deg)
  }
  for (v, lab) in ((0, "0"), (10, "10"), (20, "20"), (30, "30")) {
    t(P, px0 - 6, y(v), lab, size: 8.5pt, anchor: "end")
  }
  t(P, 300, 610, "样本组", size: 10pt, anchor: "center")
  t(P, 20, 250, "n", size: 10pt, anchor: "center", rot: 90deg)
  // 图例
  let lx = 560
  let ly = 150
  t(P, lx + 45, ly - 14, "分组", size: 9.5pt, anchor: "center")
  for (i, (lab, n, col)) in groups.enumerate() {
    let yy = ly + 10 + i * 30
    box(P, lx + 25, yy, lx + 60, yy + 22, fill: col, paint: none)
    t(P, lx + 68, yy + 12, lab, size: 8pt, anchor: "start")
  }
}, size: 8pt)
