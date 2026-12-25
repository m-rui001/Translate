// 图 13.1 不同生态系统类型寄生虫保护研究发文量（1990–2023）堆叠面积图
// 纵轴 Number of publications 采用断轴：下段 0–80（5.765 px/篇），上段 80–300（2.58 px/篇），
// 断轴处用两条浅灰虚线标出；横轴 Year 1990–2023（每 3 年一个主刻度）。
// 堆叠顺序（自下而上）：Aquatic/Terrestrial（黄）→ Aquatic（深蓝）→ Theory（浅蓝）
//   → Terrestrial（青绿）→ Parasite conservation（红）。
// 各年份累计上边界数值由原图逐列取色量取（数据点 1990–2023 共 34 个）。
#set page(width: 12.0cm, height: 11.77cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1226
#let u = 12.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 8pt, weight: "bold", anchor: "center", ang: 0deg) = draw.content(
  P(x, y), text(size: size, weight: weight, fill: black, rotate(ang, reflow: true, body)), anchor: anchor,
)

// 配色（取自原图像素）
#let c-red = rgb(235, 110, 108)
#let c-teal = rgb(89, 201, 195)
#let c-lblue = rgb(216, 241, 245)
#let c-dblue = rgb(66, 97, 141)
#let c-yel = rgb(250, 214, 138)
#let ink = rgb(0, 0, 0)

// 年份 x 坐标：1990 ↔ 122，2023 ↔ 1215
#let x0 = 122.0
#let xstep = (1215.0 - 122.0) / 33.0
// 标签值 → 像素 y（下段 / 上段）
#let yl(v) = 1066.0 - v * 5.765
#let yu(v) = 581.0 - (v - 80.0) * 2.58

// 累计上边界（1990–2023），逐项为 [底, 深蓝, 浅蓝, 青绿, 红] 累计值
#let cum-yel = (0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.7, 0.7, 0.7, 0.7, 0.7, 0.7, 0.7, 0.7, 1.6, 1.6, 1.6, 1.6, 2.8, 3.8, 3.8, 4.7, 4.7, 4.7, 7.3)
#let cum-dblue = (0.3, 0.7, 1.6, 1.9, 2.6, 3.8, 4.0, 5.7, 7.8, 8.8, 8.7, 9.7, 9.7, 10.8, 10.8, 10.8, 10.8, 10.8, 12.7, 12.7, 13.7, 14.7, 16.0, 17.7, 17.7, 19.6, 19.8, 21.7, 26.7, 27.8, 31.7, 34.9, 38.9, 46.7)
#let cum-lblue = (0.3, 0.9, 1.8, 2.6, 3.5, 4.9, 6.8, 8.8, 11.6, 11.8, 12.8, 12.8, 12.8, 12.8, 13.7, 13.9, 13.9, 16.0, 17.0, 18.9, 19.9, 22.7, 22.9, 24.8, 25.8, 27.9, 31.7, 35.9, 36.9, 42.0, 47.9, 50.5, 52.8, 55.2)
#let cum-teal = (0.3, 1.2, 2.2, 4.7, 5.9, 7.8, 10.6, 10.8, 12.8, 15.8, 17.0, 19.8, 20.8, 23.2, 28.3, 34.9, 39.0, 45.8, 48.0, 51.0, 53.1, 56.7, 63.1, 68.9, 76.1, 82.2, 89.1, 89.1, 97.7, 103.1, 109.7, 114.3, 121.7, 126.7)
#let cum-red = (0.3, 2.9, 6.1, 9.9, 12.0, 16.1, 20.8, 23.2, 27.9, 32.8, 36.1, 39.7, 40.8, 45.1, 51.2, 59.0, 64.2, 73.2, 79.1, 84.5, 88.0, 95.0, 102.3, 115.1, 125.2, 137.2, 150.0, 156.2, 171.7, 183.3, 202.7, 214.3, 229.8, 251.2)

