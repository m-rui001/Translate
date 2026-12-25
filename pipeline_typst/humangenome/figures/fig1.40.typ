// 图 1.40 —— AMY1 拷贝数：A. 纤维 FISH 显微图（示意）B. 拷贝数与唾液蛋白水平
// 原图 847×363
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 847
#let H = 363
#let wcm = 13.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.2pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(8, 12, "A. Fiber FISH for an individual with 10+4 copies of AMY1", size: 7.2pt, anchor: "west")
  // 两个黑底面板
  rect(4, 44, 492, 155, fill: rgb("#050505"), stroke: none)
  rect(4, 165, 492, 276, fill: rgb("#050505"), stroke: none)
  // 纤维：红绿相间小段
  let fiber(pts, cols) = {
    for i in range(pts.len() - 1) {
      let a = pts.at(i)
      let b = pts.at(i + 1)
      ln(a, b, stroke: st(cols.at(i), 3.5pt))
    }
  }
  let green = rgb("#3fd24a")
  let red = rgb("#e8453c")
  fiber(((15, 118), (35, 100), (50, 105), (70, 88), (88, 85), (110, 72), (130, 60), (160, 55), (190, 58), (215, 68), (250, 60), (285, 55), (300, 62), (320, 80)),
    (green, red, rgb("#ffffff"), red, green, red, green, red, green, red, green, red, green))
  fiber(((350, 80), (370, 78), (390, 82), (420, 90), (450, 92), (480, 95), (500, 90)), (red, green, red, green, red, green))
  fiber(((10, 190), (40, 210), (60, 205), (80, 225), (120, 240), (150, 245), (175, 240), (195, 230)),
    (green, red, green, red, green, red, green))
  fiber(((215, 232), (245, 228), (280, 226), (310, 222), (340, 220), (370, 218), (400, 215)), (red, red, green, red, green, red))
  // 面板 B：散点图
  txt(520, 12, "B. AMY1 genome copy number vs. protein levels", size: 7.2pt, anchor: "west")
  let ox = 545
  let oy = 300
  let sx = 20
  let sy = 35
  // 轴
  arr((ox, oy), (ox + 300, oy), col: ink, t: 0.6pt, scale: 0.35)
  arr((ox, oy), (ox, oy - 245), col: ink, t: 0.6pt, scale: 0.35)
  for i in range(8) {
    let yy = oy - i * sy
    ln((ox - 3, yy), (ox, yy), stroke: st(ink, 0.5pt))
    txt(ox - 12, yy, str(i), size: 6pt)
  }
  txt(ox - 58, oy - 125, "mg AMY1 protein / ml saliva", size: 6.4pt, angle: 90deg)
  for i in range(8) {
    let xx = ox + i * 40
    ln((xx, oy), (xx, oy + 3), stroke: st(ink, 0.5pt))
    txt(xx, oy + 12, str(i * 2), size: 6pt)
  }
  txt(ox + 150, oy + 32, "AMY1 diploid gene copy number", size: 7pt)
  let pts = (
    (2.1,3.2),(3.0,0.4),(3.1,1.8),(3.6,2.5),(3.8,1.7),(4.0,2.4),(4.2,0.9),(4.4,2.5),(4.5,1.4),(4.7,2.1),
    (5.0,0.8),(5.1,2.5),(5.3,2.3),(5.5,1.4),(5.8,0.7),(6.0,1.9),(6.1,3.1),(6.3,2.5),(6.5,3.5),(6.7,1.8),
    (7.0,2.9),(7.2,2.5),(7.4,3.0),(7.5,5.7),(7.8,2.8),(8.0,3.2),(8.2,2.3),(8.4,3.9),(8.5,2.7),(8.7,2.4),
    (9.0,3.4),(9.2,2.0),(9.5,3.0),(9.8,3.8),(10.0,4.9),(10.2,2.8),(10.5,3.7),(10.8,2.9),(11.0,5.2),(12.0,4.5),(14.9,6.2),
  )
  for (x, y) in pts {
    circle(ox + x * sx, oy - y * sy, 2.2, fill: none, stroke: st(ink, 0.6pt))
  }
})
