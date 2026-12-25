// =====================================================================
// 图 26.3 —— f(x) = −√x：典型的 Legendre 函数
// 原图：figures/fig-26-3.png（388×351，R 风格绘图）
// 横轴 x ∈ [0, 4]，纵轴 f(x) ∈ [−2, 0]；粗实线为 −√x。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 388
#let H = 351
#let WCM = 9.5
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 坐标换算：x = 0 → 16，4 → 371；y = 0 → 57，每 1 为 110.5 像素
#let xpx(x) = 16 + 88.75 * x
#let ypx(v) = 57 - 110.5 * v

#let pts = {
  let out = ()
  for i in range(1, 201) {
    let x = 4 * i / 200
    out.push((xpx(x), ypx(-calc.sqrt(x))))
  }
  out
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 3.4pt))

  // 坐标框
  rect(16, 16, 371, 303, fill: none, stroke: st(ink, 1.1pt))

  // x 轴刻度与标签
  for (i, x) in (16, 104.75, 193.5, 282.25, 371).enumerate() {
    ln((x, 16), (x, 25), stroke: st(ink, 1pt))
    ln((x, 303), (x, 294), stroke: st(ink, 1pt))
    txt(x, 325, str(i), size: 11pt)
  }
  // y 轴刻度与标签
  for (y, lab) in ((57, "0"), (168, "−1"), (279, "−2")) {
    ln((16, y), (25, y), stroke: st(ink, 1pt))
    ln((371, y), (362, y), stroke: st(ink, 1pt))
    txt(10, y, lab, size: 11pt, anchor: "east")
  }

  // 图例框
  rect(218, 25, 368, 74, fill: white, stroke: st(ink, 1.1pt))
  draw.line(P(230, 50), P(290, 50), stroke: st(ink, 3.4pt))
  txt(302, 50, [$-sqrt(x)$], size: 13pt, anchor: "west")
})
