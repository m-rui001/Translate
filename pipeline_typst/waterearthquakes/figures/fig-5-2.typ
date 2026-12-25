// =====================================================================
// 图 5.2 —— 由于行星 P 引起的地球表面等势面的潮汐位移（幅度夸大）
// 原图：figures/fig-5-2.png（532×261）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 532
#let H = 261
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let O = (155, 130)
  let R = 108
  let Ppos = (505, 130)
  let N = (248, 28)

  // 潮汐位移箭头（沿地球表面法向外指，幅度夸大）
  for k in range(24) {
    let a = k * 15deg
    let ca = calc.cos(a)
    let sa = calc.sin(a)
    let p1 = (O.at(0) + (R + 4) * ca, O.at(1) + (R + 4) * sa)
    let p2 = (O.at(0) + (R + 24) * ca, O.at(1) + (R + 24) * sa)
    arr(p1, p2, col: dblue, t: 0.8pt, scale: 0.32)
  }

  // 地球圆
  circle(O.at(0), O.at(1), R, fill: white, stroke: st(ink, 1.1pt))

  // 自转轴（红色倾斜线）
  ln((190, 8), (122, 254), stroke: st(dred, 1.3pt))
  txt(202, 24, [$omega$], size: fs + 1pt, fill: dred)

  // 几何线 O-N、N-P 与 O-P
  ln(O, N, stroke: st(ink, 0.9pt))
  ln(N, Ppos, stroke: st(ink, 0.9pt))
  ln((O.at(0), O.at(1)), Ppos, stroke: st(lgray, 0.7pt, dash: (2pt, 2pt)))

  // 角 α
  let arc = ()
  for k in range(13) {
    let a = -0.85 + k * 0.85 / 12
    arc.push((O.at(0) + 38 * calc.cos(a), O.at(1) + 38 * calc.sin(a)))
  }
  pl(arc, stroke: st(ink, 0.9pt))
  txt(196, 110, [$alpha$], size: fs + 1pt)

  // 点与标注
  circle(O.at(0), O.at(1), 2.5, fill: ink, stroke: none)
  txt(140, 118, [$O$], size: fs + 1pt)
  circle(N.at(0), N.at(1), 2.5, fill: ink, stroke: none)
  txt(258, 16, [$N$], size: fs + 1pt)
  circle(Ppos.at(0), Ppos.at(1), 3, fill: ink, stroke: none)
  txt(517, 118, [$P$], size: fs + 1pt)
  txt(402, 62, [$s$], size: fs + 1pt)

  // 底部 a（地球半径）与 R（地心到行星距离）标尺
  ln((50, 246), (505, 246), stroke: st(lgray, 0.6pt, dash: (2pt, 2pt)))
  arr((50, 246), (155, 246), col: ink, t: 0.9pt, scale: 0.4, both: true)
  txt(102, 234, [$a$], size: fs + 1pt)
  arr((155, 246), (505, 246), col: ink, t: 0.9pt, scale: 0.4, both: true)
  txt(330, 234, [$R$], size: fs + 1pt)
})
