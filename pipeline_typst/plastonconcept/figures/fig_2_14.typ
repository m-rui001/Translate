// =====================================================================
// 图 2.14 —— 不同加载速率下 Fe 与 Ta 均质形核的累计概率 Q 随归一化载荷变化
// 原图：figures/fig_2_14.png（471×751）
// (a) Fe：50/500/5000 µN/s；(b) Ta：50/500/5000 µN/s。
// 曲线为 MD 统计的 S 形累计概率拟合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 471
#let H = 751
#let wcm = 9.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 9pt, lang: "en")

#let c-cyan = rgb("#2ab5b0")
#let c-purp = rgb("#6a2a8a")
#let c-oran = rgb("#e07030")

#let panel(ytop, ybot, xlab-y, title, title-y, curves, legend-y) = {
  let x0 = 62
  let x1 = 432
  rect(x0, ytop, x1, ybot, fill: none, stroke: black + 1.3pt)
  let X(e) = x0 + e / 0.14 * (x1 - x0)
  let Y(v) = ybot - v * (ybot - ytop)
  for (k, lab) in ((0, "0.00"), (1, "0.02"), (2, "0.04"), (3, "0.06"), (4, "0.08"),
                   (5, "0.10"), (6, "0.12"), (7, "0.14")) {
    let xx = X(k * 0.02)
    draw.line(P(xx, ybot), P(xx, ybot - 6), stroke: black + 1.0pt)
    draw.line(P(xx, ytop), P(xx, ytop + 6), stroke: black + 1.0pt)
    txt(xx, ybot + 20, lab, size: 10pt)
  }
  for (k, lab) in ((0, "0.0"), (1, "0.2"), (2, "0.4"), (3, "0.6"), (4, "0.8"), (5, "1.0")) {
    let yy = Y(k * 0.2)
    draw.line(P(x0, yy), P(x0 + 7, yy), stroke: black + 1.0pt)
    draw.line(P(x1, yy), P(x1 - 7, yy), stroke: black + 1.0pt)
    txt(x0 - 7, yy, lab, size: 10pt, anchor: "east")
  }
  txt((x0 + x1) / 2, xlab-y, [归一化载荷 $P \/ (mu R^2)$], size: 11pt)
  txt(22, (ytop + ybot) / 2, [累积概率 $Q$], size: 10.5pt, rot: -90deg)
  txt(8, title-y, title, size: 13.5pt, anchor: "west")

  for (col, xm, k) in curves {
    let pts = ()
    for i in range(0, 141) {
      let e = i * 0.001
      let q = 1 / (1 + calc.exp(-k * (e - xm)))
      pts.push((X(e), Y(q)))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: col + 2.0pt)
  }
  for (i, item) in ((0, ("50µN/s", c-cyan)), (1, ("500µN/s", c-purp)), (2, ("5000µN/s", c-oran))) {
    let yy = legend-y + i * 16
    txt(126, yy, item.at(0), size: 10.5pt)
    draw.line(P(160, yy), P(198, yy), stroke: item.at(1) + 2.0pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  panel(64, 300, 338, [(a) Fe], 18,
        ((c-cyan, 0.124, 1500), (c-purp, 0.128, 1500), (c-oran, 0.132, 1500)), 68)
  panel(408, 675, 712, [(b) Ta], 362,
        ((c-cyan, 0.1045, 1500), (c-purp, 0.1068, 1520), (c-oran, 0.1090, 1500)), 412)
})
