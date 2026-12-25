// 图 5.25 通过厚空心球的传热
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 8.83cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 928
#let ph = 683
#let u = 12.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  let cx = 462.0
  let cy = 338.0
  let ro = 310.0
  let ri = 122.0
  // 外球与内球之间的斜剖面线
  for k in range(-60, 61) {
    let d = k * 13.0
    // 斜线 x - y = d 与 annulus 的交点：用参数扫描取点绘制
    let seg = ()
    for j in range(0, 161) {
      let t = -600.0 + j * 7.5
      let x = cx + t
      let y = cy + t - d
      let rr = calc.sqrt((x - cx) * (x - cx) + (y - cy) * (y - cy))
      if rr <= ro - 3 and rr >= ri + 3 {
        seg = seg + (P(x, y),)
      }
    }
    if seg.len() > 1 {
      draw.line(..seg, stroke: 0.7pt)
    }
  }
  // 外圆（粗）与内圆（粗）
  draw.circle(P(cx, cy), radius: ro * u, stroke: 3.0pt, fill: none)
  draw.circle(P(cx, cy), radius: ri * u, stroke: 3.0pt, fill: white)
  // 圆心十字
  draw.line(P(cx - 22, cy), P(cx + 22, cy), stroke: 1.6pt)
  draw.line(P(cx, cy - 22), P(cx, cy + 22), stroke: 1.6pt)
  // r_o 半径箭头（右上方向）
  let a1 = -42deg
  let ox = cx + ro * calc.cos(a1)
  let oy = cy + ro * calc.sin(a1)
  arrow((cx + 10, cy - 6), (ox - 12 * calc.cos(a1), oy - 12 * calc.sin(a1)), stroke: 1.6pt)
  draw.line(P(ox, oy), P(820, 165), P(865, 150), stroke: 1.3pt)
  L(890, 150, $r_o$, size: 13pt)
  // r_i 半径箭头（左下方向）
  let a2 = 140deg
  let ix = cx + ri * calc.cos(a2)
  let iy = cy + ri * calc.sin(a2)
  arrow((cx - 8, cy + 8), (ix + 6 * calc.cos(a2), iy + 6 * calc.sin(a2)), stroke: 1.6pt)
  draw.line(P(ix, iy), P(340, 490), stroke: 1.3pt)
  L(315, 500, $r_i$, size: 13pt)
  // T1 引线（外表面左侧）
  draw.circle(P(cx - ro, cy), radius: 7 * u, fill: black, stroke: none)
  draw.line(P(cx - ro, cy), P(180, 320), P(88, 315), stroke: 1.4pt)
  L(48, 310, $T_1$, size: 14pt)
  // T2 引线（外表面右侧）
  draw.circle(P(cx + ro * 0.98, cy + ro * 0.18), radius: 7 * u, fill: black, stroke: none)
  draw.line(P(cx + ro * 0.98, cy + ro * 0.18), P(807, 397), P(860, 400), stroke: 1.4pt)
  L(890, 400, $T_2$, size: 14pt)
})
