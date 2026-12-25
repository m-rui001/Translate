// =====================================================================
// 图 4.18 —— 空心圆轴受扭的变形与几何（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_18.png（717×414 px）
//
// 上：圆柱轴受扭，两端截面相对转角 φ，端部标 α，长 L；
// 下：空心圆筒（外半径 r，壁厚 Δr）的微元，标 θ、φ、Δr、r。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 717
#let H = 414
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.4pt)
#let thin = stroke(paint: ink, thickness: 1.0pt)
#let dash = (paint: ink, thickness: 1.0pt, dash: (4pt, 4pt))

// 椭圆折线
#let ell(cx, cy, rx, ry, stroke-obj: st, fill: none, n: 60) = {
  let pts = ()
  for i in range(0, n) {
    let a = 2 * calc.pi * i / n
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, stroke: stroke-obj, fill: fill)
}

// 阴影椭圆（端面填充）
#let ellipse-fill(cx, cy, rx, ry, step: 5) = {
  ell(cx, cy, rx, ry)
  let yy = cy - ry + 3
  while yy < cy + ry {
    let t = (yy - cy) / ry
    let half = rx * calc.sqrt(calc.max(0, 1 - t * t))
    if half > 1 {
      draw.line(P(cx - half, yy), P(cx + half, yy), stroke: thin)
    }
    yy += step
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上：受扭圆轴 =================
  // 轴线（带两端圆点）
  draw.line(P(12, 55), P(700, 44), stroke: thin)
  draw.circle(P(12, 55), radius: 5 * u, fill: ink, stroke: none)
  draw.circle(P(700, 44), radius: 5 * u, fill: ink, stroke: none)
  // 左端面（阴影椭圆）
  ellipse-fill(68, 42, 18, 32)
  // 右端面（阴影椭圆）
  ellipse-fill(650, 42, 18, 32)
  // 圆柱上/下母线
  draw.line(P(68, 10), P(650, 10), stroke: st)
  draw.line(P(68, 74), P(650, 74), stroke: st)
  // 中间环向截面线（弧线）
  for x in (160, 245, 330, 415, 500, 575) {
    let arc = ()
    for i in range(0, 31) {
      let t = i / 30
      let xx = x - 12 + 22 * t
      let yy = 10 + 64 * t
      arc.push(P(xx, yy + 4 * calc.sin(calc.pi * t)))
    }
    draw.line(..arc, stroke: st)
  }
  // 右侧转角 φ 弧
  let arc-phi = ()
  for i in range(0, 21) {
    let a = (100 + 55 * i / 20) * 1deg
    arc-phi.push(P(592 + 30 * calc.cos(a), 72 + 26 * calc.sin(a)))
  }
  draw.line(..arc-phi, stroke: st, mark: (end: "stealth", scale: 0.55))
  draw.content(P(590, 112), text(size: 10pt, fill: ink, $phi$), anchor: "center")
  // 右端 α 标注
  draw.line(P(672, 12), P(698, 12), stroke: thin)
  draw.line(P(672, 68), P(698, 68), stroke: thin)
  draw.line(P(688, 14), P(688, 64), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.5))
  draw.content(P(702, 38), text(size: 10pt, fill: ink, $alpha$), anchor: "center")
  // 轴向偏移辅助线（右端）
  draw.line(P(580, 24), P(580, 102), stroke: dash)
  draw.line(P(580, 24), P(642, 24), stroke: thin, mark: (end: "stealth", scale: 0.55))
  // 长度 L
  draw.line(P(68, 92), P(68, 152), stroke: thin)
  draw.line(P(650, 92), P(650, 152), stroke: thin)
  draw.line(P(74, 140), P(330, 140), stroke: thin, mark: (start: "stealth", scale: 0.75))
  draw.line(P(380, 140), P(646, 140), stroke: thin, mark: (end: "stealth", scale: 0.75))
  draw.content(P(355, 140), text(size: 12pt, fill: ink, style: "italic", $L$), anchor: "center")

  // ================= 下：空心圆筒 =================
  // 左端外椭圆
  ell(140, 302, 78, 106)
  // 左端后半虚线
  let half = ()
  for i in range(0, 31) {
    let a = (90 + 180 * i / 30) * 1deg
    half.push(P(140 + 78 * calc.cos(a), 302 + 106 * calc.sin(a)))
  }
  draw.line(..half, stroke: dash)
  // 上下母线
  draw.line(P(140, 196), P(544, 204), stroke: st)
  draw.line(P(140, 408), P(544, 412), stroke: st)
  // 右端外圈 + 内圈（环形，阴影）
  ell(548, 306, 64, 106)
  // 环形阴影：内圈
  ell(548, 306, 52, 90)
  let yy = 210
  while yy < 402 {
    let t = (yy - 306) / 106
    let half-out = 64 * calc.sqrt(calc.max(0, 1 - t * t))
    let t2 = (yy - 306) / 90
    let half-in = 52 * calc.sqrt(calc.max(0, 1 - t2 * t2))
    if half-out > 5 {
      // 左右两侧环带（竖直方向阴影线）
      draw.line(P(548 - half-out, yy), P(548 - calc.min(half-in, half-out), yy), stroke: thin)
      draw.line(P(548 + calc.min(half-in, half-out), yy), P(548 + half-out, yy), stroke: thin)
    }
    yy += 7
  }
  // 圆筒中间剖切开口（阴影小段 + 折线）
  let cut = ((248, 254), (348, 258), (368, 330), (336, 366), (244, 362))
  draw.line(..cut.map(p => P(p.at(0), p.at(1))), close: true, stroke: thin, fill: white)
  for i in range(0, 12) {
    let yy2 = 266 + i * 8
    draw.line(P(252, yy2 + 20), P(340, yy2), stroke: thin)
  }
  // 轴线
  draw.line(P(6, 332), P(690, 302), stroke: thin)
  draw.circle(P(6, 332), radius: 4 * u, fill: ink, stroke: none)
  // 角度 θ 与 φ
  draw.content(P(432, 288), text(size: 10pt, fill: ink, $theta$), anchor: "center")
  // 从圆心到右侧的线
  draw.line(P(548, 306), P(430, 250), stroke: thin, mark: (end: "stealth", scale: 0.5))
  draw.line(P(548, 306), P(430, 360), stroke: thin, mark: (end: "stealth", scale: 0.5))
  draw.content(P(530, 356), text(size: 10pt, fill: ink, $phi$), anchor: "center")
  // Δr 标注
  draw.line(P(610, 190), P(640, 190), stroke: thin)
  draw.line(P(620, 190), P(560, 222), stroke: thin, mark: (end: "stealth", scale: 0.55))
  draw.content(P(610, 180), text(size: 9.5pt, fill: ink, $Delta r$), anchor: "center")
  // r 标注
  draw.line(P(590, 184), P(680, 184), stroke: thin)
  draw.line(P(560, 302), P(680, 302), stroke: thin)
  draw.line(P(660, 188), P(660, 300), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.75))
  draw.content(P(676, 242), text(size: 10pt, fill: ink, $r$), anchor: "center")
})
