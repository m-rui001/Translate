// 图 5.7：单个气泡在液体中的受力/膨胀示意（Laplace 压力 p_L 与曲率半径增量 dR）
// 蓝色实心圆为气泡（内压 p + p_L），虚线圆为膨胀 dR 后的轮廓；原图 565 × 496 px
#set page(width: 11cm, height: 11 * 496 / 565 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 18pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 565
#let H = 496
#let CW = 11
#let u = CW / W
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#000000")
#let c-blue = rgb("#6ea6ce")
#let c-fill = rgb("#bcd6ed")

// 实心箭头（stealth）
#let _arrow(a, b, thickness: 2.2pt, scale: 1.0) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

// 像素坐标点绕圆心 (cx, cy) 按屏幕角（度）与半径换算为 CeTZ 坐标
#let _pt(cx, cy, r, deg) = P(cx + r * calc.cos(deg * 1deg), cy + r * calc.sin(deg * 1deg))

#context canvas({
  // 白色满幅底板，固定 bbox
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 气泡主体：圆心 (303, 248)，实心半径 192 px
  let cx = 303
  let cy = 248
  let r0 = 192
  draw.circle(P(cx, cy), radius: r0 * u, fill: c-fill, stroke: 1.8pt + c-blue)

  // 膨胀后的外轮廓（虚线圆），半径 224 px
  draw.circle(P(cx, cy), radius: 224 * u,
    stroke: (paint: c-blue, thickness: 1.8pt, dash: (7pt, 8pt)))

  // 右上沿表面的弧段（屏幕角 -82° → -53°），两端带箭头表示表面位移
  let a0 = -82
  let a1 = -53
  // CeTZ 的 arc：position 为弧在椭圆上的起点；起点取屏幕角 a1 处，画布角为 -a1
  draw.arc(_pt(cx, cy, r0, a1), start: -a1 * 1deg, stop: -a0 * 1deg, radius: r0 * u,
    stroke: 2.2pt + c-ink)
  // 弧段左端（逆时针）箭头：指向屏幕角更小的方向
  draw.line(_pt(cx, cy, r0, a0 + 9), _pt(cx, cy, r0, a0), stroke: 2.2pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.0)))
  // 弧段右端（顺时针）箭头
  draw.line(_pt(cx, cy, r0, a1 - 9), _pt(cx, cy, r0, a1), stroke: 2.2pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.0)))
  // 从弧段中点沿法线指向圆心的压力箭头
  let am = (a0 + a1) / 2
  _arrow(_pt(cx, cy, r0, am), _pt(cx, cy, r0 - 45, am), thickness: 2.0pt, scale: 1.0)

  // 半径 R 箭头：由圆心指向右下方圆周（屏幕角 47°）
  _arrow(P(cx, cy), _pt(cx, cy, r0 - 2, 47), thickness: 2.0pt, scale: 1.1)
  // 半径增量 dR：沿同一径向由圆周继续向外（至虚线圆内侧）
  _arrow(_pt(cx, cy, r0 + 4, 47), _pt(cx, cy, 218, 47), thickness: 2.0pt, scale: 1.1)

  // 文字标注
  draw.content(P(45, 84), text(size: 19pt, style: "italic")[p], anchor: "center")
  draw.content(P(228, 177), text(size: 19pt)[$p + p_"L"$], anchor: "center")
  draw.content(P(332, 360), text(size: 19pt)[R], anchor: "center")
  draw.content(P(421, 441), text(size: 19pt)[$upright("d")R$], anchor: "center")
})
