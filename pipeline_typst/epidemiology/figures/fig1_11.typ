// 图 1.11 按性别划分的医保参保儿童运动相关与非运动相关脑震荡比例变化（2008—2016 年法律实施前后）
// 数据点由原图逐点量取；2012—2013 年间虚线标示法律生效期（Law effective period）。
#import "@preview/cetz:0.5.3"
#set page(width: 16.000cm, height: 10.881cm, margin: 0pt)
#let trotate(ang, body) = rotate(ang, reflow: true, body)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#cetz.canvas({
  import cetz.draw: *
  let U = 16.0cm / 869
  let P(x, y) = (x * U, -y * U)
  let lw(px) = px * U
  let c-orange = rgb("#c8502f")
  let c-olive = rgb("#7d8266")
  let c-blue = rgb("#a9b3c4")
  let c-yellow = rgb("#c9ad4a")

  rect(P(0, 0), P(869, 591), fill: white, stroke: none)

  // 坐标轴
  line(P(122.5, 15), P(122.5, 451.5), stroke: (paint: black, thickness: lw(2.2)))
  line(P(122.5, 451.5), P(820, 451.5), stroke: (paint: black, thickness: lw(2.2)))
  // 纵轴刻度与数字
  for v in range(0, 6).map(k => k * 10) {
    let y = 451.5 - 8.72 * v
    line(P(122.5, y), P(137, y), stroke: (paint: black, thickness: lw(2.2)))
    content(P(110, y), anchor: "east", text(size: 8pt, weight: "bold", str(v)))
  }
  // 横轴年份刻度与数字
  let xs = range(0, 9).map(k => 161 + k * 76.625)
  for k in range(0, 9) {
    line(P(xs.at(k), 451.5), P(xs.at(k), 466), stroke: (paint: black, thickness: lw(2.2)))
    content(P(xs.at(k), 482), anchor: "north", text(size: 7.8pt, weight: "bold", str(2008 + k)))
  }
  // 轴标题
  content(P(48, 233), anchor: "center",
    text(size: 9pt, weight: "bold", trotate(-90deg)[比例]))
  content(P(466, 500), anchor: "north", text(size: 9pt, weight: "bold", [年份]))

  // 法律生效期虚线及标注
  line(P(520, 2), P(520, 476), stroke: (paint: rgb("#aaaaaa"), thickness: lw(1.8), dash: (5pt, 4pt)))
  content(P(520, 528), anchor: "north", text(size: 7.0pt, weight: "bold", align(center)[法律生效#linebreak()期]))

  // 四组折线与圆点数据（像素纵坐标由原图量取）
  let series = (
    (c-orange, (68, 81, 94, 85, 92, 103, 115, 131, 116)),
    (c-olive, (159, 190, 210, 209, 190, 194, 208, 190, 217)),
    (c-blue, (322, 276, 256, 254, 261, 267, 240, 249, 239)),
    (c-yellow, (408, 421, 401, 409, 414, 395, 398, 386, 392)),
  )
  for (col, ys) in series {
    let pts = range(0, 9).map(k => P(xs.at(k), ys.at(k)))
    line(..pts, stroke: (paint: col, thickness: lw(2.4)))
    for k in range(0, 9) {
      circle(P(xs.at(k), ys.at(k)), radius: lw(4.6), fill: col, stroke: none)
    }
  }

  // 右端图例文字（与各折线末端对应）
  let lab(x, y, body) = content(P(x, y), anchor: "center",
    text(size: 7.0pt, weight: "bold", align(center, body)))
  lab(812, 72, [男性#linebreak()（非运动相关）])
  lab(812, 186, [女性#linebreak()（非运动相关）])
  lab(812, 243, [男性#linebreak()（运动相关）])
  lab(812, 380, [女性#linebreak()（运动相关）])
})
