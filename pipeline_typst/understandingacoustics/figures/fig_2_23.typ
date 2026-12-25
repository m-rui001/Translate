// =====================================================================
// 图 2.23 —— 动圈检波器/加速度计的集总参数模型（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_23.png（543×383 px）
//
// 刚性外壳（Rigid Case）内：顶部弹簧 k 悬挂质量块 m；质量块下方接阻尼器 R_m，
// 阻尼器另一端固定于外壳底部；右侧壁有黏性阻尼/背面墙；底部为振动基面
// （Vibrating Surface）。标出相对位移 z、外壳位移 X1 与质量相对位移 X2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 543
#let H = 383
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.4pt)

// 垂直弹簧
#let spring-v(x0, y0, y1, n, r: 15) = {
  let lead = 4
  let ya = y0 + lead
  let yb = y1 - lead
  let pts = ((x0, y0),)
  let steps = n * 40
  for i in range(steps + 1) {
    let t = i / steps
    let th = 2 * calc.pi * n * t
    let y = ya + (yb - ya) * t - r * 0.62 * calc.sin(th)
    let x = x0 + r * calc.cos(th)
    pts.push((x, y))
  }
  pts.push((x0, y1))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}

// 斜线阴影填充区（矩形内 45° 斜线）
#let hatch-rect(x0, y0, x1, y1, step: 21) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: st, fill: white)
  // 裁剪在矩形内：沿对角线方向逐条绘制并截断到矩形边界
  let ww = x1 - x0
  let hh = y1 - y0
  let n = int((ww + hh) / step) + 2
  for i in range(n) {
    let c = x0 - hh + i * step // 斜线在 y=y1 处的 x 截距
    // 直线 y - y0 = -(x - (c + (y1-y0))) → 参数化
    let p1x = calc.max(x0, c)
    let p1y = y1 - (p1x - c)
    let p2x = calc.min(x1, c + hh)
    let p2y = y1 - (p2x - c)
    if p2x > p1x + 0.1 {
      draw.line(P(p1x, p1y), P(p2x, p2y), stroke: stroke(paint: ink, thickness: 1pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 振动基面（底部阴影块） ----------
  hatch-rect(0, 253, 543, 314, step: 19)
  // 基面上的白色标签框
  draw.rect(P(103, 294), P(315, 348), fill: white, stroke: none)
  draw.content(P(209, 322), text(size: 8.5pt, fill: ink, font: ("Arial",))[振动表面], anchor: "center")

  // ---------- 刚性外壳 ----------
  draw.line(P(85, 2), P(350, 2), stroke: st)
  draw.line(P(85, 2), P(85, 253), stroke: st)
  draw.line(P(350, 2), P(350, 253), stroke: st)
  draw.line(P(85, 253), P(350, 253), stroke: st)
  // 外壳右侧内壁的黏性阻尼面（竖条阴影）
  for i in range(11) {
    let yy = 100 + i * 10
    draw.line(P(341, yy), P(350, yy + 9), stroke: stroke(paint: ink, thickness: 0.9pt))
  }
  // 指示“Rigid Case”的箭头
  draw.line(P(455, 38), P(358, 38), stroke: st, mark: (end: "stealth", scale: 0.7))
  draw.content(P(495, 22), text(size: 8pt, fill: ink, font: ("Arial",))[刚性], anchor: "center")
  draw.content(P(495, 52), text(size: 8pt, fill: ink, font: ("Arial",))[外壳], anchor: "center")

  // ---------- 弹簧 k ----------
  draw.line(P(223, 2), P(223, 10), stroke: st)
  spring-v(223, 10, 90, 7, r: 9)
  draw.content(P(188, 52), text(size: 9pt, fill: ink, $k$), anchor: "center")

  // ---------- 质量块 m ----------
  draw.rect(P(180, 90), P(258, 154), stroke: st, fill: white)
  draw.content(P(216, 120), text(size: 11pt, fill: ink, $m$), anchor: "center")

  // ---------- 阻尼器 R_m ----------
  draw.line(P(219, 154), P(219, 170), stroke: st)
  // 缸体：开口向上 U 形
  draw.line(P(200, 172), P(200, 214), stroke: st)
  draw.line(P(240, 172), P(240, 214), stroke: st)
  draw.line(P(200, 214), P(240, 214), stroke: st)
  // 活塞板与活塞杆
  draw.line(P(209, 184), P(231, 184), stroke: st)
  draw.line(P(219, 172), P(219, 184), stroke: st)
  // 缸底连接杆到外壳底面
  draw.line(P(219, 214), P(219, 253), stroke: st)
  draw.content(P(162, 198), text(size: 9pt, fill: ink, $R_m$), anchor: "center")

  // ---------- 位移标记 ----------
  // z：质量块向右的位移箭头
  draw.line(P(258, 121), P(305, 121), stroke: st, mark: (end: "stealth", scale: 0.7))
  draw.content(P(282, 108), text(size: 11pt, fill: ink, $z$), anchor: "center")
  // X2：质量块左侧引出的竖直向上箭头
  draw.line(P(180, 168), P(130, 168), P(130, 110), stroke: st, mark: (end: "stealth", scale: 0.7))
  draw.content(P(114, 88), text(size: 10pt, fill: ink, $X_2$), anchor: "center")
  // X1：右侧外壳/基面的位移箭头
  draw.line(P(395, 253), P(395, 203), P(482, 203), stroke: st, mark: (end: "stealth", scale: 0.7))
  draw.content(P(445, 180), text(size: 9pt, fill: ink, $X_1$), anchor: "center")
  // 右侧固定阴影墙
  hatch-rect(485, 185, 543, 265, step: 16)
})
