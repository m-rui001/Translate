// ============================================================
// 图 43-6：常规 DDA 与砖块扩张 DDA 的步进对比（849×397 像素）
// 左 (a) 常规 DDA 逐格穿越并逐格采样；右 (b) Brick-dilated DDA
// 按粗砖块步进，绿色点为采样点，t1..t5 标注穿越位置。
// ============================================================
#set page(width: 849pt, height: 397pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gd = rgb(130, 190, 40)

// 左：4×4 网格
#let box(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 2pt + black)
}
#let ray-dot(x, y, r: 6, fill: black) = {
  draw.circle(P(x, y), radius: r, fill: fill, stroke: none)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 397), fill: white, stroke: none)

  // ---------- (a) Regular DDA ----------
  box(120, 12, 398, 258)
  for i in (1, 2, 3) {
    let t = i / 4
    draw.line(P(120 + 278 * t, 12), P(120 + 278 * t, 258), stroke: 1pt + rgb(120, 120, 120))
    draw.line(P(120, 12 + 246 * t), P(398, 12 + 246 * t), stroke: 1pt + rgb(120, 120, 120))
  }
  // 主射线（对角线方向）
  draw.line(P(147, 236), P(372, 40), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.65, fill: black))
  for (x, y) in ((147, 236), (191, 200), (213, 180), (239, 160), (286, 118), (337, 72)) {
    ray-dot(x, y, r: 4.5)
  }
  // 标记 t1..t5 与引线
  for (lx, ly, tx, ty, lab) in (
    (175, 164, 190, 198, $t_1$), (205, 146, 213, 178, $t_2$), (255, 122, 286, 116, $t_3$),
    (258, 142, 286, 120, $t_4$), (308, 88, 337, 72, $t_5$),
  ) {
    draw.line(P(lx, ly + 10), P(tx, ty - 6), stroke: (paint: gd, thickness: 1pt, dash: (3pt, 2pt)))
    draw.content(P(lx, ly), anchor: "center", text(size: 12pt, fill: gd, style: "italic")[#lab])
  }
  draw.content(P(160, 250), anchor: "west", text(size: 13pt, fill: gd)[起点])
  draw.content(P(258, 292), anchor: "center", text(size: 13.5pt)[#text(weight: "bold")[(a)] #text(style: "italic")[常规 DDA]])

  // ---------- (b) Brick-dilated DDA ----------
  box(470, 12, 810, 258)
  // 粗砖块网格（2×2 粗格 + 细分）
  for x in (556, 642, 725) {
    draw.line(P(x, 12), P(x, 258), stroke: 2pt + black)
  }
  for y in (72, 132, 193) {
    draw.line(P(470, y), P(810, y), stroke: 2pt + black)
  }
  // 绿色细网格（激活砖块）
  for x in (513, 599, 684, 768) {
    draw.line(P(x, 12), P(x, 258), stroke: 0.8pt + gd)
  }
  for y in (42, 102, 162, 224) {
    draw.line(P(470, y), P(810, y), stroke: 0.8pt + gd)
  }
  // 主射线
  draw.line(P(492, 232), P(780, 28), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.65, fill: black))
  for (x, y, col, r) in ((492, 232, gd, 7), (514, 214, black, 4), (538, 194, black, 4),
    (556, 180, gd, 8), (600, 145, black, 4), (618, 130, black, 4),
    (682, 102, gd, 8), (740, 60, gd, 8), (770, 38, black, 5)) {
    ray-dot(x, y, r: r, fill: col)
  }
  draw.content(P(452, 242), anchor: "west", text(size: 13pt, fill: gd)[起点])
  draw.content(P(640, 292), anchor: "center", text(size: 13.5pt)[#text(weight: "bold")[(b)] #text(style: "italic")[砖块膨胀 DDA]])

  // 底部绿色分隔线
  draw.line(P(16, 378), P(832, 378), stroke: 5pt + rgb(0, 71, 49))
})
