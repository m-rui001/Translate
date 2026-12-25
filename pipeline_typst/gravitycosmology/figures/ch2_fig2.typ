// 图 2.2：l0=3.8 时理想流体与黏滞流体的常压面比较
#set page(width: 15cm, height: (15 * 517 / 1115) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1115
#let H = 517
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let teardrop(cx, cy, rx, ry, col, stroke-col) = {
    let pts = ((cx - rx, cy), (cx - rx * 0.72, cy - ry * 0.25), (cx - rx * 0.3, cy - ry * 0.58), (cx + rx * 0.25, cy - ry * 0.82), (cx + rx * 0.65, cy - ry * 0.8), (cx + rx, cy - ry * 0.5), (cx + rx * 1.05, cy), (cx + rx, cy + ry * 0.5), (cx + rx * 0.65, cy + ry * 0.8), (cx + rx * 0.25, cy + ry * 0.82), (cx - rx * 0.3, cy + ry * 0.58), (cx - rx * 0.72, cy + ry * 0.25), (cx - rx, cy))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: col, stroke: (paint: stroke-col, thickness: 0.5pt))
  }
  // 两个面板：不同 m2 时的常压面填充等值线
  let fills = (rgb("#f6e8b0"), rgb("#f3d78a"), rgb("#eec06c"), rgb("#e8a955"), rgb("#d98f4a"), rgb("#b97a55"), rgb("#8f7e88"), rgb("#7a7890"))
  for (ox, title) in ((0, [$m_1 = m_2 = 0$]), (520, [$m_1 = 3.7 times 10^(-2), m_2 = 0$])) {
    let x0 = ox + 95; let x1 = ox + 465; let y0 = 60; let y1 = 440
    draw.rect(P(x0, y0), P(x1, y1), stroke: 0.6pt + ink)
    let cx = x0 + 0.42 * (x1 - x0); let cy = y0 + 0.5 * (y1 - y0)
    // 阴影（能量不允许）区域
    draw.line(P(x0, y1), P(x0 + 0.35 * (x1 - x0), y1), P(x0 + 0.28 * (x1 - x0), y0), P(x0, y0), close: true, fill: rgb("#9a93a0"), stroke: none)
    draw.line(P(x0, y0), P(x0 + 0.18 * (x1 - x0), y0), P(x0 + 0.12 * (x1 - x0), y1), P(x0, y1), close: true, fill: rgb("#8f8a96"), stroke: none)
    for i in range(0, 8) {
      let rx = 28 + i * 14; let ry = 20 + i * 21
      teardrop(cx + i * 4, cy, rx + i * 16, ry, fills.at(i), rgb("#6b4a20"))
    }
    // 黑色弯曲边界
    draw.catmull(P(x0 + 25, cy - 12), P(x0 + 12, cy - 38), P(x0 + 22, cy - 45), P(x0 + 42, cy - 15), P(x0 + 42, cy + 12), P(x0 + 20, cy + 42), P(x0 + 10, cy + 28), P(x0 + 22, cy + 10), stroke: 0.9pt + ink)
    draw.content(P((x0 + x1) / 2, y0 - 22), text(size: 9pt, title))
    draw.content(P((x0 + x1) / 2, y1 + 26), text(size: 8pt)[$x = r sin theta$])
    draw.content(P(x0 - 32, (y0 + y1) / 2), text(size: 8pt, rotate(-90deg, reflow: true)[$y = r cos theta$]))
    draw.content(P(x0 - 8, y0 + 4), anchor: "east", text(size: 6.5pt)[10])
    draw.content(P(x0 - 8, y0 + 105), anchor: "east", text(size: 6.5pt)[5])
    draw.content(P(x0 - 8, y0 + 190), anchor: "east", text(size: 6.5pt)[0])
    draw.content(P(x0 - 8, y0 + 275), anchor: "east", text(size: 6.5pt)[-5])
    draw.content(P(x0 - 8, y0 + 380), anchor: "east", text(size: 6.5pt)[-10])
    for (v, dx) in ((0, 0), (5, 0.2), (10, 0.4), (15, 0.6), (20, 0.8), (25, 1.0)) {
      draw.content(P(x0 + dx * (x1 - x0), y1 + 14), text(size: 6.5pt, str(v)))
    }
  }
  // 右侧色标
  let bx = 990; let by = 105
  for i in range(0, 10) {
    let col = if i < 2 { rgb("#3b4cc0") } else if i < 4 { rgb("#9aa9d8") } else if i < 6 { rgb("#d9c69a") } else if i < 8 { rgb("#f0b060") } else { rgb("#f7e6a0") }
    draw.rect(P(bx, by + 300 - i * 30), P(bx + 16, by + 330 - i * 30), fill: col, stroke: 0.4pt + ink)
  }
})
