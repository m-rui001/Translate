// ============================================================
// 图 30-4：四叉树缓冲（QuadTree Buffer）、光线足迹、Light ID
// 缓冲与 3×3 网格（849×323 像素）。左/中为 2×2 与 3×3 网格，
// 右侧为彩色 Light ID 格子与红/黄采样点。
// ============================================================
#set page(width: 849pt, height: 323pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gridc = rgb(60, 110, 180)
#let pink = rgb(250, 215, 195)
#let yellow = rgb(250, 235, 170)
#let lgreen = rgb(210, 235, 190)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 323), fill: white, stroke: none)

  // ---------- 左：2×2 QuadTree Buffer 块 ----------
  let x0 = 50; let y0 = 24; let cs = 62
  let vals = ((3, 13), (20, 41))
  for r in range(2) {
    for c in range(2) {
      let x = x0 + c * cs; let y = y0 + r * cs
      let fillc = if r == 0 and c == 1 { pink } else { rgb(235, 240, 250) }
      draw.rect(P(x, y), P(x + cs, y + cs), fill: fillc, stroke: 2.4pt + gridc)
      draw.content(P(x + cs / 2, y + cs / 2), anchor: "center", text(size: 17pt, fill: rgb(30, 60, 140))[#vals.at(r).at(c)])
    }
  }
  // 底部细条（一维数组 3 13 20 41 | 4 | 8 12 13）
  let bx = 55; let by = 158; let bh = 16
  draw.rect(P(bx, by), P(bx + 230, by + bh), fill: rgb(235, 240, 250), stroke: 1.6pt + gridc)
  for k in range(1, 8) {
    draw.line(P(bx + k * 28, by), P(bx + k * 28, by + bh), stroke: 1pt + gridc)
  }
  draw.content(P(bx + 56, by + bh / 2), anchor: "center", text(size: 9pt)[3 13 20 41])
  draw.content(P(bx + 140, by + bh / 2), anchor: "center", text(size: 9pt)[4])
  draw.content(P(bx + 196, by + bh / 2), anchor: "center", text(size: 9pt)[8 12 13])
  // 红色小箭头
  for x in (bx + 82, bx + 154, bx + 222) {
    draw.line(P(x, by + 28), P(x, by + 10), stroke: 1.6pt + rgb(210, 60, 60), mark: (end: "stealth", scale: 0.5, fill: rgb(210, 60, 60)))
  }
  draw.content(P(160, 220), anchor: "center", text(size: 17pt)[四叉树缓冲区])

  // ---------- 中：3×3 光线足迹网格 ----------
  let mx = 290; let my = 24; let ms = 52
  for r in range(3) {
    for c in range(3) {
      let x = mx + c * ms; let y = my + r * ms
      draw.rect(P(x, y), P(x + ms, y + ms), fill: rgb(235, 240, 250), stroke: 2pt + gridc)
      if r == 0 and c == 1 {
        draw.rect(P(x, y), P(x + ms, y + ms), fill: pink, stroke: 2pt + gridc)
        draw.content(P(x + ms / 2, y + ms / 2), anchor: "center", text(size: 11pt)[12 13])
      }
      if r == 1 and c == 2 {
        draw.rect(P(x, y), P(x + ms, y + ms), fill: yellow, stroke: 2pt + gridc)
        draw.circle(P(x + ms / 2, y + ms / 2), radius: 10, fill: rgb(245, 170, 60), stroke: none)
        draw.circle(P(x + ms / 2 - 8, y + ms / 2 - 8), radius: 3, fill: rgb(210, 50, 50), stroke: none)
        draw.circle(P(x + ms / 2 + 8, y + ms / 2 - 8), radius: 3, fill: rgb(210, 50, 50), stroke: none)
      }
    }
  }
  draw.content(P(370, 220), anchor: "center", text(size: 17pt)[光线足迹])

  // ---------- 右：Light ID Buffer ----------
  let lx = 620; let ly = 24; let ls = 46
  let ids = (
    (("L0", lgreen), ("L1", yellow), ("", white)),
    (("L2", pink), ("L3", lgreen), ("L4", lgreen)),
    (("", yellow), ("", white), (rgb(235, 235, 235), white)),
  )
  // 简化：画 3×3 格子，含 L0..L4 标号与色块
  let labels = (("L0", lgreen), ("L1", yellow), ("", white), ("L2", pink), ("L3", lgreen), ("L4", lgreen), ("", yellow), ("", white), ("", white))
  for k in range(9) {
    let r = calc.quo(k, 3); let c = calc.rem(k, 3)
    let (lab, col) = labels.at(k)
    let x = lx + c * ls; let y = ly + r * ls
    draw.rect(P(x, y), P(x + ls, y + ls), fill: col, stroke: 1.6pt + gridc)
    if lab != "" {
      draw.content(P(x + ls / 2, y + ls / 2), anchor: "center", text(size: 13pt)[#lab])
    }
  }
  // 红/黄点
  draw.circle(P(lx + 1.5 * ls, ly + 1.5 * ls), radius: 5, fill: rgb(220, 50, 50), stroke: none)
  draw.circle(P(lx + 1.8 * ls, ly + 1.3 * ls), radius: 4, fill: rgb(245, 190, 60), stroke: none)
  draw.content(P(690, 220), anchor: "center", text(size: 17pt)[光源 ID 缓冲区])

  draw.line(P(14, 294), P(836, 294), stroke: 4pt + rgb(0, 71, 49))
})
