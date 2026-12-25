// =====================================================================
// 图 2.12 —— FFF 设备成形包络的切片（建造材料绿色，支撑材料蓝色）
// 原图：figures/fig2.12.jpg（409×461）
// 结构：白底；绿色细轮廓线呈“花瓶/人脸侧面”形（左右两条竖曲线+底部
//       折线），轮廓内部为斜向剖面线；黑色细线表示零件截面的内外轮廓
//       （中央圆环、下方两个圆孔）、顶部/底部的黑色水平支撑线；底部
//       左侧绿色斜线填充。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 409
#let H = 461
#let kit = kit(W, H, wcm: 10.5)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 10.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let green = rgb("#3a8a3a")

// 沿曲线生成“绿色带状轮廓”（用双线 + 内部短斜线近似）
#let greenband(pts, w: 6) = {
  // 画双线
  pl(pts, stroke: st(green, 1.2pt))
  // 内部短斜线（剖面线）
  for i in range(1, pts.len() - 1) {
    let a = pts.at(i - 1)
    let b = pts.at(i)
    let c = pts.at(i + 1)
    let dx = c.at(0) - a.at(0)
    let dy = c.at(1) - a.at(1)
    let L = calc.sqrt(dx * dx + dy * dy)
    if L > 0.1 {
      let nx = -dy / L * (w / 2)
      let ny = dx / L * (w / 2)
      ln((b.at(0) - nx, b.at(1) - ny), (b.at(0) + nx, b.at(1) + ny), stroke: st(green, 0.5pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 绿色外轮廓（左侧曲线）=================
  let leftCurve = (
    (164, 8), (150, 20), (138, 44), (128, 76), (120, 110), (116, 140),
    (114, 168), (116, 194), (122, 214), (130, 228), (140, 238), (140, 250),
    (132, 270), (124, 296), (122, 326), (124, 356), (128, 384), (134, 406),
    (138, 420), (138, 434), (120, 436), (88, 436), (76, 440),
  )
  greenband(leftCurve, w: 7)
  // 右侧曲线
  let rightCurve = (
    (306, 20), (318, 36), (330, 60), (338, 92), (340, 122), (338, 152),
    (332, 180), (320, 204), (302, 222), (288, 232), (288, 246), (296, 266),
    (304, 292), (304, 322), (298, 352), (290, 380), (284, 404), (282, 424),
    (300, 428), (336, 430), (356, 436), (360, 444),
  )
  greenband(rightCurve, w: 7)
  // 左侧底部折线
  pl(((76, 440), (76, 414), (118, 414), (118, 434)), stroke: st(green, 1.2pt))
  // 右侧底部折线
  pl(((360, 444), (360, 410), (326, 410), (326, 434)), stroke: st(green, 1.2pt))
  // 底部斜线填充（左侧）
  for k in range(0, 7) {
    ln((78 + k * 5, 438), (82 + k * 5, 418), stroke: st(green, 0.5pt))
  }
  // 右侧底部填充
  for k in range(0, 7) {
    ln((330 + k * 5, 432), (334 + k * 5, 412), stroke: st(green, 0.5pt))
  }

  // ================= 黑色内轮廓（零件截面）=================
  let bc = rgb("#333333")
  // 中央圆环（多个同心圆环/虚线）
  circle(196, 96, 44, fill: none, stroke: st(bc, 1.0pt))
  circle(196, 96, 36, fill: none, stroke: st(bc, 0.8pt))
  circle(196, 96, 26, fill: none, stroke: st(bc, 0.9pt))
  circle(196, 96, 18, fill: none, stroke: st(bc, 0.8pt))
  // 圆环上方缺口/外框
  pl(((172, 58), (188, 46), (206, 42), (224, 46), (246, 60), (262, 80)), stroke: st(bc, 0.9pt))
  // 左侧外弧
  pl(((164, 22), (150, 50), (142, 84), (140, 120), (146, 154), (160, 176), (178, 186)), stroke: st(bc, 0.9pt))
  // 右侧外弧
  pl(((250, 60), (272, 72), (292, 92), (300, 120), (300, 148), (286, 170), (268, 184)), stroke: st(bc, 0.9pt))
  // 中央小缺口标记（圆心处小十字）
  ln((192, 96), (200, 96), stroke: st(bc, 0.7pt))
  ln((196, 92), (196, 100), stroke: st(bc, 0.7pt))

  // 中下部两个小圆（内部支撑/特征）
  circle(182, 274, 16, fill: none, stroke: st(bc, 1.0pt))
  circle(210, 268, 18, fill: none, stroke: st(bc, 1.0pt))
  pl(((196, 258), (202, 252), (210, 250), (220, 256)), stroke: st(bc, 0.8pt))
  pl(((168, 270), (160, 280), (166, 288)), stroke: st(bc, 0.8pt))

  // 底部水平轮廓线（黑色）
  pl(((18, 398), (50, 398), (50, 390), (100, 390), (100, 398), (126, 398)), stroke: st(bc, 1.0pt))
  pl(((264, 396), (300, 396), (300, 388), (352, 388), (352, 396), (386, 396)), stroke: st(bc, 1.0pt))
  // 底部内侧斜线（蓝/黑）
  for k in range(0, 9) {
    ln((66 + k * 7, 402), (70 + k * 7, 392), stroke: st(rgb("#3a8a9a"), 0.5pt))
  }
  for k in range(0, 9) {
    ln((272 + k * 8, 400), (276 + k * 8, 390), stroke: st(rgb("#3a8a9a"), 0.5pt))
  }
  // 底部中间水平线
  pl(((176, 398), (210, 398), (210, 392), (256, 392)), stroke: st(bc, 0.9pt))
  ln((18, 402), (60, 402), stroke: st(bc, 0.8pt))
  ln((350, 402), (392, 402), stroke: st(bc, 0.8pt))
})
