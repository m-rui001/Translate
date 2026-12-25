// =====================================================================
// 图 2.3 —— 假设 E0=0.3 mV/m 时赤道平面内低能粒子的漂移轨道（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig2_3.png（631×683 px）
// 内容：半圆形磁层顶（左端为 noon 正午），地球半黑半白，横轴为 L 壳层
//       （距地心 10、8、6、2 R_E 刻度）；密集点线为不同投掷角粒子的漂移轨道。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 631
#let H = 683
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)

#canvas({
  bg(W, H, u)

  // 地心与半圆外边界（磁层顶）
  let ex = 382
  let ey = 350
  let R = 305
  // 外边界：左半圆 + 上/下向右侧延伸的弧线
  curve(((ex, ey + R), (ex - R * 0.5, ey + R * 0.84), (ex - R * 0.86, ey + R * 0.5),
         (ex - R, ey - 10), (ex - R * 0.9, ey - R * 0.45), (ex - R * 0.55, ey - R * 0.82),
         (ex, ey - R)), u, color: ink, w: lw(1.6, u))
  // 右侧延长线（上下两条）
  curve(((ex, ey - R), (ex + 60, ey - R + 14), (W, ey - R + 30)), u, color: ink, w: lw(1.4, u))
  curve(((ex, ey + R), (ex + 150, ey + R - 40)), u, color: ink, w: lw(1.4, u))

  // 横轴（noon 方向向左）与刻度
  draw.line(P(145, ey, u), P(ex, ey, u), stroke: (paint: ink, thickness: lw(1.2, u)))
  let tick(L) = ex - L / 11 * (ex - 145)
  for (L, lab) in ((10, "10"), (8, "8"), (6, "6"), (2, "2")) {
    let xx = tick(L)
    draw.line(P(xx, ey, u), P(xx, ey - 14, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.content(P(xx, ey + 20, u), anchor: "center", text(font: sfont, size: 12pt)[#lab])
  }
  draw.content(P(86, ey, u), anchor: "center", text(font: sfont, size: 17pt)[正午])

  // 地球：半黑半白（右半黑）
  circ(ex, ey, 36, u, fill: white, color: ink, w: lw(1.5, u))
  let half = ()
  for k in range(0, 19) {
    let a = -90deg + k * 10deg
    half.push((ex + 36 * calc.cos(a), ey + 36 * calc.sin(a)))
  }
  poly(half, u, fill: ink, color: ink, w: 0.1pt)

  // ---------- 点线漂移轨道 ----------
  // 原图中漂移轨道为围绕地球的偏心椭圆：向日侧（左）被压缩，
  // 夜侧（右）拉长；多条轨道在下方（夜侧赤道面）交叉汇聚。
  let drift(rx, ry, cy) = {
    let ps = ()
    for k in range(0, 181) {
      let t = k / 180 * 2 * calc.pi
      let x = ex + 12 + rx * calc.cos(t)
      let y = ey + cy + ry * calc.sin(t)
      ps.push((x, y))
    }
    draw.line(..tr(ps, u), stroke: (paint: ink, thickness: lw(2.4, u), dash: (1.3pt, 2.0pt), cap: "round"))
  }
  // 靠近地球的稠密轨道（小投掷角）
  for j in range(0, 7) {
    drift(70 + j * 26, 55 + j * 24, 4 + j * 6)
  }
  // 外部稀疏轨道（大投掷角，向右/向下拉长）
  for j in range(0, 11) {
    drift(130 + j * 17, 80 + j * 21, 8 + j * 9)
  }
  // 夜侧下方汇聚的窄椭圆（体现轨道在子午面下的交叉）
  for j in range(0, 4) {
    drift(36 + j * 18, 90 + j * 35, 110 + j * 15)
  }
  // 图上另有一些接近水平穿过夜侧的点线
  for j in range(0, 4) {
    let yy = ey - 190 + j * 35
    curve(((ex + 25, yy + 30), (ex + 90, yy + 10), (ex + 150, yy - 5)), u, color: ink, w: lw(2.2, u), dash: (1.3pt, 2.0pt))
  }
})
