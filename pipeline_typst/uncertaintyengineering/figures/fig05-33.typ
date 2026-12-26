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
// 纵轴：0 在 y=343，7 在 y=19（按原图量取）
#let Y(f) = 343 - f * 46.3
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
  draw.line(P(83, 343), P(646, 343), stroke: st(1pt, black))
  draw.line(P(83, 343), P(83, 19), stroke: st(1pt, black))
  for i in range(8) {
    let py = Y(i)
    draw.line(P(83, py), P(77, py), stroke: st(0.8pt, black))
    txt(58, py, str(i), size: 10pt)
  }
  // 纵轴标题：自下而上（逆时针 90°），与原图一致
  txt(20, 181, [预紧力（kN）], size: 11pt, rot: 270deg, style: "italic")
  // x 刻度与分组标签（中心对齐各柱组）
  draw.line(P(232, 343), P(232, 351), stroke: st(0.8pt, black))
  draw.line(P(503, 343), P(503, 351), stroke: st(0.8pt, black))
  txt(232, 374, [目标值：3 kN], size: 11pt, style: "italic")
  txt(503, 374, [目标值：6 kN], size: 11pt, style: "italic")

  // ---------- 图例 ----------
  draw.rect(P(118, 34), P(146, 50), fill: rgb("#9a9a9a"), stroke: none)
  txt(158, 42, [未受控], size: 11pt, anchor: "west", style: "italic")
  hatched(118, 146, 72, 88, step: 5)
  txt(158, 80, [受控], size: 11pt, anchor: "west", style: "italic")

  // ---------- target 1 组（3 kN） ----------
  // uncontrolled：3.62 kN，误差 2.9~4.1
  draw.rect(P(143, Y(3.62)), P(225, 343), fill: rgb("#9a9a9a"), stroke: none)
  errbar(184, 2.9, 4.1)
  // controlled：3.1 kN，误差 2.6~3.4
  hatched(225, 307, Y(3.1), 343)
  errbar(266, 2.6, 3.4)

  // ---------- target 2 组（6 kN） ----------
  // uncontrolled：5.7 kN，误差 5.15~6.3
  draw.rect(P(425, Y(5.7)), P(507, 343), fill: rgb("#9a9a9a"), stroke: none)
  errbar(466, 5.15, 6.3)
  // controlled：6.2 kN，误差 5.95~6.5
  hatched(507, 589, Y(6.2), 343)
  errbar(548, 5.95, 6.5)

  // ---------- 目标虚线（叠画在柱体之上，与原图一致） ----------
  draw.line(P(83, Y(3.0)), P(315, Y(3.0)), stroke: (paint: black, thickness: 0.5pt, dash: (3pt, 2pt)))
  txt(360, Y(3.0), [目标 1], size: 11pt, style: "italic")
  draw.line(P(330, Y(6.0)), P(589, Y(6.0)), stroke: (paint: black, thickness: 0.5pt, dash: (3pt, 2pt)))
  txt(366, Y(6.0) - 11, [目标 2], size: 11pt, style: "italic")
})
