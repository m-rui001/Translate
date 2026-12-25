// =====================================================================
// 图 7.10 —— 不同生命阶段对电离辐射的相对易感性（Relative susceptibility）
// 原图：fig_7.10.png（615×344 px）
// 纯 CeTZ 手绘：坐标轴（Conception/Birth/Childhood/Puberty/Adulthood）
// 与五条橙红色虚线疾病易感性曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 615
#let H = 344
#let wcm = 12
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let orange = rgb("#d97a3a")

// 虚线折线
#let dline(pts, color: orange) = {
  for i in range(pts.len() - 1) {
    let (x1, y1) = pts.at(i)
    let (x2, y2) = pts.at(i + 1)
    let n = int(calc.sqrt((x2 - x1) * (x2 - x1) + (y2 - y1) * (y2 - y1)) / 9)
    for j in range(n) {
      let t0 = j / n
      let t1 = (j + 0.6) / n
      draw.line(P(x1 + (x2 - x1) * t0, y1 + (y2 - y1) * t0), P(x1 + (x2 - x1) * t1, y1 + (y2 - y1) * t1), stroke: (paint: color, thickness: 1.6pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴（蓝色）
  let blue = rgb("#3a5a9a")
  draw.line(P(78, 320), P(78, 40), stroke: (paint: blue, thickness: 3pt))
  draw.line(P(78, 40), P(72, 54), stroke: 3pt)
  draw.line(P(78, 40), P(84, 54), stroke: 3pt)
  draw.line(P(70, 300), P(606, 300), stroke: (paint: blue, thickness: 3pt))
  draw.line(P(606, 300), P(592, 294), stroke: 3pt)
  draw.line(P(606, 300), P(592, 306), stroke: 3pt)
  // 时间刻度
  for (x, lab) in ((100, "受孕"), (184, "出生"), (272, "童年"), (444, "青春期"), (588, "成年")) {
    draw.line(P(x, 294), P(x, 306), stroke: (paint: blue, thickness: 3pt))
    T(x, 326, lab, size: 11pt)
  }
  draw.content(P(32, 180), text(size: 11pt, rotate(-90deg, reflow: true)[相对易感性]), anchor: "center")
  T(78, 130, [（无刻度）], size: 6.5pt)

  // 五条曲线
  dline(((128, 80), (150, 74), (170, 82), (200, 118), (236, 170)))
  T(252, 20, [*白血病*], size: 9pt)
  T(270, 42, [*脑癌*], size: 9pt)
  T(280, 66, [*皮肤癌*], size: 9pt)
  T(286, 90, [*甲状腺癌*], size: 9pt)

  dline(((158, 184), (240, 198), (340, 212), (450, 226), (602, 238)))
  T(130, 196, [*多数实体瘤*], size: 9pt)

  dline(((212, 248), (310, 242), (420, 228), (520, 210), (602, 198)))
  T(180, 236, [肺癌], size: 9pt)

  dline(((212, 280), (330, 268), (470, 256), (602, 248)))
  T(370, 274, [结肠、肝、膀胱癌], size: 9pt)

  dline(((360, 252), (420, 180), (450, 168), (510, 174), (558, 226)))
  T(502, 132, [乳腺癌], size: 9pt)
  T(502, 154, [子宫癌], size: 9pt)
})
