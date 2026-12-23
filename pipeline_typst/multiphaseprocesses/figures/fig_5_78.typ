// =====================================================================
// 图 5.78 —— 间歇精馏/反应过程中测量值与模拟、状态估计轨迹的对比（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_78.png（935×685 px）
//
// 上、下两幅子图共享时间轴（Time/h，0~4 h）：
//   * 上：Level L / dm（0.154~0.158）
//   * 下：Mass fraction w / -（0.30~0.40）
// 每幅子图包含三条序列：
//   Sim（红色虚线，模拟值）、SE（黑色实线，状态估计值）、
//   Meas（黑色 × 符号 + 误差棒，测量值），右上角为圆角图例。
//
// 坐标约定：直接使用原图像素坐标（左上角为原点，y 向下），P(x,y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 935×685，宽 20 cm
#let u = 20 / 935
#set page(width: 20cm, height: 685 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// 调色板
#let c-ink  = rgb("#262626") // 坐标框、文字、SE 曲线与 Meas 符号
#let c-red  = rgb("#ED1C24") // Sim 红色虚线
#let c-box  = rgb("#6B696A") // 图例圆角边框

// ---------------------------------------------------------------------
// 两幅子图的几何与坐标变换（像素）
// ---------------------------------------------------------------------
#let x0 = 142.0
#let x1 = 903.5
#let top-y0 = 68.0   // 上面板顶边（0.158）
#let top-y1 = 228.0  // 上面板底边（0.154）
#let bot-y0 = 426.0  // 下面板顶边（0.40）
#let bot-y1 = 586.0  // 下面板底边（0.30）

// 时间 t（0~4 h）→ 像素 x
#let X(t) = x0 + (x1 - x0) * t / 4
// 上面板数值 → 像素 y（0.154 ↔ 228，0.158 ↔ 68）
#let Y1(v) = top-y1 - (v - 0.154) * (top-y1 - top-y0) / 0.004
// 下面板数值 → 像素 y（0.30 ↔ 586，0.40 ↔ 426）
#let Y2(v) = bot-y1 - (v - 0.30) * (bot-y1 - bot-y0) / 0.10

// 折线数据（t, v）→ 画布折线
#let ymap-line(pts, yf) = pts.map(p => P(X(p.at(0)), yf(p.at(1))))

// ---------------------------------------------------------------------
// 数据（取自原图逐点量取）
// ---------------------------------------------------------------------
// 上面板：Sim（红虚线）与 SE（黑实线）平滑轨迹
#let top-sim = (
  (0.00, 0.15620), (0.50, 0.15610), (1.00, 0.15605), (1.50, 0.15593),
  (2.00, 0.15582), (2.50, 0.15572), (3.00, 0.15578), (3.50, 0.15593),
  (4.00, 0.15608),
)
#let top-se = (
  (0.00, 0.15647), (0.40, 0.15610), (0.70, 0.15600), (1.10, 0.15615),
  (1.40, 0.15600), (1.60, 0.15566), (1.90, 0.15575), (2.30, 0.15578),
  (2.70, 0.15574), (3.00, 0.15588), (3.30, 0.15603), (3.60, 0.15613),
  (4.00, 0.15620),
)
// 上面板测量点（t, v, 误差半宽），按原图位置逐个量取
#let top-meas = (
  (0.037, 0.15652, 0.00078), (0.163, 0.15629, 0.00079), (0.252, 0.15601, 0.00079),
  (0.289, 0.15614, 0.00079), (0.410, 0.15579, 0.00079), (0.499, 0.15590, 0.00078),
  (0.541, 0.15611, 0.00079), (0.662, 0.15573, 0.00078), (0.752, 0.15622, 0.00078),
  (0.788, 0.15600, 0.00078), (0.909, 0.15590, 0.00078), (0.999, 0.15630, 0.00078),
  (1.041, 0.15614, 0.00079), (1.162, 0.15605, 0.00078), (1.251, 0.15632, 0.00078),
  (1.288, 0.15615, 0.00078), (1.414, 0.15620, 0.00078), (1.503, 0.15552, 0.00078),
  (1.661, 0.15560, 0.00078), (1.750, 0.15566, 0.00079), (1.792, 0.15573, 0.00078),
  (1.913, 0.15585, 0.00078), (2.003, 0.15609, 0.00079), (2.039, 0.15585, 0.00078),
  (2.160, 0.15598, 0.00078), (2.250, 0.15545, 0.00078), (2.292, 0.15577, 0.00078),
  (2.413, 0.15585, 0.00078), (2.502, 0.15557, 0.00078), (2.539, 0.15551, 0.00078),
  (2.665, 0.15588, 0.00078), (2.754, 0.15560, 0.00078), (2.791, 0.15555, 0.00078),
  (2.912, 0.15525, 0.00078), (3.001, 0.15659, 0.00109), (3.043, 0.15598, 0.00078),
  (3.164, 0.15580, 0.00078), (3.254, 0.15585, 0.00078), (3.290, 0.15635, 0.00078),
  (3.411, 0.15616, 0.00079), (3.501, 0.15591, 0.00079), (3.543, 0.15650, 0.00078),
  (3.664, 0.15556, 0.00078), (3.753, 0.15568, 0.00078), (3.790, 0.15644, 0.00078),
  (3.916, 0.15606, 0.00079),
)

