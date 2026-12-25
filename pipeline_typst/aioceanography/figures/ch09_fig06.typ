// =====================================================================
// 图 ch09_fig06 —— SOFS 观测与 CA-FFNN 预测的 pCO2 时间序列
// 原图 923×642：2012-01 ~ 2013-09，蓝=SOFS 观测（缺 2013-03 后段），
// 橙=CA-FFNN 预测；纵轴 pCO2(μatm) 340~380
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 923
#let H = 642
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let orange = rgb("#ff7f0e")

#let x0 = 88
#let x1 = 898
#let y0 = 18
#let y1 = 540
#let Y(v) = y1 - (v - 340) / 40 * (y1 - y0)
// 21 个时间点（2012-01 .. 2013-09）
#let N = 21
#let X(i) = x0 + i / (N - 1) * (x1 - x0)

// 观测值（橙/蓝，单位 μatm）
#let obs = (340.8, 339.7, 353.0, 342.8, 355.5, 362.5, 366.2, 371.0, 374.0, 376.8, 379.2, 376.9, 373.0, 370.2, 367.8, 362.2, 355.8, 350.5, 346.0, 341.2, 338.6)
#let pred = (338.0, 335.5, 342.5, 348.0, 357.6, 362.4, 367.2, 369.8, 372.8, 374.2, 377.0, 377.4, 375.5, 374.4, 371.7, 367.5, 361.3, 354.5, 348.2, 342.0, 337.2)
// 注：原图两条曲线取点不同，此处按图面读数近似
#let pred-actual = (338.0, 335.5, 342.5, 348.0, 357.6, 362.4, 367.2, 369.8, 371.2, 372.2, 374.0, 377.0, 370.8, 374.5, 371.2, 367.5, 361.3, 354.5, 348.2, 342.0, 337.2)
#let obs-actual = (341.0, 339.8, 353.2, 342.8, 355.8, 359.0, 361.2, 368.0, 371.5, 374.2, 377.0, 379.0, 354.6, 353.2, 352.0, 355.8, 361.2, 366.2, 369.8, 372.8, 374.0)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 网格与刻度
  for v in (340, 350, 360, 370, 380) {
    let y = Y(v)
    ln(((x0, y), (x1, y)), stroke: (paint: rgb("#dddddd"), thickness: 0.6pt))
    txt(x0 - 8, y, str(v), size: 9.5pt, anchor: "east")
  }
  let 标签s = ("2012-01", "2012-03", "2012-05", "2012-07", "2012-09", "2012-11", "2013-01", "2013-03", "2013-05", "2013-07", "2013-09")
  for i in range(标签s.len()) {
    let x = x0 + i / (标签s.len() - 1) * (x1 - x0)
    ln(((x, y1), (x, y1 + 6)), stroke: 0.7pt)
    txt(x, y1 + 22, 标签s.at(i), size: 8pt)
  }
  draw.content(P(30, (y0 + y1) / 2), anchor: "center", text(size: 11pt, rotate(-90deg, reflow: true)[$"pCO"_2$(μatm)]))
  txt((x0 + x1) / 2, y1 + 62, [年份], size: 11pt)

  // 观测曲线（蓝）：2012-01~2012-11 段，以及 2013-03~2013-09 段
  let obs1 = ()
  for i in range(13) { obs1.push((X(i), Y(obs-actual.at(i)))) }
  ln(obs1, stroke: (paint: blue, thickness: 1.3pt))
  let obs2 = ()
  for i in range(13, 21) { obs2.push((X(i), Y(obs-actual.at(i)))) }
  ln(obs2, stroke: (paint: blue, thickness: 1.3pt))
  // 预测曲线（橙）
  let pp = ()
  for i in range(N) { pp.push((X(i), Y(pred-actual.at(i)))) }
  ln(pp, stroke: (paint: orange, thickness: 1.3pt))

  // 图例
  ln(((x0 + 26, y0 + 24), (x0 + 76, y0 + 24)), stroke: (paint: blue, thickness: 1.6pt))
  txt(x0 + 90, y0 + 24, [SOFS 观测], size: 11pt, anchor: "west")
  ln(((x0 + 26, y0 + 56), (x0 + 76, y0 + 56)), stroke: (paint: orange, thickness: 1.6pt))
  txt(x0 + 90, y0 + 56, [CA-FFNN], size: 11pt, anchor: "west")
})
