// =====================================================================
// 图 3.54 —— 1-癸烯加氢/异构化动力学、参数灵敏度与结构可辨识性分析（a–g）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_54.png（1015×1172 px）
//
// 子图：
//   (a)(b) 1-癸烯与异构癸烯浓度随时间变化（HYD 与 ISO 条件对比）；
//   (c)(d) 归一化灵敏度随时间的响应（对数纵轴，8 条曲线）；
//   (e)    条件数 κ_j 随时间变化（对数纵轴，含 10^7 虚线阈值）；
//   (f)    FIM 的秩 Rank(FIM) 阶梯曲线；
//   (g)    θ_ISO 各参数敏感（黑）/不敏感（白）时间段条形图。
// 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 1015 : 1172，宽 20 cm
#let u = 20 / 1015
#set page(width: 20cm, height: 1172 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板与线型
#let c-ink  = rgb("#221F20") // 轴线、文字、黑曲线
#let c-gray = rgb("#6D6E70") // 灰曲线
#let c-red  = rgb("#ED1C24") // 红色曲线
#let c-cyan = rgb("#0EAEE5") // 青色曲线
#let c-dash-gray = rgb("#8A8A8C")
#let lw-axis = stroke(paint: c-ink, thickness: 0.9pt)
#let lw-tick = stroke(paint: c-ink, thickness: 0.7pt)
#let lw-curve = stroke(paint: c-ink, thickness: 1.1pt)
#let lw-gray = stroke(paint: c-gray, thickness: 1.1pt)
#let lw-cyan = stroke(paint: c-cyan, thickness: 1.1pt)
#let lw-dash = (col) => stroke(paint: col, thickness: 1.1pt, dash: (5pt, 3.5pt))

// 折线（像素坐标）
#let poly(pts, st) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)

// 面板边框
#let frame(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y0), stroke: lw-axis)
  draw.line(P(x0, y1), P(x1, y1), stroke: lw-axis)
  draw.line(P(x0, y0), P(x0, y1), stroke: lw-axis)
  draw.line(P(x1, y0), P(x1, y1), stroke: lw-axis)
}

// 面板字母圆标
#let tag(cx, cy, letter) = {
  draw.circle(P(cx, cy), radius: 15 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.content(P(cx, cy + 1), text(size: 13pt, style: "italic", weight: "bold", fill: c-ink, letter), anchor: "center")
}

// 圆角图例框（白色底，遮住下方曲线）
#let legend-box(x0, y0, x1, y1, r: 6) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: none)
  draw.line(P(x0 + r, y0), P(x1 - r, y0), stroke: lw-tick)
  draw.line(P(x0 + r, y1), P(x1 - r, y1), stroke: lw-tick)
  draw.line(P(x0, y0 + r), P(x0, y1 - r), stroke: lw-tick)
  draw.line(P(x1, y0 + r), P(x1, y1 - r), stroke: lw-tick)
  draw.arc(P(x0 + r, y0 + r), start: 90deg, stop: 180deg, radius: (r * u, r * u), stroke: lw-tick)
  draw.arc(P(x1 - r, y0 + r), start: 0deg, stop: 90deg, radius: (r * u, r * u), stroke: lw-tick)
  draw.arc(P(x1 - r, y1 - r), start: 270deg, stop: 360deg, radius: (r * u, r * u), stroke: lw-tick)
  draw.arc(P(x0 + r, y1 - r), start: 180deg, stop: 270deg, radius: (r * u, r * u), stroke: lw-tick)
}

// 刻度辅助
#let tk-x(x, ybot, len: 5) = draw.line(P(x, ybot), P(x, ybot - len), stroke: lw-tick)
#let tk-y(xleft, y, len: 5) = draw.line(P(xleft, y), P(xleft + len, y), stroke: lw-tick)

// 图例中的线型示例
#let leg-line(x0, x1, y, st) = draw.line(P(x0, y), P(x1, y), stroke: st)

