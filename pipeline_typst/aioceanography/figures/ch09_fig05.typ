// =====================================================================
// 图 ch09_fig05 —— pCO2 预测值与观测值散点图（含边缘密度分布）
// 原图 727×715：横轴 Observation pCO2(μatm)，纵轴 预测 pCO2(μatm)，
// 绿色散点沿 y=x 带分布，上方与右侧为核密度曲线（绿填充）
// 注：散点按原图带状分布与离群点位置以确定性采样近似重绘
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 727
#let H = 715
#let wcm = 12.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let green = rgb("#2e8b2e")
#let x0 = 104
#let x1 = 620
#let y0 = 84
#let y1 = 632
// 数据域 100~1000（横轴），100~1000（纵轴）
#let X(v) = x0 + (v - 100) / 900 * (x1 - x0)
#let Y(v) = y1 - (v - 100) / 900 * (y1 - y0)

// 确定性伪随机（LCG）
#let rnd(state) = {
  let s = calc.rem(state * 1103515245 + 12345, 2147483648)
  s
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 边框
  rect(x0, y0, x1, y1, fill: white, stroke: 0.8pt)
  // y 轴刻度 200~1000
  for v in (200, 400, 600, 800, 1000) {
    let y = Y(v)
    ln(((x0, y), (x0 + 7, y)), stroke: 0.8pt)
    txt(x0 - 8, y, str(v), size: 11pt, anchor: "east")
  }
  // x 轴刻度 200~1000
  for v in (200, 400, 600, 800, 1000) {
    let x = X(v)
    ln(((x, y1), (x, y1 - 7)), stroke: 0.8pt)
    txt(x, y1 + 22, str(v), size: 11pt)
  }
  draw.content(P(34, (y0 + y1) / 2), anchor: "center", text(size: 12pt, rotate(-90deg, reflow: true)[预测 $"pCO"_2$(μatm)]))
  txt((x0 + x1) / 2, y1 + 56, [Observation $"pCO"_2$(μatm)], size: 12pt)

  // 对角线 y=x（绿色，从 (100,100) 到 (1000,950)）
  ln(((X(100), Y(100)), (X(1000), Y(950))), stroke: (paint: green, thickness: 1.4pt))

  // 主散点带：沿 y ≈ 0.85x + 15，低值密、高值疏
  let seed = 7
  for i in range(420) {
    let tk = calc.rem(i * 7919 + 13, 1000) / 1000
    let r = rnd(i + 3)
    let r2 = rnd(r + 11)
    let xv = 110 + 420 * tk * tk + 20 * (calc.rem(r, 100) / 100)
    let yv = 0.86 * xv + 18 + (calc.rem(r2, 100) / 100 - 0.5) * 90 * (0.4 + 0.6 * (1 - tk))
    circ(X(xv), Y(yv), 3.6, fill: green, stroke: none)
  }
  // 少数离群点（按原图高值处）
  let outs = ((700, 720), (725, 665), (925, 725), (930, 565), (880, 720), (885, 500), (560, 610), (610, 590), (500, 520))
  for o in outs { circ(X(o.at(0)), Y(o.at(1)), 4.2, fill: green, stroke: none) }

  // 顶部边缘密度（横轴 x 分布，峰值约 350）
  let top-y = y0 - 4
  let denspts = ()
  for i in range(60) {
    let v = 110 + i * 14.5
    let d = calc.exp(-((v - 350) / 65) * ((v - 350) / 65)) * 70 + calc.exp(-((v - 260) / 130) * ((v - 260) / 130)) * 14
    denspts.push((X(v), top-y - d))
  }
  // 填充多边形（从底部基线到曲线）
  let fillpts = ((X(110), top-y),)
  for p in denspts { fillpts.push(p) }
  fillpts.push((X(980), top-y))
  poly(fillpts, fill: rgb("#a8c8a0"), stroke: (paint: green, thickness: 1.0pt))

  // 右侧边缘密度（纵轴 y 分布，峰值约 370）
  let right-x = x1 + 4
  let rpts = ()
  for i in range(60) {
    let v = 110 + i * 14.5
    let d = calc.exp(-((v - 370) / 55) * ((v - 370) / 55)) * 90 + calc.exp(-((v - 300) / 120) * ((v - 300) / 120)) * 18
    rpts.push((right-x + d, Y(v)))
  }
  let rfill = ((right-x, Y(110)),)
  for p in rpts { rfill.push(p) }
  rfill.push((right-x, Y(980)))
  poly(rfill, fill: rgb("#a8c8a0"), stroke: (paint: green, thickness: 1.0pt))
})
