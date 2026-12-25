// ============================================================
// 图 35-4：四个 blobby 的包围球分组（左）与层次树（右）（849×484 像素）
// 左：B1、B2 位于 N1 框，B3、B4 位于 N2 框，绿色为合并区域；
// 右：根节点 N 下挂 N1、N2，再挂叶子 B1..B4。
// ============================================================
#set page(width: 849pt, height: 484pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(180, 215, 235)
#let yellow = rgb(245, 225, 130)
#let green = rgb(190, 220, 130)
#let dblue = rgb(90, 140, 170)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 484), fill: white, stroke: none)
  // ---- 左：分组包围盒 ----
  // 蓝色方块 N1（上）
  draw.rect(P(40, 40), P(360, 236), fill: none, stroke: 1.4pt + rgb(90, 140, 200))
  draw.content(P(360, 224), anchor: "east", text(size: 12pt, style: "italic")[$N_1$])
  // 黄色方块 N2（下）
  draw.rect(P(90, 250), P(430, 446), fill: none, stroke: 1.4pt + rgb(220, 180, 60))
  draw.content(P(34, 262), anchor: "west", text(size: 12pt, style: "italic")[$N_2$])
  // 绿色合并区域
  draw.line(..(P(110, 180), P(250, 160), P(400, 190), P(430, 290), P(300, 340), P(120, 280)), close: true, fill: green.transparentize(35%), stroke: none)
  // 4 个 blobby 圆
  for (cx, cy, col) in ((130, 130, blue), (270, 120, blue), (200, 330, yellow), (350, 350, yellow)) {
    draw.circle(P(cx, cy), radius: 48, fill: col, stroke: 1.4pt + rgb(80, 80, 80))
    // 内部淡黄核心
    draw.circle(P(cx, cy), radius: 20, fill: rgb(250, 240, 170), stroke: none)
  }
  draw.content(P(130, 130), anchor: "center", text(size: 13pt, style: "italic")[$B_1$])
  draw.content(P(270, 120), anchor: "center", text(size: 13pt, style: "italic")[$B_2$])
  draw.content(P(200, 330), anchor: "center", text(size: 13pt, style: "italic")[$B_3$])
  draw.content(P(350, 350), anchor: "center", text(size: 13pt, style: "italic")[$B_4$])

  // ---- 右：层次树 ----
  let root = (540, 80); let n1 = (470, 220); let n2 = (620, 220)
  let leaves = ((420, 370), (500, 370), (580, 370), (660, 370))
  // 连线
  draw.line(P(root.at(0), root.at(1) + 22), P(n1.at(0), n1.at(1) - 22), stroke: 1.2pt + black)
  draw.line(P(root.at(0), root.at(1) + 22), P(n2.at(0), n2.at(1) - 22), stroke: 1.2pt + black)
  for k in range(2) {
    draw.line(P(n1.at(0), n1.at(1) + 22), P(leaves.at(k).at(0), leaves.at(k).at(1) - 22), stroke: 1.2pt + black)
  }
  for k in range(2, 4) {
    draw.line(P(n2.at(0), n2.at(1) + 22), P(leaves.at(k).at(0), leaves.at(k).at(1) - 22), stroke: 1.2pt + black)
  }
  // 节点方块
  draw.rect(P(root.at(0) - 22, root.at(1) - 22), P(root.at(0) + 22, root.at(1) + 22), fill: rgb(240, 240, 240), stroke: 1.2pt + black)
  draw.content(P(root.at(0), root.at(1)), anchor: "center", text(size: 13pt)[N])
  for (cx, cy, lab) in ((n1.at(0), n1.at(1), $N_1$), (n2.at(0), n2.at(1), $N_2$)) {
    draw.rect(P(cx - 22, cy - 22), P(cx + 22, cy + 22), fill: rgb(240, 240, 240), stroke: 1.2pt + black)
    draw.content(P(cx, cy), anchor: "center", text(size: 13pt)[#lab])
  }
  for (k, (cx, cy)) in leaves.enumerate() {
    let col = if k < 2 { blue } else { yellow }
    draw.circle(P(cx, cy), radius: 24, fill: col, stroke: 1.2pt + rgb(70, 70, 70))
    draw.content(P(cx, cy), anchor: "center", text(size: 13pt, style: "italic")[$B_#(k+1)$])
  }

  draw.line(P(14, 464), P(836, 464), stroke: 4pt + rgb(0, 71, 49))
})
