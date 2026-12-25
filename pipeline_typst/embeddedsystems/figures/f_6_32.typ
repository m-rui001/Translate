// 图 6.32 通信节点与功能节点的二分图 G_P(V_P, E_P)
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 341 / 539, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(539, 341, wcm: 14)
  bg()
  txt(60, 22, $G_P (V_P, E_P)$, px: 21, style: "italic")
  // 左列通信节点
  let left = ((1, 120, 34), (5, 120, 92), (3, 120, 158), (7, 120, 240))
  for l in left {
    circ(l.at(1), l.at(2), 17, fill: white, lw: 0.9)
    txt(l.at(1), l.at(2), str(l.at(0)), px: 17)
  }
  // 右列功能节点
  let right = ((2, 300, 34), (6, 300, 92))
  for r in right {
    circ(r.at(1), r.at(2), 17, fill: white, lw: 0.9)
    txt(r.at(1), r.at(2), str(r.at(0)), px: 17)
  }
  circ(300, 240, 17, fill: white, lw: 0.9)
  txt(300, 240, "4", px: 17)
  // 二分图边
  let edges = ((120, 34, 300, 34), (120, 92, 300, 34), (120, 158, 300, 34), (120, 240, 300, 240), (300, 92, 300, 34), (300, 92, 120, 158), (300, 92, 300, 240))
  for e in edges {
    arr(e.at(0), e.at(1), e.at(2), e.at(3), lw: 0.8, scale: 0.28)
  }
  // 标签
  txt(40, 180, [communication], px: 20, anchor: "west")
  txt(40, 204, [nodes], px: 20, anchor: "west")
  txt(430, 150, [functional], px: 20, anchor: "west")
  txt(430, 174, [nodes], px: 20, anchor: "west")
  // 引导线
  pl(((160, 188), (100, 176)), lw: 0.7, dash: (2pt, 2pt))
  pl(((360, 130), (398, 156)), lw: 0.7, dash: (2pt, 2pt))
})
