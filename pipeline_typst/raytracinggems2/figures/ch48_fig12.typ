// ============================================================
// 图 48-12：光剔除网格、复杂格光照索引与光照数据缓冲（849×601 像素）
// 4×4 光剔除网格中蓝/紫/红为复杂格；右侧 13 行光照索引条按类别着色；
// 底部 8 列光照数据缓冲；曲线箭头表示索引查找与数据引用。
// ============================================================
#set page(width: 849pt, height: 601pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 15pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let lgreen = rgb(215, 230, 195)
#let blue = rgb(175, 185, 220)
#let purple = rgb(190, 175, 210)
#let red = rgb(220, 120, 110)
#let peach = rgb(250, 225, 200)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 601), fill: white, stroke: none)
  // 标题
  draw.content(P(305, 32), anchor: "center", text(size: 17pt)[光源剔除网格])
  draw.content(P(632, 32), anchor: "center", text(size: 17pt)[复杂单元格光源索引])

  // ---------- 4×4 光剔除网格 ----------
  let gx = 192
  let gy = 86
  let cw = 33
  for r in range(4) {
    for c in range(4) {
      let fill = lgreen
      if c == 3 {
        if r == 0 { fill = blue }
        if r == 1 { fill = purple }
        if r == 2 { fill = red }
      }
      draw.rect(P(gx + c * cw, gy + r * cw), P(gx + (c + 1) * cw, gy + (r + 1) * cw), fill: fill, stroke: 1.2pt + black)
    }
  }

  // ---------- 13 行复杂格光照索引条 ----------
  let bx = 492
  let by = 64
  let bh = 20
  for i in range(13) {
    let fill = if i < 7 { blue } else if i < 9 { purple } else { red }
    draw.rect(P(bx, by + i * bh), P(bx + 104, by + (i + 1) * bh), fill: fill, stroke: 1pt + rgb(40, 40, 40))
  }

  // ---------- 底部光照数据缓冲 ----------
  for c in range(8) {
    draw.rect(P(160 + c * 66, 410), P(160 + (c + 1) * 66, 512), fill: peach, stroke: 1.2pt + black)
  }
  draw.content(P(425, 552), anchor: "center", text(size: 17pt)[光源数据缓冲区])

  // ---------- 曲线箭头 ----------
  // 网格右侧 → 索引条
  for (y0, y1) in ((101, 100), (134, 155), (167, 205), (200, 270)) {
    draw.bezier(P(gx + 4 * cw, y0), P(bx - 18, y1), P(gx + 4 * cw + 40, y0 - 22), P(bx - 70, y1),
      stroke: 1.2pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  }
  // 网格底部 → 数据缓冲
  for (x0, x1) in ((203, 194), (236, 255), (269, 324), (302, 399)) {
    draw.bezier(P(x0, gy + 4 * cw), P(x1, 408), P(x0 + 8, 330), P(x1 - 12, 408),
      stroke: 1.2pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  }
  // 索引条右/底部 → 数据缓冲
  for (y0, x1) in ((80, 505), (160, 565), (250, 590), (300, 645), (330, 590)) {
    draw.bezier(P(bx + 104, y0), P(x1, 408), P(bx + 150, y0 + 180), P(x1 + 12, 400),
      stroke: 1.2pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  }
  // 底部绿色分隔线
  draw.line(P(14, 592), P(836, 592), stroke: 5pt + rgb(0, 71, 49))
})
