// =====================================================================
// 图 2.9 —— 放置在 FFF 设备 Ultimaker 2 成形包络中的零件
// 原图：figures/fig2.9.jpg（510×496）
// 结构：细灰线立方体（成形包络），底面为灰色网格；左下放置单个
//       灰色零件（方形法兰 + 圆筒），底部投影为蓝色（示意与平台
//       的接触/阴影）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 496
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let gc = rgb("#b0b0b0")
#let gc2 = rgb("#7a7a7a")
#let gc3 = rgb("#d0d0d0")
#let gc4 = rgb("#5a5a5a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 包络线框 =================
  let w = 0.8pt + rgb("#7a7a7a")
  let tA = (30, 100)
  let tB = (262, 4)
  let tC = (486, 100)
  let tD = (252, 196)
  let bA = (30, 362)
  let bB = (262, 266)
  let bC = (486, 362)
  let bD = (252, 458)
  // 后棱先画
  ln(tB, bB, stroke: w)
  // 底框与侧棱
  for (t, b) in ((tA, bA), (tC, bC), (tD, bD)) { ln(t, b, stroke: w) }
  ln(tA, tB, stroke: w); ln(tB, tC, stroke: w); ln(tC, tD, stroke: w); ln(tD, tA, stroke: w)
  ln(bA, bB, stroke: w); ln(bB, bC, stroke: w); ln(bC, bD, stroke: w); ln(bD, bA, stroke: w)

  // ================= 平台网格 =================
  let plA = (8, 372)
  let plB = (252, 268)
  let plC = (500, 372)
  let plD = (244, 474)
  pl((plA, plB, plC, plD), close: true, fill: rgb("#a8a8a8"), stroke: 0.9pt + rgb("#444444"))
  for k in range(1, 22) {
    let t = k / 22
    ln((plA.at(0) + t * (plB.at(0) - plA.at(0)), plA.at(1) + t * (plB.at(1) - plA.at(1))),
      (plD.at(0) + t * (plC.at(0) - plD.at(0)), plD.at(1) + t * (plC.at(1) - plD.at(1))), stroke: st(rgb("#5a5a5a"), 0.45pt))
    ln((plA.at(0) + t * (plD.at(0) - plA.at(0)), plA.at(1) + t * (plD.at(1) - plA.at(1))),
      (plB.at(0) + t * (plC.at(0) - plB.at(0)), plB.at(1) + t * (plC.at(1) - plB.at(1))), stroke: st(rgb("#5a5a5a"), 0.45pt))
  }
  // 平台厚度
  ln((plC.at(0), plC.at(1)), (plC.at(0), plC.at(1) + 8), stroke: 1.0pt + rgb("#444444"))
  ln((plD.at(0), plD.at(1)), (plD.at(0), plD.at(1) + 8), stroke: 1.0pt + rgb("#444444"))
  ln((plC.at(0), plC.at(1) + 8), (plD.at(0), plD.at(1) + 8), stroke: 1.0pt + rgb("#444444"))

  // ================= 蓝色接触/阴影区 =================
  pl(((140, 386), (240, 366), (300, 404), (196, 428)), close: true, fill: rgb("#3a6ac8").transparentize(25%), stroke: st(rgb("#2a5aa8"), 0.7pt))

  // ================= 零件 =================
  // 方形法兰（立式，朝右前）
  pl(((112, 278), (168, 266), (168, 342), (112, 354)), close: true, fill: gc, stroke: 0.7pt + gc2)
  // 法兰厚度侧面
  pl(((168, 266), (182, 258), (182, 334), (168, 342)), close: true, fill: gc2, stroke: 0.6pt + gc4)
  // 法兰内侧凹槽
  draw.rect(P(122, 288), P(158, 330), fill: gc3, stroke: 0.6pt + gc2)
  // 圆筒（斜向朝前右）
  // 圆筒侧面
  pl(((168, 284), (220, 292), (244, 340), (244, 360), (168, 344)), close: true, fill: gc, stroke: 0.7pt + gc2)
  // 圆筒端面（大圆）
  ell(226, 344, 52, 54, fill: gc3, stroke: 0.8pt + gc2)
  ell(226, 346, 40, 42, fill: gc, stroke: 0.6pt + gc2)
  ell(226, 348, 30, 32, fill: rgb("#9a9a9a"), stroke: 0.5pt + gc2)
  // 圆筒高光
  ell(210, 310, 14, 26, fill: rgb("#e0e0e0"), stroke: none)
  // 法兰与圆筒连接过渡
  pl(((168, 288), (196, 292), (204, 340), (168, 344)), close: true, fill: gc3, stroke: 0.5pt + gc2)
  // 法兰上的小凸块（方形）
  draw.rect(P(104, 262), P(118, 282), fill: gc2, stroke: 0.6pt + gc4)
})
