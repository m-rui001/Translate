// =====================================================================
// 图 ch01_fig05 —— n 输入、k 输出的多层神经网络结构（含省略号）
// 原图 805×769：输入层 n 个节点、隐藏层（示出顶部 3 个与底部 2 个）、
// 输出层 k 个节点，层间全连接，底部标出三层名称
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 805
#let H = 769
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 列 x：输入 165、隐藏 388、输出 614
#let xin = 165
#let xhid = 388
#let xout = 614
// 行 y：前三个与后两个，中间省略
#let ys = (48, 132, 216, 482, 558)
#let r = 25

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 全连接线（输入-隐藏、隐藏-输出）
  for i in ys {
    for j in ys {
      ln(((xin + r, i), (xhid - r, j)), stroke: 0.8pt)
      ln(((xhid + r, i), (xout - r, j)), stroke: 0.8pt)
    }
  }
  // 输入层节点（蓝）与输入箭头及 x_m^(i)
  let xl = ($x_m^((1))$, $x_m^((2))$, $x_m^((3))$, $x_m^((n-1))$, $x_m^((n))$)
  for idx in range(5) {
    let y = ys.at(idx)
    circ(xin, y, r, fill: rgb("#a8d8ea"), stroke: none)
    arr((44, y), (xin - r - 8, y), stroke: 0.9pt, scale: 0.6)
    txt(18, y, xl.at(idx), size: 12pt, anchor: "west")
  }
  // 隐藏层节点（灰）
  for y in ys { circ(xhid, y, r, fill: rgb("#d9d9d9"), stroke: none) }
  // 输出层节点（黄）与输出箭头及 y_m^(i)
  let yl = ($y_m^((1))$, $y_m^((2))$, $y_m^((k-1))$, $y_m^((k))$)
  // 输出 5 行：实际图为顶部 2 个、底部 2 个（中间对应隐藏层同位置）
  // 顶部：y(1),y(2)，底部：y(k-1),y(k)
  let out-own = ((48, $y_m^((1))$), (132, $y_m^((2))$), (482, $y_m^((k-1))$), (558, $y_m^((k))$))
  for o in out-own {
    circ(xout, o.at(0), r, fill: rgb("#ffe699"), stroke: none)
    arr((xout + r + 8, o.at(0)), (742, o.at(0)), stroke: 0.9pt, scale: 0.6)
    txt(752, o.at(0), o.at(1), size: 12pt, anchor: "west")
  }
  // 隐藏层第 3 节点仅作连线上端；为保持每列 5 节点，图中间行 216 处输出不画节点（原图如此）
  // 省略号（三列竖直排列的点）
  for x in (xin, xhid, xout) {
    for dy in (-44, -22, 0, 22, 44) {
      circ(x, 340 + dy, 3.5, fill: black, stroke: none)
    }
  }
  // 底部：层名箭头与文字
  for c in ((xin, "输入层"), (xhid, "隐藏层"), (xout, "输出层")) {
    arr((c.at(0), 640), (c.at(0), 700), stroke: 0.9pt, scale: 0.6)
    txt(c.at(0), 734, c.at(1), size: 13pt, weight: "bold")
  }
})
