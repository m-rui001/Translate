// 图 2.25 SDL 描述的有限状态机及其 Process P1 展开
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 518 / 850, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(850, 518, wcm: 14)
  bg()
  // 左上角被裁切的说明文字
  txt(0, 18, [to be], px: 16, anchor: "west")
  txt(0, 46, [L], px: 16, anchor: "west")

  // —— 顶部小状态图 ——
  let r = 19
  let n = ((320, 82), (425, 82), (530, 82), (640, 82), (790, 82))
  let names = ("A", "B", "C", "D", "E")
  for i in range(5) {
    circ(n.at(i).at(0), n.at(i).at(1), r, fill: white, lw: 0.8)
    txt(n.at(i).at(0), n.at(i).at(1), names.at(i), px: 15, style: "italic")
  }
  let edge(i, j, lab) = {
    let a = n.at(i)
    let b = n.at(j)
    arr(a.at(0) + r, a.at(1), b.at(0) - r, b.at(1), lw: 0.7, scale: 0.28)
    txt((a.at(0) + b.at(0)) / 2, a.at(1) - 16, lab, px: 14, style: "italic")
  }
  edge(0, 1, [g/w])
  edge(1, 2, [h/x])
  edge(2, 3, [i/y])
  edge(3, 4, [j/z])
  // 顶部弧 f/v 与底部弧 k
  pl(((320, 62), (330, 20), (790, 20), (790, 62)), lw: 0.7)
  txt(500, 30, [f/v], px: 14, style: "italic")
  pl(((790, 102), (600, 150), (340, 102)), lw: 0.7)
  arr(344, 104, 338, 101, lw: 0.7, scale: 0.28)
  txt(505, 136, [k], px: 14, style: "italic")
  circ(320, 8, 5, fill: black, stroke: none)
  arr(320, 13, 320, 63, lw: 0.7, scale: 0.28)

  // —— 下方 Process P1 流程图框 ——
  rect(0, 178, 740, 518, fill: white, stroke: ink, lw: 0.8)
  txt(300, 196, [Process P1], px: 18)
  // 左侧初始状态椭圆（被裁切）
  ell(20, 206, 46, 17, fill: white, lw: 0.8)

  // 各列：状态框、输入、输出、目标状态
  let col(x, s, inp, outp, tgt, from_top: false, to_bottom: true) = {
    rect(x, 268, x + 58, 306, fill: white, stroke: ink, lw: 0.7, radius: 0.2cm)
    txt(x + 29, 287, s, px: 15, style: "italic")
    // 输入符号（内凹五边形）
    pl(((x, 330), (x + 58, 330), (x + 58, 366), (x, 366), (x + 12, 348)), close: true, stroke: ink, lw: 0.7)
    txt(x + 29, 348, inp, px: 15, style: "italic")
    // 输出符号（右指向五边形）
    pl(((x, 396), (x + 46, 396), (x + 60, 412), (x + 46, 428), (x, 428)), close: true, stroke: ink, lw: 0.7)
    txt(x + 26, 412, outp, px: 15, style: "italic")
    // 目标状态
    rect(x, 452, x + 58, 488, fill: white, stroke: ink, lw: 0.7, radius: 0.2cm)
    txt(x + 29, 470, tgt, px: 15, style: "italic")
    // 纵向小箭头
  }
  col(0, "A", "g", "w", "B")
  col(95, "B", "h", "x", "C")
  col(190, "C", "i", "y", "D")
  col(285, "D", "j", "z", "E")
  col(380, "E", "f", "v", "A")
  // 第六列 k（由 E 顶部绕到右侧）
  rect(590, 330, 650, 366, fill: white, stroke: ink, lw: 0.7)
  pl(((590, 348), (602, 330), (590, 330)), fill: white, stroke: ink, lw: 0.7)
  txt(620, 348, [k], px: 15, style: "italic")
  rect(586, 452, 648, 488, fill: white, stroke: ink, lw: 0.7, radius: 0.2cm)
  txt(617, 470, [A], px: 15, style: "italic")
  // 箭头：A -> 输入 -> 输出 -> 目标，及列间转移
  for x in (29, 124, 219, 314, 409) {
    arr(x, 306, x, 328, lw: 0.6, scale: 0.25)
    arr(x, 366, x, 394, lw: 0.6, scale: 0.25)
    arr(x, 428, x, 450, lw: 0.6, scale: 0.25)
  }
  // 顶部/底部横向连接箭头（E -> k -> A）
  pl(((438, 268), (438, 246), (620, 246), (620, 258)), lw: 0.7)
  arr(620, 256, 620, 326, lw: 0.7, scale: 0.28)
  arr(620, 366, 620, 450, lw: 0.7, scale: 0.28)
  // 从初始椭圆到 A
  arr(20, 225, 20, 266, lw: 0.7, scale: 0.28)
  // 底部横向：w->B? 各列的输出已指向本列目标，补充列间回接
  for i in range(5) {
    let x1 = 29 + i * 95 + 60
    let x2 = 29 + (i + 1) * 95
    if i < 4 { arr(x1, 470, x2 - 4, 470, lw: 0.5, scale: 0.25) }
  }
})
