// =====================================================================
// 图 5.33 —— 目标预紧力（target 1 = 3 kN，target 2 = 6 kN）下
//             未控制（uncontrolled）与受控（controlled）预紧力对比
// 原图：figures/fig05-33.png（658×396）
// 说明：实心灰柱为 uncontrolled，斜线填充柱为 controlled；误差棒按原图量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 658
#let H = 396
#let wcm = 12.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
// 纵轴：0 在 y=345，7 在 y=28
#let Y(f) = 345 - f / 7 * 317
// 斜线填充矩形（controlled 柱）
#let hatched(x0, x1, y0, y1, step: 7) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#e8e8e8"), stroke: st(0.5pt, rgb("#b0b0b0")))
  let w = x1 - x0
  let h = y1 - y0
  let d = -h
  while d < w {
    let xs = calc.max(0, d)
    let ys = xs - d
    let xe = calc.min(w, d + h)
    let ye = xe - d
    draw.line(P(x0 + xs, y0 + ys), P(x0 + xe, y0 + ye), stroke: st(0.55pt, rgb("#bdbdbd")))
    d += step
  }
}
// 误差棒
#let errbar(cx, ylo, yhi) = {
  draw.line(P(cx, Y(ylo)), P(cx, Y(yhi)), stroke: st(0.9pt, black))
  draw.line(P(cx - 10, Y(ylo)), P(cx + 10, Y(ylo)), stroke: st(0.9pt, black))
  draw.line(P(cx - 10, Y(yhi)), P(cx + 10, Y(yhi)), stroke: st(0.9pt, black))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(60, 345), P(650, 345), stroke: st(1pt, black))
  draw.line(P(60, 345), P(60, 20), stroke: st(1pt, black))
  for i in range(8) {
    let py = Y(i)
    draw.line(P(60, py), P(52, py), stroke: st(0.8pt, black))
    txt(40, py, str(i), size: 10pt)
  }
  txt(28, 196, [预紧力（kN）], size: 11pt, rot: 90deg, style: "italic")
  // x 刻度
  draw.line(P(146, 345), P(146, 353), stroke: st(0.8pt, black))
  draw.line(P(592, 345), P(592, 353), stroke: st(0.8pt, black))
  txt(146, 378, [目标值：3 kN], size: 11pt, style: "italic")
  txt(592, 378, [目标值：6 kN], size: 11pt, style: "italic")

  // ---------- 图例 ----------
  draw.rect(P(118, 34), P(146, 54), fill: rgb("#9a9a9a"), stroke: none)
  txt(158, 46, [未受控], size: 11pt, anchor: "west", style: "italic")
  hatched(118, 146, 72, 92, step: 5)
  txt(158, 84, [受控], size: 11pt, anchor: "west", style: "italic")

  // ---------- target 1 组（3 kN） ----------
  // uncontrolled：3.55 kN，误差 2.9~4.15
  draw.rect(P(128, Y(3.55)), P(176, 345), fill: rgb("#9a9a9a"), stroke: none)
  errbar(152, 2.9, 4.15)
  // controlled：3.0 kN，误差 2.6~3.4
  hatched(182, 230, Y(3.0), 345)
  errbar(206, 2.6, 3.4)
  // target 1 虚线
  draw.line(P(80, Y(3.0)), P(330, Y(3.0)), stroke: (paint: black, thickness: 0.5pt, dash: (3pt, 2pt)))
  txt(356, Y(3.0), [目标 1], size: 11pt, anchor: "west", style: "italic")

  // ---------- target 2 组（6 kN） ----------
  // uncontrolled：5.65 kN，误差 5.15~6.15
  draw.rect(P(452, Y(5.65)), P(500, 345), fill: rgb("#9a9a9a"), stroke: none)
  errbar(476, 5.15, 6.15)
  // controlled：6.15 kN，误差 5.95~6.35
  hatched(506, 554, Y(6.15), 345)
  errbar(530, 5.95, 6.35)
  // target 2 虚线
  draw.line(P(330, Y(6.0)), P(650, Y(6.0)), stroke: (paint: black, thickness: 0.5pt, dash: (3pt, 2pt)))
  txt(362, Y(6.0) - 12, [目标 2], size: 11pt, style: "italic")
})
