// 错误频率随共识质量分数的变化（16 个二核苷酸分面，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 12cm, height: 7.5cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 12.0 / 1280
#let bins = ("A2A", "A2C", "A2G", "A2T", "C2A", "C2C", "C2G", "C2T", "G2A", "G2C", "G2G", "G2T", "T2A", "T2C", "T2G", "T2T")
#context canvas({
  bg(u, 1280, 800)
  let pw = 270; let ph = 158; let x0 = 70; let y0 = 20
  let cols = (rgb("#333333"), rgb("#F8766D"), rgb("#00BFC4"))
  for i in range(16) {
    let cx = x0 + calc.rem(i, 4) * 298; let cy = y0 + calc.floor(i / 4) * 192
    draw.rect(P(u, cx, cy + 22), P(u, cx + pw, cy + 20 + ph), fill: rgb("#EBEBEB"), stroke: 1pt + rgb("#444444"))
    draw.rect(P(u, cx, cy), P(u, cx + pw, cy + 20), fill: rgb("#D9D9D9"), stroke: 1pt + rgb("#444444"))
    txt(u, cx + pw / 2, cy + 8, bins.at(i), size: 11pt)
    for j in range(1, 4) { pl(u, ((cx, cy + 20 + j * ph / 4), (cx + pw, cy + 20 + j * ph / 4)), stroke: 0.6pt + white) }
    // 三条曲线：黑（参考）、红、青（链方向）
    for (c, col, base, slope) in ((0, cols.at(0), 0.6, 0.6), (1, cols.at(1), 0.75, 0.8), (2, cols.at(2), 0.45, 0.5)) {
      let pts = ()
      for k in range(0, 21) {
        let x = k / 20 * 40
        let noise = 0.18 * calc.sin(k * 2.1 + i * 1.3 + c * 2.0) + 0.12 * calc.cos(k * 4.3 + i)
        let yv = base + slope * calc.exp(-x / 12) + noise * (0.2 + 0.4 * x / 40)
        let yy = cy + 20 + (1 - yv / 1.6) * ph
        pts.push((cx + 8 + k / 20 * (pw - 16), yy))
      }
      pl(u, pts, stroke: 1.1pt + col)
      dot(u, pts.at(pts.len() - 1).at(0), pts.at(pts.len() - 1).at(1), r: 2.2, fill: col)
    }
  }
  txt(u, 640, 786, "Consensus quality score", size: 11pt)
  txtr(u, 22, 400, "Error frequency (log10)", size: 11pt)
  for (j, lab) in ("1e-01", "1e-02", "1e-03", "1e-04").enumerate() { txt(u, x0 - 8, y0 + 40 + j * 42, lab, size: 7pt, anchor: "east") }
})
