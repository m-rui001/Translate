// =====================================================================
// 图 2.10 —— 零件（绿色）与支撑几何结构（蓝色）（FFF 设备成形包络）
// 原图：figures/fig2.10.jpg（510×465）
// 结构：细灰线立方体线框（成形包络），底网格灰色平台；左下角
//       绿色零件（带立筋与圆筒凸台），下方与圆筒内部为蓝色支撑。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 465
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let green = rgb("#3ac02a")
#let green2 = rgb("#2a901a")
#let green3 = rgb("#7ae06a")
#let blue = rgb("#3a5ac0")
#let blue2 = rgb("#2a3a90")
#let gridc = rgb("#5a5a5a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 成形包络线框（立方体）=================
  let wire = rgb("#8a8a8a")
  let lw = 0.8pt + wire
  // 底线框
  // 立方体顶点（轴测）
  // 顶面：左上(34,100)、右上(296,2)、右下(478,100)、左?(216,198) —— 实际上是长方体
  let tA = (36, 100)   // 左后上
  let tB = (298, 2)    // 右后上
  let tC = (478, 100)  // 右前上
  let tD = (216, 198)  // 左前上
  let bA = (36, 340)
  let bB = (298, 242)
  let bC = (478, 340)
  let bD = (216, 438)
  // 竖棱
  for (t, b) in ((tA, bA), (tB, bB), (tC, bC), (tD, bD)) {
    ln(t, b, stroke: lw)
  }
  // 顶面棱
  ln(tA, tB, stroke: lw)
  ln(tB, tC, stroke: lw)
  ln(tC, tD, stroke: lw)
  ln(tD, tA, stroke: lw)
  // 底面棱
  ln(bA, bB, stroke: lw)
  ln(bB, bC, stroke: lw)
  ln(bC, bD, stroke: lw)
  ln(bD, bA, stroke: lw)

  // ================= 底部网格平台 =================
  // 平台（平行四边形，覆盖底面并略大）
  let plA = (12, 356)
  let plB = (298, 236)
  let plC = (496, 360)
  let plD = (212, 452)
  pl((plA, plB, plC, plD), close: true, fill: rgb("#9a9a9a"), stroke: 0.8pt + rgb("#444444"))
  // 网格线（沿两个方向）
  for k in range(1, 14) {
    let t = k / 14
    ln((plA.at(0) + t * (plB.at(0) - plA.at(0)), plA.at(1) + t * (plB.at(1) - plA.at(1))),
      (plD.at(0) + t * (plC.at(0) - plD.at(0)), plD.at(1) + t * (plC.at(1) - plD.at(1))), stroke: st(gridc, 0.5pt))
    ln((plA.at(0) + t * (plD.at(0) - plA.at(0)), plA.at(1) + t * (plD.at(1) - plA.at(1))),
      (plB.at(0) + t * (plC.at(0) - plB.at(0)), plB.at(1) + t * (plC.at(1) - plB.at(1))), stroke: st(gridc, 0.5pt))
  }
  // 平台边缘厚度
  ln((plC.at(0), plC.at(1)), (plC.at(0), plC.at(1) + 8), stroke: 1.0pt + rgb("#444444"))
  ln((plD.at(0), plD.at(1)), (plD.at(0), plD.at(1) + 8), stroke: 1.0pt + rgb("#444444"))
  ln((plC.at(0), plC.at(1) + 8), (plD.at(0), plD.at(1) + 8), stroke: 1.0pt + rgb("#444444"))
  ln((plD.at(0), plD.at(1) + 8), (plA.at(0), plA.at(1) + 8), stroke: 1.0pt + rgb("#444444"))

  // ================= 绿色零件 =================
  // 竖立背板（带镂空）
  pl(((86, 268), (118, 254), (150, 270), (150, 356), (118, 372), (86, 356)), close: true, fill: green, stroke: 0.7pt + green2)
  // 背板侧面厚度
  pl(((86, 268), (78, 262), (110, 248), (118, 254)), close: true, fill: green3, stroke: 0.6pt + green2)
  pl(((78, 262), (78, 350), (86, 356), (86, 268)), close: true, fill: green2, stroke: 0.6pt + green2)
  // 背板内的镂空（白色/灰）
  draw.rect(P(94, 282), P(108, 318), fill: rgb("#f0f0f0"), stroke: 0.5pt + green2)
  // 加强肋（多根竖条）
  for k in range(4) {
    let x = 124 + k * 6
    draw.rect(P(x, 276), P(x + 4, 348), fill: green3, stroke: 0.4pt + green2)
  }
  // 顶部小方块
  pl(((104, 244), (134, 232), (152, 246), (122, 258)), close: true, fill: green3, stroke: 0.6pt + green2)
  // 水平圆筒（沿轴向朝右/前，绿色大圆）
  ell(206, 326, 46, 48, fill: green, stroke: 0.7pt + green2)
  // 圆筒侧面（左侧）
  pl(((206, 278), (160, 288), (160, 364), (206, 374)), close: true, fill: green3, stroke: 0.6pt + green2)
  // 圆筒端面内圈（蓝色支撑露出）
  ell(206, 326, 30, 32, fill: blue, stroke: 0.6pt + blue2)
  // 圆筒底部横向绿色底座
  pl(((96, 356), (160, 380), (240, 372), (240, 390), (160, 398), (96, 374)), close: true, fill: green, stroke: 0.6pt + green2)

  // ================= 蓝色支撑 =================
  // 零件下方支撑底座（多块）
  pl(((84, 374), (118, 390), (118, 408), (84, 392)), close: true, fill: blue, stroke: 0.6pt + blue2)
  draw.rect(P(118, 372), P(150, 404), fill: blue, stroke: 0.6pt + blue2)
  draw.rect(P(150, 364), P(196, 400), fill: blue, stroke: 0.6pt + blue2)
  // 圆筒内支撑（蓝色圆柱）
  draw.rect(P(186, 336), P(226, 390), fill: blue, stroke: 0.6pt + blue2)
  ell(206, 336, 20, 20, fill: rgb("#5a7ae0"), stroke: 0.5pt + blue2)
  ell(206, 390, 20, 20, fill: blue2, stroke: 0.5pt + blue2)
  // 圆筒底部支撑块
  draw.rect(P(200, 366), P(232, 400), fill: blue2, stroke: 0.6pt + blue2)
})
