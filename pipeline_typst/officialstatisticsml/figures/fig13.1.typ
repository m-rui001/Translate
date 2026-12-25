// 图 13.1　按局部得分 s_k 给出的优先排序性能可视化（第 6 号数据采集批次）
// 左：分类变量 CLASE 中检测到的测量误差比例 vs 按局部得分优先修订的单元比例；
// 右：修订标记（0/1）vs 由得分值 s_k 得到的问卷（编辑）优先级；红叉=有误、蓝点=无误。
#set page(width: 15cm, height: 15cm * 490 / 1013, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1013
#let H = 490
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#let strip(x1, y1, x2, y2, title) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: luma(215), stroke: 0.6pt + luma(140))
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: 8.0pt, fill: luma(20), title))
}
#let cross(x, y, s: 3.2) = {
  draw.line(P(x - s, y - s), P(x + s, y + s), stroke: 0.45pt + rgb("#c0392b"))
  draw.line(P(x - s, y + s), P(x + s, y - s), stroke: 0.45pt + rgb("#c0392b"))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左面板：累积检出误差比例 ----------
  let lx0 = 72
  let lx1 = 470
  let ly0 = 68
  let ly1 = 432
  draw.content(P((lx0 + lx1) / 2, 28), text(size: 10pt, fill: luma(15))[Fraction of Detected Errors])
  strip(lx0, 40, lx1, 65, [Data Collection Batch: 6])
  draw.rect(P(lx0, ly0), P(lx1, ly1), fill: white, stroke: 0.7pt + luma(40))
  let tlabs = ("0.0", "0.25", "0.5", "0.75", "1.0")
  for k in range(0, 5) {
    let v = k * 0.25
    let yy = ly1 - v * (ly1 - ly0)
    draw.line(P(lx0, yy), P(lx1, yy), stroke: 0.4pt + luma(215))
    draw.content(P(lx0 - 8, yy), anchor: "east", text(size: 6.6pt, fill: luma(25))[#(tlabs.at(k))])
    draw.line(P(lx0 + v * (lx1 - lx0), ly0), P(lx0 + v * (lx1 - lx0), ly1), stroke: 0.4pt + luma(225))
    draw.content(P(lx0 + v * (lx1 - lx0), ly1 + 14), text(size: 6.6pt, fill: luma(25))[#(tlabs.at(k))])
  }
  draw.content(P(13, (ly0 + ly1) / 2), rotate(-90deg, reflow: true, text(size: 7.6pt, fill: luma(20))[Detected Fraction of Total Number of Errors]))
  draw.content(P((lx0 + lx1) / 2, ly1 + 42), text(size: 7.6pt, fill: luma(20))[Fraction of Revised Sample])
  // 累积误差曲线：先快后慢上升
  for i in range(1, 121) {
    let t1 = (i - 1) / 120
    let t2 = i / 120
    let f(t) = 1 - calc.pow(1 - t, 2.6)
    draw.line(P(lx0 + t1 * (lx1 - lx0), ly1 - f(t1) * (ly1 - ly0)), P(lx0 + t2 * (lx1 - lx0), ly1 - f(t2) * (ly1 - ly0)), stroke: 1.6pt + luma(10))
  }

  // ---------- 右面板：修订标记 vs 优先级 ----------
  let rx0 = 565
  let rx1 = 865
  let ry0 = 68
  let ry1 = 432
  draw.content(P((rx0 + rx1) / 2, 28), text(size: 10pt, fill: luma(15))[Revision flag of variable CLASE])
  strip(rx0, 40, rx1, 65, [Data Collection Batch: 6])
  draw.rect(P(rx0, ry0), P(rx1, ry1), fill: white, stroke: 0.7pt + luma(40))
  // 两个离散取值行：1（上）与 0（下）
  draw.line(P(rx0, ry1 - 0.5 * (ry1 - ry0)), P(rx1, ry1 - 0.5 * (ry1 - ry0)), stroke: 0.4pt + luma(215))
  draw.content(P(rx0 - 8, ry1 - 0.75 * (ry1 - ry0)), anchor: "east", text(size: 6.8pt, fill: luma(25))[1])
  draw.content(P(rx0 - 8, ry1 - 0.25 * (ry1 - ry0)), anchor: "east", text(size: 6.8pt, fill: luma(25))[0])
  draw.content(P(28, (ry0 + ry1) / 2), rotate(-90deg, reflow: true, text(size: 7.6pt, fill: luma(20))[Revise flag]))
  for (k, lab) in ((0, "0"), (500, "500"), (1000, "1000"), (1500, "1500")) {
    let xx = rx0 + (rx1 - rx0) * k / 1650
    draw.content(P(xx, ry1 + 14), text(size: 6.4pt, fill: luma(25), lab))
  }
  draw.content(P((rx0 + rx1) / 2, ry1 + 42), text(size: 7.6pt, fill: luma(20))[Priority by field work batch])
  // 上带：一部分红叉 + 蓝点；下带：全部红叉
  let ytop = ry1 - 0.75 * (ry1 - ry0)
  let ybot = ry1 - 0.25 * (ry1 - ry0)
  for i in range(150) {
    let t = (i + 0.5) / 150
    let xx = rx0 + (rx1 - rx0) * t * 0.95
    let yy = ytop + 34 * calc.sin(i * 2.37) + 10 * calc.cos(i * 1.91)
    if calc.rem(i, 3) == 0 {
      draw.circle(P(xx, yy), radius: 1.8 * u, fill: rgb("#3a5ac0"), stroke: none)
    } else {
      cross(xx, yy)
    }
  }
  for i in range(120) {
    let t = 0.60 + (i / 120) * 0.40
    let xx = rx0 + (rx1 - rx0) * t
    let yy = ybot + 36 * calc.sin(i * 2.11) + 14 * calc.cos(i * 3.17)
    cross(xx, yy)
  }
  // 图例
  draw.content(P(905, 215), text(size: 7.0pt, fill: luma(20))[Error CLASE])
  cross(910, 248)
  draw.content(P(922, 248), anchor: "west", text(size: 6.8pt, fill: luma(20))[0])
  draw.circle(P(910, 278), radius: 1.8 * u, fill: rgb("#3a5ac0"), stroke: none)
  draw.content(P(922, 278), anchor: "west", text(size: 6.8pt, fill: luma(20))[1])
})
