// 图 6.5：基于 RNAi 的抗木瓜环斑病毒转基因木瓜
// 混合图：a 田间试验照片（栅格保留）；b 受侵染植株比例随日期的变化（CeTZ 重绘，中文坐标轴）。
#set page(width: 13cm, height: (13 * 568 / 1401) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1401
#let H = 568
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#4a55a3")
#let red = rgb("#e0302a")

// ===== 坐标换算：绘图框 x 814..1358，y 438(0%)..33(100%) =====
#let x0 = 814.0
#let x1 = 1358.0
#let y0 = 438.0
#let y1 = 33.0
#let X(v) = x0 + v * (x1 - x0) / 100.0
#let Y(p) = y0 + p * (y1 - y0) / 100.0

// 数据点（日期自 1996 年 1 月起逐月；Sunrise 按原图逐点量取）
#let npts = 13
#let xs = range(npts).map(i => X(i * 100.0 / 12.0))
#let sunrise = (0.0, 2.5, 8.5, 14.5, 38.0, 66.5, 97.0, 98.5, 100.0, 100.0, 100.0, 100.0, 100.0)
// 若值为 100，将标记略下移，避免被上边框裁切（与原图一致）
#let py(v) = if v >= 100.0 { Y(v) + 4.5 } else { Y(v) }

// Sunrise：红色上三角
#let tri(cx, cy, s: 10.5) = {
  draw.line(
    P(cx, cy - s * 0.95), P(cx - s, cy + s * 0.8), P(cx + s, cy + s * 0.8),
    close: true, fill: red, stroke: 1.3pt + ink,
  )
}
// Rainbow：蓝色圆点
#let circ(cx, cy, r: 9.2) = {
  draw.circle(P(cx, cy), radius: r * u, fill: blue, stroke: 1.3pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 面板 a 标识（照片内含 a，此处留白） =====
  // ===== 面板 b：折线图 =====
  draw.content(P(745, 40), text(size: 10.5pt, fill: ink, weight: "bold", "b"), anchor: "center")

  // 坐标框
  draw.line(P(x0, y0), P(x1, y0), stroke: 1.6pt + ink)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.6pt + ink)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.6pt + ink)
  draw.line(P(x1, y0), P(x1, y1), stroke: 1.6pt + ink)

  // y 轴刻度与标签（0、20、40、60、80、100）
  for v in (0, 20, 40, 60, 80, 100) {
    let yy = Y(v)
    draw.line(P(x0 - 8, yy), P(x0, yy), stroke: 1.6pt + ink)
    draw.content(P(x0 - 14, yy), text(size: 8.1pt, fill: ink, str(v)), anchor: "east")
  }
  // x 轴刻度与标签（隔月标注；保留原图 5/97 写法）
  let xticks = ((0, "1/96"), (2, "3/96"), (4, "5/97"), (6, "7/96"), (8, "9/96"), (10, "11/96"), (12, "1/97"))
  for (i, lab) in xticks {
    let xx = xs.at(i)
    draw.line(P(xx, y0), P(xx, y0 + 8), stroke: 1.6pt + ink)
    draw.content(P(xx, y0 + 25), text(size: 8.1pt, fill: ink, lab), anchor: "center")
  }
  // 轴标题
  draw.content(P(705, 236), text(size: 8.6pt, fill: ink, rotate(-90deg, reflow: true)[受侵染植株百分比]), anchor: "center")
  draw.content(P((x0 + x1) / 2, 502), text(size: 8.8pt, fill: ink, "日期"), anchor: "center")

  // Sunrise 折线与数据点
  for i in range(npts - 1) {
    draw.line(P(xs.at(i), py(sunrise.at(i))), P(xs.at(i + 1), py(sunrise.at(i + 1))), stroke: 2.2pt + ink)
  }
  for i in range(npts) {
    tri(xs.at(i), py(sunrise.at(i)))
  }

  // Rainbow 折线与数据点（全部位于 0%，与原图一致）
  draw.line(P(xs.at(0), Y(0)), P(xs.at(npts - 1), Y(0)), stroke: 2.2pt + ink)
  for x in xs {
    circ(x, Y(0))
  }

  // 图例
  circ(1168, 232)
  draw.content(P(1208, 232), text(size: 8.3pt, fill: ink, "Rainbow"), anchor: "west")
  tri(1168, 279, s: 10.5)
  draw.content(P(1208, 279), text(size: 8.3pt, fill: ink, "Sunrise"), anchor: "west")
})

// ===== 面板 a：田间试验照片（保留） =====
#place(top + left, dx: 0cm, dy: 0cm, image("fig_6_5_photo.png", width: 700 * u * 1cm))
