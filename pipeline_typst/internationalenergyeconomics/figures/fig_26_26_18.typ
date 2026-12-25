// =====================================================================
// 图 26.18 —— 五国人均能耗从 1980 到 2019 的变化（toe/cap）
// 原图：fig_26_26_18.png（609×362 px）
// 分组柱：France、Germany、UK、USA、Japan；年份 1980/1990/2000/2010/2019。
// 注：Germany 的 1980 在图中缺失，仅绘 4 根柱。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let W0 = 609
#let H0 = 362
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let txt(x, y, s, size: 8.5pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let cols = (rgb("#4472C4"), rgb("#ED7D31"), rgb("#BFBFBF"), rgb("#FFC000"), rgb("#5B9BD5"))
#let years = ("1980", "1990", "2000", "2010", "2019")

// 各国数值（对应 1980..2019；Germany 1980 缺失用 none）
#let groups = (
  ("法国", (4.50, 3.55, 2.80, 2.95, 3.15)),
  ("德国", (none, 5.05, 4.45, 6.05, 6.10)),
  ("英国", (4.20, 3.80, 2.95, 4.55, 4.95)),
  ("美国", (2.25, 1.90, 1.90, 1.85, 1.85)),
  ("日本", (3.45, 2.85, 2.75, 3.40, 3.25)),
)

// 绘图区：x=34..600，y=12..290（7..0）
#let xl = 34
#let xr = 600
#let ytop = 12
#let ybot = 290
#let yy(v) = ybot - v * (ybot - ytop) / 7

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  for k in range(8) {
    let v = k
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#E0E0E0"), thickness: 0.5pt))
    if v > 0 { txt(24, yy(v), str(v), size: 8.5pt, anchor: "east") } else { txt(24, yy(v), "0", size: 8.5pt, anchor: "east") }
  }
  draw.rect(P(xl, ytop), P(xr, ybot), fill: none, stroke: (paint: rgb("#D9D9D9"), thickness: 0.6pt))

  let slot = (xr - xl) / 5
  let bw = 16
  for (i, (name, vals)) in groups.enumerate() {
    let gx = xl + (i + 0.5) * slot
    // 对每根柱：缺失年份跳过，其余按年份槽位对齐
    for (j, v) in vals.enumerate() {
      if v != none {
        let cx = gx + (j - 2) * (bw + 1)
        draw.rect(P(cx - bw / 2, yy(v)), P(cx + bw / 2, ybot), fill: cols.at(j), stroke: none)
      }
    }
    txt(gx, 312, name, size: 8.5pt)
  }

  // 底部图例
  for (j, yr) in years.enumerate() {
    let lx = 92 + j * 82
    draw.rect(P(lx, 340), P(lx + 11, 350), fill: cols.at(j), stroke: none)
    txt(lx + 15, 345, yr, size: 8.5pt, anchor: "west")
  }
})
