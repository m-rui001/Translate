// 图 3.1：含两个协变量的多元线性回归合成数据配对图（3×3 面板）
#import "../fig_common.typ": *
#let W = 1381
#let H = 1316
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 三列变量：x1、x2、y；x1,x2∈[-2,2]，y∈[0,10]
  let g1 = gauss(12345, 220, scale: 0.62)
  let g2 = gauss(67890, 220, scale: 0.62)
  let g3 = gauss(13579, 220, scale: 0.85)
  let x1 = g1
  let x2 = g2
  let y = range(220).map(i => 5 + 1.25 * g1.at(i) + 1.15 * g2.at(i) + 0.9 * g3.at(i))
  // 面板边界
  let cols = ((85, 459), (502, 876), (919, 1293))
  let rows = ((81, 434), (479, 836), (881, 1234))
  // 变量范围
  let ranges = ((-2.2, 2.2), (-2.2, 2.2), (0.0, 10.5))
  let vars = (x1, x2, y)
  for r in range(3) {
    for c in range(3) {
      let (x0, x1p) = cols.at(c)
      let (y0, y1p) = rows.at(r)
      draw.line(P(x0, y0), P(x1p, y0), P(x1p, y1p), P(x0, y1p), close: true, stroke: (paint: black, thickness: 0.7pt))
      if r == c {
        // 对角线：变量名
        let nm = ("x1", "x2", "y").at(r)
        draw.content(P((x0 + x1p) / 2, (y0 + y1p) / 2), text(font: sans-font, size: 14pt, nm), anchor: "center", padding: 0pt)
      } else {
        let (lo, hi) = ranges.at(r)
        let (lx, hx) = ranges.at(c)
        for i in range(220) {
          let px = x0 + (vars.at(c).at(i) - lx) / (hx - lx) * (x1p - x0)
          let py = y1p - (vars.at(r).at(i) - lo) / (hi - lo) * (y1p - y0)
          if px > x0 and px < x1p and py > y0 and py < y1p {
            draw.circle(P(px, py), radius: 0.16 * u, fill: none, stroke: (paint: black, thickness: 0.5pt))
          }
        }
      }
    }
  }
  // 外轴刻度标签
  for (c, x) in ((0, 85), (1, 502), (2, 919)) {
    for (v, off) in ((-2, 0.2), (0, 0.5), (2, 0.8)) {
      let xx = x + off * (374)
      draw.line(P(xx, 1234), P(xx, 1246), stroke: 0.6pt)
      let lab = if c == 2 { str(int(v * 2 + 5)) } else { str(v) }
      draw.content(P(xx, 1270), text(font: sans-font, size: 10pt, lab), anchor: "center", padding: 0pt)
    }
  }
  for (r, y) in ((0, 81), (1, 479), (2, 881)) {
    for (v, off) in ((-2, 0.2), (0, 0.5), (2, 0.8)) {
      let yy = y + off * 355
      draw.line(P(85, yy), P(73, yy), stroke: 0.6pt)
      let lab = if r == 2 { str(int(v * 2 + 5)) } else { str(v) }
      draw.content(P(48, yy), text(font: sans-font, size: 10pt, rotate(-90deg, reflow: true, lab)), anchor: "center", padding: 0pt)
    }
  }
  draw.content(P(970, 1300), text(font: sans-font, size: 11pt, "j"), anchor: "center", padding: 0pt)
})
