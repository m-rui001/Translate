// 图 8.7 四状态 FSM 的状态转移图（含不可达/非法状态）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 341 / 732, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(732, 341, wcm: 14)
  bg()
  let st = (
    ("0000", 50, 44), ("0001", 130, 44), ("0011", 360, 44), ("1111", 560, 44),
    ("1000", 30, 104), ("0010", 120, 100), ("1011", 330, 100), ("1110", 470, 100),
    ("1100", 30, 160), ("0110", 100, 156), ("1001", 140, 220), ("1101", 280, 220), ("1010", 400, 220), ("0101", 520, 220),
  )
  for s in st {
    circ(s.at(1), s.at(2), 26, fill: white, lw: 0.8)
    txt(s.at(1), s.at(2), s.at(0), px: 15)
  }
  // 转移边（红/蓝/虚线示意）
  let edges = (
    (0, 1, red), (1, 5, red), (1, 6, red), (2, 7, red), (2, 8, red),
    (2, 10, blue), (3, 11, blue), (4, 12, blue), (5, 9, blue),
    (6, 9, blue), (7, 13, red), (8, 10, red), (9, 11, red), (10, 13, blue),
  )
  for e in edges {
    let a = st.at(e.at(0))
    let b = st.at(e.at(1))
    let dx = b.at(1) - a.at(1)
    let dy = b.at(2) - a.at(2)
    let d = calc.sqrt(dx * dx + dy * dy)
    arr(a.at(1) + dx / d * 26, a.at(2) + dy / d * 26, b.at(1) - dx / d * 26, b.at(2) - dy / d * 26, lw: 0.7, scale: 0.22, col: e.at(2))
  }
  // 自环 n、1
  txt(10, 14, [n], px: 17, style: "italic")
  pl(((24, 62), (10, 44), (24, 30)), lw: 0.7, dash: (3pt, 2pt))
  txt(80, 90, [1], px: 16, style: "italic")
  // 虚线框包围
  rect(470, 20, 620, 80, fill: none, stroke: rgb("#999999"), lw: 0.7, dash: (4pt, 3pt))
})
