// =====================================================================
// 图 14.2 —— Le Cam 不等式的收紧
// 原图：figures/fig-14-2.png（945×515，R 风格绘图）
// 横轴 x ∈ [0,1]，此处 x = exp(−D(P, Q))；纵轴为 P(A)+Q(A^c) 的下界：
// 实线 x/2（式 14.7），点线 1−sqrt(1−x)（式 14.11），
// 虚线 1−sqrt(log(1/x)/2)（式 14.12，Pinsker 不等式）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 945
#let H = 515
#let WCM = 14.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

// 坐标换算：x = 0 → 64，1 → 550；y = 0 → 321，每 0.5 为 133 像素（266 像素/单位）
#let xpx(x) = 64 + 486 * x
#let ypx(v) = 321 - 266 * v
#let sq(v) = calc.sqrt(v)

// 三条下界曲线
#let c1 = {
  let out = ()
  for i in range(121) {
    let x = i / 120
    out.push((xpx(x), ypx(x / 2)))
  }
  out
}
#let c2 = {
  let out = ()
  for i in range(121) {
    let x = i / 120
    out.push((xpx(x), ypx(1 - sq(1 - x))))
  }
  out
}
// Pinsker 下界：x 很小时为负，自画框底边进入
#let c3 = {
  let out = ()
  for i in range(1, 301) {
    let x = i / 300
    let v = 1 - sq(calc.ln(1 / x) / 2)
    if v >= -0.85 { out.push((xpx(x), ypx(v))) }
  }
  out
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(..c3.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.8pt, dash: (8pt, 4pt)))
  draw.line(..c2.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.8pt, dash: (2.5pt, 3pt)))
  draw.line(..c1.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2.2pt))

  // 坐标框
  rect(16, 16, 599, 499, fill: none, stroke: st(ink, 1.1pt))

  // 刻度
  for (x, lab) in ((64, "0"), (550, "1")) {
    ln((x, 16), (x, 25), stroke: st(ink, 1pt))
    ln((x, 499), (x, 490), stroke: st(ink, 1pt))
    txt(x, 512, lab, size: 9.5pt)
  }
  for (y, lab) in ((56, "1.0"), (188, "0.5"), (321, "0"), (454, "−0.5")) {
    ln((16, y), (25, y), stroke: st(ink, 1pt))
    ln((599, y), (590, y), stroke: st(ink, 1pt))
    txt(10, y, lab, size: 9.5pt, anchor: "east")
  }
  txt(310, 488, [$x$], size: 11pt)

  // 图例框
  rect(617, 18, 927, 157, fill: white, stroke: st(ink, 1.1pt))
  draw.line(P(630, 43), P(682, 43), stroke: st(ink, 2.2pt))
  txt(692, 43, [$x \/ 2$], size: 10.5pt, anchor: "west")
  draw.line(P(630, 87), P(682, 87), stroke: st(ink, 1.8pt, dash: (2.5pt, 3pt)))
  txt(692, 87, [$1 - sqrt(1 - x)$], size: 10.5pt, anchor: "west")
  draw.line(P(630, 130), P(682, 130), stroke: st(ink, 1.8pt, dash: (8pt, 4pt)))
  txt(692, 130, [$1 - sqrt(log(1\/x) \/ 2)$], size: 10.5pt, anchor: "west")
})
