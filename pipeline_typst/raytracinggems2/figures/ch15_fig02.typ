// ============================================================
// 图 15-2：两层 TLAS/BLAS 场景与 3 条命中组记录（示意）
// 顶部：三个 BLAS 几何（兔子、茶壶、兔子）；中部：两实例场景
// （绿色兔子、紫色茶壶、淡紫兔子）；右下：Hit Group Records 0–2。
// 坐标沿用原图 849×481 像素。
// ============================================================
#set page(width: 849pt, height: 481pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

// 兔子轮廓（归一化坐标 0..100）
#let bunny(cx, cy, s, col, outline: 1.4pt) = {
  let pts = ((20, 2), (25, 16), (30, 24), (34, 8), (40, 24), (46, 32), (43, 42),
             (54, 40), (64, 50), (68, 64), (64, 78), (52, 86), (32, 84), (16, 76),
             (8, 60), (6, 44), (14, 38), (20, 28), (16, 16))
  let pp = ()
  for q in pts { pp += (P(cx + (q.at(0) - 35) * s, cy + (q.at(1) - 42) * s),) }
  draw.line(..pp, close: true, fill: col, stroke: outline + black)
}

// 茶壶轮廓（归一化坐标 0..100）
#let teapot(cx, cy, s, col, outline: 1.4pt) = {
  // 壶身
  let body = ()
  for i in range(25) {
    let a = 2 * calc.pi * i / 24
    body += (P(cx + 30 * s * calc.cos(a), cy + 22 * s * calc.sin(a) + 8 * s),)
  }
  draw.line(..body, close: true, fill: col, stroke: outline + black)
  // 壶嘴（左）
  draw.line(..(P(cx - 28 * s, cy - 2 * s), P(cx - 42 * s, cy - 18 * s), P(cx - 36 * s, cy - 20 * s), P(cx - 24 * s, cy - 10 * s)),
    close: true, fill: col, stroke: outline + black)
  // 壶盖
  draw.line(..(P(cx - 14 * s, cy - 16 * s), P(cx + 14 * s, cy - 16 * s), P(cx + 10 * s, cy - 24 * s), P(cx - 10 * s, cy - 24 * s)),
    close: true, fill: col, stroke: outline + black)
  draw.circle(P(cx, cy - 27 * s), radius: 3.5 * s, fill: col, stroke: outline + black)
  // 壶把（右，空心环）
  draw.line(..(P(cx + 28 * s, cy - 8 * s), P(cx + 42 * s, cy - 2 * s), P(cx + 42 * s, cy + 14 * s), P(cx + 28 * s, cy + 14 * s)),
    stroke: outline + black)
}

// BLAS 图标
#let blas-box(x, y, w, h) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: white, stroke: 1.2pt + black)
  draw.rect(P(x + 8, y + 10), P(x + w - 8, y + h - 12), fill: white, stroke: 0.9pt + black)
  draw.content(P(x + w - 8, y + 10), anchor: "north-east", text(size: 12pt)[BLAS])
}

// 命中组表：cols 为 (fill, line1, line2)
#let hg-table(x, y, cols) = {
  draw.content(P(x - 4, y - 10), anchor: "west", text(size: 14pt, weight: "bold")[命中组记录：])
  let cw = 76
  for k in range(cols.len()) {
    let (fill, l1, l2) = cols.at(k)
    draw.rect(P(x + k * cw, y), P(x + (k + 1) * cw, y + 62), fill: fill, stroke: 1.2pt + black)
    draw.content(P(x + (k + 0.5) * cw, y + 18), anchor: "center", text(size: 11pt, weight: "bold")[HG])
    draw.content(P(x + (k + 0.5) * cw, y + 32), anchor: "center", text(size: 11pt, weight: "bold")[记录])
    draw.content(P(x + (k + 0.5) * cw, y + 50), anchor: "center", text(size: 12pt, weight: "bold")[#k])
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 481), fill: white, stroke: none)

  // ---------- 顶部 BLAS ----------
  draw.content(P(15, 22), anchor: "west", text(size: 16pt, weight: "bold")[底层加速结构：])
  blas-box(35, 38, 58, 62)
  draw.content(P(108, 44), anchor: "west", text(size: 14pt)[几何体：])
  bunny(150, 86, 0.78, white)
  draw.content(P(150, 136), anchor: "center", text(size: 13pt)[$G_("ID") = 0$])

  blas-box(258, 48, 58, 62)
  draw.content(P(332, 52), anchor: "west", text(size: 14pt)[几何体：])
  teapot(378, 88, 0.66, white)
  draw.content(P(378, 136), anchor: "center", text(size: 13pt)[$G_("ID") = 0$])

  bunny(486, 60, 0.68, white)
  draw.content(P(486, 136), anchor: "center", text(size: 13pt)[$G_("ID") = 1$])

  // ---------- 场景 ----------
  draw.content(P(15, 184), anchor: "west", text(size: 16pt, weight: "bold")[含两个实例的场景：])
  // 实例 0：绿色兔子
  draw.rect(P(140, 196), P(218, 262), stroke: 1.6pt + black, fill: none)
  bunny(178, 230, 0.62, rgb(155, 190, 20))
  draw.content(P(132, 286), anchor: "west", text(size: 12pt)[$I^0_("offset") = 0$])
  // 实例 1：紫色茶壶 + 淡紫兔子
  draw.rect(P(228, 188), P(392, 300), stroke: 1.6pt + black, fill: none)
  teapot(302, 266, 0.56, rgb(178, 160, 196))
  bunny(334, 206, 0.68, rgb(170, 175, 205))
  draw.content(P(336, 314), anchor: "center", text(size: 12pt)[$I^1_("offset") = 1$])

  // ---------- 命中组表 ----------
  hg-table(405, 212, (
    (rgb(155, 190, 20), "HG", "记录"),
    (rgb(170, 150, 196), "", ""),
    (rgb(176, 180, 212), "", ""),
  ))

  draw.line(P(14, 465), P(836, 465), stroke: 4pt + rgb(0, 71, 49))
})
