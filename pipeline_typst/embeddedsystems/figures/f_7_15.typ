// 图 7.15 暂存器大小选择（SP size=|A|+|T3|）的控制流图
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 597 / 695, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(695, 597, wcm: 14)
  bg()
  let nodes = (
    ("B1", 150, 36), ("B2", 90, 100), ("B9", 260, 100), ("B3", 50, 200), ("B4", 50, 310),
    ("B5", 190, 190), ("B6", 190, 300), ("B7", 120, 400), ("B10", 300, 400), ("B8", 120, 510),
  )
  // 节点圆
  for n in nodes {
    circ(n.at(1), n.at(2), 22, fill: white, lw: 0.9)
    txt(n.at(1), n.at(2), n.at(0), px: 17)
  }
  // 边（带标签）
  let edge(x1, y1, x2, y2, lab, lx, ly) = {
    arr(x1, y1, x2, y2, lw: 0.8, scale: 0.3)
    if lab != "" { txt(lx, ly, lab, px: 17, anchor: "west") }
  }
  edge(150, 58, 100, 80, [Define A], 20, 48)
  edge(110, 120, 200, 380, [Modify A], 20, 240)
  edge(70, 200, 70, 290, [Use A], 20, 250)
  edge(140, 412, 122, 490, [Use A], 140, 460)
  edge(260, 120, 260, 380, [Store A\nLoad T3], 280, 180)
  edge(200, 180, 200, 280, [Use T3], 220, 210)
  edge(200, 320, 280, 390, [Load T3], 220, 360)
  edge(200, 300, 200, 380, [T3], 210, 340)
  edge(130, 380, 300, 380, [Use T3\nB7], 200, 420)
  txt(450, 130, [SP size=|A|+|T3|], px: 19)
  // 虚线框
  rect(160, 160, 240, 340, fill: none, stroke: ink, lw: 0.7, dash: (3pt, 2pt))
  pl(((240, 100), (190, 150)), lw: 0.7, dash: (3pt, 2pt))
  pl(((240, 340), (290, 390)), lw: 0.7, dash: (3pt, 2pt))
})
