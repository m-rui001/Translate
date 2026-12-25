// ============================================================
// 图 43-5：四种体积纹理表示（849×408 像素）
// Dense Volume、Range Texture、Indirection Texture、Atlas Texture；
// 绿色为密度数据，虚线为等值轮廓；底部尺寸箭头与绿色分隔线。
// ============================================================
#set page(width: 849pt, height: 408pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 12.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let lgreen = rgb(225, 235, 200)
#let mgreen = rgb(190, 220, 130)
#let dgreen = rgb(160, 200, 60)
#let gd = rgb(60, 140, 50)

#let dim-arrow(x0, x1, y, lab) = {
  draw.line(P(x0, y), P(x1, y), stroke: 1.2pt + black)
  draw.line(..(P(x0 + 8, y - 4), P(x0, y), P(x0 + 8, y + 4)), close: true, fill: black, stroke: none)
  draw.line(..(P(x1 - 8, y - 4), P(x1, y), P(x1 - 8, y + 4)), close: true, fill: black, stroke: none)
  draw.content(P((x0 + x1) / 2, y + 16), anchor: "center", text(size: 12.5pt)[#lab])
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 408), fill: white, stroke: none)
  // 标题
  draw.content(P(102, 18), anchor: "center", text(size: 13pt)[稠密体数据])
  draw.content(P(318, 18), anchor: "center", text(size: 13pt)[范围纹理])
  draw.content(P(555, 18), anchor: "center", text(size: 13pt)[间接纹理])
  draw.content(P(755, 18), anchor: "center", text(size: 13pt)[图集纹理])

  // ---------- 1. Dense Volume ----------
  draw.rect(P(18, 40), P(185, 225), fill: white, stroke: 1.6pt + black)
  let blob = ()
  for i in range(36) {
    let a = 2 * calc.pi * i / 36
    blob.push(P(100 + 62 * calc.cos(a), 145 + 55 * calc.sin(a) + 8 * calc.sin(2 * a)))
  }
  draw.line(..blob, close: true, fill: mgreen.transparentize(30%), stroke: none)
  draw.line(..blob, close: true, fill: none, stroke: (paint: gd, thickness: 1pt, dash: (5pt, 4pt)))
  dim-arrow(18, 185, 246, [32 像素])

  // ---------- 2. Range Texture ----------
  let x0 = 230
  let y0 = 40
  let cw = 35
  let ch = 37
  draw.rect(P(x0 - 3, y0 - 3), P(x0 + 5 * cw + 3, y0 + 5 * ch + 3), fill: white, stroke: 1.6pt + black)
  let rng = (
    (("0.0", "0.0"), ("0.0", "0.2"), ("0.0", "0.2"), ("0.0", "0.0"), ("", "")),
    (("0.0", "0.2"), ("0.0", "0.8"), ("0.0", "0.7"), ("0.0", "0.2"), ("", "")),
    (("0.0", "0.2"), ("0.0", "0.7"), ("0.0", "0.9"), ("0.0", "0.4"), ("", "")),
    (("0.0", "0.0"), ("0.0", "0.2"), ("0.0", "0.4"), ("0.0", "0.3"), ("", "")),
    (("", ""), ("", ""), ("", ""), ("", ""), ("", "")),
  )
  for r in range(5) {
    for c in range(5) {
      let (a, b) = rng.at(r).at(c)
      if a != "" {
        draw.rect(P(x0 + c * cw, y0 + r * ch), P(x0 + (c + 1) * cw, y0 + (r + 1) * ch), fill: lgreen, stroke: 1pt + black)
        draw.content(P(x0 + (c + 0.5) * cw, y0 + (r + 0.30) * ch), anchor: "center", text(size: 9.5pt)[#a])
        draw.content(P(x0 + (c + 0.5) * cw, y0 + (r + 0.72) * ch), anchor: "center", text(size: 9.5pt)[#b])
      } else if (r == 4 or c == 4) and not (r == 4 and c == 4) {
        draw.line(P(x0 + c * cw, y0 + r * ch), P(x0 + (c + 1) * cw, y0 + (r + 1) * ch), stroke: (paint: black, thickness: 1pt, dash: (3pt, 3pt)))
        draw.line(P(x0 + (c + 1) * cw, y0 + r * ch), P(x0 + c * cw, y0 + (r + 1) * ch), stroke: (paint: black, thickness: 1pt, dash: (3pt, 3pt)))
      }
    }
  }
  dim-arrow(230, 405, 246, [4 像素])

  // ---------- 3. Indirection Texture ----------
  let ix = 470
  let iy = 40
  let iw = 34
  let ih = 37
  draw.rect(P(ix - 3, iy - 3), P(ix + 5 * iw + 3, iy + 5 * ih + 3), fill: white, stroke: 1.6pt + black)
  let ind = (
    ("", "A", "", "B", ""),
    ("C", "D", "E", "F", ""),
    ("G", "H", "I", "J", ""),
    ("K", "L", "M", "", ""),
    ("", "", "", "", ""),
  )
  for r in range(5) {
    for c in range(5) {
      let v = ind.at(r).at(c)
      draw.rect(P(ix + c * iw, iy + r * ih), P(ix + (c + 1) * iw, iy + (r + 1) * ih), fill: none, stroke: 1pt + black)
      if v != "" {
        draw.content(P(ix + (c + 0.5) * iw, iy + (r + 0.5) * ih), anchor: "center", text(size: 12pt)[#v])
      }
    }
  }
  // 绿色虚线等值轮廓
  let cont = ()
  for i in range(30) {
    let a = 2 * calc.pi * i / 30
    cont.push(P(ix + 2.3 * iw + 1.6 * iw * calc.cos(a), iy + 2.3 * ih + 2.2 * ih * calc.sin(a)))
  }
  draw.line(..cont, close: true, fill: dgreen.transparentize(60%), stroke: (paint: gd, thickness: 1pt, dash: (5pt, 4pt)))
  dim-arrow(470, 640, 246, [4 像素])

  // ---------- 4. Atlas Texture ----------
  let ax = 680
  let ay = 40
  let aw = 30
  let ah = 37
  draw.rect(P(ax - 3, ay - 3), P(ax + 5 * aw + 3, ay + 5 * ah + 3), fill: white, stroke: 1.6pt + black)
  // 绿色激活块
  for (r, c) in ((0, 3), (1, 0), (1, 4), (2, 0), (2, 4)) {
    draw.rect(P(ax + c * aw, ay + r * ah), P(ax + (c + 1) * aw, ay + (r + 1) * ah), fill: dgreen.transparentize(50%), stroke: none)
  }
  // 灰色未用块（右下 4 格）
  for (r, c) in ((3, 1), (3, 2), (3, 3), (3, 4)) {
    draw.rect(P(ax + c * aw, ay + r * ah), P(ax + (c + 1) * aw, ay + (r + 1) * ah), fill: rgb(180, 180, 180), stroke: 1pt + black)
  }
  let atl = (
    ("A", "B", "C", "D", "D"),
    ("E", "F", "F", "F", "H"),
    ("I", "J", "J", "J", "L"),
    ("M", "", "", "", ""),
    ("", "", "", "", ""),
  )
  for r in range(4) {
    for c in range(5) {
      let v = atl.at(r).at(c)
      if not (r == 3 and c >= 1) {
        draw.rect(P(ax + c * aw, ay + r * ah), P(ax + (c + 1) * aw, ay + (r + 1) * ah), fill: none, stroke: 1pt + black)
      }
      if v != "" {
        draw.content(P(ax + (c + 0.5) * aw, ay + (r + 0.5) * ah), anchor: "center", text(size: 11pt)[#v])
      }
    }
  }
  // 绿色虚线轮廓跨越 Atlas
  let cont2 = ()
  for i in range(30) {
    let a = 2 * calc.pi * i / 30
    cont2.push(P(ax + 2.1 * aw + 1.9 * aw * calc.cos(a), ay + 1.6 * ah + 1.5 * ah * calc.sin(a)))
  }
  draw.line(..cont2, close: true, fill: dgreen.transparentize(65%), stroke: (paint: gd, thickness: 1pt, dash: (5pt, 4pt)))
  dim-arrow(680, 830, 246, [32 像素])
  // 从 Indirection 指向 Atlas 的绿色弧箭头
  draw.bezier(P(555, 8), P(682, 6), P(600, -10), P(670, 2), stroke: 1.6pt + gd)
  draw.line(P(682, 10), P(682, 30), stroke: 1.5pt + gd, mark: (end: "stealth", scale: 0.6, fill: gd))

  // 底部绿色分隔线
  draw.line(P(16, 378), P(832, 378), stroke: 5pt + rgb(0, 71, 49))
})
