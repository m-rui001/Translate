// =====================================================================
// 图 4.110 —— HDK H20 / HDK H2000 体系膜通量随压力的变化（模型拟合与预测）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_110.png（1042×487 px）
//
// 左右两个面板分别对应疏水/亲水 HDK 体系；各含 25–50 °C 六个温度系列，
// 实线为 model fit、虚线为 model prediction，带标记为实验数据点。
// 坐标框与数据点均按原图像素实测（数组见下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 18
#let u = W / 1042
#set page(width: W * 1cm, height: 487 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en", fill: black)

// 像素坐标 → 画布坐标
#let P(x, y) = (x * u, -y * u)

// 颜色
#let c-blk = rgb("#221F20")
#let c-gry = rgb("#6D6E70")
#let c-grn = rgb("#89C763")
#let c-blu = rgb("#0EAEE5")
#let c-yel = rgb("#FDBD29")
#let c-grid = rgb("#BBBDC0")

// ---- 标记 ----
#let m-square(x, y, fill: c-blk, edge: none, h: 5) = {
  draw.rect(P(x - h, y - h), P(x + h, y + h), fill: fill,
    stroke: if edge == none { none } else { (paint: c-blk, thickness: 0.8pt) })
}
#let m-diamond(x, y, fill: c-gry, h: 6) = {
  draw.line(P(x, y - h), P(x + h, y), P(x, y + h), P(x - h, y), close: true,
    fill: fill, stroke: (paint: c-blk, thickness: 0.8pt))
}
#let m-tri(x, y, fill: c-grn, h: 6) = {
  draw.line(P(x, y - h - 0.5), P(x + h, y + h - 1), P(x - h, y + h - 1), close: true,
    fill: fill, stroke: (paint: c-blk, thickness: 0.8pt))
}
#let m-circle(x, y, fill: c-blu, r: 5) = {
  draw.circle(P(x, y), radius: r * u, fill: fill, stroke: (paint: c-blk, thickness: 0.8pt))
}
#let m-cross(x, y, h: 5.5) = {
  draw.line(P(x - h, y - h), P(x + h, y + h), stroke: (paint: c-blk, thickness: 1.4pt))
  draw.line(P(x - h, y + h), P(x + h, y - h), stroke: (paint: c-blk, thickness: 1.4pt))
}
// 折线
#let poly(pts, c, thick: 1.7pt, dashed: false) = {
  draw.line(..pts.map(((x, y)) => P(x, y)),
    stroke: if dashed { (paint: c, thickness: thick, dash: (4pt, 3pt)) } else { (paint: c, thickness: thick) })
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1042, 487), fill: white, stroke: none)

  // ================= 公共数据（像素坐标实测） =================
  let xa = (93, 174, 256, 337, 419)
  let xb = (616, 697, 778, 860, 942)
  // 面板 a：25/30/35/40/45/50 °C 的 y 像素
  let ya = (
    (407, 371, 341, 309, 276.5),
    (407, 374.5, 336, 303, 269),
    (407, 368.5, 326.5, 285.5, 247),
    (407, 360, 314.5, 270, 228),
    (407, 356, 301, 247, 196),
    (407, 348.5, 293, 239, 184),
  )
  // 面板 b
  let yb = (
    (407, 373, 341.5, 311, 279.5),
    (407, 374, 344, 311.5, 278.5),
    (407, 370, 331.5, 291.5, 250.5),
    (407, 362.5, 324.5, 284.5, 244),
    (407, 357.5, 313.8, 269.5, 222.5),
    (407, 349, 297, 246.5, 194),
  )

  // 颜色与标记类型
  let cols = (c-blk, c-gry, c-grn, c-blu, c-blk, c-yel)
  let kinds = ("sq", "dia", "tri", "cir", "x", "sqy")
  let pred-shift = (8, 9, 9, 10, 12, 17)
  let pred-shift-b = (8, 9, 10, 12, 14, 19)

  let draw-panel(x0, xs, yser, shifts) = {
    let ytop = 76
    let ybot = 407
    let step = (xs.at(4) - x0) / 4
    let xr = x0 + 5 * step
    // 网格线
    for k in (1, 2, 3, 4) {
      draw.line(P(xs.at(k), ytop), P(xs.at(k), ybot), stroke: (paint: c-grid, thickness: 0.9pt))
    }
    for v in (5, 10, 15, 20, 25) {
      let gy = ybot - v * (ybot - ytop) / 30
      draw.line(P(x0, gy), P(xr, gy), stroke: (paint: c-grid, thickness: 0.9pt))
    }
    draw.rect(P(x0, ytop), P(xr, ybot), fill: none, stroke: (paint: c-blk, thickness: 1.2pt))
    // 预测虚线
    for i in range(6) {
      let pts = ()
      for k in range(5) {
        pts.push((xs.at(k), yser.at(i).at(k) - shifts.at(i) * (k / 4)))
      }
      poly(pts, cols.at(i), thick: 1.5pt, dashed: true)
    }
    // 拟合实线
    for i in range(6) {
      let pts = ()
      for k in range(5) { pts.push((xs.at(k), yser.at(i).at(k))) }
      poly(pts, cols.at(i), thick: 1.9pt)
    }
    // 数据标记（x=0 仅首个温度画一个方块，避免六点完全重合）
    for i in range(6) {
      for k in range(5) {
        let x = xs.at(k)
        let y = yser.at(i).at(k)
        let kind = kinds.at(i)
        if kind == "sq" { m-square(x, y, fill: c-blk) }
        else if kind == "sqy" { m-square(x, y, fill: c-yel, edge: c-blk) }
        else if kind == "dia" { m-diamond(x, y, fill: c-gry) }
        else if kind == "tri" { m-tri(x, y, fill: c-grn) }
        else if kind == "cir" { m-circle(x, y, fill: c-blu) }
        else { m-cross(x, y) }
      }
    }
    // x 轴刻度 0..5
    for k in range(6) {
      let xx = x0 + k * step
      draw.line(P(xx, ybot), P(xx, ybot + 6), stroke: (paint: c-blk, thickness: 1.1pt))
      draw.content(P(xx, ybot + 26.5), anchor: "center", text(size: 10pt, str(k)))
    }
    // y 轴刻度 0..30
    for v in (0, 5, 10, 15, 20, 25, 30) {
      let gy = ybot - v * (ybot - ytop) / 30
      draw.line(P(x0 - 6, gy), P(x0, gy), stroke: (paint: c-blk, thickness: 1.1pt))
      draw.content(P(x0 - 18, gy), anchor: "east", text(size: 10pt, str(v)))
    }
    // 横轴标题
    draw.content(P(x0 + 2.5 * step + 5, 464.5), anchor: "center", text(size: 11pt)[Pressure p [bar]])
  }

  draw-panel(93, xa, ya, pred-shift)
  draw-panel(616, xb, yb, pred-shift-b)

  // ---- 纵轴标题（两个面板各一份） ----
  draw.content(P(34.5, 233.5), anchor: "center",
    text(size: 11pt, rotate(-90deg, reflow: true)[Flux [Lm#super[−2]h#super[−1]]]))
  draw.content(P(554.5, 245), anchor: "center",
    text(size: 11pt, rotate(-90deg, reflow: true)[Flux [Lm#super[−2]h#super[−1]]]))

  // ---- 面板编号 ----
  draw.circle(P(30, 30), radius: 18 * u, stroke: (paint: c-blk, thickness: 1.2pt))
  draw.content(P(30, 30), anchor: "center", text(size: 12pt, style: "italic", weight: "bold")[a])
  draw.circle(P(551, 30), radius: 18 * u, stroke: (paint: c-blk, thickness: 1.2pt))
  draw.content(P(551, 30), anchor: "center", text(size: 12pt, style: "italic", weight: "bold")[b])

  // ---- 图例与注记（两个面板各一份，偏移 523 px） ----
  for off in (0, 523) {
    let bx(x) = x + off
    // 说明框：实验点 / 拟合 / 预测
    draw.rect(P(bx(106), 92), P(bx(345), 170), radius: 8 * u, fill: white, stroke: (paint: c-blk, thickness: 1.1pt))
    draw.content(P(bx(118), 103), anchor: "west", text(size: 9.5pt)[experimental: data points])
    draw.content(P(bx(118), 128), anchor: "west", text(size: 9.5pt)[model fit:])
    draw.line(P(bx(274), 128), P(bx(334), 128), stroke: (paint: c-blk, thickness: 1.8pt))
    draw.content(P(bx(118), 153), anchor: "west", text(size: 9.5pt)[model prediction:])
    draw.line(P(bx(274), 153), P(bx(334), 153), stroke: (paint: c-blk, thickness: 1.5pt, dash: (4pt, 3pt)))

    // 温度系列图例
    draw.rect(P(bx(105), 179), P(bx(193), 308), radius: 8 * u, fill: white, stroke: (paint: c-blk, thickness: 1.1pt))
    let labs = ("25 °C", "30 °C", "35 °C", "40 °C", "45 °C", "50 °C")
    for i in range(6) {
      let yy = 191 + i * 21.5
      let xm = bx(129)
      if i == 0 { m-square(xm, yy, fill: c-blk, h: 4) }
      else if i == 1 { m-diamond(xm, yy, fill: c-gry, h: 5) }
      else if i == 2 { m-tri(xm, yy, fill: c-grn, h: 5) }
      else if i == 3 { m-circle(xm, yy, fill: c-blu, r: 4) }
      else if i == 4 { m-cross(xm, yy, h: 4.5) }
      else { m-square(xm, yy, fill: c-yel, edge: c-blk, h: 4) }
      draw.content(P(bx(142), yy), anchor: "west", text(size: 9.5pt, labs.at(i)))
    }

    // 右下角催化剂牌号
    draw.rect(P(bx(380), 361), P(bx(488), 398), radius: 15 * u, fill: white, stroke: (paint: c-blk, thickness: 1.4pt))
    draw.content(P(bx(433.5), 381), anchor: "center",
      text(size: 8.5pt)[HDK#super[®] #if off == 0 [H20] else [H2000]])
  }
})
