// Hebb 学习演示（空白版）：t=0..3 时刻的 y、Δw、w、x 状态表
#set page(width: 15cm, height: 4.94cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 805
#let H = 265
#let K = kit(W, H, wcm: 15.0)
#let (P, txt, rect, ln, arr) = (K.P, K.txt, K.rect, K.ln, K.arr)
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // 行标签
  txt(26, 32, [y], size: 10pt)
  txt(26, 112, [Δw], size: 10pt)
  txt(26, 150, [w], size: 10pt)
  txt(26, 196, [x], size: 10pt)
  // 时间列
  let xs = (80, 250, 420, 590)
  for (ti, tx) in xs.enumerate() {
    txt(tx + 50, 232, [#("t=" + str(ti))], size: 8pt)
    ln((tx - 8, 12), (tx - 8, 218), stroke: st(ink, 0.7pt))
    // 上排 y 方块
    rect(tx + 22, 14, tx + 78, 56, fill: if ti == 0 { rgb("#f0a0a0") } else { white }, stroke: st(ink, 1.0pt))
    if ti == 0 { txt(tx + 50, 40, [.1], size: 9pt) }
    // 连接线（y 到输入层）
    let cols = if ti == 0 { (rgb("#c62828"), rgb("#c62828"), rgb("#c62828"), rgb("#3b5bdb")) } else if ti == 3 { (rgb("#c62828"), rgb("#c62828"), rgb("#c62828"), rgb("#3b5bdb")) } else { (rgb("#3b5bdb"), rgb("#3b5bdb"), rgb("#3b5bdb"), rgb("#c62828")) }
    // 权重/输入方块 4 个
    for j in range(4) {
      let bx = tx + 6 + j * 28
      ln((tx + 50, 56), (bx + 12, 170), stroke: st(if j == 3 and ti == 0 { rgb("#3b5bdb") } else { rgb("#c62828") }, 1.0pt))
      rect(bx, 170, bx + 24, 194, fill: cols.at(j), stroke: st(ink, 0.8pt))
      if ti == 0 {
        // Δw 与 w 数值
        let dw = (" .1", " .1", " .1", "-1")
        let wv = (" .1", " .1", " .1", " 1")
        txt(bx + 12, 108, [#dw.at(j)], size: 7pt)
        txt(bx + 12, 148, [#wv.at(j)], size: 7pt)
      } else if ti == 1 {
        txt(bx + 12, 108, if j == 0 { [.2] } else if j == 1 { [.2] } else { [0] }, size: 7pt)
        txt(bx + 12, 148, if j == 0 { [.2] } else if j == 1 { [.2] } else { [0] }, size: 7pt)
      }
    }
  }
})
