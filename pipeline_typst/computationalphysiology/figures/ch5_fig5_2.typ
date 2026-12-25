// ============================================================
//  ch5_fig5_2 —— 图 5.2 心脏电生理模型 2 折 / 0.5 折参数缩放热图
//  原图 1339×1626 px。上下两幅 21×6 热图：
//  上：2-fold scalar（色标 −1–3，白=1）；下：0.5-fold scalar
//  （色标 0–2，白=1）。列为 EE、TE、v_half、peak_INa、peak_ICa、
//  late_ICa；行为离子通道/门控参数。单元格数值按原图颜色近似读取。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 1339
#let H = 1626
#let u = 13.0cm / W
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#let c-blue = (40, 60, 220)
#let c-white = (255, 255, 255)
#let c-red = (232, 40, 40)
#let mix(a, b, f) = rgb(int(calc.round(a.at(0) * (1 - f) + b.at(0) * f)), int(calc.round(a.at(1) * (1 - f) + b.at(1) * f)), int(calc.round(a.at(2) * (1 - f) + b.at(2) * f)))
// 热图配色：lo=蓝，mid=白，hi=红
#let hcol(v, lo, mid, hi) = {
  if v >= mid {
    let f = calc.max(0, calc.min(1, (v - mid) / (hi - mid)))
    mix(c-white, c-red, f)
  } else {
    let f = calc.max(0, calc.min(1, (mid - v) / (mid - lo)))
    mix(c-white, c-blue, f)
  }
}

// 行名（21 行）与列名
#let rowlab = (
  [$V_("GKmax")$], [$K_("GK")$], [$V_("PFKmax")$], [$K_("PFK")$], [$h_("PFK")$],
  [$V_("GAPDHmax")$], [$g_("Kv")$], [$g_("BK")$], [$g_("Na")$], [$g_("CaL")$],
  [$g_("CaPQ")$], [$g_("CaT")$], [$g_("KATP")$], [$g_("HERG")$], [$V_("hNa")$],
  [$n_("hNa")$], [$V_("mNa")$], [$V_("hNalow")$], [$n_("hNalow")$], [$g_("Nalow")$], [$V_("mNalow")$],
)
#let collab = ([EE], [TE], [$v_("half")$], [$"peak"_("INa")$], [$"peak"_("ICa")$], [$"late"_("ICa")$])

// 2 折缩放矩阵（21×6）
#let g2 = (
  (1,1,1,1,1,1), (1,1,1,1,1,1), (1,1,1,1,1,1), (1,1,1,1,1,1), (1,1,1,1,1,1),
  (1,1,1,1,1,1), (1,1,1,1,1,1), (1,1,1,1,1,1),
  (1,1,1,1.35,1,1.25), (1,1,1.35,1.60,1.45,1.65), (2.35,2.90,2.05,2.15,1.95,2.35),
  (1,1,1,1,1,1), (1,1,1,1,1,1), (1,1,1,1,1,1),
  (1,1,0.62,-0.45,1,1), (1,1,1,1,1,1.25), (1,1,1,1,1,1),
  (1,1,0.52,0.48,1,1), (1,1,1,1,1,1), (1,1,1.35,1.30,1,1), (1,1,1,1,1,1),
)
// 0.5 折缩放矩阵（21×6）
#let g05 = (
  (1,1,1,1,1,1), (1,1,1,1,1,1), (1,1,1,1,1,1), (1,1,1,1,1,1), (1,1,1,1,1,1),
  (1,1,1,1,1,1), (1,1,1,1,1,1), (1,1,1,1,1,1),
  (1,1,0.80,0.62,1,0.68), (1,1,1,0.62,0.60,0.58), (0.22,0.32,1,0.60,0.62,0.55),
  (1,1,1,1,1,1), (1,1,1,1,1,1), (1,1,1,1,1,1),
  (1,1,0.68,1,1.25,1.20), (1,1,1,1,1,1.20), (1,1,1,1,1,1),
  (1,1,1,1.55,1.65,1.95), (1,1,1,1,1,1), (1,1,0.65,1,0.70,1), (1,1,1,1,1,1),
)

// 绘制一幅热图
#let heat(x0, y0, x1, y1, mat, lo, mid, hi, cbticks, title, cbtitle_vals) = {
  let nr = 21
  let nc = 6
  let cw = (x1 - x0) / nc
  let rh = (y1 - y0) / nr
  // 标题
  p-text(u, (x0 + x1) / 2, y0 - 16, title, size: 13pt, weight: "bold")
  // 单元格
  for r in range(nr) {
    for c in range(nc) {
      let v = mat.at(r).at(c)
      let cx0 = x0 + c * cw
      let cy0 = y0 + r * rh
      draw.rect(p-pt(cx0, cy0, u), p-pt(cx0 + cw, cy0 + rh, u), fill: hcol(v, lo, mid, hi), stroke: 0.5pt + rgb("#8a8a8a"))
    }
  }
  // 外框
  draw.rect(p-pt(x0, y0, u), p-pt(x1, y1, u), fill: none, stroke: 1.2pt + rgb("#333333"))
  // 行名（右侧对齐）
  for r in range(nr) {
    p-text(u, x0 - 8, y0 + (r + 0.5) * rh, rowlab.at(r), size: 7.2pt, anchor: "east")
  }
  // 列名
  for c in range(nc) {
    p-text(u, x0 + (c + 0.5) * cw, y1 + 24, collab.at(c), size: 8.6pt)
  }
  // 色标
  let cbx0 = x1 + 26
  let cbx1 = x1 + 54
  let steps = 100
  for i in range(steps) {
    let t = 1 - i / (steps - 1)       // 顶部最大、底部最小
    let v = lo + t * (hi - lo)
    let sy0 = y0 + i * (y1 - y0) / steps
    draw.rect(p-pt(cbx0, sy0, u), p-pt(cbx1, sy0 + (y1 - y0) / steps, u), fill: hcol(v, lo, mid, hi), stroke: none)
  }
  draw.rect(p-pt(cbx0, y0, u), p-pt(cbx1, y1, u), fill: none, stroke: 0.8pt + rgb("#333333"))
  // 色标刻度
  for (v, lab) in cbticks {
    let yy = y1 - (v - lo) / (hi - lo) * (y1 - y0)
    draw.line(p-pt(cbx1, yy, u), p-pt(cbx1 + 6, yy, u), stroke: 0.8pt + rgb("#333333"))
    p-text(u, cbx1 + 9, yy, lab, size: 7.4pt, anchor: "west")
  }
}

#context canvas({
  p-rect(u, 0, 0, W, H, fill: white)

  // ---------------- 上：2-fold ----------------
  heat(112, 42, 1190, 710, g2, -1, 1, 3,
    ((-1, "−1"), (0, "0"), (0.5, "0.5"), (1, "1"), (1.5, "1.5"), (2, "2"), (2.5, "2.5"), (3, "3")),
    [2 倍标量], none)

  // ---------------- 下：0.5-fold ----------------
  heat(112, 862, 1190, 1530, g05, 0, 1, 2,
    ((0, "0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1, "1"), (1.2, "1.2"), (1.4, "1.4"), (1.6, "1.6"), (1.8, "1.8"), (2, "2")),
    [0.5 倍标量], none)
})
