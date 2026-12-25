// =====================================================================
// 图 ch04_fig02 —— 9-5-4-1 多层前馈神经网络拓扑（全连接示意）
// 原图 925×849：输入层 9 节点 X1..X9，隐藏层 5 与 4 节点，输出层 1 节点 Y
// 连接线以黑/灰/虚线区分权重强弱（示意）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 925
#let H = 849
#let wcm = 13.5
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let r = 27
// 各层节点坐标
#let xs = (78, 308, 545, 786)
#let y1 = (36, 128, 220, 312, 404, 496, 588, 680, 756)
#let y2 = (212, 300, 388, 474, 560)
#let y3 = (256, 344, 432, 520)
#let y4 = 392

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 节点坐标列表
  let layers = ((xs.at(0), y1), (xs.at(1), y2), (xs.at(2), y3), (xs.at(3), (y4,)))
  // 全连接线：按伪随机权重选择线型（保持原图视觉上粗细/灰度交错）
  for li in range(3) {
    let xa = layers.at(li).at(0)
    let xb = layers.at(li + 1).at(0)
    let ya = layers.at(li).at(1)
    let yb = layers.at(li + 1).at(1)
    for i in range(ya.len()) {
      for j in range(yb.len()) {
        let h = calc.rem(i * 7 + j * 13 + li * 5, 11)
        if li == 2 {
          // 隐藏层 4 → 输出 1：原图为斜线/虚线/灰线
          let col = if calc.rem(i + j, 4) == 0 { rgb("#b0b0b0") } else if calc.rem(i + j, 4) == 1 { black } else { rgb("#707070") }
          ln(((xa + r, ya.at(i)), (xb - r, yb.at(j))), stroke: (paint: col, thickness: 1.0pt))
        } else {
          let col = if h < 3 { black } else if h < 7 { rgb("#7a7a7a") } else { rgb("#d0d0d0") }
          ln(((xa + r, ya.at(i)), (xb - r, yb.at(j))), stroke: (paint: col, thickness: 1.0pt))
        }
      }
    }
  }
  // 画节点（白底黑边）
  for l in layers {
    for y in l.at(1) { circ(l.at(0), y, r, fill: white, stroke: (paint: black, thickness: 1.2pt)) }
  }
  // 输入标签
  for i in range(9) {
    txt(24, y1.at(i), [$X_#(i + 1)$], size: 11pt)
  }
  // 输出标签
  txt(786, 432, [$Y$], size: 12pt)
  // 底部层说明
  txt(64, 800, [输入层 $in RR^9$], size: 11pt, anchor: "west")
  txt(248, 800, [隐藏层 $in RR^5$], size: 11pt, anchor: "west")
  txt(486, 800, [隐藏层 $in RR^4$], size: 11pt, anchor: "west")
  txt(716, 800, [输出层 $in RR^1$], size: 11pt, anchor: "west")
})
