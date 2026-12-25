// k 近邻分类决策边界示意（左 k=12，右 k=2）：CIMP 与 noCIMP 两类样本。原图 620×300。
#set page(width: 12.4cm, height: 6cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.4 / 620
#let P(x, y) = (x * u, -y * u)

// 单个面板：左上淡绿 CIMP 区域，右下淡红 noCIMP 区域，点、图例
#let panel(xoff, k) = {
  let xa = xoff
  let ya = 26
  let w = 250
  let h = 220
  // 区域填充（左上绿、右下粉），分界线为折线
  let green = (
    P(xa, ya), P(xa + w, ya), P(xa + w, ya + 60), P(xa + 160, ya + 100),
    P(xa + 90, ya + 150), P(xa + 40, ya + h), P(xa, ya + h),
  )
  draw.line(..green, close: true, fill: rgb("#c8e6b0"), stroke: none)
  // 分界线
  draw.line(P(xa + 250, ya + 60), P(xa + 160, ya + 100), P(xa + 90, ya + 150), P(xa + 40, ya + 220), stroke: 2pt + rgb("#5a9a4a"))
  // 点：绿色 +（CIMP）与红色三角（noCIMP）
  let green-pts = (
    (25, 30), (55, 45), (85, 55), (110, 35), (130, 50), (40, 100), (70, 120), (100, 95),
    (20, 140), (55, 155), (90, 145), (125, 105), (150, 70), (110, 80), (65, 85), (30, 70),
    (140, 115), (165, 55),
  )
  for (x, y) in green-pts {
    let cx = xa + x
    let cy = ya + y
    draw.line(P(cx - 6, cy), P(cx + 6, cy), stroke: 2pt + rgb("#209a20"))
    draw.line(P(cx, cy - 6), P(cx, cy + 6), stroke: 2pt + rgb("#209a20"))
  }
  let red-pts = (
    (180, 60), (200, 100), (220, 120), (150, 170), (180, 140), (210, 160), (110, 180),
    (140, 200), (170, 210), (60, 190), (85, 205), (230, 80), (235, 140), (195, 190),
    (125, 155), (215, 185), (75, 175), (100, 210),
  )
  for (x, y) in red-pts {
    let cx = xa + x
    let cy = ya + y
    draw.line(P(cx - 6, cy + 5), P(cx, cy - 5), P(cx + 6, cy + 5), close: true, fill: rgb("#f0a8a0"), stroke: 1.6pt + rgb("#d02020"))
  }
  draw.rect(P(xa, ya), P(xa + w, ya + h), fill: none, stroke: 2pt + black)
  draw.content(P(xa + w / 2, 12), text(size: 10.2pt)[k = #k], anchor: "center")
  // 图例
  let lx = xa + 4
  let ly = ya + h - 44
  draw.rect(P(lx, ly), P(lx + 92, ly + 34), fill: white.transparentize(30%), stroke: rgb("#888888"))
  // 绿色 +
  let cx = lx + 12
  let cy = ly + 12
  draw.line(P(cx - 5, cy), P(cx + 5, cy), stroke: 2pt + rgb("#209a20"))
  draw.line(P(cx, cy - 5), P(cx, cy + 5), stroke: 2pt + rgb("#209a20"))
  draw.content(P(lx + 24, ly + 2), text(size: 7.4pt)[CIMP], anchor: "west")
  let cy2 = ly + 26
  draw.line(P(cx - 5, cy2 + 4), P(cx, cy2 - 4), P(cx + 5, cy2 + 4), close: true, fill: rgb("#f0a8a0"), stroke: 1.2pt + rgb("#d02020"))
  draw.content(P(lx + 24, ly + 15), text(size: 7.4pt)[noCIMP], anchor: "west")
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(620, 300), fill: white, stroke: none)
  panel(10, 12)
  panel(310, 2)
  // 图例（右侧）
  let lx = 576
  let cy = 60
  draw.line(P(lx - 5, cy), P(lx + 5, cy), stroke: 2pt + rgb("#209a20"))
  draw.line(P(lx, cy - 5), P(lx, cy + 5), stroke: 2pt + rgb("#209a20"))
  draw.content(P(lx + 12, cy - 8), text(size: 7.4pt)[CIMP], anchor: "west")
  let cy2 = 96
  draw.line(P(lx - 5, cy2 + 4), P(lx, cy2 - 4), P(lx + 5, cy2 + 4), close: true, fill: rgb("#f0a8a0"), stroke: 1.2pt + rgb("#d02020"))
  draw.content(P(lx + 12, cy2 - 8), text(size: 7.4pt)[noCIMP], anchor: "west")
})
