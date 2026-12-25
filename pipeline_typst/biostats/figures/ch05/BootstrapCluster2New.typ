// 自助法聚类（更多重复）：\hat F_n 对重抽样数据集重复聚类（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 12cm, height: 6.75cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 12.0 / 800
#context canvas({
  bg(u, 800, 450)
  draw.rect((0, 0), (12, -6.75), fill: rgb("#3F6B45"), stroke: none)
  txt(u, 152, 52, emph[F#sub[n]], size: 38pt, fill: rgb("#101010"))
  for (sx, sy, ex, ey) in ((148, 78, 92, 166), (152, 78, 150, 176), (156, 78, 204, 168), (160, 82, 252, 160), (162, 84, 278, 152)) {
    pl(u, ((sx, sy), (ex, ey)), stroke: 3.2pt + rgb("#101010"))
    let a = calc.atan2(sy - ey, sx - ex)
    pl(u, ((ex, ey), (ex + 13 * calc.cos(a - 0.5rad), ey + 13 * calc.sin(a - 0.5rad))), stroke: 3.2pt + rgb("#101010"))
    pl(u, ((ex, ey), (ex + 13 * calc.cos(a + 0.5rad), ey + 13 * calc.sin(a + 0.5rad))), stroke: 3.2pt + rgb("#101010"))
  }
  // 五个层叠的灰白圆柱
  for j in range(5) {
    let dx = 16 + j * 24; let dy = 156 + j * 9; let w = 116; let h = 256
    let top = ellipse-pts(dx + w / 2, dy, w / 2, 13, n: 32)
    draw.rect(P(u, dx, dy), P(u, dx + w, dy + h), fill: rgb("#6C6C6C"), stroke: 1.3pt + rgb("#1A1A1A"))
    draw.line(..top.map(p => P(u, p.at(0), p.at(1))), close: true, fill: rgb("#E8E8E8"), stroke: 1.3pt + rgb("#1A1A1A"))
  }
  // 六张倾斜数据表
  let sheets = ((480, 58), (558, 108), (616, 180), (690, 235), (604, 320), (690, 366))
  for (i, (sx, sy)) in sheets.enumerate() {
    let start = (150 + i * 10, 250 + i * 14)
    let pts = ()
    for k in range(0, 25) {
      let t = k / 24
      let xx = (1 - t) * (1 - t) * start.at(0) + 2 * (1 - t) * t * (start.at(0) + 180) + t * t * (sx - 40)
      let yy = (1 - t) * (1 - t) * start.at(1) + 2 * (1 - t) * t * (start.at(1) + 10) + t * t * sy
      pts.push((xx, yy))
    }
    pl(u, pts, stroke: 1.5pt + rgb("#141414"))
    let sk = 24
    draw.line(P(u, sx, sy), P(u, sx + 98, sy - 24), P(u, sx + 98 + sk, sy + 30), P(u, sx + sk, sy + 54), close: true, fill: rgb("#F7F3F1"), stroke: 0.8pt + rgb("#666666"))
    let cols = (rgb("#E41A1C"), rgb("#377EB8"), rgb("#4DAF4A"), rgb("#984EA3"))
    for k in range(0, 18) { let r = calc.rem(k, 4); let row = calc.floor(k / 6); dot(u, sx + sk + 8 + calc.rem(k, 6) * 14, sy + 6 + row * 9 - calc.rem(k, 6) * 4.0, r: 2.4, fill: cols.at(r)) }
  }
})
