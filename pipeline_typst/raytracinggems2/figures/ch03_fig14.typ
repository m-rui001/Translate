// ============================================================
// 图 3-14：平面、圆柱与球面上的采样点/等值线
// 左：倾斜平面上的网格线；中：圆柱上的水平环线；右：球面上的纬线。
// 灰线为网格/环线，橙色圆点为采样点，蓝点为极点。
// 坐标沿用原图 849×258 像素。
// ============================================================
#set page(width: 849pt, height: 258pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let orange = rgb(240, 150, 30)
#let blue = rgb(40, 80, 160)
#let gridgray = rgb(150, 150, 150)

// 采样椭圆弧/整椭圆
#let ell-pts(cx, cy, rx, ry, t0, t1, steps: 36) = {
  let pts = ()
  for i in range(steps + 1) {
    let t = (t0 + (t1 - t0) * i / steps) * calc.pi / 180
    pts += (P(cx + rx * calc.cos(t), cy + ry * calc.sin(t)),)
  }
  pts
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 258), fill: white, stroke: none)

  // ---------- 左：倾斜平面 ----------
  // 平面由四角定义：上左(98,38)、上右(240,38)、下右(268,188)、下左(70,188)
  let lerp(a, b, t) = (a.at(0) + (b.at(0) - a.at(0)) * t, a.at(1) + (b.at(1) - a.at(1)) * t)
  let tl = (98, 38); let tr = (240, 38); let br = (268, 188); let bl = (70, 188)
  // 横向 9 条线
  for k in range(9) {
    let t = k / 8
    let a = lerp(tl, bl, t)
    let b = lerp(tr, br, t)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1pt + gridgray)
  }
  // 纵向 8 条线
  for k in range(8) {
    let t = k / 7
    let a = lerp(tl, tr, t)
    let b = lerp(bl, br, t)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1pt + gridgray)
  }
  // 橙色采样点（沿各横线上的若干位置）
  let dots = (
    (0, 0.08, 5, 0.45), (0, 0.55, 6, 0.42), (1, 0.30, 8, 0.52), (1, 0.80, 9, 0.55),
    (2, 0.10, 7, 0.50), (2, 0.50, 8, 0.46), (2, 0.85, 6, 0.58), (3, 0.25, 5, 0.52),
    (3, 0.62, 6, 0.60), (4, 0.15, 4, 0.50), (4, 0.40, 7, 0.60), (4, 0.72, 8, 0.64),
    (5, 0.20, 6, 0.52), (5, 0.52, 7, 0.66), (5, 0.86, 6, 0.68), (6, 0.32, 5, 0.55),
    (6, 0.65, 7, 0.70), (7, 0.18, 6, 0.55), (7, 0.48, 7, 0.66), (7, 0.82, 8, 0.72),
  )
  for d in dots {
    let (row, tcol, dx, dy) = d
    let yrow = row / 8
    let a = lerp(tl, bl, yrow)
    let b = lerp(tr, br, yrow)
    let pt = lerp(a, b, tcol)
    draw.circle(P(pt.at(0) + dx, pt.at(1) + dy), radius: 4.5, fill: orange, stroke: none)
  }
  // 顶部蓝点
  let pt0 = lerp(lerp(tl, bl, 0.0), lerp(tr, br, 0.0), 0.38)
  draw.circle(P(pt0.at(0), pt0.at(1) - 2), radius: 5, fill: blue, stroke: none)

  // ---------- 中：圆柱 ----------
  let ccx = 368
  let top = 52
  let bot = 190
  let rx = 66
  // 两侧竖线
  draw.line(P(ccx - rx, top), P(ccx - rx, bot), stroke: 1.4pt + black)
  draw.line(P(ccx + rx, top), P(ccx + rx, bot), stroke: 1.4pt + black)
  // 水平圆环（0°..360°）
  for k in range(9) {
    let y = top + k * (bot - top) / 8
    draw.line(..ell-pts(ccx, y, rx, 16, 0, 360), stroke: 1pt + gridgray)
  }
  // 橙色采样点（在各环上）
  let cs = (
    (0, 215, 4.5), (0, 40, 5), (1, 300, 5), (1, 120, 4.5), (2, 200, 5),
    (2, 20, 4.5), (2, 260, 5), (3, 140, 4), (3, 330, 5), (3, 70, 4.5),
    (4, 240, 4.5), (4, 95, 5), (4, 350, 4.5), (5, 170, 4), (5, 20, 4.5),
    (5, 280, 5), (6, 110, 4.5), (6, 225, 5), (6, 330, 4), (7, 60, 4.5),
    (7, 190, 5), (7, 300, 4.5), (8, 130, 4), (8, 260, 5), (8, 30, 4.5),
  )
  for d in cs {
    let (ring, ang, rad) = d
    let y = top + ring * (bot - top) / 8
    let a = ang * calc.pi / 180
    let px = ccx + rx * calc.cos(a)
    let py = y + 16 * calc.sin(a) * 0.55
    let visible = calc.sin(a) >= -0.25
    if visible {
      draw.circle(P(px, py), radius: rad, fill: orange, stroke: none)
    }
  }
  // 顶部蓝点
  draw.circle(P(ccx + rx * calc.cos(2.2), top + 14), radius: 5, fill: blue, stroke: none)

  // ---------- 右：球面 ----------
  let scx = 660
  let scy = 128
  let sr = 82
  draw.circle(P(scx, scy), radius: sr, stroke: 1.5pt + black, fill: none)
  // 纬线（椭圆）
  let lats = (-55, -37, -19, 0, 19, 37, 55)
  for lat in lats {
    let a = lat * calc.pi / 180
    let ry = sr * calc.sin(a) * 0.42
    let y = scy + sr * calc.sin(a) * 0.9
    let rx = sr * calc.cos(a)
    draw.line(..ell-pts(scx, y, rx, ry, 0, 360), stroke: 1pt + gridgray)
  }
  // 橙色采样点（沿纬线）
  let sp = (
    (-55, 200), (-55, 40), (-37, 280), (-37, 120), (-19, 230), (-19, 60), (-19, 340),
    (0, 20), (0, 150), (0, 290), (19, 200), (19, 80), (19, 330),
    (37, 150), (37, 250), (37, 30), (55, 200), (55, 110), (55, 290),
  )
  for d in sp {
    let (lat, ang) = d
    let a = lat * calc.pi / 180
    let rx = sr * calc.cos(a)
    let ry = sr * calc.sin(a) * 0.42
    let y = scy + sr * calc.sin(a) * 0.9
    let t = ang * calc.pi / 180
    draw.circle(P(scx + rx * calc.cos(t), y + ry * calc.sin(t)), radius: 4.2, fill: orange, stroke: none)
  }
  // 极点蓝点
  draw.circle(P(scx + 8, scy - sr + 14), radius: 5, fill: blue, stroke: none)

  // 底部绿色分隔线
  draw.line(P(14, 242), P(833, 242), stroke: 4pt + rgb(0, 71, 49))
})