// 下面板：Sim 与 SE 轨迹
#let bot-sim = (
  (0.00, 0.3445), (0.50, 0.3430), (1.00, 0.3415), (1.50, 0.3398),
  (2.00, 0.3385), (2.50, 0.3373), (3.00, 0.3360), (3.50, 0.3347),
  (4.00, 0.3337),
)
#let bot-se = (
  (0.00, 0.3575), (0.40, 0.3515), (1.00, 0.3485), (2.00, 0.3455),
  (3.00, 0.3420), (4.00, 0.3400),
)
// 下面板测量点（仅 t = 1, 2, 3, 4 h 四个时刻）
#let bot-meas = (
  (1.0, 0.3397, 0.0134), (2.0, 0.3384, 0.0134),
  (3.0, 0.3331, 0.0131), (4.0, 0.3331, 0.0131),
)

// ---------------------------------------------------------------------
// 基础绘制部件
// ---------------------------------------------------------------------
// 测量点：竖直误差棒 + 上下端帽 + 中心 × 符号
#let meas-mark(x, v, err, yf) = {
  let y = yf(v)
  let yt = yf(v + err)
  let yb = yf(v - err)
  let half = 6.0 // 端帽半宽（px）
  draw.line(P(x, yt), P(x, yb), stroke: stroke(paint: c-ink, thickness: 0.85pt))
  draw.line(P(x - half, yt), P(x + half, yt), stroke: stroke(paint: c-ink, thickness: 0.85pt))
  draw.line(P(x - half, yb), P(x + half, yb), stroke: stroke(paint: c-ink, thickness: 0.85pt))
  let r = 5.2
  draw.line(P(x - r, y - r), P(x + r, y + r), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(x - r, y + r), P(x + r, y - r), stroke: stroke(paint: c-ink, thickness: 0.9pt))
}

