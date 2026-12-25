// =====================================================================
// 图 26.6 —— 交通运输能源消费结构（1971–2018）与 2018 年部门占比
// 原图：fig_26_26_6.png（869×320 px）
// 左：四类堆叠柱（Air/Road/Rail/Waterways & sea），斜线底；
// 右：2018 年 3D 饼图（Road 76%、Air 12%、Waterways & sea 10%、Rail 2%）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 869
#let H0 = 320
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let c-air = rgb("#4472C4")
#let c-road = rgb("#ED7D31")
#let c-rail = rgb("#BFBFBF")
#let c-water = rgb("#FFC000")
#let cols = (c-air, c-road, c-rail, c-water)

// 斜线纹理
#let hatch(x0, y0, x1, y1, step: 10) = {
  let n = int((x1 - x0 + y1 - y0) / step)
  for i in range(n) {
    let c = y0 + i * step
    let xa = calc.max(x0, c - y1 + x0)
    let ya = c - (xa - x0)
    let xb = calc.min(x1, c - y0 + x0)
    let yb = c - (xb - x0)
    if xa < xb {
      draw.line(P(xa, ya), P(xb, yb), stroke: (paint: rgb("#E6E6E6"), thickness: 0.5pt))
    }
  }
}

// 左图绘图区：x=48..470，y=18（3000）..270（0）
#let xl = 48
#let xr = 470
#let ytop = 18
#let ybot = 270
#let yy(v) = ybot - v * (ybot - ytop) / 3000

#let data = (
  (1971, (130, 620, 60, 110)),
  (1980, (140, 860, 70, 180)),
  (1990, (160, 1150, 80, 160)),
  (2000, (190, 1450, 80, 260)),
  (2010, (220, 1880, 90, 240)),
  (2018, (300, 2180, 100, 300)),
)

// 饼图（压扁椭圆模拟 3D 俯视）
#let pcx = 668
#let pcy = 158
#let prx = 195
#let pry = 100
#let pie = (
  ("公路，76%", 76, c-road),
  ("航空，12%", 12, c-air),
  ("水运与海运，10%", 10, c-water),
  ("铁路，2%", 2, c-rail),
)
#let wedge(cx, cy, rx, ry, a0, a1, fill) = {
  let pts = ((cx, cy),)
  let n = calc.max(2, calc.ceil((a1 - a0) / 2))
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push((cx + rx * calc.cos(a), cy - ry * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: (paint: white, thickness: 0.8pt))
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // ============ 左图 ============
  hatch(xl, ytop, xr, ybot)
  for k in range(7) {
    let v = k * 500
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(34, yy(v), str(v), size: 8pt, anchor: "east")
  }
  draw.rect(P(xl, ytop), P(xr, ybot), fill: none, stroke: (paint: rgb("#B0B0B0"), thickness: 0.6pt))

  let slot = (xr - xl) / 6
  let bw = 34
  for (i, (yr, vals)) in data.enumerate() {
    let cx = xl + (i + 0.5) * slot
    let acc = 0
    for (j, v) in vals.enumerate() {
      let y0 = yy(acc)
      let y1 = yy(acc + v)
      draw.rect(P(cx - bw / 2, y0), P(cx + bw / 2, y1), fill: cols.at(j), stroke: none)
      acc += v
    }
    txt(cx, 288, str(yr), size: 8.5pt)
  }
  // 图例
  let leg = (("航空", c-air, 60), ("公路", c-road, 130), ("铁路", c-rail, 210), ("水运与海运", c-water, 270))
  for (name, col, lx) in leg {
    draw.rect(P(lx, 304), P(lx + 11, 315), fill: col, stroke: none)
    txt(lx + 15, 309, name, size: 8pt, anchor: "west")
  }

  // ============ 右图：3D 饼 ============
  txt(pcx, 15, "2018", size: 9.5pt)
  // 立体侧壁（向下偏移 28 px 的深橙色底）
  draw.circle(P(pcx, pcy + 30), radius: pry * u * 1cm, fill: rgb("#B85A1E"), stroke: none)
  draw.rect(P(pcx - prx, pcy), P(pcx + prx, pcy + 30), fill: rgb("#C9641F"), stroke: none)
  draw.circle(P(pcx, pcy + 30), radius: pry * u * 1cm, fill: rgb("#C9641F"), stroke: none)

  // 顶面扇区
  let total = 0
  for (_, pct, _) in pie { total += pct }
  let start = 90.0
  for (name, pct, col) in pie {
    let span = 360 * pct / total
    wedge(pcx, pcy, prx, pry, start - span, start, col)
    start -= span
  }
  // 标注
  txt(560, 52, "水运", size: 8.5pt)
  txt(560, 68, "& sea, 10%", size: 8.5pt)
  txt(785, 58, "航空，12%", size: 8.5pt)
  txt(575, 110, "铁路，2%", size: 8.5pt, fill: luma(110))
  txt(668, 305, "公路，76%", size: 8.5pt)
})
