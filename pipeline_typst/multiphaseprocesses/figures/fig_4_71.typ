// =====================================================================
// 图 4.71 —— ADH / FDH 双酶级联反应在胶束界面的示意图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_71.png（536×447 px）
//
// 结构：16 个红色亲水头基排成半径约 122 px 的圆环，每个头基向外伸出一条
// 黑色波浪疏水尾链；圆环上下各有一段粗黑圆弧（球面边界），上弧两端分别
// 延伸为“ketone → ADH”与“ADH → alcohol”的粗箭头；环内上、下两个灰色
// 椭圆为 ADH、FDH，中间是 NAD⁺/NADH 的循环细箭头。
// 坐标沿用原图像素值（左上原点、y 向下），由 P(x, y) 换算到画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布尺寸按原图比例 536 : 447，宽 12 cm
#let W = 536
#let H = 447
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.45pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型（取自原图）
// ---------------------------------------------------------------------
#let c-red  = rgb("#ED1C24") // 亲水头基
#let c-gray = rgb("#BBBDC0") // ADH / FDH 椭圆
#let c-ink  = rgb("#221F20") // 尾链、粗弧、箭头、文字

#let tail-stroke = stroke(paint: c-ink, thickness: 1.5pt, cap: "round", join: "round")
#let thin-stroke = stroke(paint: c-ink, thickness: 1.1pt, cap: "round")
#let thick-stroke = stroke(paint: c-ink, thickness: 4.4pt, cap: "round")

// ---------------------------------------------------------------------
// 几何常量
// ---------------------------------------------------------------------
#let ring-c = (268.0, 274.5) // 圆环中心
#let head-r = 20.5           // 红色头基半径
#let head-gap = 20.0         // 尾链自头基外缘起笔的半径

// 红色头基位置（16 个，沿圆环分布，取自原图）
#let heads = (
  (267.8, 152.1), (313.6, 161.1), (354.6, 188.2), (381.0, 227.7),
  (390.3, 276.0), (381.3, 320.8), (355.6, 360.1), (315.8, 387.4),
  (267.8, 397.2), (222.1, 388.3), (181.0, 361.2), (154.7, 321.8),
  (145.2, 273.3), (154.2, 228.6), (180.0, 189.2), (219.7, 162.0),
)

// 每条尾链的参数：方向角（度，屏幕坐标，0°向右、90°向下）、长度、波数、初相
// 方向大体沿圆环径向向外；长度与相位略作变化以贴近原图不规则的手绘感。
#let tail-specs = (
  (-91.2, 112, 3.0, 0.4), (-68.0, 105, 2.8, 3.0), (-42.0, 100, 3.2, 0.2), (-21.5, 100, 2.9, 4.6),
  (0.7, 105, 3.2, 3.4), (22.0, 100, 2.9, 0.1), (42.7, 95, 3.2, 4.0), (67.5, 95, 2.9, 0.6),
  (88.8, 88, 2.2, 3.6), (112.8, 95, 2.9, 4.2), (137.5, 100, 3.2, 0.3), (157.7, 100, 2.9, 3.2),
  (179.4, 105, 3.2, 0.5), (-158.0, 95, 2.9, 4.6), (-139.0, 100, 3.2, 0.1), (-114.0, 105, 3.0, 3.6),
)

// 生成一条波浪尾链：沿径向从半径 head-gap 向外延伸 len（px），
// 叠加垂直方向的振幅 amp、波数 waves 的正弦摆动。
#let tail(cx, cy, ang, len, waves, phase, amp: 9.5) = {
  let a = ang * 1deg
  let dir = (calc.cos(a), calc.sin(a))     // 径向单位向量（屏幕坐标，y 向下）
  let perp = (-dir.at(1), dir.at(0))        // 垂直方向单位向量
  let n = 96
  let pts = ()
  for i in range(0, n + 1) {
    let t = i / n
    // 起笔处摆动渐入（前 10% 振幅由 0 平滑增大）
    let ramp = calc.min(1, t / 0.12)
    let rad = head-gap + t * len
    let off = amp * ramp * calc.sin(2 * calc.pi * waves * t + phase)
    pts.push(P(cx + rad * dir.at(0) + off * perp.at(0), cy + rad * dir.at(1) + off * perp.at(1)))
  }
  draw.line(..pts, stroke: tail-stroke)
}

// 平滑折线（细箭头弧线用）：由采样点直接连线
#let curve3(p0, c1, c2, p1) = draw.bezier(P(..p0), P(..p1), P(..c1), P(..c2), stroke: thin-stroke)

// 细箭头头部：尖端 (x, y)，方向 (dx, dy)，翼长 11 px，张角 30°
#let arrow-head(x, y, dx, dy, len: 14) = {
  let ang = calc.atan2(dy, dx)
  for s in (-1, 1) {
    let a = ang + s * 30deg + 180deg
    draw.line(P(x, y), P(x + len * calc.cos(a), y + len * calc.sin(a)), stroke: thin-stroke)
  }
}

