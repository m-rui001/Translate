// 图 8.8 合法状态与转移弧（蓝色单向）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 336 / 693, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(693, 336, wcm: 14)
  bg()
  let st = (
    ("0010", 50, 50), ("0001", 150, 50), ("1000", 250, 50), ("1100", 350, 50), ("1110", 450, 50), ("1111", 560, 50),
    ("0100", 40, 130), ("1001", 130, 130), ("0001b", 250, 130), ("0111", 560, 130),
    ("0011", 40, 210), ("0110", 120, 210), ("1101", 230, 210), ("1010", 340, 210), ("0101", 450, 210), ("1011", 560, 210),
  )
  for s in st {
    circ(s.at(1), s.at(2), 26, fill: white, lw: 0.8)
    txt(s.at(1), s.at(2), s.at(0).replace("b", ""), px: 15)
  }
  let edges = (
    (0, 1), (1, 2), (2, 3), (3, 4), (4, 5),
    (6, 7), (7, 0), (0, 6), (8, 7), (8, 8),
    (9, 4), (4, 9), (10, 11), (11, 12), (12, 13), (13, 14), (14, 15),
    (15, 4), (9, 15), (8, 13), (6, 2), (2, 6),
  )
  for e in edges {
    let a = st.at(e.at(0))
    let b = st.at(e.at(1))
    let dx = b.at(1) - a.at(1)
    let dy = b.at(2) - a.at(2)
    let d = calc.sqrt(dx * dx + dy * dy)
    if d < 1 { continue }
    arr(a.at(1) + dx / d * 26, a.at(2) + dy / d * 26, b.at(1) - dx / d * 26, b.at(2) - dy / d * 26, lw: 0.7, scale: 0.22, col: blue)
  }
  // 自环
  pl(((270, 104), (290, 82), (270, 60), (258, 74)), stroke: blue, lw: 0.7)
})
