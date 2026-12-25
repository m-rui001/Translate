// 图 2.16 —— WF 家系、嵌入家系与合并家系：A. WF 过程 B. 嵌入家系 C. 合并树
// 原图 3891×1668，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3891
#let H = 1668
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let bl = rgb("#3050d8")
  let rd = rgb("#d02a1e")
  let o = rgb("#333333")
  let tx(x, y, t, size: 10pt, fill: o, anchor: "center") = txt(x, y, t, size: size, fill: fill, anchor: anchor)
  let wfpanel(ox, oy, cols, rows, red_cells, title, backward: false) = {
    tx(ox + 320, oy - 130, title, size: 11pt)
    // 网格点
    for r in range(rows) {
      for c in range(cols) {
        let x = ox + c * 95
        let y = oy + r * 78
        let isred = (r, c) in red_cells
        circle(x, y, 8, stroke: st(if isred { rd } else { bl }, 2pt))
        // 向下或向上的箭头
        if r < rows - 1 {
          let dirx = calc.rem(c * 7 + r * 3, 5) - 2
          let nx = ox + calc.min(cols - 1, calc.max(0, c + dirx)) * 95
          let ny = oy + (r + 1) * 78
          if not backward or isred {
            arr((x, y + 9), (nx, ny - 9), col: if isred { rd } else { bl }, t: 1pt, scale: 0.25)
          }
        }
      }
    }
    // 底部样本（红圈）
    txt(ox + 320, oy + rows * 78 - 10, "样本", size: 10pt, fill: rd)
  }
  // A
  tx(350, 90, "A. WF 过程", size: 11pt, anchor: "west")
  arr((180, 220), (180, 1150), col: o, t: 2.6pt, scale: 0.7)
  tx(90, 480, "向前", size: 9pt)
  tx(165, 580, "时间", size: 11pt)
  let redA = ()
  for c in range(2, 7) { redA.push((10, c)) }
  wfpanel(320, 220, 10, 11, redA, "")
  // B
  tx(1650, 90, "B. 嵌入家系", size: 11pt, anchor: "west")
  arr((1560, 220), (1560, 1150), col: o, t: 2.6pt, scale: 0.7)
  tx(1460, 480, "向前", size: 9pt)
  tx(1540, 580, "时间", size: 11pt)
  // 红谱系路径：从底部样本向上追踪
  let pathpts = ((1950, 1090), (1950, 1000), (1850, 930), (1950, 860), (1950, 780), (2050, 700), (2150, 620), (2150, 540), (2050, 460), (2150, 380), (2150, 300), (2250, 240))
  pl(pathpts, stroke: st(rd, 3pt))
  for pt in pathpts { circle(pt.at(0), pt.at(1), 8, fill: white, stroke: st(rd, 2pt)) }
  wfpanel(1770, 220, 10, 11, (), "")
  // C 合并树
  tx(3020, 90, "C. 合并家系", size: 11pt, anchor: "west")
  arr((2870, 380), (2870, 1150), col: o, t: 2.6pt, scale: 0.7)
  tx(2730, 600, "向后", size: 9pt)
  tx(2860, 700, "时间", size: 11pt)
  // 树（自下而上合并）
  let leaves = (2960, 3060, 3160, 3260, 3370, 3500, 3650, 3780)
  for x in leaves { circle(x, 1230, 10, stroke: st(rd, 2.6pt)); ln((x, 1220), (x, 1120), stroke: st(rd, 3pt)) }
  // 合并结构
  let tree = (
    ((2960, 1120), (3060, 1120), 1020), ((3160, 1120), (3260, 1120), 1040), ((3370, 1120), (3500, 1120), 1060),
    ((3010, 1020), (3210, 1040), 900), ((3435, 1060), (3650, 1120), 960),
  )
  ln((2960, 1120), (2960, 1020), stroke: st(rd, 3pt)); ln((3060, 1120), (3060, 1020), stroke: st(rd, 3pt)); ln((2960, 1020), (3060, 1020), stroke: st(rd, 3pt))
  ln((3160, 1120), (3160, 1040), stroke: st(rd, 3pt)); ln((3260, 1120), (3260, 1040), stroke: st(rd, 3pt)); ln((3160, 1040), (3260, 1040), stroke: st(rd, 3pt))
  ln((3370, 1120), (3370, 1060), stroke: st(rd, 3pt)); ln((3500, 1120), (3500, 1060), stroke: st(rd, 3pt)); ln((3370, 1060), (3500, 1060), stroke: st(rd, 3pt))
  ln((3650, 1120), (3650, 960), stroke: st(rd, 3pt)); ln((3780, 1120), (3780, 960), stroke: st(rd, 3pt)); ln((3650, 960), (3780, 960), stroke: st(rd, 3pt))
  ln((3010, 1020), (3010, 900), stroke: st(rd, 3pt)); ln((3210, 1040), (3210, 900), stroke: st(rd, 3pt)); ln((3010, 900), (3210, 900), stroke: st(rd, 3pt))
  ln((3360, 900), (3360, 800), stroke: st(rd, 3pt)); ln((3435, 1060), (3435, 800), stroke: st(rd, 3pt)); ln((3360, 800), (3435, 800), stroke: st(rd, 3pt))
  ln((3210, 900), (3210, 660), stroke: st(rd, 3pt)); ln((3360, 800), (3360, 660), stroke: st(rd, 3pt)); ln((3210, 660), (3360, 660), stroke: st(rd, 3pt))
  ln((3720, 960), (3720, 720), stroke: st(rd, 3pt)); ln((3360, 660), (3360, 560), stroke: st(rd, 3pt)); ln((3360, 560), (3720, 560), stroke: st(rd, 3pt))
  ln((3720, 720), (3720, 560), stroke: st(rd, 3pt))
  ln((3540, 560), (3540, 480), stroke: st(rd, 3pt))
  tx(3810, 470, "← MRCA", size: 11pt, fill: rd, anchor: "west")
  tx(3250, 1300, "样本", size: 11pt, fill: rd)
})
