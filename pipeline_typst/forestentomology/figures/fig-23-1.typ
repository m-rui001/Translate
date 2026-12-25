// 图 23.1 1810–2010 年每十年记录的外来木材/木制包装害虫物种数（分组柱状图）
// 原图 1376×675 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1376
#let PH = 675
#let W = 14.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")

// 年代与三地物种数（自原图量取近似值）
#let rows = (
  (1810, 0, 1, 0), (1820, 0, 1, 0), (1830, 0, 3, 1), (1840, 0, 4, 1),
  (1850, 0, 4, 6), (1860, 1, 10, 4), (1870, 2, 9, 10), (1880, 4, 3, 21),
  (1890, 18, 15, 25), (1900, 11, 10, 21), (1910, 11, 13, 40), (1920, 12, 14, 36),
  (1930, 37, 13, 35), (1940, 13, 15, 33), (1950, 24, 22, 28), (1960, 23, 23, 16),
  (1970, 18, 29, 18), (1980, 21, 27, 30), (1990, 14, 44, 13), (2000, 32, 62, 20),
  (2010, 13, 76, 27),
)

#let green = rgb("#3DA33D")
#let blue = rgb("#2F4A8C")
#let orange = rgb("#E06B1A")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let x0 = 158
  let x1 = 1348
  let y0 = 14
  let y1 = 548

  // y 轴 0–90（每 10）
  for v in range(0, 91, step: 10) {
    let y = y1 - (y1 - y0) * v / 90
    draw.line(P(x0 - 10, y), P(x0, y), stroke: 0.9pt)
    draw.content(P(x0 - 18, y), anchor: "east", text(size: 11pt)[#v])
  }
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.2pt + rgb("#888888"))
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.2pt + rgb("#888888"))

  // 21 个年代组，每组 3 根柱
  let n = rows.len()
  let pitch = (x1 - x0 - 30) / n
  let bw = 18
  let gap = 2
  for (i, (yr, nz, eu, us)) in rows.enumerate() {
    let gx = x0 + 20 + pitch * (i + 0.5)
    let totalW = 3 * bw + 2 * gap
    for (j, (val, col)) in ((nz, green), (eu, blue), (us, orange)).enumerate() {
      let bx = gx - totalW / 2 + j * (bw + gap)
      let yTop = y1 - (y1 - y0) * val / 90
      draw.rect(P(bx, yTop), P(bx + bw, y1), fill: col, stroke: none)
    }
    // 每 20 年标注年代（1810,1830,...,2010）
    if calc.rem(yr - 1810, 20) == 0 {
      draw.line(P(gx, y1), P(gx, y1 + 12), stroke: 1pt + rgb("#888888"))
      draw.content(P(gx, y1 + 24), anchor: "north", text(size: 15pt)[#yr])
    } else {
      draw.line(P(gx, y1), P(gx, y1 + 7), stroke: 0.8pt + rgb("#AAAAAA"))
    }
  }
  // x 轴标题
  draw.content(P((x0 + x1) / 2, y1 + 88), anchor: "north", text(size: 18pt)[年份])
  // y 轴标题（竖排：物种/十年）
  draw.content(P(50, (y0 + y1) / 2), anchor: "center",
    text(size: 18pt)[#rotate(-90deg, reflow: true)[物种／十年]])

  // 图例（左上）
  let lx = 205
  let ly = 78
  // 新西兰（绿色，灰色底条）
  draw.rect(P(lx + 60, ly - 2), P(lx + 255, ly + 40), fill: rgb("#E6E6E6"), stroke: none)
  draw.rect(P(lx, ly), P(lx + 30, ly + 30), fill: green, stroke: none)
  draw.content(P(lx + 56, ly + 15), anchor: "west", text(size: 17pt)[新西兰])
  // 欧洲（蓝色）
  let ly2 = ly + 78
  draw.rect(P(lx, ly2), P(lx + 30, ly2 + 30), fill: blue, stroke: none)
  draw.content(P(lx + 56, ly2 + 15), anchor: "west", text(size: 17pt)[欧洲])
  // 美国（橙，灰底条）
  let ly3 = ly + 152
  draw.rect(P(lx, ly3), P(lx + 140, ly3 + 36), fill: rgb("#E6E6E6"), stroke: none)
  draw.content(P(lx + 42, ly3 + 18), anchor: "west", text(size: 17pt)[美国])
})
