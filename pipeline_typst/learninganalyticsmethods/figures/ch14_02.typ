// 图 14.02：活动频率。(a) 总体频率；(b) 按组频率（高成就者 / 低成就者）。
// 原图 912×332；左图为 12 类学习活动的绝对频次条形图，右图为按成就分组的两个分面条形图。
#set page(width: 14.0cm, height: 14.0cm * 332 / 912, margin: 0pt, fill: white)
#set text(font: "Arial", size: 5.4pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_ch14_helper.typ": *

#let W = 912.0
#let H = 332.0
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

// 频率色带：低值浅蓝 → 高值深藏青
#let bar-color(v, vmax) = {
  let t = calc.clamp(v / vmax, 0, 1)
  let l = (196, 222, 244)
  let d = (7, 67, 121)
  rgb(int(l.at(0) + (d.at(0) - l.at(0)) * t), int(l.at(1) + (d.at(1) - l.at(1)) * t), int(l.at(2) + (d.at(2) - l.at(2)) * t))
}

// 渐变图例条（y0 顶部为高值端，y1 底部为低值端）
#let fmt-int(n) = str(int(n))
#let legend(x, y0, y1, vmax, ticks, title-x: none, title-y: none, title-rot: 0deg) = {
  let n = 40
  for i in range(n) {
    let ya = y0 + (y1 - y0) * i / n
    let yb = y0 + (y1 - y0) * (i + 1) / n
    let v = vmax * (1 - (i + 0.5) / n)
    draw.rect((x * u, -ya * u), ((x + 16) * u, -yb * u), fill: bar-color(v, vmax), stroke: none)
  }
  for (tv, ty) in ticks {
    let yy = y1 - (y1 - y0) * (tv / vmax)
    draw.line(((x + 16) * u, -yy * u), ((x + 20) * u, -yy * u), stroke: 0.4pt + rgb("#999999"))
    draw.content(((x + 23) * u, -yy * u), anchor: "west", text(size: 5.4pt, fill: rgb("#222222"), fmt-int(tv)))
  }
  if title-x != none {
    let t = text(size: 6.2pt, fill: rgb("#111111"))[Activity Frequency]
    if title-rot != 0deg { t = rotate(title-rot, reflow: true, t) }
    let ty = if title-y == none { (y0 + y1) / 2 } else { title-y }
    draw.content((title-x * u, -ty * u), anchor: "center", t)
  }
}

