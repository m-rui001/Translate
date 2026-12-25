// 图 7.3：三种猎物在低、中、高密度下的能量收益/处理时间比（实心圆）与 R_i（空心圆）及点线连接
#set page(width: 13.52cm, height: 5.20cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 2340
#let H = 900
#let u = 13.52 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// 单调三次 Hermite 插值(仅 3 个数据点, 用中心差分斜率并做单调钳制, 防止在 0 附近过冲)
#let sm(pts, n: 10) = {
  let out = ()
  let m = pts.len()
  let m0 = (pts.at(1).at(1) - pts.at(0).at(1)) / (pts.at(1).at(0) - pts.at(0).at(0))
  let m1 = (pts.at(2).at(1) - pts.at(1).at(1)) / (pts.at(2).at(0) - pts.at(1).at(0))
  // 单调性钳制: 若相邻割线异号则节点斜率为 0
  let s0 = m0
  let s1 = if m0 * m1 <= 0 { 0 } else {
    // Fritsch-Carlson 钳制, 防止三次插值越界
    let cap = 3 * calc.min(calc.abs(m0), calc.abs(m1))
    let avg = (m0 + m1) / 2
    if calc.abs(avg) > cap { (if avg < 0 { -1 } else { 1 }) * cap } else { avg }
  }
  let s2 = m1
  for i in range(m - 1) {
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let h = p2.at(0) - p1.at(0)
    let m_1 = if i == 0 { s0 } else { s1 }
    let m_2 = if i == m - 2 { s2 } else { s1 }
    for j in range(n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let h00 = 2 * t3 - 3 * t2 + 1
      let h10 = t3 - 2 * t2 + t
      let h01 = -2 * t3 + 3 * t2
      let h11 = t3 - t2
      let y = h00 * p1.at(1) + h10 * h * m_1 + h01 * p2.at(1) + h11 * h * m_2
      out.push((p1.at(0) + t * h, y))
    }
  }
  out.push(pts.at(m - 1))
  out
}

// 面板：左右方括号 + 顶部连线 + 底部横轴括号（三刻度）
#let panel(xl, xr, ticks, filled, open, dotted) = {
  // 左、右括号
  draw.line(P(xl + 14, 92), P(xl, 92), stroke: 0.9pt + ink)
  draw.line(P(xl, 92), P(xl, 636), stroke: 0.9pt + ink)
  draw.line(P(xl, 636), P(xl + 14, 636), stroke: 0.9pt + ink)
  draw.line(P(xr, 92), P(xr, 112), stroke: 0.9pt + ink)
  draw.line(P(xr, 636), P(xr, 616), stroke: 0.9pt + ink)
  // 顶部水平线
  draw.line(P(xl, 92), P(xr, 92), stroke: 0.9pt + ink)
  // 中位刻度（0.5）与端点小刻度
  for xt in (xl, xr) {
    for yy in (92, 364, 636) {
      let len = if yy == 364 { 12 } else { 14 }
      draw.line(P(xt, yy), P(if xt == xl { xt + len } else { xt - len }, yy), stroke: 0.9pt + ink)
    }
  }
  // 底部横轴（0.0 水平线）
  draw.line(P(xl, 636), P(xr, 636), stroke: 0.9pt + ink)
  for (i, x) in ticks.enumerate() {
    draw.line(P(x, 636), P(x, 662), stroke: 0.9pt + ink)
    draw.content(P(x, 692), anchor: "center", text(size: 10pt, fill: ink)[#(i + 1)])
  }
  // 点线连接（按原图取点）
  let pts = ()
  for (x, y) in sm(dotted) { pts.push(P(x, y)) }
  draw.line(..pts, stroke: (paint: ink, thickness: 0.85pt, dash: (0.8pt, 2.8pt)))
  // 横轴标签
  draw.content(P((xl + xr) / 2, 796), anchor: "center", text(size: 10pt, fill: ink)[猎物类型])
  // 数据点
  for (x, y) in filled { draw.circle(P(x, y), radius: 9.5 * u, fill: ink, stroke: none) }
  for (x, y) in open { draw.circle(P(x, y), radius: 9.5 * u, fill: white, stroke: 1.3pt + ink) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 面板 1 ----
  panel(214, 776, (224, 501, 767), ((224, 377), (494, 421), (765, 564)), ((224, 368), (494, 412), (765, 574)), ((224, 368), (494, 412), (765, 574)))
  // ---- 面板 2 ----
  panel(888, 1450, (899, 1169, 1439), ((899, 269), (1169, 481), (1439, 612)), ((899, 261), (1169, 471), (1439, 622)), ((899, 261), (1169, 471), (1439, 622)))
  // ---- 面板 3 ----
  panel(1563, 2125, (1574, 1844, 2114), ((1574, 209), (1844, 541), (2114, 613)), ((1574, 86), (1844, 626), (2114, 636)), ((1574, 86), (1844, 626), (2114, 636)))

  // ---- 纵轴刻度标注（面板 1 左侧，面板 3 右侧）----
  draw.content(P(196, 92), anchor: "east", text(size: 9.8pt, fill: ink)[1.0])
  draw.content(P(196, 364), anchor: "east", text(size: 9.8pt, fill: ink)[0.5])
  draw.content(P(196, 640), anchor: "east", text(size: 9.8pt, fill: ink)[0.0])
  draw.content(P(2144, 92), anchor: "west", text(size: 9.8pt, fill: ink)[1.0])
  draw.content(P(2144, 364), anchor: "west", text(size: 9.8pt, fill: ink)[0.5])
  draw.content(P(2144, 640), anchor: "west", text(size: 9.8pt, fill: ink)[0.0])
})
