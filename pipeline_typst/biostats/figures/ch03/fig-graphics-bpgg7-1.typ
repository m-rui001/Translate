// 图 3.14 —— 极坐标中的样本分组条形图（原图 800×640，ggplot 风格）
// 与图 3.13 相同的数据在 coord_polar() 下变成同心圆网格上的扇形柱；右侧图例同色。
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

// 极坐标扇形：角度以度计（屏幕坐标：0° 向右、顺时针为正）
#let wedge(P, cx, cy, r0, r1, a0, a1, fill) = {
  let pts = ()
  for k in range(9) {
    let a = (a0 + (a1 - a0) * k / 8) * calc.pi / 180
    pts.push((cx + r1 * calc.cos(a), cy + r1 * calc.sin(a)))
  }
  for k in range(9) {
    let a = (a1 + (a0 - a1) * k / 8) * calc.pi / 180
    pts.push((cx + r0 * calc.cos(a), cy + r0 * calc.sin(a)))
  }
  ln(P, pts, closed: true, fill: fill, paint: none)
}

#fig(W, H, u, P => {
  let cx = 250
  let cy = 310
  let R = 190 // 半径 35 对应 190px
  // 灰色圆形面板
  cr(P, cx, cy, 218 * u, fill: rgb("#EBEBEB"), paint: none)
  // 同心圆（对应 y 刻度 10,20,30）与放射线
  for v in (10, 20, 30) {
    cr(P, cx, cy, v / 35 * R * u, fill: none, paint: white, sw: 0.8pt)
  }
  for i in range(8) {
    let a = (90 - i * 45) * calc.pi / 180
    seg(P, cx, cy, cx + 218 * calc.cos(a), cy + 218 * calc.sin(a), paint: white, sw: 0.8pt)
  }
  // 扇形柱（顺时针：第一组在正上方偏右）
  for (i, (lab, n, col)) in groups.enumerate() {
    let a0 = 90 - (i + 1) * 45 + 2.5
    let a1 = 90 - i * 45 - 2.5
    let r1 = n / 35 * R
    wedge(P, cx, cy, 0, r1, a0, a1, col)
  }
  // 圆周标签
  let labels = (
    ((-10, 60), "E3.25"), ((18, 32), "E3.25 (FGF4-KO)"), ((-35, 32), "E3.5 (EPI)"),
    ((-78, 35), "E3.5 (FGF4-KO)"), ((-125, 32), "E3.5 (PE)"), ((178, 32), "E4.5 (EPI)"),
    ((140, 35), "E4.5 (FGF4-KO)"), ((98, 32), "E4.5 (PE)"),
  )
  // 标签按角度放在圆周外：使用极坐标定位
  let angs = (72, 27, -18, -63, -108, -153, 162, 117)
  for (i, (lab, n, col)) in groups.enumerate() {
    let a = angs.at(i) * calc.pi / 180
    let rr = 232
    t(P, cx + rr * calc.cos(a), cy - rr * calc.sin(a), lab, size: 7.6pt, fill: rgb("#555555"), anchor: "center")
  }
  // 半径刻度 10,20,30（沿右上方标注）
  for v in (10, 20, 30) {
    let rr = v / 35 * R
    t(P, cx + rr * 0.71, cy - rr * 0.71, str(v), size: 7pt, fill: rgb("#555555"), anchor: "center", rot: -45deg)
  }
  // 图例
  let lx = 570
  let ly = 180
  t(P, lx + 45, ly - 16, "分组", size: 9.5pt, anchor: "center")
  for (i, (lab, n, col)) in groups.enumerate() {
    let yy = ly + 10 + i * 30
    box(P, lx + 25, yy, lx + 60, yy + 22, fill: col, paint: none)
    t(P, lx + 68, yy + 12, lab, size: 8pt, anchor: "start")
  }
}, size: 8pt)