// 圆角图例框（dx, dy 为相对上面板图例的平移量）
#let legend-box(dx, dy, sub) = {
  let bx0 = 291 + dx
  let bx1 = 754 + dx
  let by0 = 13 + dy
  let by1 = 64 + dy
  let cy = 39 + dy
  draw.rect(
    P(bx0, by0), P(bx1, by1),
    radius: 9 * u,
    fill: white,
    stroke: stroke(paint: c-box, thickness: 1.6pt),
  )
  // Sim：红色虚线样例
  draw.line(
    P(300 + dx, cy), P(346 + dx, cy),
    stroke: stroke(paint: c-red, thickness: 1.6pt, dash: (6pt, 4pt)),
  )
  draw.content(P(352 + dx, cy), text(size: 11pt, fill: c-ink)[Sim #sub], anchor: "west")
  // SE：黑色实线样例
  draw.line(
    P(458 + dx, cy), P(502 + dx, cy),
    stroke: stroke(paint: c-ink, thickness: 1.6pt),
  )
  draw.content(P(510 + dx, cy), text(size: 11pt, fill: c-ink)[SE #sub], anchor: "west")
  // Meas：× 样例
  let mx = 601.5 + dx
  draw.line(P(mx - 5.2, cy - 5.2), P(mx + 5.2, cy + 5.2), stroke: stroke(paint: c-ink, thickness: 1.0pt))
  draw.line(P(mx - 5.2, cy + 5.2), P(mx + 5.2, cy - 5.2), stroke: stroke(paint: c-ink, thickness: 1.0pt))
  draw.content(P(616 + dx, cy), text(size: 11pt, fill: c-ink)[Meas #sub], anchor: "west")
}

// 面板坐标框：外框 + 向内/向外的刻度线
#let panel-frame(y0, y1, y-ticks, y-minor) = {
  // 边框
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: stroke(paint: c-ink, thickness: 1.2pt))
  // 底边 x 轴刻度（向外，向下）
  for i in range(0, 9) {
    let tx = X(i * 0.5)
    draw.line(P(tx, y1), P(tx, y1 + 8), stroke: stroke(paint: c-ink, thickness: 1pt))
    let lab = if i == 0 { "0" } else { str(i * 0.5) }
    if i > 0 and calc.rem(i, 2) == 1 {
      // 0.5, 1.5, 2.5, 3.5 也显示一位小数
      draw.content(P(tx, y1 + 20), text(size: 10.5pt, fill: c-ink)[#lab], anchor: "center")
    } else if i == 0 {
      draw.content(P(tx, y1 + 20), text(size: 10.5pt, fill: c-ink)[0.0], anchor: "center")
    } else {
      // 整数刻度：1.0, 2.0, 3.0, 4.0
      let v = i / 2
      draw.content(P(tx, y1 + 20), text(size: 10.5pt, fill: c-ink)[#(str(v) + ".0")], anchor: "center")
    }
  }
  // 左边 y 轴主刻度 + 次刻度（向外，向左）
  for (ty, lab) in y-ticks {
    draw.line(P(x0, ty), P(x0 - 8, ty), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.content(P(x0 - 13, ty), text(size: 10.5pt, fill: c-ink, lab), anchor: "east")
  }
  for (ty, _) in y-minor {
    draw.line(P(x0, ty), P(x0 - 4, ty), stroke: stroke(paint: c-ink, thickness: 0.8pt))
  }
}

// 一条两端带短划的虚线，用于兼容无 dash 配置的简单折线；此处直接用 dash 描边
#let draw-series(pts, yf, col, thickness, dash: none) = {
  let st = if dash == none {
    stroke(paint: col, thickness: thickness, join: "round", cap: "round")
  } else {
    stroke(paint: col, thickness: thickness, dash: dash, cap: "round")
  }
  draw.line(..ymap-line(pts, yf), stroke: st)
}

// =====================================================================
// 绘制
// =====================================================================
#canvas({
  // 白色底板，固定画布边界为原图 935×685 px
  draw.rect(P(0, 0), P(935, 685), fill: white, stroke: none)

  // ---------- 上面板：Level L / dm ----------
  {
    // 曲线
    draw-series(top-sim, Y1, c-red, 1.6pt, dash: (5pt, 3.5pt))
    draw-series(top-se, Y1, c-ink, 1.5pt)
    // 测量点
    for (t, v, e) in top-meas {
      meas-mark(X(t), v, e, Y1)
    }
    // 坐标框与刻度
    panel-frame(top-y0, top-y1,
      ((69, "0.158"), (148, "0.156"), (228, "0.154")),
      ((108.5, "0.157"), (188.0, "0.155")),
    )
    // 轴标题
    draw.content(P(52, 148), text(size: 12pt)[Level #emph[L] / dm], anchor: "center", angle: 90deg)
    draw.content(P(523, 283), text(size: 12pt)[Time/h], anchor: "center")
    // 图例
    let sub = math.equation($L_(u 11)^(O i l)$)
    legend-box(0, 0, sub)
  }

  // ---------- 下面板：Mass fraction w / - ----------
  {
    draw-series(bot-sim, Y2, c-red, 1.6pt, dash: (5pt, 3.5pt))
    draw-series(bot-se, Y2, c-ink, 1.5pt)
    for (t, v, e) in bot-meas {
      meas-mark(X(t), v, e, Y2)
    }
    panel-frame(bot-y0, bot-y1,
      ((426, "0.40"), (506, "0.35"), (586, "0.30")),
      ((466.0, "0.375"), (546.0, "0.325")),
    )
    draw.content(P(47, 506), text(size: 12pt)[Mass fraction #emph[w] / -], anchor: "center", angle: 90deg)
    draw.content(P(523, 641), text(size: 12pt)[Time/h], anchor: "center")
    let sub = math.equation($w_(s 8, i 1)$)
    legend-box(0, 340, sub)
  }
})
