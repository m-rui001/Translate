// 图 19.7：国家间中心性比较图（ExpectedInfluence 与 Strength 两个面板，Austria 红 / Finland 青绿）
// 原图 767×481 px；两面板共享 6 个节点的中心性标准分数，点用折线连接，右侧为图例。
#import "/figures/ch1922_util.typ": *
#let W = 767
#let H = 481
#let u = 12.8cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", size: 7.5pt, fill: INK)
#let RED = rgb("#f8766d")
#let TEAL = rgb("#00bfc4")
#let STRIP = rgb("#d9d9d9")
#let GRIDC = rgb("#ebebeb")

// 单面板：标题、行标签、两条系列折线（自上而下 SRL→Autonomy）、x 刻度 0.0/0.3/0.6/0.9
#let panel(px0, px1, title, red, teal, show-y: true) = {
  let yt = 15
  let yb = 443
  let ys-strip = 51
  let xmap(v) = px0 + 9 + v * 206
  draw.rect(P(px0, yt), P(px1, yb), fill: white, stroke: 1.2pt + INK)
  draw.rect(P(px0, yt), P(px1, ys-strip), fill: STRIP, stroke: 1.2pt + INK)
  T(P, (px0 + px1) / 2, (yt + ys-strip) / 2, title, size: 9.2pt)
  // 横向网格 + 纵轴标签
  let rows-lab = ("SRL", "Relatedness", "Motivation", "Emotion", "Competence", "Autonomy")
  for i in range(6) {
    let yy = 82 + i * 66
    draw.line(P(px0 + 1, yy), P(px1 - 1, yy), stroke: 0.8pt + GRIDC)
    if show-y {
      T(P, px0 - 12, yy, rows-lab.at(i), size: 10pt, anchor: "east")
    }
  }
  // 纵向网格（0.0,0.3,0.6,0.9 为主刻度，另有 0.1 间隔次网格）
  for k in range(12) {
    let v = k * 0.1
    let xx = xmap(v)
    if xx < px1 - 2 {
      let is-major = calc.rem(k, 3) == 0
      if is-major {
        draw.line(P(xx, ys-strip), P(xx, yb), stroke: 0.8pt + GRIDC)
      }
    }
  }
  for (i, v) in (0.0, 0.3, 0.6, 0.9).enumerate() {
    let xx = xmap(v)
    draw.line(P(xx, yb), P(xx, yb + 5), stroke: 1.2pt + INK)
    T(P, xx, yb + 22, ("0.0", "0.3", "0.6", "0.9").at(i), size: 9.2pt)
  }
  // 两条数据系列
  let rpts = ()
  let tpts = ()
  for i in range(6) {
    let yy = 82 + i * 66
    rpts.push((xmap(red.at(i)), yy))
    tpts.push((xmap(teal.at(i)), yy))
  }
  draw.line(..rpts.map(q => P(q.at(0), q.at(1))), stroke: 1.4pt + RED)
  draw.line(..tpts.map(q => P(q.at(0), q.at(1))), stroke: 1.4pt + TEAL)
  for q in rpts { draw.circle(P(q.at(0), q.at(1)), radius: 3.4 * u, fill: RED, stroke: none) }
  for q in tpts { draw.circle(P(q.at(0), q.at(1)), radius: 3.4 * u, fill: TEAL, stroke: none) }
}

#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 左：ExpectedInfluence（Austria, Finland）
  panel(121, 362, "预期影响",
    (0.31, 0.36, 0.91, 0.60, 1.02, 0.93),
    (0.46, 0.45, 0.74, 0.78, 1.12, 0.71), show-y: true)
  // 右：Strength
  panel(379, 621, "强度",
    (0.38, 0.39, 0.93, 0.69, 1.05, 0.93),
    (0.45, 0.46, 0.75, 0.79, 1.13, 0.71), show-y: false)
  // 图例
  T(P, 651, 207, "类型", size: 10pt, anchor: "west")
  draw.line(P(658, 245), P(681, 245), stroke: 1.4pt + RED)
  draw.circle(P(669.5, 245), radius: 3.4 * u, fill: RED, stroke: none)
  T(P, 689, 245, "奥地利", size: 10pt, anchor: "west")
  draw.line(P(658, 285), P(681, 285), stroke: 1.4pt + TEAL)
  draw.circle(P(669.5, 285), radius: 3.4 * u, fill: TEAL, stroke: none)
  T(P, 689, 285, "芬兰", size: 10pt, anchor: "west")
})
