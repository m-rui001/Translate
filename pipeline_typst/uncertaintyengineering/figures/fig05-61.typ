// =====================================================================
// 图 5.61 —— (a) 轴向载荷 F_x,max 与模态位移 q1 的载荷—位移曲线族；
//             (b) 轴向载荷概率密度（被动/主动两组）
// 原图：figures/fig05-61.png（903×433）
// 说明：曲线族与分布按原图形态/峰值近似重建。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 903
#let H = 433
#let wcm = 14.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 载荷—位移曲线族 ============
  let XQ(q) = 130 + q / 0.65 * 356
  let YQ(F) = 340 - F / 4000 * 310
  draw.line(P(130, 340), P(494, 340), stroke: st(1pt, black))
  draw.line(P(130, 340), P(130, 18), stroke: st(1pt, black))
  for q in (0, 0.2, 0.4, 0.6) {
    draw.line(P(XQ(q), 340), P(XQ(q), 349), stroke: st(0.8pt, black))
    txt(XQ(q), 372, if q == 0 { "0" } else { str(q) }, size: 13pt)
  }
  for F in (0, 2000, 4000) {
    draw.line(P(130, YQ(F)), P(121, YQ(F)), stroke: st(0.8pt, black))
    txt(94, YQ(F), str(F), size: 13pt)
  }
  draw.content(P(312, 398), text(size: 12.5pt, style: "italic")[模态位移 $q_1$（mm）], anchor: "center", padding: 0pt)
  draw.content(P(28, 180), text(size: 12.5pt, style: "italic", rotate(-90deg, reflow: true)[轴向载荷 $F_("x,max")$（N）]), anchor: "center", padding: 0pt)

  // 曲线族：多条灰色加载曲线（从 (0.02, 550) 起，指数趋近不同平台）
  for k in range(14) {
    let plateau = 2950 + k * 55 - (if k < 3 { 160 - k * 40 } else { 0 })
    let pts = ()
    for i in range(0, 160) {
      let q = 0.015 + i * 0.004
      if q > 0.62 { break }
      let F = 550 + (plateau - 550) * (1 - calc.exp(-(q - 0.015) / (0.09 + 0.012 * k)))
      pts.push(P(XQ(q), YQ(F)))
    }
    draw.line(..pts, stroke: st(0.5pt, rgb("#8a8a8a")))
  }
  // 顶部黑色粗线（约 3400 N 平台）
  draw.line(P(XQ(0.0), YQ(3350)), P(XQ(0.6), YQ(3380)), stroke: st(3pt, black))
  for k in range(8) {
    let pts = ()
    for i in range(0, 60) {
      let q = 0.012 + i * 0.002
      if q > 0.13 { break }
      let F = 600 + 2760 * (1 - calc.exp(-(q - 0.012) / 0.012))
      pts.push(P(XQ(q), YQ(F)))
    }
    draw.line(..pts, stroke: st(0.6pt, black))
  }
  // q1,max 竖虚线
  draw.line(P(XQ(0.5), 340), P(XQ(0.5), 28), stroke: (paint: black, thickness: 0.8pt, dash: (7pt, 4pt)))
  draw.content(P(XQ(0.5) - 6, 16), text(size: 13pt)[$q_(1,"max")$], anchor: "center", padding: 0pt)
  txt(312, 424, [(a)], size: 12pt)

  // ============ (b) 概率密度 ============
  let XF(F) = 600 + (F - 2500) / 1000 * 270
  let YP(p) = 340 - p / 0.02 * 310
  draw.line(P(600, 340), P(878, 340), stroke: st(1pt, black))
  draw.line(P(600, 340), P(600, 18), stroke: st(1pt, black))
  for F in (2500, 3000, 3500) {
    draw.line(P(XF(F), 340), P(XF(F), 349), stroke: st(0.8pt, black))
    txt(XF(F), 372, str(F), size: 13pt)
  }
  for p in (0, 0.01, 0.02) {
    draw.line(P(600, YP(p)), P(591, YP(p)), stroke: st(0.8pt, black))
    txt(572, YP(p), if p == 0 { "0" } else if p == 0.01 { "0.01" } else { "0.02" }, size: 13pt)
  }
  draw.content(P(750, 398), text(size: 12.5pt, style: "italic")[轴向载荷 $F_("x,max")$（N）], anchor: "center", padding: 0pt)
  draw.content(P(522, 180), text(size: 12.5pt, style: "italic", rotate(-90deg, reflow: true)[概率密度 $p(F_("x,max"))$]), anchor: "center", padding: 0pt)

  // 灰色阴影区间（被动）
  draw.rect(P(XF(2580), 40), P(XF(2950), 340), fill: rgb("#f2f2f2"), stroke: none)
  for F in (2580, 2950) {
    draw.line(P(XF(F), 40), P(XF(F), 340), stroke: (paint: black, thickness: 0.6pt, dash: (3pt, 3pt)))
  }
  // 被动直方图（浅灰柱）
  let bins-p = ((2600, 2670, 0.0018), (2670, 2720, 0.0028), (2720, 2770, 0.0032), (2770, 2820, 0.0030),
    (2820, 2870, 0.0032), (2870, 2920, 0.0020), (2920, 2970, 0.0012), (2970, 3020, 0.0004))
  for (a, b, h) in bins-p {
    draw.rect(P(XF(a), YP(h)), P(XF(b) - 0.5, 340), fill: none, stroke: st(0.5pt, rgb("#888888")))
  }
  // 被动密度曲线
  let cp = ()
  for i in range(0, 100) {
    let F = 2520 + i * 6.2
    let h = 0.0031 * calc.exp(-0.5 * ((F - 2750) / 95) * ((F - 2750) / 95))
    cp.push(P(XF(F), YP(h)))
  }
  draw.line(..cp, stroke: st(0.8pt, rgb("#777777")))

  // 主动直方图（黑柱，窄峰 3350~3450）
  let bins-a = ((3320, 3360, 0.0025), (3360, 3390, 0.0075), (3390, 3420, 0.010), (3420, 3450, 0.0048), (3450, 3480, 0.0022))
  for (a, b, h) in bins-a {
    draw.rect(P(XF(a), YP(h)), P(XF(b) - 0.5, 340), fill: white, stroke: st(0.7pt, black))
  }
  // 主动密度曲线（黑色窄峰）
  let ca = ()
  for i in range(0, 120) {
    let F = 3280 + i * 2.5
    let h = 0.0155 * calc.exp(-0.5 * ((F - 3405) / 28) * ((F - 3405) / 28))
    ca.push(P(XF(F), YP(h)))
  }
  draw.line(..ca, stroke: st(1pt, black))
  // 均值/区间竖线
  for F in (2680, 2880, 3360, 3445) {
    draw.line(P(XF(F), 34), P(XF(F), 340), stroke: (paint: black, thickness: 0.5pt, dash: (2pt, 2pt)))
  }
  // 标注
  draw.content(P(XF(2680) - 4, 16), text(size: 13pt)[$Sigma_(F_("x,max"),p)$], anchor: "center", padding: 0pt)
  draw.content(P(XF(3360) + 14, 16), text(size: 13pt)[$Sigma_(F_("x,max"),a)$], anchor: "center", padding: 0pt)
  draw.content(P(XF(2790), YP(0.0135)), text(size: 13pt)[$R_(F_("x,max"),p)$], anchor: "center", padding: 0pt)
  // 主动峰值标注上移，避免压在黑色峰线上
  draw.content(P(XF(3335), YP(0.0188)), text(size: 13pt)[$R_(F_("x,max"),a)$], anchor: "center", padding: 0pt)
  txt(750, 424, [(b)], size: 12pt)
})