#context canvas({
  draw.rect((0pt, 0pt), (12.0cm, -11.77cm), fill: white, stroke: none)

  // ---------- 堆叠面积（累计多边形，自顶向下绘制） ----------
  // 下段：上边界截到 80，底边 y=1066
  let lower(vals, col) = {
    let pts = ()
    for (i, v) in vals.enumerate() {
      pts.push(P(x0 + i * xstep, yl(calc.min(v, 80.0))))
    }
    pts.push(P(x0 + 33 * xstep, 1066))
    pts.push(P(x0, 1066))
    draw.line(..pts, close: true, fill: col, stroke: none)
  }
  // 上段：上边界截到 ≥80，底边 y=581
  let upper(vals, col) = {
    let pts = ()
    for (i, v) in vals.enumerate() {
      pts.push(P(x0 + i * xstep, yu(calc.max(v, 80.0))))
    }
    pts.push(P(x0 + 33 * xstep, 581))
    pts.push(P(x0, 581))
    draw.line(..pts, close: true, fill: col, stroke: none)
  }
  for (vals, col) in ((cum-red, c-red), (cum-teal, c-teal), (cum-lblue, c-lblue),
                      (cum-dblue, c-dblue), (cum-yel, c-yel)) {
    lower(vals, col)
    upper(vals, col)
  }

  // ---------- 坐标轴与断轴虚线 ----------
  let ax = (paint: ink, thickness: 1.6pt)
  draw.line(P(122, 13), P(122, 1066), stroke: ax)
  draw.line(P(122, 1066), P(1230, 1066), stroke: ax)
  let dash = (paint: rgb(190, 190, 190), thickness: 1pt, dash: (array: (7pt, 5pt), phase: 0pt))
  draw.line(P(122, 581), P(1228, 581), stroke: dash)
  draw.line(P(122, 604), P(1228, 604), stroke: dash)

  // 纵轴刻度：下段 0–80 步长 2（主刻度每 20）；上段 85–300 步长 5（主刻度每 50）
  // 主刻度向左长 15px，次刻度长 7px
  for i in range(0, 41) {
    let v = i * 2.0
    let major = calc.rem(i, 10) == 0
    let yy = yl(v)
    draw.line(P(if major { 107 } else { 115 }, yy), P(122, yy), stroke: (paint: ink, thickness: if major { 1.4pt } else { 0.8pt }))
  }
  for i in range(0, 44) {
    let v = 85.0 + i * 5.0
    if v <= 300.0 {
      let major = calc.rem(i, 10) == 0
      let yy = yu(v)
      draw.line(P(if major { 107 } else { 115 }, yy), P(122, yy), stroke: (paint: ink, thickness: if major { 1.4pt } else { 0.8pt }))
    }
  }
  // 纵轴刻度数字
  for v in (0, 20, 40, 60, 80) { T(100, yl(v), str(v), size: 9pt, anchor: "east") }
  for v in (100, 150, 200, 250, 300) { T(100, yu(v), str(v), size: 9pt, anchor: "east") }
  // 纵轴标题
  T(26, 573, [发表文献数量], size: 11pt, ang: -90deg)

  // 横轴刻度（每 3 年）与年份标签
  for i in range(0, 12) {
    let yr = 1990 + i * 3
    let xx = x0 + (yr - 1990) * xstep
    draw.line(P(xx, 1066), P(xx, 1078), stroke: (paint: ink, thickness: 1.4pt))
    T(xx, 1100, str(yr), size: 8.5pt)
  }
  T(662, 1150, [年份], size: 10.5pt)

  // 图例（左上空白区）
  let leg(y, col, txt) = {
    draw.rect(P(195, y), P(225, y + 28), fill: col, stroke: none)
    T(248, y + 14, txt, size: 8.5pt, anchor: "west")
  }
  leg(183, c-red, [寄生虫保护])
  leg(248, c-teal, [陆生])
  leg(313, c-lblue, [理论])
  leg(378, c-dblue, [水生])
  leg(442, c-yel, [水生/陆生])
})
