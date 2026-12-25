// =====================================================================
// 图 11.3 —— exp(x) 在 [−1/2, 1/2] 上的近似
// 原图：figures/fig-11-3.png（939×437，R 风格绘图）
// 横轴 x ∈ [−1/2, 1/2]，纵轴近似误差（−0.1..0.1）：
// 实线 exp(x) − (1+x)，长虚线 exp(x) − (1+x+x²)，点线 exp(x) − (1+x+x²/2)。
// 三条曲线均由解析表达式直接生成。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 939
#let H = 437
#let WCM = 14.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 坐标换算：x = −0.5 → 16，0 → 262，0.5 → 508；y = 0 → 221
#let xpx(x) = 262 + 492 * x
#let ypx(v) = 221 - 1170 * v

// 生成误差曲线采样点
#let errpts(f, n: 160) = {
  let out = ()
  for i in range(n + 1) {
    let x = -0.5 + i / n
    out.push((xpx(x), ypx(f(x))))
  }
  out
}
#let ex = calc.exp
#let f1(x) = ex(x) - (1 + x)
#let f2(x) = ex(x) - (1 + x + x * x)
#let f3(x) = ex(x) - (1 + x + x * x / 2)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标框与零线
  rect(16, 16, 508, 420, fill: none, stroke: st(ink, 1.1pt))
  draw.line(P(16, 221), P(508, 221), stroke: st(ink, 1.6pt))

  // 曲线
  draw.line(..errpts(f3).map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.8pt, dash: (2.5pt, 3pt)))
  draw.line(..errpts(f2).map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.8pt, dash: (8pt, 4pt)))
  draw.line(..errpts(f1).map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2.4pt))

  // 刻度
  for (x, lab) in ((16, "−0.5"), (262, "0"), (508, "0.5")) {
    ln((x, 16), (x, 24), stroke: st(ink, 1pt))
    ln((x, 420), (x, 412), stroke: st(ink, 1pt))
    txt(x, 433, lab, size: 12pt)
  }
  for (y, lab) in ((104, "0.1"), (221, "0"), (336, "−0.1")) {
    ln((16, y), (24, y), stroke: st(ink, 1pt))
    ln((508, y), (500, y), stroke: st(ink, 1pt))
    txt(10, y, lab, size: 12pt, anchor: "east")
  }

  // 图例框
  rect(507, 16, 922, 153, fill: white, stroke: st(ink, 1.1pt))
  draw.line(P(523, 43), P(600, 43), stroke: st(ink, 2.4pt))
  txt(612, 43, [$exp(x) - (1 + x)$], size: 13pt, anchor: "west")
  draw.line(P(523, 87), P(600, 87), stroke: st(ink, 1.8pt, dash: (8pt, 4pt)))
  txt(612, 87, [$exp(x) - (1 + x + x^2)$], size: 13pt, anchor: "west")
  draw.line(P(523, 127), P(600, 127), stroke: st(ink, 1.8pt, dash: (2.5pt, 3pt)))
  txt(612, 127, [$exp(x) - (1 + x + x^2 \/ 2)$], size: 13pt, anchor: "west")
})
