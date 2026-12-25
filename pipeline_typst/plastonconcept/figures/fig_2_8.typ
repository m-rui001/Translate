// =====================================================================
// 图 2.8 —— Fe 与 Ta 纳米压痕的分子动力学模型几何与坐标系
// 原图：figures/fig_2_8.png（538×683）
// (a) Fe（BCC）：高 19.9 nm、底面 22.8×22.8 nm，球形压头 R=10 nm；
// (b) Ta：模拟盒高 23.0 nm、底面 26.4×26.4 nm，压头 R=10 nm。
// 右上图例：黑色箭头=模型坐标系；红色箭头=第一失稳点坐标系。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 538
#let H = 683
#let wcm = 9.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 8pt, lang: "en")

#let c-top = rgb("#2f9150")
#let c-red = rgb("#d62727")
#let c-ink = rgb("#1a1a1a")

// 双向箭头（两端实心三角头）
#let darrow(a, b, col: c-ink, w: 1.1pt, head: 10, wing: 3.6) = {
  let (x0, y0) = (a.at(0), a.at(1))
  let (x1, y1) = (b.at(0), b.at(1))
  let dx = x1 - x0
  let dy = y1 - y0
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let nx = -uy
  let ny = ux
  draw.line(P(x0 + ux * head, y0 + uy * head), P(x1 - ux * head, y1 - uy * head), stroke: col + w)
  ln(((x1, y1), (x1 - ux * head + nx * wing, y1 - uy * head + ny * wing),
      (x1 - ux * head - nx * wing, y1 - uy * head - ny * wing)), fill: col, stroke: none)
  ln(((x0, y0), (x0 + ux * head + nx * wing, y0 + uy * head + ny * wing),
      (x0 + ux * head - nx * wing, y0 + uy * head - ny * wing)), fill: col, stroke: none)
}

// 单向箭头
#let sarrow(a, b, col: c-ink, w: 1.2pt, head: 10, wing: 3.6) = {
  arrow(a, b, stroke: col + w, fill: col, head: head, wing: wing)
}

// 带灰度渐变的球形压头（同心亮圆近似）
#let indenter(cx, cy, r) = {
  circ(cx, cy, r, fill: rgb("#e6e6e6"), stroke: rgb("#8a8a8a") + 0.9pt)
  circ(cx - 7, cy - 8, r * 0.86, fill: rgb("#efefef"), stroke: none)
  circ(cx - 13, cy - 14, r * 0.64, fill: rgb("#f7f7f7"), stroke: none)
  circ(cx - 18, cy - 19, r * 0.38, fill: rgb("#fdfdfd"), stroke: none)
}

// 3D 块体：front 矩形 + top 绿面 + right 暗侧面
#let block(fx0, fy0, fx1, fy1, dx: 21, dy: -15, bottom-green: false) = {
  let c-side = rgb("#34438e")
  // 右侧面
  ln(((fx1, fy0), (fx1 + dx, fy0 + dy), (fx1 + dx, fy1 + dy), (fx1, fy1)),
     close: true, fill: c-side, stroke: c-side + 0.5pt)
  // 顶面（绿色）
  ln(((fx0, fy0), (fx0 + dx, fy0 + dy), (fx1 + dx, fy0 + dy), (fx1, fy0)),
     close: true, fill: c-top, stroke: rgb("#276f3f") + 0.5pt)
  // 底面（Ta 可见的薄绿色层）
  if bottom-green {
    ln(((fx0, fy1), (fx0 + dx, fy1 + dy), (fx1 + dx, fy1 + dy), (fx1, fy1)),
       close: true, fill: c-top, stroke: rgb("#276f3f") + 0.5pt)
  }
  // 正面：8 条水平色带模拟由上到下略变暗的蓝紫渐变
  let n = 8
  for k in range(0, n) {
    let ya = fy0 + (fy1 - fy0) * k / n
    let yb = fy0 + (fy1 - fy0) * (k + 1) / n
    let t = k / (n - 1)
    rect(fx0, ya, fx1, yb, fill: rgb(int(88 - 18 * t), int(106 - 20 * t), int(190 - 30 * t)), stroke: none)
  }
  rect(fx0, fy0, fx1, fy1, fill: none, stroke: rgb("#39488f") + 0.6pt)
}