// 粗箭头头部（alcohol 端）：尖端在 (x, y)，指向 (dx, dy) 单位向量，两翼向后张开
#let thick-head(x, y, dx, dy, len: 28, spread: 31) = {
  let ang = calc.atan2(dy, dx) + 180deg // 翼自尖端向后张开
  for s in (-1, 1) {
    let a = ang + s * spread * 1deg
    draw.line(P(x, y), P(x + len * calc.cos(a), y + len * calc.sin(a)), stroke: thick-stroke)
  }
}

// ---------------------------------------------------------------------
// 画布
// ---------------------------------------------------------------------
#canvas({
  // 白底铺满整页（固定画布边界）
  draw.rect((0cm, 0cm), (12cm, -H * u * 1cm), fill: white, stroke: none)

  // ============ 尾链（画在头基之下） ============
  for (i, h) in heads.enumerate() {
    let (ang, len, waves, phase) = tail-specs.at(i)
    tail(h.at(0), h.at(1), ang, len, waves, phase)
  }

  // ============ 底部粗黑圆弧（球面下边界） ============
  // 圆心 (268, 320)、半径 112 px，取 12°～168° 一段（屏幕角度，y 向下）；
  // 弧底 y=432，完整落在 447 高的画布内，与原图连续可见的底部弧线一致。
  let arc-pts = ()
  for i in range(0, 41) {
    let th = (12 + i * (156 / 40)) * 1deg
    arc-pts.push(P(268 + 112 * calc.cos(th), 320 + 112 * calc.sin(th)))
  }
  draw.line(..arc-pts, stroke: stroke(paint: c-ink, thickness: 4.4pt, cap: "round", join: "round"))

  // ============ 上部粗黑弧与两条粗箭头 ============
  // 右支：ketone → ADH（粗曲线，自右上 (422,47) 向左下弯至环内顶部）
  let ketone-pts = (
    (422, 47), (419, 62), (414, 78), (407, 95), (398, 111), (388, 125),
    (376, 138), (362, 150), (347, 160), (330, 168), (312, 174), (295, 178), (280, 180),
  )
  draw.line(..ketone-pts.map(p => P(p.at(0), p.at(1))), stroke: thick-stroke)
  // 左支：ADH → alcohol（粗曲线 + 左上端粗箭头）
  let alcohol-pts = (
    (258, 181), (238, 176), (218, 169), (199, 160), (181, 149), (165, 136),
    (151, 120), (139, 102), (129, 84), (121, 71),
  )
  draw.line(..alcohol-pts.map(p => P(p.at(0), p.at(1))), stroke: thick-stroke)
  // 左上端粗箭头（两翼按原图方向张开）
  draw.line(P(114, 64), P(141, 52), stroke: thick-stroke)
  draw.line(P(114, 64), P(137, 86), stroke: thick-stroke)

  // ============ 灰色酶椭圆 ============
  // 椭圆用 48 点多边形逼近（CeTZ 无内置 ellipse）：ADH 与 FDH
  let ellipse(cx, cy, rx, ry, fill) = {
    let pts = ()
    for i in range(0, 48) {
      let th = i * 7.5deg
      pts.push(P(cx + rx * calc.cos(th), cy + ry * calc.sin(th)))
    }
    draw.line(..pts, close: true, fill: fill, stroke: none)
  }
  ellipse(269.6, 202.1, 45.5, 24.5, c-gray) // ADH
  ellipse(268.7, 350.7, 45.5, 25.5, c-gray) // FDH

  // ============ 红色头基（压在尾链与粗弧之上） ============
  for h in heads {
    draw.circle(P(h.at(0), h.at(1)), radius: head-r * u, fill: c-red, stroke: none)
  }

  // ============ NAD⁺ / NADH 循环细箭头 ============
  // 上弧：自右（NADH 左上方）向左上越过，中部从 ADH 椭圆下缘下方经过（不穿椭圆），
  // 箭头停在 NAD⁺ 正上方，指向左下（与原图箭头位置一致）
  curve3((348, 298), (305, 264), (258, 240), (228, 246))
  arrow-head(228, 246, -0.97, 0.24)
  // 下弧：自左（NAD⁺ 下方）向下绕过（中部贴近 FDH 椭圆上缘），
  // 箭头指向右上，终点停在 NADH 左下方，避免压住文字
  curve3((214, 300), (242, 348), (300, 354), (344, 302))
  arrow-head(344, 302, 0.62, -0.78)

  // ============ 文字 ============
  draw.content(P(100, 39), anchor: "center", text(size: 6.63pt, fill: c-ink, "醇"))
  draw.content(P(427.5, 26), anchor: "center", text(size: 6.63pt, fill: c-ink, "酮"))
  draw.content(P(269.6, 202), anchor: "center", text(size: 6.26pt, fill: c-ink, "ADH"))
  draw.content(P(268.7, 351), anchor: "center", text(size: 6.26pt, fill: c-ink, "FDH"))
  draw.content(P(216, 278), anchor: "center", text(size: 6.26pt, fill: c-ink, [NAD#super[+]]))
  draw.content(P(362, 278), anchor: "center", text(size: 6.26pt, fill: c-ink, "NADH"))
})
