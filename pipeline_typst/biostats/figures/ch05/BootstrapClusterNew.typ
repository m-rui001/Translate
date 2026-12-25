// 自助法聚类：对样本数据集重复有放回抽样并在每个自助样本上聚类（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 12cm, height: 6.75cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 12.0 / 800
#context canvas({
  bg(u, 800, 450)
  draw.rect((0, 0), (12, -6.75), fill: rgb("#3F6B45"), stroke: none)
  // 顶部手写体 F
  txt(u, 152, 52, emph[F], size: 44pt, fill: rgb("#101010"))
  for (sx, sy, ex, ey) in ((148, 78, 100, 168), (148, 78, 150, 176), (148, 78, 196, 168), (154, 82, 244, 160)) {
    pl(u, ((sx, sy), (ex, ey)), stroke: 3.2pt + rgb("#101010"))
    let a = calc.atan2(sy - ey, sx - ex)
    pl(u, ((ex, ey), (ex + 13 * calc.cos(a - 0.5rad), ey + 13 * calc.sin(a - 0.5rad))), stroke: 3.2pt + rgb("#101010"))
    pl(u, ((ex, ey), (ex + 13 * calc.cos(a + 0.5rad), ey + 13 * calc.sin(a + 0.5rad))), stroke: 3.2pt + rgb("#101010"))
  }
  // 灰白圆柱（自助样本堆栈）
  for j in range(4) {
    let dx = 20 + j * 26; let dy = 160 + j * 10; let w = 120; let h = 250
    let top = ellipse-pts(dx + w / 2, dy, w / 2, 14, n: 32)
    draw.rect(P(u, dx, dy), P(u, dx + w, dy + h), fill: rgb("#6F6F6F"), stroke: 1.4pt + rgb("#1A1A1A"))
    draw.line(..top.map(p => P(u, p.at(0), p.at(1))), close: true, fill: rgb("#E6E6E6"), stroke: 1.4pt + rgb("#1A1A1A"))
  }
  // 从堆栈引出的黑色曲线到抽样数据表
  let sheets = ((470, 95), (560, 135), (620, 240), (540, 380))
  for (i, (sx, sy)) in sheets.enumerate() {
    let start = (150 + i * 12, 260 + i * 18)
    // 贝塞尔近似：用多段折线画平滑曲线
    let pts = ()
    for k in range(0, 25) {
      let t = k / 24
      let xx = (1 - t) * (1 - t) * start.at(0) + 2 * (1 - t) * t * (start.at(0) + 130) + t * t * (sx - 40)
      let yy = (1 - t) * (1 - t) * start.at(1) + 2 * (1 - t) * t * (start.at(1) + 20) + t * t * sy
      pts.push((xx, yy))
    }
    pl(u, pts, stroke: 1.6pt + rgb("#141414"))
    // 倾斜的白色数据表（平行四边形）
    let sk = 26
    draw.line(P(u, sx, sy), P(u, sx + 110, sy - 28), P(u, sx + 110 + sk, sy + 34), P(u, sx + sk, sy + 62), close: true, fill: rgb("#F7F3F1"), stroke: 0.8pt + rgb("#666666"))
    // 表格上的彩色小点（不同簇）
    let cols = (rgb("#E41A1C"), rgb("#377EB8"), rgb("#4DAF4A"), rgb("#984EA3"))
    for k in range(0, 22) { let r = calc.rem(k, 4); let row = calc.floor(k / 4); dot(u, sx + sk + 8 + calc.rem(k, 6) * 16, sy + 6 + row * 10 - calc.rem(k, 6) * 4.5, r: 2.6, fill: cols.at(r)) }
  }
})
