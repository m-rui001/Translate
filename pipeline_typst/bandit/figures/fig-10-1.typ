// =====================================================================
// 图 10.1 —— 相对熵与 Pinsker 不等式
// 原图：figures/fig-10-1.png（901×487，R 风格绘图）
// 横轴 x ∈ [0,1]，纵轴相对熵（0..0.6）：
// 粗实线 d(3/4, x) = (3/4)log((3/4)/x) + (1/4)log((1/4)/(1-x))，
// 点虚线 2(x−3/4)^2（Pinsker 二次上界），水平虚线 a = 0.23。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 901
#let H = 487
#let WCM = 13.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "zh", region: "cn")

// 坐标换算：x=0 → 72，x=1 → 593；y=0 → 351，每 0.2 为 80 像素
#let xpx(x) = 72 + 521 * x
#let ypx(v) = 351 - 400 * v

// 相对熵 d(3/4, x)
#let dkl(x) = 0.75 * calc.ln(0.75 / x) + 0.25 * calc.ln(0.25 / (1 - x))

// 生成 d(3/4, x) 的折线（自 d=0.75 进入画框处开始，到 x=1 截止）
#let dpts = {
  let out = ()
  let n = 220
  for i in range(n + 1) {
    let x = 0.2 + 0.799 * i / n
    let v = dkl(x)
    if v <= 0.75 { out.push((xpx(x), ypx(v))) }
  }
  out
}

// 2(x − 3/4)^2 的折线（自 y=0.75 进入画框处开始）
#let ppts = {
  let out = ()
  let n = 120
  for i in range(n + 1) {
    let x = 0.14 + 0.86 * i / n
    let v = 2 * (x - 0.75) * (x - 0.75)
    if v <= 0.75 { out.push((xpx(x), ypx(v))) }
  }
  out
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标框（左、上、右细线；底边为零基线）
  rect(72, 51, 593, 351, fill: none, stroke: st(ink, 1.1pt))

  // 水平虚线 a = 0.23
  draw.line(P(xpx(0), ypx(0.23)), P(xpx(1), ypx(0.23)), stroke: st(ink, 1.8pt, dash: (7pt, 4pt)))
  // 点虚线 2(x−3/4)^2
  draw.line(..ppts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2.0pt, dash: (2.5pt, 3pt)))
  // 粗实线 d(3/4, x)
  draw.line(..dpts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2.8pt))

  // 刻度
  for (x, lab) in ((72, "0"), (202, "0.25"), (334, "0.5"), (463, "0.75"), (593, "1")) {
    ln((x, 351), (x, 343), stroke: st(ink, 1pt))
    txt(x, 400, lab, size: 10.5pt)
  }
  for (y, lab) in ((351, "0"), (271, "0.2"), (191, "0.4"), (111, "0.6")) {
    ln((72, y), (64, y), stroke: st(ink, 1pt))
    txt(58, y, lab, size: 10.5pt, anchor: "east")
  }
  txt(334, 438, [$x$], size: 12pt)

  // 图例框
  rect(610, 55, 867, 187, fill: white, stroke: st(ink, 1.1pt))
  draw.line(P(625, 78), P(672, 78), stroke: st(ink, 2.8pt))
  txt(682, 78, [$d(3\/4, x)$], size: 11.5pt, anchor: "west")
  draw.line(P(625, 120), P(672, 120), stroke: st(ink, 2.0pt, dash: (2.5pt, 3pt)))
  txt(682, 120, [$2(x - 3\/4)^2$], size: 11.5pt, anchor: "west")
  draw.line(P(625, 163), P(672, 163), stroke: st(ink, 1.8pt, dash: (7pt, 4pt)))
  txt(682, 163, [$a = 0.23$], size: 11.5pt, anchor: "west")
})
