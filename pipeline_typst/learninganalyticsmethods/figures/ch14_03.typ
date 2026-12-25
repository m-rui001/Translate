// 图 14.03：活动存在性（相对活动出现率）。(a) 总体存在性；(b) 按组存在性。
// 原图 911×332；横轴为活动在案例中的相对出现比例（0–1）。
#set page(width: 14.0cm, height: 14.0cm * 332 / 911, margin: 0pt, fill: white)
#set text(font: "Arial", size: 5.4pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_ch14_helper.typ": *

#let W = 911.0
#let H = 332.0
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#let bar-color(v) = {
  let t = calc.clamp(v, 0, 1)
  let l = (196, 222, 244)
  let d = (7, 67, 121)
  rgb(int(l.at(0) + (d.at(0) - l.at(0)) * t), int(l.at(1) + (d.at(1) - l.at(1)) * t), int(l.at(2) + (d.at(2) - l.at(2)) * t))
}

// 0–1 相对比例渐变图例
#let pllegend(x, y0, y1, ticks, title-x: none, title-y: none, title-rot: 0deg) = {
  let n = 40
  for i in range(n) {
    let ya = y0 + (y1 - y0) * i / n
    let yb = y0 + (y1 - y0) * (i + 1) / n
    let v = 1 - (i + 0.5) / n
    draw.rect((x * u, -ya * u), ((x + 16) * u, -yb * u), fill: bar-color(v), stroke: none)
  }
  for tv in ticks {
    let yy = y1 - (y1 - y0) * tv
    draw.line(((x + 16) * u, -yy * u), ((x + 20) * u, -yy * u), stroke: 0.4pt + rgb("#999999"))
    draw.content(((x + 23) * u, -yy * u), anchor: "west", text(size: 5.4pt, fill: rgb("#222222"), str(tv)))
  }
  if title-x != none {
    let t = text(size: 6.2pt, fill: rgb("#111111"))[Activity Presence]
    if title-rot != 0deg { t = rotate(title-rot, reflow: true, t) }
    let ty = if title-y == none { (y0 + y1) / 2 } else { title-y }
    draw.content((title-x * u, -ty * u), anchor: "center", t)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let cats = (
    "课程浏览", "小组作业", "实践", "说明", "作业", "常规",
    "反馈", "学习分析类型", "社交", "理论", "伦理", "应用",
  )
  let yc = i => 19 + i * 20.4

  // ============ (a) 总体存在性 ============
  let vals-a = (0.887, 0.569, 0.266, 0.262, 0.242, 0.105, 0.101, 0.081, 0.081, 0.044, 0.028, 0.020)
  let x0 = 99.0
  let sx = 248.0
  for i in range(12) {
    draw.line(((x0 - 4) * u, -yc(i) * u), ((x0 + 222) * u, -yc(i) * u), stroke: 0.35pt + rgb("#e3e3e3"))
  }
  for t in (0, 0.25, 0.50, 0.75) {
    let tx = x0 + t * sx
    draw.line((tx * u, -8 * u), (tx * u, -250 * u), stroke: 0.3pt + rgb("#ededed"))
    draw.line((tx * u, -256 * u), (tx * u, -252 * u), stroke: 0.5pt + rgb("#555555"))
    draw.content((tx * u, -264 * u), anchor: "center", text(size: 5.2pt, fill: rgb("#333333"), if t == 0 { "0.00" } else if t == 0.25 { "0.25" } else if t == 0.5 { "0.50" } else { "0.75" }))
  }
  for (i, v) in vals-a.enumerate() {
    let y = yc(i)
    draw.content((92 * u, -y * u), anchor: "east", text(size: 5.4pt, fill: rgb("#222222"), cats.at(i)))
    draw.rect((x0 * u, -(y - 9) * u), ((x0 + v * sx) * u, -(y + 9) * u), fill: bar-color(v), stroke: none)
  }
  draw.line(((x0 - 4) * u, -256 * u), ((x0 + 226) * u, -256 * u), stroke: 0.5pt + rgb("#666666"))
  draw.line(((x0 - 4) * u, -5 * u), ((x0 - 4) * u, -256 * u), stroke: 0.5pt + rgb("#666666"))
  draw.content(((x0 + 90) * u, -283 * u), anchor: "center", text(size: 6.8pt, fill: rgb("#111111"))[Relative Activity Presence])
  draw.content((18 * u, -140 * u), anchor: "center", rotate(-90deg, reflow: true, text(size: 7.2pt, fill: rgb("#111111"))[Activity]))
  pllegend(342, 90, 190, (0.2, 0.4, 0.6, 0.8), title-x: 327, title-rot: -90deg)

  // ============ (b) 按组存在性 ============
  let vals-hi = (0.815, 0.536, 0.222, 0.242, 0.194, 0.097, 0.109, 0.077, 0.081, 0.048, 0.036, 0.028)
  let vals-lo = (0.802, 0.484, 0.278, 0.234, 0.262, 0.093, 0.077, 0.077, 0.069, 0.032, 0.024, 0.016)
  let xr = 556.0
  let sxr = 248.0
  for i in range(12) {
    let y = 13 + i * 9.7
    let y2 = 140 + i * 8.6
    draw.line(((xr - 4) * u, -y * u), ((xr + 203) * u, -y * u), stroke: 0.3pt + rgb("#e6e6e6"))
    draw.line(((xr - 4) * u, -y2 * u), ((xr + 203) * u, -y2 * u), stroke: 0.3pt + rgb("#e6e6e6"))
  }
  for (i, v) in vals-hi.enumerate() {
    let y = 13 + i * 9.7
    draw.rect((xr * u, -(y - 4.5) * u), ((xr + v * sxr) * u, -(y + 4.5) * u), fill: bar-color(v), stroke: none)
  }
  for (i, v) in vals-lo.enumerate() {
    let y = 140 + i * 8.6
    draw.rect((xr * u, -(y - 4) * u), ((xr + v * sxr) * u, -(y + 4) * u), fill: bar-color(v), stroke: none)
    draw.content(((xr - 8) * u, -y * u), anchor: "east", text(size: 4.6pt, fill: rgb("#222222"), cats.at(i)))
  }
  for (y0, y1, lab) in ((9, 126, "高成就者"), (136, 233, "低成就者")) {
    draw.rect((762 * u, -y0 * u), (782 * u, -y1 * u), fill: rgb("#b9b9b9"), stroke: none)
    draw.content((772 * u, -((y0 + y1) / 2) * u), anchor: "center",
      rotate(90deg, reflow: true, text(size: 4.8pt, fill: white, lab)))
  }
  draw.rect(((xr - 4) * u, -6 * u), ((xr + 204) * u, -239 * u), stroke: 0.5pt + rgb("#b0b0b0"), fill: none)
  for (t, lab) in ((0, "0.00"), (0.25, "0.25"), (0.50, "0.50"), (0.75, "0.75")) {
    let tx = xr + t * sxr
    draw.line((tx * u, -239 * u), (tx * u, -243 * u), stroke: 0.5pt + rgb("#555555"))
    draw.content((tx * u, -253 * u), anchor: "center", text(size: 5.2pt, fill: rgb("#333333"), lab))
  }
  draw.content(((xr + 100) * u, -272 * u), anchor: "center", text(size: 6.8pt, fill: rgb("#111111"))[Relative Activity Presence])
  pllegend(806, 92, 192, (0.2, 0.4, 0.6, 0.8), title-x: 855, title-y: 78, title-rot: 0deg)

  draw.content((190 * u, -310 * u), anchor: "center", text(size: 8pt, fill: rgb("#111111"))[(a) Overall presence])
  draw.content((650 * u, -310 * u), anchor: "center", text(size: 8pt, fill: rgb("#111111"))[(b) Presence by group])
})