#let fmt-int(n) = {
  let s = str(int(n))
  let out = ""
  let k = 0
  for ch in s.rev() {
    out = ch + out
    k += 1
    if calc.rem(k, 3) == 0 and k < s.len() { out = "," + out }
  }
  out
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let cats = (
    "小组作业", "课程浏览", "实践", "作业", "说明", "常规",
    "反馈", "社交", "学习分析类型", "理论", "伦理", "应用",
  )
  // 条形中心 y（每行高约 20.4px）
  let yc = i => 19 + i * 20.4

  // ============ (a) 总体频率 ============
  let vals-a = (32740, 25300, 10000, 7400, 6450, 3530, 3070, 2150, 1845, 1230, 770, 615)
  let vmax-a = 34000
  let x0 = 99.0
  let sx = 213.0 / 32748.0 // px/单位
  // 网格线与边框
  for i in range(12) {
    draw.line(((x0 - 4) * u, -yc(i) * u), ((x0 + 222) * u, -yc(i) * u), stroke: 0.35pt + rgb("#e3e3e3"))
  }
  for t in (0, 10000, 20000, 30000) {
    let tx = x0 + t * sx
    draw.line((tx * u, -8 * u), (tx * u, -250 * u), stroke: 0.3pt + rgb("#ededed"))
    draw.line((tx * u, -256 * u), (tx * u, -252 * u), stroke: 0.5pt + rgb("#555555"))
    draw.content((tx * u, -264 * u), anchor: "center", text(size: 5.2pt, fill: rgb("#333333"), fmt-int(t)))
  }
  // 类别标签与条形
  for (i, v) in vals-a.enumerate() {
    let y = yc(i)
    draw.content((92 * u, -y * u), anchor: "east", text(size: 5.4pt, fill: rgb("#222222"), cats.at(i)))
    let w = v * sx
    draw.rect((x0 * u, -(y - 9) * u), ((x0 + w) * u, -(y + 9) * u), fill: bar-color(v, vmax-a), stroke: none)
  }
  // 坐标轴与标题
  draw.line(((x0 - 4) * u, -256 * u), ((x0 + 226) * u, -256 * u), stroke: 0.5pt + rgb("#666666"))
  draw.line(((x0 - 4) * u, -5 * u), ((x0 - 4) * u, -256 * u), stroke: 0.5pt + rgb("#666666"))
  draw.content(((x0 + 90) * u, -283 * u), anchor: "center", text(size: 6.8pt, fill: rgb("#111111"))[Absolute Activity Frequency])
  draw.content((18 * u, -140 * u), anchor: "center", rotate(-90deg, reflow: true, text(size: 7.2pt, fill: rgb("#111111"))[Activities]))
  // 图例（左侧竖向）
  legend(342, 90, 190, 34000, ((10000, 0), (20000, 0), (30000, 0)), title-x: 327, title-rot: -90deg)

  // ============ (b) 按组频率 ============
  let vals-hi = (19500, 15480, 5320, 3610, 4010, 2010, 1910, 1400, 1000, 800, 600, 600)
  let vals-lo = (12360, 9150, 4420, 3420, 2210, 1010, 1010, 1010, 710, 710, 610, 610)
  let xr = 556.0
  let sxr = (751.0 - 556.0) / 19500.0 // ≈0.01 px/单位
  let vmax-r = 20000.0
  // 上方：高成就者
  for i in range(12) {
    let y = 13 + i * 9.7
    draw.line(((xr - 4) * u, -y * u), ((xr + 203) * u, -y * u), stroke: 0.3pt + rgb("#e6e6e6"))
  }
  for (i, v) in vals-hi.enumerate() {
    let y = 13 + i * 9.7
    draw.rect((xr * u, -(y - 4.5) * u), ((xr + v * sxr) * u, -(y + 4.5) * u), fill: bar-color(v, 20000), stroke: none)
  }
  // 下方：低成就者
  for i in range(12) {
    let y = 140 + i * 8.6
    draw.line(((xr - 4) * u, -y * u), ((xr + 203) * u, -y * u), stroke: 0.3pt + rgb("#e6e6e6"))
  }
  for (i, v) in vals-lo.enumerate() {
    let y = 140 + i * 8.6
    draw.rect((xr * u, -(y - 4) * u), ((xr + v * sxr) * u, -(y + 4) * u), fill: bar-color(v, 20000), stroke: none)
  }
  // 分面灰色标签条
  for (y0, y1, lab) in ((9, 126, "高成就者"), (136, 233, "低成就者")) {
    draw.rect((762 * u, -y0 * u), (782 * u, -y1 * u), fill: rgb("#b9b9b9"), stroke: none)
    draw.content((772 * u, -((y0 + y1) / 2) * u), anchor: "center",
      rotate(-90deg, reflow: true, text(size: 4.8pt, fill: white, lab)))
  }
  // 边框与 y 轴小刻度
  draw.rect(((xr - 4) * u, -6 * u), ((xr + 204) * u, -239 * u), stroke: 0.5pt + rgb("#b0b0b0"), fill: none)
  // 右图类别标签（仅底部与左侧可见小字，这里按原图只在左缘显示）
  for (i, v) in vals-lo.enumerate() {
    let y = 140 + i * 8.6
    draw.content(((xr - 8) * u, -y * u), anchor: "east", text(size: 4.6pt, fill: rgb("#222222"), cats.at(i)))
  }
  // x 轴刻度
  for t in (0, 5000, 10000, 15000, 20000) {
    let tx = xr + t * sxr
    draw.line((tx * u, -239 * u), (tx * u, -243 * u), stroke: 0.5pt + rgb("#555555"))
    draw.content((tx * u, -253 * u), anchor: "center", text(size: 5.2pt, fill: rgb("#333333"), fmt-int(t)))
  }
  draw.content(((xr + 100) * u, -272 * u), anchor: "center", text(size: 6.8pt, fill: rgb("#111111"))[Absolute Activity Frequency])
  // 右侧图例
  legend(806, 92, 192, 20000, ((5000, 0), (10000, 0), (15000, 0), (20000, 0)), title-x: 855, title-y: 78, title-rot: 0deg)

  // 分图标题
  draw.content((190 * u, -310 * u), anchor: "center", text(size: 8pt, fill: rgb("#111111"))[(a) Overall frequency])
  draw.content((650 * u, -310 * u), anchor: "center", text(size: 8pt, fill: rgb("#111111"))[(b) Frequency by group])
})