#let a_red = ((71.0, 301.0), (72.0, 266.0), (73.0, 219.0), (74.0, 172.0), (75.0, 149.0), (76.0, 129.5), (77.0, 114.5), (78.0, 102.5), (79.0, 93.5), (80.0, 87.0), (81.0, 82.0), (82.0, 78.5), (83.0, 75.5), (84.0, 73.0), (85.0, 71.5), (86.0, 70.5), (87.0, 69.0), (88.0, 68.5), (89.0, 68.0), (90.0, 67.5), (91.0, 67.0), (93.0, 66.5), (95.0, 66.0), (100.0, 66.0), (308.0, 65.9))
#let a_black = ((71.0, 65.9), (72.0, 120.0), (73.0, 160.0), (74.0, 187.0), (75.0, 217.0), (76.0, 236.0), (77.0, 250.5), (78.0, 262.0), (79.0, 271.0), (80.0, 278.0), (81.0, 283.0), (82.0, 286.5), (83.0, 289.0), (84.0, 291.5), (85.0, 293.5), (87.0, 295.5), (89.0, 297.0), (91.0, 298.0), (95.0, 298.5), (100.0, 299.0), (105.0, 299.5), (308.0, 300.0))
#let b_red = ((407.0, 288.0), (422.8, 269.7), (438.6, 252.9), (454.4, 237.2), (470.2, 223.6), (486.0, 210.7), (501.8, 199.4), (517.6, 189.1), (533.4, 179.5), (549.2, 170.6), (565.0, 162.7), (580.8, 155.3), (596.6, 148.5), (612.4, 142.5), (628.2, 136.8), (644.0, 130.5))
#let b_black = ((407.0, 76.0), (422.8, 95.4), (438.6, 112.8), (454.4, 127.5), (470.2, 141.9), (486.0, 154.6), (501.8, 165.6), (517.6, 175.0), (533.4, 184.3), (549.2, 194.0), (565.0, 202.6), (580.8, 209.9), (596.6, 216.8), (612.4, 223.2), (628.2, 227.8), (644.0, 231.0))
#let c_kiso = ((71.0, 591.1), (76.6, 468.4), (82.1, 443.8), (87.7, 495.8), (93.3, 531.3), (98.9, 564.0), (104.4, 594.6), (110.0, 613.0), (115.6, 629.7), (121.1, 644.4), (126.7, 656.6), (132.3, 665.8), (137.8, 671.7), (143.4, 673.7))
#let c_eiso = ((71.0, 591.1), (76.0, 485.3), (80.9, 451.5), (85.9, 470.8), (90.9, 524.3), (95.8, 548.6), (100.8, 579.6), (105.7, 602.4), (110.7, 620.6), (115.7, 637.4), (120.6, 652.0), (125.6, 663.5), (130.6, 671.0), (135.5, 673.7))
#let c_kI = ((71.0, 591.1), (76.3, 474.8), (81.5, 445.7), (86.8, 482.5), (92.1, 526.7), (97.3, 554.6), (102.6, 587.8), (107.9, 607.6), (113.1, 625.2), (118.4, 641.0), (123.7, 654.4), (128.9, 664.7), (134.2, 671.4), (139.5, 673.7))
#let c_kII = ((71.0, 591.1), (75.7, 497.6), (80.3, 459.4), (85.0, 465.0), (89.6, 522.6), (94.3, 545.5), (99.0, 571.5), (103.6, 597.0), (108.3, 615.1), (112.9, 632.1), (117.6, 647.3), (122.2, 659.9), (126.9, 669.0), (131.6, 673.7))
#let c_kIII = ((71.0, 591.1), (75.3, 512.0), (79.5, 468.9), (83.8, 467.9), (88.0, 517.0), (92.3, 541.4), (96.5, 561.1), (100.8, 585.2), (105.0, 605.6), (109.3, 622.9), (113.5, 639.0), (117.8, 653.2), (122.0, 664.9), (126.3, 673.7))
#let c_kcat1 = ((71.0, 591.1), (74.8, 530.3), (78.7, 487.5), (82.5, 483.2), (86.4, 507.4), (90.2, 542.3), (94.1, 558.6), (97.9, 576.6), (101.8, 596.2), (105.6, 613.9), (109.5, 630.4), (113.3, 646.0), (117.2, 660.5), (121.0, 673.7))
#let c_kcat2 = ((71.0, 591.1), (74.1, 569.9), (77.3, 547.8), (80.4, 542.0), (83.6, 542.5), (86.7, 562.1), (89.8, 581.1), (93.0, 590.7), (96.1, 599.8), (99.3, 609.7), (102.4, 620.2), (105.5, 634.0), (108.7, 652.2), (111.8, 673.7))
#let c_nco = ((71.0, 591.1), (73.7, 590.4), (76.5, 589.5), (79.2, 589.2), (81.9, 589.3), (84.7, 590.8), (87.4, 606.3), (90.1, 614.5), (92.9, 619.7), (95.6, 624.6), (98.3, 629.4), (101.1, 634.0), (103.8, 642.0), (106.5, 673.7))
#let d_nco = ((407.0, 555.7), (425.2, 504.7), (443.5, 482.0), (461.7, 468.2), (479.9, 458.2), (498.2, 450.4), (516.4, 444.1), (534.6, 439.7), (552.8, 436.4), (571.1, 433.8), (589.3, 431.8), (607.5, 430.1), (625.8, 428.8), (644.0, 427.9))
#let d_kcat2 = ((407.0, 563.6), (425.2, 518.7), (443.5, 496.9), (461.7, 485.5), (479.9, 478.9), (498.2, 474.5), (516.4, 471.8), (534.6, 469.9), (552.8, 468.3), (571.1, 467.0), (589.3, 465.7), (607.5, 464.7), (625.8, 463.8), (644.0, 463.3))
#let d_kcat1 = ((407.0, 551.8), (425.2, 504.9), (443.5, 485.3), (461.7, 475.4), (479.9, 470.2), (498.2, 467.0), (516.4, 464.9), (534.6, 463.3), (552.8, 462.1), (571.1, 461.0), (589.3, 460.0), (607.5, 459.2), (625.8, 458.6), (644.0, 458.2))
#let d_kIII = ((407.0, 536.1), (425.2, 500.9), (443.5, 487.0), (461.7, 480.8), (479.9, 478.5), (498.2, 477.1), (516.4, 476.1), (534.6, 475.3), (552.8, 474.7), (571.1, 474.2), (589.3, 473.8), (607.5, 473.5), (625.8, 473.2), (644.0, 473.1))
#let d_kII = ((407.0, 545.9), (425.2, 512.7), (443.5, 499.7), (461.7, 494.2), (479.9, 491.6), (498.2, 490.1), (516.4, 489.2), (534.6, 488.5), (552.8, 488.1), (571.1, 487.8), (589.3, 487.6), (607.5, 487.4), (625.8, 487.3), (644.0, 487.3))
#let d_kI = ((407.0, 530.2), (425.2, 498.9), (443.5, 489.0), (461.7, 485.3), (479.9, 483.4), (498.2, 482.2), (516.4, 481.5), (534.6, 480.9), (552.8, 480.6), (571.1, 480.3), (589.3, 480.1), (607.5, 480.0), (625.8, 479.9), (644.0, 479.8))
#let d_eiso = ((407.0, 547.9), (425.2, 508.8), (443.5, 489.2), (461.7, 478.9), (479.9, 474.2), (498.2, 471.3), (516.4, 469.3), (534.6, 467.7), (552.8, 466.8), (571.1, 466.3), (589.3, 465.9), (607.5, 465.5), (625.8, 465.3), (644.0, 465.3))
#let d_kiso = ((407.0, 526.2), (425.2, 493.0), (443.5, 479.9), (461.7, 473.1), (479.9, 469.5), (498.2, 467.3), (516.4, 466.0), (534.6, 465.1), (552.8, 464.5), (571.1, 464.0), (589.3, 463.6), (607.5, 463.2), (625.8, 463.0), (644.0, 462.9))
#let e_A = ((753.0, 61.6), (755.9, 62.6), (758.7, 92.4), (761.6, 118.0), (764.4, 127.4), (767.3, 130.1), (770.1, 131.2), (773.0, 131.5), (775.8, 131.4), (778.7, 131.0), (781.5, 130.5), (784.4, 129.6), (787.2, 127.9), (790.1, 124.6), (792.9, 117.2), (795.8, 102.9), (798.6, 82.2), (801.5, 60.4))
#let e_B = ((753.0, 111.4), (766.9, 156.1), (780.9, 155.4), (794.8, 153.6), (808.8, 147.7), (822.7, 138.3), (836.6, 128.1), (850.6, 118.7), (864.5, 109.1), (878.5, 95.7), (892.4, 74.1), (906.4, 76.2), (920.3, 99.6), (934.2, 109.9), (948.2, 115.5), (962.1, 119.5), (976.1, 122.9), (990.0, 125.6))
#let e_C = ((753.0, 182.5), (766.9, 204.1), (780.9, 187.9), (794.8, 176.6), (808.8, 175.5), (822.7, 181.2), (836.6, 181.3), (850.6, 182.0), (864.5, 182.5), (878.5, 182.5), (892.4, 182.5), (906.4, 182.5), (920.3, 182.5), (934.2, 182.5), (948.2, 182.5), (962.1, 182.5), (976.1, 182.5), (990.0, 182.5))
#let e_D = ((753.0, 193.2), (766.9, 223.6), (780.9, 226.3), (794.8, 213.3), (808.8, 206.2), (822.7, 221.0), (836.6, 220.2), (850.6, 214.3), (864.5, 212.0), (878.5, 210.8), (892.4, 209.9), (906.4, 209.6), (920.3, 209.3), (934.2, 209.0), (948.2, 208.8), (962.1, 208.7), (976.1, 208.6), (990.0, 208.6))
#let e_E = ((753.0, 220.4), (766.9, 241.2), (780.9, 234.2), (794.8, 236.8), (808.8, 241.9), (822.7, 247.6), (836.6, 247.7), (850.6, 247.6), (864.5, 247.3), (878.5, 246.9), (892.4, 246.5), (906.4, 246.1), (920.3, 245.8), (934.2, 245.6), (948.2, 245.3), (962.1, 245.0), (976.1, 244.8), (990.0, 244.6))
#let e_F = ((753.0, 254.8), (766.9, 267.6), (780.9, 238.8), (794.8, 234.4), (808.8, 246.7), (822.7, 248.9), (836.6, 248.9), (850.6, 248.8), (864.5, 248.5), (878.5, 248.0), (892.4, 247.5), (906.4, 247.1), (920.3, 246.7), (934.2, 246.4), (948.2, 246.1), (962.1, 245.8), (976.1, 245.6), (990.0, 245.3))

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(1015, 1172), fill: white, stroke: none)

  // ===================================================================
  // (a) T = 105 °C, 0 bar CO：1-癸烯 → 异构癸烯
  // ===================================================================
  {
    frame(71, 64, 308, 301)
    // x 轴刻度（主 0/30/60/90，次 15/45/75）
    for i in range(0, 7) {
      let t = i * 15
      tk-x(71 + t / 90 * 237, 301, len: if calc.even(i) { 6 } else { 3 })
    }
    for t in (0, 30, 60, 90) {
      draw.content(P(71 + t / 90 * 237, 340), text(size: 9pt, fill: c-ink, str(t)), anchor: "center")
    }
    // y 轴刻度 0.0 ~ 1.0
    for i in range(0, 11) {
      let c = i / 10
      tk-y(71, 301 - c * 237, len: if calc.even(i) { 6 } else { 3 })
    }
    for c in ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0") {
      let cv = float(c)
      draw.content(P(63, 301 - cv * 237 + 1), text(size: 9pt, fill: c-ink)[#c], anchor: "east")
    }
    // 曲线
    poly(a_red, stroke(paint: c-red, thickness: 1.4pt))
    poly(a_black, stroke(paint: c-ink, thickness: 1.4pt))
    // 图例
    legend-box(172, 77, 299, 125)
    leg-line(183, 213, 93, stroke(paint: c-ink, thickness: 1.3pt))
    draw.content(P(222, 93), text(size: 8.5pt, fill: c-ink)[1-decene], anchor: "west")
    leg-line(183, 213, 112, stroke(paint: c-red, thickness: 1.3pt))
    draw.content(P(222, 112), text(size: 8.5pt, fill: c-ink)[iso-decenes], anchor: "west")
  }

  // ===================================================================
  // (b) T = 95 °C, 5 bar CO
  // ===================================================================
  {
    frame(407, 64, 644, 301)
    for i in range(0, 7) {
      let t = i * 15
      tk-x(407 + t / 90 * 237, 301, len: if calc.even(i) { 6 } else { 3 })
    }
    for t in (0, 30, 60, 90) {
      draw.content(P(407 + t / 90 * 237, 340), text(size: 9pt, fill: c-ink, str(t)), anchor: "center")
    }
    for i in range(0, 11) {
      let c = i / 10
      tk-y(407, 301 - c * 237, len: if calc.even(i) { 6 } else { 3 })
    }
    for c in ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0") {
      let cv = float(c)
      draw.content(P(399, 301 - cv * 237 + 1), text(size: 9pt, fill: c-ink)[#c], anchor: "east")
    }
    poly(b_red, stroke(paint: c-red, thickness: 1.4pt))
    poly(b_black, stroke(paint: c-ink, thickness: 1.4pt))
    legend-box(508, 77, 636, 125)
    leg-line(519, 549, 93, stroke(paint: c-ink, thickness: 1.3pt))
    draw.content(P(558, 93), text(size: 8.5pt, fill: c-ink)[1-decene], anchor: "west")
    leg-line(519, 549, 112, stroke(paint: c-red, thickness: 1.3pt))
    draw.content(P(558, 112), text(size: 8.5pt, fill: c-ink)[iso-decenes], anchor: "west")
  }

  // ===================================================================
  // (c) 归一化灵敏度（T = 105 °C, 0 bar CO）
  // ===================================================================
  {
    frame(71, 422, 308, 658)
    for i in range(0, 7) {
      let t = i * 15
      tk-x(71 + t / 90 * 237, 658, len: if calc.even(i) { 6 } else { 3 })
    }
    for t in (0, 30, 60, 90) {
      draw.content(P(71 + t / 90 * 237, 691), text(size: 9pt, fill: c-ink, str(t)), anchor: "center")
    }
    // y 对数刻度 10^-5 ~ 10^1
    for k in range(-5, 2) {
      let y = 422 + (1 - k) * 39.3333
      tk-y(71, y, len: 6)
      draw.content(P(63, y + 1), text(size: 8.5pt, fill: c-ink)[$10^(#k)$], anchor: "east")
      // 次刻度（2..9 × 10^k）
      for m in range(2, 10) {
        if k < 1 {
          let y2 = 422 + (1 - (k + calc.log(m) / calc.log(10))) * 39.3333
          tk-y(71, y2, len: 3)
        }
      }
    }
    // 8 条灵敏度曲线
    poly(c_kiso, lw-dash(c-gray))
    poly(c_eiso, lw-gray)
    poly(c_kI, lw-dash(c-cyan))
    poly(c_kII, lw-cyan)
    poly(c_kIII, lw-dash(c-gray))
    poly(c_kcat1, lw-gray)
    poly(c_kcat2, lw-dash(c-ink))
    poly(c_nco, lw-curve)
    // 图例
    legend-box(218, 435, 300, 575)
    let lrows = (
      (lw-dash(c-gray), [$k_"ISO"^infinity$]),
      (lw-gray, [$E_"ISO"^A$]),
      (lw-dash(c-cyan), [$K_"ISO"^I$]),
      (lw-cyan, [$K_"ISO"^"II"$]),
      (lw-dash(c-gray), [$K_"ISO"^"III"$]),
      (lw-gray, [$K_"cat,1"$]),
      (lw-dash(c-ink), [$K_"cat,2"$]),
      (lw-curve, [$n_"CO"$]),
    )
    for (i, (st, lab)) in lrows.enumerate() {
      let y = 448 + i * 16.3
      leg-line(225, 246, y, st)
      draw.content(P(249, y + 1), text(size: 9pt, fill: c-ink, lab), anchor: "west")
    }
  }

  // ===================================================================
  // (d) 归一化灵敏度（T = 95 °C, 5 bar CO）
  // ===================================================================
  {
    frame(407, 422, 644, 658)
    for i in range(0, 7) {
      let t = i * 15
      tk-x(407 + t / 90 * 237, 658, len: if calc.even(i) { 6 } else { 3 })
    }
    for t in (0, 30, 60, 90) {
      draw.content(P(407 + t / 90 * 237, 691), text(size: 9pt, fill: c-ink, str(t)), anchor: "center")
    }
    for k in range(-5, 2) {
      let y = 422 + (1 - k) * 39.3333
      tk-y(407, y, len: 6)
      draw.content(P(399, y + 1), text(size: 8.5pt, fill: c-ink)[$10^(#k)$], anchor: "east")
      for m in range(2, 10) {
        if k < 1 {
          let y2 = 422 + (1 - (k + calc.log(m) / calc.log(10))) * 39.3333
          tk-y(407, y2, len: 3)
        }
      }
    }
    // 8 条曲线（黑/灰/青，实线/虚线）
    poly(d_kiso, lw-dash(c-gray))
    poly(d_eiso, lw-gray)
    poly(d_kI, lw-dash(c-cyan))
    poly(d_kII, lw-cyan)
    poly(d_kIII, lw-dash(c-gray))
    poly(d_kcat1, lw-gray)
    poly(d_kcat2, lw-dash(c-ink))
    poly(d_nco, lw-curve)
    // 图例（两列四行）
    legend-box(440, 565, 640, 650)
    // 左列
    let col1 = (
      (lw-dash(c-gray), [$k_"ISO"^infinity$]),
      (lw-gray, [$E_"ISO"^A$]),
      (lw-dash(c-cyan), [$K_"ISO"^I$]),
      (lw-cyan, [$K_"ISO"^"II"$]),
    )
    for (i, (st, lab)) in col1.enumerate() {
      let y = 578 + i * 17
      leg-line(447, 468, y, st)
      draw.content(P(471, y + 1), text(size: 9pt, fill: c-ink, lab), anchor: "west")
    }
    let col2 = (
      (lw-dash(c-gray), [$K_"ISO"^"III"$]),
      (lw-gray, [$K_"cat,1"$]),
      (lw-dash(c-ink), [$K_"cat,2"$]),
      (lw-curve, [$n_"CO"$]),
    )
    for (i, (st, lab)) in col2.enumerate() {
      let y = 578 + i * 17
      leg-line(545, 566, y, st)
      draw.content(P(569, y + 1), text(size: 9pt, fill: c-ink, lab), anchor: "west")
    }
  }

  // ===================================================================
  // (e) 条件数 κ_j（对数纵轴 10^0 ~ 10^10）
  // ===================================================================
  {
    frame(753, 64, 990, 301)
    for i in range(0, 7) {
      let t = i * 15
      tk-x(753 + t / 90 * 237, 301, len: if calc.even(i) { 6 } else { 3 })
    }
    for t in (0, 30, 60, 90) {
      draw.content(P(753 + t / 90 * 237, 340), text(size: 9pt, fill: c-ink, str(t)), anchor: "center")
    }
    for i in range(0, 6) {
      let k = i * 2
      let y = 301 - k * 23.7
      tk-y(753, y, len: 6)
      draw.content(P(745, y + 1), text(size: 8.5pt, fill: c-ink)[$10^(#k)$], anchor: "east")
    }
    // 每十倍程的次刻度
    for k in range(0, 10) {
      for m in range(2, 10) {
        let y = 301 - (k + calc.log(m) / calc.log(10)) * 23.7
        tk-y(753, y, len: 3)
      }
    }
    // 6 条灰色曲线
    for pts in (e_A, e_B, e_C, e_D, e_E, e_F) {
      poly(pts, lw-gray)
    }
    // 水平虚线阈值（κ ≈ 8×10^6，原图 y = 137）
    draw.line(
      P(753, 137), P(990, 137),
      stroke: stroke(paint: c-ink, thickness: 1.1pt, dash: (6pt, 4pt)),
    )
  }

  // ===================================================================
  // (f) Rank(FIM) 阶梯曲线
  // ===================================================================
  {
    frame(753, 422, 990, 659)
    for i in range(0, 7) {
      let t = i * 15
      tk-x(753 + t / 90 * 237, 659, len: if calc.even(i) { 6 } else { 3 })
    }
    for t in (0, 30, 60, 90) {
      draw.content(P(753 + t / 90 * 237, 692), text(size: 9pt, fill: c-ink, str(t)), anchor: "center")
    }
    for r in range(0, 9) {
      let y = 659 - r / 8 * 237
      tk-y(753, y, len: 5)
      draw.content(P(745, y + 1), text(size: 9pt, fill: c-ink, str(r)), anchor: "east")
    }
    // 阶梯：0→27 min 为 6；27→42.2 min 为 5；之后为 4
    let step = (
      (753, 481.25), (824, 481.25), (824, 510.9), (864, 510.9), (864, 540.5), (990, 540.5),
    )
    poly(step, stroke(paint: c-ink, thickness: 1.4pt))
  }

  // ===================================================================
  // (g) 参数敏感性条形图（黑 = sensitive，白 = insensitive）
  // ===================================================================
  {
    // 图例
    draw.rect(P(168, 786), P(252, 810), fill: c-ink, stroke: none)
    draw.content(P(265, 798), text(size: 9.5pt, fill: c-ink)[sensitive], anchor: "west")
    draw.rect(P(168, 828), P(252, 852), fill: white, stroke: stroke(paint: c-ink, thickness: 1.1pt))
    draw.content(P(265, 840), text(size: 9.5pt, fill: c-ink)[insensitive], anchor: "west")

    // 坐标轴：上边线 y=870，左右竖线，底端短刻度
    draw.line(P(161, 870), P(398, 870), stroke: lw-axis)
    draw.line(P(161, 870), P(161, 1108), stroke: lw-axis)
    draw.line(P(398, 870), P(398, 1108), stroke: lw-axis)

    // 8 行参数（每行高 28，间隔 2）
    // 模式：1 = 全白，2 = 全黑，3 = 白 0..42.9 / 黑 42.9..90，4 = 白 0..27.7 / 黑 27.7..90
    let modes = (1, 2, 3, 2, 1, 4, 1, 1)
    let x0 = 161
    let x1 = 398
    for (i, m) in modes.enumerate() {
      let yt = 870 + i * 30
      let yb = yt + 28
      // 白底整条（带黑边）
      draw.rect(P(x0, yt), P(x1, yb), fill: white, stroke: stroke(paint: c-ink, thickness: 1.1pt))
      if m == 2 {
        draw.rect(P(x0, yt), P(x1, yb), fill: c-ink, stroke: none)
      } else if m == 3 {
        let xm = 161 + 42.9 / 90 * 237
        draw.rect(P(xm, yt), P(x1, yb), fill: c-ink, stroke: none)
      } else if m == 4 {
        let xm = 161 + 27.7 / 90 * 237
        draw.rect(P(xm, yt), P(x1, yb), fill: c-ink, stroke: none)
      }
    }

    // 参数标签（右侧对齐到 x=152）
    let plabels = (
      [$k_"ISO"^infinity$],
      [$E_"ISO"^A$],
      [$K_"ISO"^I$],
      [$K_"ISO"^"II"$],
      [$K_"ISO"^"III"$],
      [$K_"cat,1"$],
      [$K_"cat,2"$],
      [$n_"CO"$],
    )
    for (i, lab) in plabels.enumerate() {
      let yc = 870 + i * 30 + 14
      draw.content(P(155, yc + 1), text(size: 8.5pt, fill: c-ink, lab), anchor: "east")
    }

    // θ_ISO 大括号（覆盖 8 行）与标注
    let bs = stroke(paint: c-ink, thickness: 1.1pt)
    draw.bezier(P(125, 876), P(114, 888), P(114, 876), stroke: bs)
    draw.line(P(114, 888), P(114, 980), stroke: bs)
    draw.bezier(P(114, 980), P(107, 990), P(114, 990), stroke: bs)
    draw.bezier(P(107, 990), P(114, 1000), P(114, 990), stroke: bs)
    draw.line(P(114, 1000), P(114, 1098), stroke: bs)
    draw.bezier(P(114, 1098), P(125, 1110), P(114, 1110), stroke: bs)
    draw.content(P(88, 993), text(size: 9pt, fill: c-ink)[$theta_"ISO"$], anchor: "center")

    // 底部刻度与数字（0, 30, 60, 90）及小刻度
    for i in range(0, 10) {
      let t = i * 10
      let x = 161 + t / 90 * 237
      draw.line(P(x, 1108), P(x, if calc.rem(i, 3) == 0 { 1118 } else { 1113 }), stroke: lw-tick)
    }
    for t in (0, 30, 60, 90) {
      draw.content(P(161 + t / 90 * 237, 1126), text(size: 9.5pt, fill: c-ink, str(t)), anchor: "center")
    }
    draw.content(P(280, 1154), text(size: 10pt, fill: c-ink)[Time / min], anchor: "center")
  }

  // ===================================================================
  // 公共文字：面板编号、标题、轴标题
  // ===================================================================
  for (cx, cy, l) in ((28, 19, [a]), (364, 19, [b]), (711, 19, [e]), (28, 381, [c]), (364, 381, [d]), (711, 381, [f]), (30, 784, [g])) {
    tag(cx, cy, l)
  }
  // 子图标题（温度、压力条件）
  draw.content(P(157, 33), text(size: 10pt, fill: c-ink)[T = 105 °C, 0 bar CO], anchor: "center")
  draw.content(P(490, 33), text(size: 10pt, fill: c-ink)[T = 95 °C, 5 bar CO], anchor: "center")
  draw.content(P(158, 391), text(size: 10pt, fill: c-ink)[T = 105 °C, 0 bar CO], anchor: "center")
  draw.content(P(490, 391), text(size: 10pt, fill: c-ink)[T = 95 °C, 5 bar CO], anchor: "center")

  // y 轴标题（旋转 90°）
  draw.content(P(27, 182), rotate(90deg, reflow: true, text(size: 10pt, fill: c-ink)[Concentration / mol L#super[-1]]), anchor: "center")
  draw.content(P(363, 182), rotate(90deg, reflow: true, text(size: 10pt, fill: c-ink)[Concentration / mol L#super[-1]]), anchor: "center")
  draw.content(P(27, 540), rotate(90deg, reflow: true, text(size: 10pt, fill: c-ink)[Norm. sensitivity / -]), anchor: "center")
  draw.content(P(363, 540), rotate(90deg, reflow: true, text(size: 10pt, fill: c-ink)[Norm. sensitivity / -]), anchor: "center")
  draw.content(P(711, 182), rotate(90deg, reflow: true, text(size: 10pt, fill: c-ink)[Condition number $kappa_j$ / -]), anchor: "center")
  draw.content(P(711, 540), rotate(90deg, reflow: true, text(size: 10pt, fill: c-ink)[Rank(FIM) / -]), anchor: "center")

  // x 轴标题
  draw.content(P(190, 366), text(size: 10pt, fill: c-ink)[Time / min], anchor: "center")
  draw.content(P(526, 366), text(size: 10pt, fill: c-ink)[Time / min], anchor: "center")
  draw.content(P(190, 720), text(size: 10pt, fill: c-ink)[Time / min], anchor: "center")
  draw.content(P(526, 720), text(size: 10pt, fill: c-ink)[Time / min], anchor: "center")
  draw.content(P(872, 366), text(size: 10pt, fill: c-ink)[Time / min], anchor: "center")
  draw.content(P(872, 719), text(size: 10pt, fill: c-ink)[Time / min], anchor: "center")
})