// 黑色模型坐标系（Fe 与 Ta 相同）
#let tripod-black(ox, oy) = {
  sarrow((ox, oy), (ox, oy - 55), col: c-ink, w: 1.3pt, head: 11, wing: 4.0)
  sarrow((ox, oy), (ox + 62, oy), col: c-ink, w: 1.3pt, head: 11, wing: 4.0)
  sarrow((ox, oy), (ox + 37, oy - 19), col: c-ink, w: 1.3pt, head: 10, wing: 3.8)
  txt(ox - 8, oy - 66, [$x$:[100]], size: 9pt)
  txt(ox + 82, oy - 2, [$z$:[001]], size: 9pt)
  txt(ox + 68, oy - 23, [$y$:[010]], size: 9pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =================== (a) Fe ===================
  txt(12, 20, [(a) Fe], size: 12pt, anchor: "west")
  block(70, 146, 235, 280, dx: 21, dy: -15)
  indenter(159, 94, 49)
  txt(163, 74, [压头], size: 9.5pt)
  txt(165, 106, [$R$ = 10 nm], size: 9.5pt)
  sarrow((159, 94), (208, 94), col: c-ink, w: 1.1pt, head: 10, wing: 3.6)
  // 尺寸标注
  darrow((60, 146), (60, 280))
  txt(46, 214, [19.9 nm], size: 9.5pt, rot: -90deg)
  darrow((70, 296), (233, 296))
  txt(152, 315, [22.8 nm], size: 9.5pt)
  darrow((234, 300), (262, 282))
  txt(264, 303, [22.8 nm], size: 9.5pt, rot: -27deg)
  // 坐标系：黑=模型；红=第一失稳点
  tripod-black(381, 243)
  sarrow((381, 243), (421, 198), col: c-red, w: 1.3pt, head: 11, wing: 4.0)
  sarrow((381, 243), (348, 213), col: c-red, w: 1.3pt, head: 11, wing: 4.0)
  sarrow((381, 243), (401, 290), col: c-red, w: 1.3pt, head: 11, wing: 4.0)
  txt(430, 189, [$x$:[111]], size: 9pt, fill: c-red)
  txt(314, 217, [$y$:[10$overline(1)$]], size: 9pt, fill: c-red)
  txt(355, 266, [$z$:[$overline(1)$2$overline(1)$]], size: 9pt, fill: c-red)

  // =================== (b) Ta ===================
  txt(12, 370, [(b) Ta], size: 12pt, anchor: "west")
  block(64, 496, 235, 641, dx: 21, dy: -15)
  ln(((64, 641), (235, 641), (256, 626), (256, 631), (235, 646), (64, 646)), close: true, fill: c-top, stroke: rgb("#276f3f") + 0.5pt)
  indenter(158, 443, 49)
  txt(164, 455, [$R$ = 10 nm], size: 9.5pt)
  sarrow((158, 443), (207, 443), col: c-ink, w: 1.1pt, head: 10, wing: 3.6)
  darrow((55, 496), (55, 641))
  txt(41, 568, [23.0 nm], size: 9.5pt, rot: -90deg)
  darrow((64, 658), (233, 658))
  txt(148, 676, [26.4 nm], size: 9.5pt)
  darrow((232, 662), (260, 644))
  txt(262, 665, [26.4 nm], size: 9.5pt, rot: -27deg)
  // 坐标系：Ta 的第一失稳点轴方向与 Fe 不同
  tripod-black(381, 592)
  sarrow((381, 592), (348, 562), col: c-red, w: 1.3pt, head: 11, wing: 4.0)   // y[1̄10] 左上
  sarrow((381, 592), (414, 564), col: c-red, w: 1.3pt, head: 11, wing: 4.0)   // z[112] 右上
  sarrow((381, 592), (407, 638), col: c-red, w: 1.3pt, head: 11, wing: 4.0)   // x[1̄1̄1] 右下
  txt(316, 566, [$y$:[$overline(1)$10]], size: 9pt, fill: c-red)
  txt(424, 553, [$z$:[112]], size: 9pt, fill: c-red)
  txt(410, 646, [$x$:[$overline(1)$$overline(1)$1]], size: 9pt, fill: c-red)

  // =================== 图例（右上） ===================
  sarrow((275, 38), (302, 38), col: c-ink, w: 1.2pt, head: 10, wing: 3.6)
  txt(308, 38, [模型中的配位轴], size: 8.5pt, anchor: "west")
  sarrow((275, 58), (302, 58), col: c-red, w: 1.2pt, head: 10, wing: 3.6)
  txt(308, 58, [第一失稳点处的], size: 8.5pt, anchor: "west")
  txt(308, 77, [配位轴], size: 8.5pt, anchor: "west")
})
