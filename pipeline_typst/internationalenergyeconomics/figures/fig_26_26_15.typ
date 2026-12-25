// =====================================================================
// 图 26.15 —— 居民终端用能结构（六国比较，单位：kWh/户 或指数）
// 原图：fig_26_26_15.png（604×459 px）
// 堆叠类别（自下而上）：Space heating、Hot water、Cooking、Electric。
// 数据按原图柱高逐段量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let W0 = 604
#let H0 = 459
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let txt(x, y, s, size: 8.5pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let c-heat = rgb("#4472C4")
#let c-hot = rgb("#ED7D31")
#let c-cook = rgb("#BFBFBF")
#let c-elec = rgb("#FFC000")

// 绘图区：x=50..580，y=18（800）..392（0）
#let xl = 50
#let xr = 580
#let ytop = 18
#let ybot = 392
#let yy(v) = ybot - v * (ybot - ytop) / 800

#let data = (
  ("美国", (345, 150, 25, 210)),
  ("欧盟", (360, 105, 25, 55)),
  ("日本", (85, 90, 37, 140)),
  ("中国", (75, 80, 55, 40)),
  ("巴西", (30, 30, 25, 27)),
  ("马来西亚", (8, 10, 30, 58)),
)
#let cols = (c-heat, c-hot, c-cook, c-elec)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 网格与 y 轴刻度 0..800
  for k in range(9) {
    let v = k * 100
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(38, yy(v), if v == 0 { "-" } else { str(v) }, size: 9pt, anchor: "east")
  }
  draw.rect(P(xl, ytop), P(xr, ybot), fill: none, stroke: (paint: rgb("#D9D9D9"), thickness: 0.6pt))

  // 六组堆叠柱
  let slot = (xr - xl) / 6
  let bw = 36
  for (i, (label, vals)) in data.enumerate() {
    let cx = xl + (i + 0.5) * slot
    let acc = 0
    for (j, v) in vals.enumerate() {
      let y0 = yy(acc)
      let y1 = yy(acc + v)
      draw.rect(P(cx - bw / 2, y0), P(cx + bw / 2, y1), fill: cols.at(j), stroke: (paint: white, thickness: 0.4pt))
      acc += v
    }
    let lines = label.split("\n")
    for (li, line) in lines.enumerate() {
      txt(cx, 415 + li * 17, line, size: 9pt)
    }
  }

  // 底部图例
  let leg = (("空间采暖", c-heat, 52), ("热水", c-hot, 166), ("炊事", c-cook, 278), ("电气", c-elec, 370))
  for (name, col, lx) in leg {
    draw.rect(P(lx, 435), P(lx + 12, 448), fill: col, stroke: none)
    txt(lx + 17, 441, name, size: 9pt, anchor: "west")
  }
})
