// 物体识别刺激集：0-19 共 20 个红黑网格图案
#set page(width: 13cm, height: 13.08cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, lgray, st
#let K = kit(449, 452, wcm: 13.0)
#let (P, txt, rect, ln) = (K.P, K.txt, K.rect, K.ln)
// 画一个小网格及红色单元
#let cell(x, y, s, k) = {
  txt(x + s / 2, y - 8, [#k], size: 8pt)
  // 3x3 网格
  for i in range(4) { ln((x + i * s / 3, y), (x + i * s / 3, y + s), stroke: st(lgray, 0.5pt)) }
  for j in range(4) { ln((x, y + j * s / 3), (x + s, y + j * s / 3), stroke: st(lgray, 0.5pt)) }
  // 用图案决定红色条（按 k 生成类似红黑条纹形状）
  let pats = (((0,0.5,1,1,1),(0,0.5,1,0,0)), ((0,0.5,1,1,0),(0,0.5,1,0,1)), ((0,0,1,1,1),(0,0,1,0,0)), ((0,0,1,1,0),(0,0,1,0,1)),
               ((0,0.5,1,0,0),(0,0.5,1,1,1)), ((0,0.5,1,0,1),(0,0.5,1,1,0)), ((0,0,1,0,0),(0,0,1,1,1)), ((0,0,1,0,1),(0,0,1,1,0)),
               ((0,0.5,1,1,1),(0,0,1,0,0)), ((0,0.5,1,1,0),(0,0,1,0,1)), ((0,0,1,1,1),(0,0.5,1,0,0)), ((0,0,1,1,0),(0,0.5,1,0,1)))
  let p = pats.at(calc.rem(k, pats.len()))
  for row in range(3) {
    let (c0, c1, c2) = if row == 0 { (p.at(0).at(0), p.at(0).at(1), p.at(0).at(2)) } else if row == 1 { (p.at(0).at(3), p.at(0).at(4), p.at(1).at(0)) } else { (p.at(1).at(1), p.at(1).at(2), p.at(1).at(3)) }
    for (col, v) in (c0, c1, c2).enumerate() {
      if v == 1 { rect(x + col * s / 3, y + row * s / 3, x + (col + 1) * s / 3, y + (row + 1) * s / 3, fill: rgb("#c62828"), stroke: none) }
    }
  }
}
#context canvas({
  draw.rect(P(0,0), P(449,452), fill: white, stroke: none)
  // 布局：4 行，每行 5 个；上排 15-19，下排 0-4
  for row in range(4) {
    for col in range(5) {
      let k = (3 - row) * 5 + col
      cell(10 + col * 88, 20 + row * 106, 62, k)
    }
  }
})
