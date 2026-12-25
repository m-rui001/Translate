// ============================================================
// 图 25-5：(a) 传统 mvec 与本文 mvec 的时域运动对比（4 小图）；
// (b) 帧 i / 帧 i-1 的圆盘遮挡与重投影示意（3 小图）。849×417 像素。
// 小图中的彩色渲染用矢量色块近似。
// ============================================================
#set page(width: 849pt, height: 417pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 12pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let purple = rgb(208, 190, 228)
#let pink = rgb(245, 205, 225)
#let disc = rgb(230, 130, 60)
#let bluecirc = rgb(95, 155, 215)

// 小图框
#let frame(x, y, w, h, title) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: white, stroke: 1.4pt + black)
  if title != none {
    draw.content(P(x + w / 2, y + h + 16), anchor: "center", text(size: 12pt)[#title])
  }
}

#let disc-icon(cx, cy, r) = {
  // 半透明橙色圆盘
  draw.circle(P(cx, cy), radius: r, fill: disc.transparentize(35%), stroke: 1pt + rgb(160, 90, 40))
  draw.circle(P(cx, cy), radius: r * 0.5, fill: rgb(240, 205, 170), stroke: none)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 417), fill: white, stroke: none)

  // ================= (a) 左侧 4 个面板 2×2 =================
  let xs = (60, 250)
  let ys = (30, 220)
  // 左上：Trad. mvec
  frame(xs.at(0), ys.at(0), 140, 140, [Trad. mvec])
  draw.rect(P(xs.at(0) + 10, ys.at(0) + 10), P(xs.at(0) + 130, ys.at(0) + 130), fill: purple, stroke: none)
  draw.circle(P(xs.at(0) + 62, ys.at(0) + 62), radius: 26, fill: pink, stroke: none)
  disc-icon(xs.at(0) + 100, ys.at(0) + 80, 22)

  // 右上：Ours mvec
  frame(xs.at(1), ys.at(0), 140, 140, [Ours mvec])
  draw.rect(P(xs.at(1) + 10, ys.at(0) + 10), P(xs.at(1) + 130, ys.at(0) + 130), fill: purple, stroke: none)
  draw.circle(P(xs.at(1) + 58, ys.at(0) + 62), radius: 22, fill: pink, stroke: none)
  // 黄色弧线运动轨迹
  draw.arc(P(xs.at(1) + 48, ys.at(0) + 70), start: 20deg, stop: 160deg, radius: 16, stroke: 2pt + rgb(230, 190, 40))
  draw.arc(P(xs.at(1) + 48, ys.at(0) + 70), start: 20deg, stop: 160deg, radius: 40, stroke: 2pt + rgb(230, 190, 40))
  disc-icon(xs.at(1) + 100, ys.at(0) + 80, 22)

  // 左下：Frame (i)
  frame(xs.at(0), ys.at(1), 140, 140, [Frame (i)])
  draw.rect(P(xs.at(0) + 10, ys.at(1) + 10), P(xs.at(0) + 130, ys.at(1) + 130), fill: purple, stroke: none)
  draw.circle(P(xs.at(0) + 44, ys.at(1) + 78), radius: 32, fill: none, stroke: 3pt + bluecirc)
  draw.line(P(xs.at(0) + 44, ys.at(1) + 78), P(xs.at(0) + 80, ys.at(1) + 46), stroke: (paint: purple, thickness: 3pt))
  draw.line(P(xs.at(0) + 44, ys.at(1) + 78), P(xs.at(0) + 100, ys.at(1) + 106), stroke: (paint: purple, thickness: 3pt))
  draw.content(P(xs.at(0) + 20, ys.at(1) + 70), anchor: "center", text(size: 12pt, style: "italic")[$X_i^V$])

  // 右下：Frame (i-1)
  frame(xs.at(1), ys.at(1), 140, 140, [Frame (i − 1)])
  draw.rect(P(xs.at(1) + 10, ys.at(1) + 10), P(xs.at(1) + 130, ys.at(1) + 130), fill: purple, stroke: none)
  draw.circle(P(xs.at(1) + 96, ys.at(1) + 78), radius: 32, fill: none, stroke: 3pt + bluecirc)
  draw.line(P(xs.at(1) + 96, ys.at(1) + 78), P(xs.at(1) + 60, ys.at(1) + 46), stroke: (paint: purple, thickness: 3pt))
  draw.line(P(xs.at(1) + 96, ys.at(1) + 78), P(xs.at(1) + 40, ys.at(1) + 106), stroke: (paint: purple, thickness: 3pt))
  draw.content(P(xs.at(1) + 120, ys.at(1) + 70), anchor: "center", text(size: 12pt, style: "italic")[$X_(i-1)^V$])

  draw.content(P(225, 390), anchor: "center", text(size: 13pt)[(a)])
  // 中间竖分隔
  draw.line(P(418, 30), P(418, 360), stroke: 1pt + rgb(150, 150, 150))

  // ================= (b) 右侧 3 个面板 =================
  let bx = (440, 585, 720); let by = 30; let bw = 115; let bh = 120
  for k in range(3) {
    frame(bx.at(k), by, bw, bh, none)
    draw.rect(P(bx.at(k) + 6, by + 6), P(bx.at(k) + bw - 6, by + bh - 6), fill: purple, stroke: none)
  }
  // 第一格：帧 i，两个圆与运动
  disc-icon(bx.at(0) + 38, by + 52, 26)
  draw.line(P(bx.at(0) + 38, by + 52), P(bx.at(0) + 86, by + 80), stroke: 2pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  disc-icon(bx.at(0) + 86, by + 82, 24)
  // 第二格：帧 i-1
  disc-icon(bx.at(1) + 86, by + 62, 26)
  draw.line(P(bx.at(1) + 86, by + 62), P(bx.at(1) + 34, by + 88), stroke: 2pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  disc-icon(bx.at(1) + 32, by + 86, 26)
  // 第三格：小渲染块（用灰色/橙色色块近似）
  draw.rect(P(bx.at(2) + 46, by + 36), P(bx.at(2) + 92, by + 86), fill: rgb(180, 170, 160), stroke: none)
  draw.circle(P(bx.at(2) + 62, by + 66), radius: 14, fill: rgb(230, 200, 180), stroke: none)
  // 顶部帧标签
  draw.content(P(bx.at(0) + bw / 2, by - 12), anchor: "center", text(size: 12pt)[Frame (i)])
  draw.content(P(bx.at(1) + bw / 2, by - 12), anchor: "center", text(size: 12pt)[Frame (i − 1)])
  draw.content(P(bx.at(2) + bw / 2, by - 12), anchor: "center", text(size: 12pt)[Frame (i)])
  // 第二行 3 格
  let by2 = 230
  for k in range(3) {
    frame(bx.at(k), by2, bw, bh, none)
    draw.rect(P(bx.at(k) + 6, by2 + 6), P(bx.at(k) + bw - 6, by2 + bh - 6), fill: purple, stroke: none)
  }
  disc-icon(bx.at(0) + 36, by2 + 60, 26)
  disc-icon(bx.at(0) + 84, by2 + 46, 24)
  disc-icon(bx.at(1) + 84, by2 + 56, 26)
  disc-icon(bx.at(1) + 32, by2 + 72, 26)
  // 右侧第三格：渲染块 + 圆形遮挡
  draw.rect(P(bx.at(2) + 44, by2 + 30), P(bx.at(2) + 94, by2 + 86), fill: rgb(175, 165, 155), stroke: none)
  draw.circle(P(bx.at(2) + 68, by2 + 58), radius: 15, fill: rgb(225, 195, 175), stroke: none)
  // 蓝色小标记
  draw.circle(P(bx.at(2) + 100, by2 + 30), radius: 5, fill: bluecirc, stroke: none)
  draw.content(P(bx.at(2) + 30, by2 + 36), anchor: "center", text(size: 12pt, style: "italic")[$X_i^V$])
  draw.content(P(bx.at(0) + bw / 2, by2 + bh + 14), anchor: "center", text(size: 12pt)[Frame (i)])
  draw.content(P(bx.at(1) + bw / 2, by2 + bh + 14), anchor: "center", text(size: 12pt)[Frame (i − 1)])
  draw.content(P(bx.at(2) + bw / 2, by2 + bh + 14), anchor: "center", text(size: 12pt)[Frame (i)])
  draw.content(P(630, 390), anchor: "center", text(size: 13pt)[(b)])

  draw.line(P(14, 400), P(836, 400), stroke: 4pt + rgb(0, 71, 49))
})
