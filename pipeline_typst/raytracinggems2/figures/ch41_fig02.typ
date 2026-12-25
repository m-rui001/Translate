// ============================================================
// 图 41-2：线性搜索的致密冲突块与再哈希（849×237 像素）
// 两行 16 槽哈希表：绿色为已有条目 e，红色为冲突条目 e_i，
// 斜线为待插入槽；上方与下方箭头表示 Add 的探测/冲突。
// ============================================================
#set page(width: 849pt, height: 237pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 11pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let lgreen = rgb(133, 173, 29)
#let red = rgb(197, 20, 47)
#let pink = rgb(235, 180, 189)
#let hatch-g = rgb(205, 225, 148)

// 矩形内 45° 斜线阴影
#let hatch(x, y, w, h, col) = {
  let step = 5
  let c = -h + 2
  while c < w {
    let xa = calc.max(0, c)
    let xb = calc.min(w, c + h)
    let ya = h - (xa - c)
    let yb = h - (xb - c)
    draw.line(P(x + xa, y + ya), P(x + xb, y + yb), stroke: 1pt + col)
    c += step
  }
}

#let xs = (24, 68, 112, 157, 201, 245, 290, 334, 378, 423, 467, 511, 556, 600, 644, 689, 733)
#let y1 = 32
#let y2 = 118
#let hh = 27

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 237), fill: white, stroke: none)
  // 两行槽框
  for (yy, idx) in ((y1, 0), (y2, 1)) {
    for j in range(16) {
      let fill = white
      if idx == 0 {
        if j == 1 { fill = lgreen }
        if j >= 2 and j <= 5 { fill = red }
        if j == 6 { fill = pink }
        if j == 7 { fill = white }
      } else {
        if j == 1 { fill = lgreen }
        if j == 3 { fill = hatch-g }
        if j == 5 or j == 9 or j == 11 or j == 13 { fill = red }
      }
      draw.rect(P(xs.at(j), yy), P(xs.at(j + 1), yy + hh), fill: fill, stroke: 1.4pt + black)
    }
    // 右侧虚线延伸
    draw.line(P(733, yy), P(828, yy), stroke: (paint: black, thickness: 1.4pt, dash: (6pt, 4pt)))
    draw.line(P(733, yy + hh), P(828, yy + hh), stroke: (paint: black, thickness: 1.4pt, dash: (6pt, 4pt)))
    for j in range(16) {
      let cx = (xs.at(j) + xs.at(j + 1)) / 2
      draw.content(P(cx, yy - 10), anchor: "center", text(size: 11pt)[#j])
    }
  }
  // 斜线阴影
  hatch(xs.at(6), y1 + 1, xs.at(7) - xs.at(6) - 2, hh - 2, red)
  hatch(xs.at(3), y2 + 1, xs.at(4) - xs.at(3) - 2, hh - 2, rgb(120, 160, 30))

  // 槽内条目名
  draw.content(P((xs.at(1) + xs.at(2)) / 2, y1 + hh / 2), anchor: "center", text(size: 14pt)[$e$])
  draw.content(P((xs.at(2) + xs.at(3)) / 2, y1 + hh / 2), anchor: "center", text(size: 14pt)[$e_2$])
  draw.content(P((xs.at(3) + xs.at(4)) / 2, y1 + hh / 2), anchor: "center", text(size: 14pt)[$e_3$])
  draw.content(P((xs.at(4) + xs.at(5)) / 2, y1 + hh / 2), anchor: "center", text(size: 14pt)[$e_4$])
  draw.content(P((xs.at(5) + xs.at(6)) / 2, y1 + hh / 2), anchor: "center", text(size: 14pt)[$e_5$])
  draw.content(P((xs.at(1) + xs.at(2)) / 2, y2 + hh / 2), anchor: "center", text(size: 14pt)[$e$])
  draw.content(P((xs.at(2) + xs.at(3)) / 2, y2 + hh / 2), anchor: "center", text(size: 14pt)[$e_2$])
  draw.content(P((xs.at(5) + xs.at(6)) / 2, y2 + hh / 2), anchor: "center", text(size: 14pt)[$e_5$])
  draw.content(P((xs.at(9) + xs.at(10)) / 2, y2 + hh / 2), anchor: "center", text(size: 14pt)[$e_2$])
  draw.content(P((xs.at(11) + xs.at(12)) / 2, y2 + hh / 2), anchor: "center", text(size: 14pt)[$e_4$])
  draw.content(P((xs.at(13) + xs.at(14)) / 2, y2 + hh / 2), anchor: "center", text(size: 14pt)[$e_3$])

  // 行 1 下方：探测箭头与 “Add?”
  draw.line(P(197, 80), P(197, 62), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.content(P(197, 93), anchor: "center", text(size: 14pt)[Add?])
  for k in range(3) {
    let x = 201 + 44.5 * k
    draw.line(P(x, 78), P(x, 63), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
    draw.bezier(P(x + 40, 78), P(x, 68), P(x + 26, 78), P(x + 8, 75), stroke: 1.4pt + black)
  }
  // 行 2 下方：Add 箭头
  draw.line(P(179, 166), P(179, 148), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.content(P(179, 180), anchor: "center", text(size: 16pt)[Add])
  // 底部绿色分隔线
  draw.line(P(16, 222), P(833, 222), stroke: 4pt + rgb(0, 71, 49))
})
