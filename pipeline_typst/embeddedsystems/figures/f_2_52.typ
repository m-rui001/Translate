// 图 2.52 欧洲铁路网示意（连接/断开过程与车站）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 756 / 686, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(686, 756, wcm: 14)
  bg()
  let line = rgb("#6b7c93")
  // 车站节点（圆圈数字）
  let nodes = (
    (1, 115, 250), (2, 390, 240), (3, 460, 150), (4, 95, 430),
    (5, 230, 480), (6, 310, 520), (7, 100, 610), (8, 310, 680),
    (9, 500, 520), (10, 150, 290), (11, 155, 420), (12, 135, 550), (13, 195, 600),
  )
  // 铁路连线（示意）
  let edges = ((1, 10), (10, 2), (10, 3), (2, 3), (1, 11), (11, 4), (4, 12), (12, 7),
    (11, 5), (5, 6), (6, 8), (8, 7), (5, 13), (13, 12), (6, 9), (9, 2))
  for e in edges {
    let a = nodes.at(e.at(0) - 1)
    let b = nodes.at(e.at(1) - 1)
    ln(a.at(1), a.at(2), b.at(1), b.at(2), stroke: line, lw: 0.9, dash: (2pt, 2pt))
  }
  for n in nodes {
    circ(n.at(1), n.at(2), 17, fill: white, stroke: ink, lw: 0.8)
    txt(n.at(1), n.at(2), str(n.at(0)), px: 15)
  }
  // 车站与过程标签
  txt(120, 88, [Amsterdam], px: 18)
  txt(510, 88, [Cologne], px: 18)
  txt(545, 330, [Brussels], px: 18)
  txt(345, 385, [Connecting], px: 18)
  txt(250, 425, [Break], px: 18)
  txt(70, 460, [Disconnecting], px: 18)
  txt(430, 640, [Gare du Nord], px: 18)
  txt(545, 690, [Paris], px: 18)
  txt(400, 730, [Gare de Lyon], px: 18)
  // 边界小黑色终端
  for (x, y) in ((65, 180), (465, 170), (610, 120), (65, 480), (400, 380), (65, 660), (400, 660)) {
    rect(x, y, x + 26, y + 18, fill: ink, stroke: none)
  }
  // 绿色小箭头示意
  arr(220, 420, 250, 400, col: green, lw: 0.8, scale: 0.3)
  arr(480, 330, 500, 300, col: green, lw: 0.8, scale: 0.3)
  arr(210, 545, 190, 570, col: green, lw: 0.8, scale: 0.3)
})
