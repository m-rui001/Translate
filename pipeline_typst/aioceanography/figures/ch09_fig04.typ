// =====================================================================
// 图 ch09_fig04 —— 四折交叉验证（4-fold cross validation）示意
// 原图 806×324：四行 TTT/TTTT 折块（黄色=TEST，蓝色=训练），
// 右侧蓝色集线汇入绿色说明框 "合并测试折以 确保误差最小"
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 806
#let H = 324
#let wcm = 13.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let yellow = rgb("#ffc000")
#let blue = rgb("#5b9bd5")
#let blue-line = rgb("#4472c4")

// 画一个带箭头凹口的折块（chevron）：x0..x1, y0..y1，凹口深度 d
#let chev(x0, x1, y0, y1, fillc, 标签) = {
  let d = 16
  let mid = (y0 + y1) / 2
  let pts = ((x0, y0), (x1 - d, y0), (x1, mid), (x1 - d, y1), (x0, y1))
  // 左侧凹口（除第一块外由前一块箭头嵌入，这里直接画矩形端）
  poly(pts, fill: fillc, stroke: none)
  txt((x0 + x1) / 2 - 4, mid, 标签, size: 10pt, weight: "bold")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 四行交叉验证折块
  let row-y = (14, 86, 158, 230)
  let rh = 44
  let x0 = 12
  let x1 = 486
  let seg = (x1 - x0) / 4
  // 每行 TEST 位置依次为 0,1,2,3
  for r in range(4) {
    let y0 = row-y.at(r)
    let y1 = y0 + rh
    for c in range(4) {
      let fillc = if c == r { yellow } else { blue }
      let lab = if c == r { "测试" } else { "训练" }
      chev(x0 + c * seg, x0 + (c + 1) * seg, y0, y1, fillc, lab)
    }
    // 行末连接线
    let ymid = (y0 + y1) / 2
    ln(((x1 - 2, ymid), (530, ymid)), stroke: (paint: blue-line, thickness: 1.4pt))
  }
  // 竖向汇线
  ln(((530, row-y.at(0) + rh / 2), (530, row-y.at(3) + rh / 2)), stroke: (paint: blue-line, thickness: 1.4pt))
  // 汇线 → 说明框
  ln(((530, 150), (572, 150)), stroke: (paint: blue-line, thickness: 1.4pt))
  rect(572, 112, 796, 186, fill: rgb("#c5e0b4"), stroke: none)
  txt(684, 138, [合并测试折以], size: 10pt)
  txt(684, 162, [确保误差最小], size: 10pt)
})
