// =====================================================================
// 图 26.16 —— 居民终端用能结构（含空调制冷，五类，六国比较）
// 原图：fig_26_26_16.png（641×374 px）
// 堆叠类别（自下而上）：Space heating、Air cooling、Hot water、Cooking、Electric。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let W0 = 641
#let H0 = 374
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let c-heat = rgb("#4472C4")
#let c-cool = rgb("#ED7D31")
#let c-hot = rgb("#BFBFBF")
#let c-cook = rgb("#FFC000")
#let c-elec = rgb("#5B9BD5")

// 绘图区：x=48..614，y=15（800）..310（0）
#let xl = 48
#let xr = 614
#let ytop = 15
#let ybot = 310
#let yy(v) = ybot - v * (ybot - ytop) / 800

#let data = (
  ("美国", (250, 230, 30, 15, 225)),
  ("欧盟", (60, 90, 30, 25, 110)),
  ("日本", (20, 105, 35, 25, 125)),
  ("中国", (130, 35, 35, 15, 25)),
  ("巴西", (20, 10, 25, 10, 35)),
  ("马来西亚", (5, 15, 30, 20, 70)),
)
#let cols = (c-heat, c-cool, c-hot, c-cook, c-elec)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  for k in range(9) {
    let v = k * 100
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(36, yy(v), if v == 0 { "-" } else { str(v) }, size: 8.5pt, anchor: "east")
  }
  draw.rect(P(xl, ytop), P(xr, ybot), fill: none, stroke: (paint: rgb("#D9D9D9"), thickness: 0.6pt))

  let slot = (xr - xl) / 6
  let bw = 38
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
      txt(cx, 330 + li * 15, line, size: 8.5pt)
    }
  }

  // 底部图例
  let leg = (("空间采暖", c-heat, 32), ("空调制冷", c-cool, 140), ("热水", c-hot, 248), ("炊事", c-cook, 342), ("电气", c-elec, 430))
  for (name, col, lx) in leg {
    draw.rect(P(lx, 352), P(lx + 11, 363), fill: col, stroke: none)
    txt(lx + 15, 357, name, size: 8pt, anchor: "west")
  }
})
