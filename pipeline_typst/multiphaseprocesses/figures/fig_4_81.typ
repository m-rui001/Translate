// =====================================================================
// 图 4.81 —— 1-十二烯氢甲酰化反应动力学：浓度-时间曲线（两组条件）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_81.png（1026×539 px）
//
// 布局：左右两列，各含上下两个子图（上：0–3 mol/L；下：左 0–0.2 / 右 0–2 mol/L）
//   左列条件 γ=4%，右列条件 L:M=2；横轴均为 Reaction time [h]（0–4 h）。
//   图例在底部圆角框内：1-dodecene、iso-dodecene、iso-tridecanal、dodecane、tridecanal。
// 所有数据点与拟合线按原图像素逐点量取；坐标沿用原图像素（y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 18
#let u = W / 1026
#set page(width: W * 1cm, height: 539 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#231F20")
#let c-grid = rgb("#D0D0D0")
#let c-grey = rgb("#939598")
#let c-blue = rgb("#00AEEF")
#let c-yellow = rgb("#FDB913")
#let c-red = rgb("#ED1C24")

// 数据系列：黑 1-dodecene / 灰 iso-dodecene / 蓝 iso-tridecanal / 黄 dodecane / 红 tridecanal
// 子图范围常量（像素）
#let LX0 = 104
#let LX1 = 474
#let RX0 = 630
#let RX1 = 1000
#let UY0 = 71
#let UY1 = 208
#let LY0 = 240
#let LY1 = 377
#let DT = 92.5 // 1 h 对应的像素宽度

// 带上下标的轴标题
#let ytitle(x) = draw.content(P(x, 226), anchor: "center",
  text(size: 12pt, fill: c-ink, rotate(-90deg, reflow: true)[Concentration [mol L#super[−1]]]))
#let xtitle(x) = draw.content(P(x, 448), anchor: "center", text(size: 12.5pt, fill: c-ink)[Reaction time [h]])

// 子图边框 + 网格 + 刻度（labely：横轴数字的 y 坐标）
#let frame(x0, x1, y0, y1, yvals, labely: 412) = {
  // 竖向网格（t = 1,2,3 h）
  for t in (1, 2, 3) {
    draw.line(P(x0 + t * DT, y0), P(x0 + t * DT, y1), stroke: (paint: c-grid, thickness: 0.6pt))
  }
  // 横向网格
  for yy in yvals {
    draw.line(P(x0, yy), P(x1, yy), stroke: (paint: c-grid, thickness: 0.6pt))
  }
  // 黑色边框
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: 1pt + c-ink)
  // 刻度（外向 5 px）：横轴 t=0..4，上下两边
  for t in range(5) {
    let xx = x0 + t * DT
    draw.line(P(xx, y0), P(xx, y0 - 5), stroke: 0.9pt + c-ink)
    draw.line(P(xx, y1), P(xx, y1 + 5), stroke: 0.9pt + c-ink)
  }
  // 纵轴刻度：左右两边（yvals 为每格刻度位置）
  for yy in yvals {
    draw.line(P(x0 - 5, yy), P(x0, yy), stroke: 0.9pt + c-ink)
    draw.line(P(x1, yy), P(x1 + 5, yy), stroke: 0.9pt + c-ink)
  }
  // 横轴数字 0..4
  for t in range(5) {
    draw.content(P(x0 + t * DT, labely), anchor: "center", text(size: 10pt, fill: c-ink, str(t)))
  }
}

// 坐标轴刻度文字
#let ylabels(x0, pairs) = {
  for (v, yy) in pairs {
    draw.content(P(x0 - 18, yy), anchor: "east", text(size: 10pt, fill: c-ink, v))
  }
}

// 方形数据点
#let sq(x, y, col, sz: 4) = draw.rect(P(x - sz, y - sz), P(x + sz, y + sz), fill: col, stroke: none)

// 折线（拟合/趋势线）
#let line(pts, col, thick: 1.3pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: thick))

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(1062, 539), fill: white, stroke: none)

  // ------------------- 子图边框与网格 -------------------
  // 左列上/下（上：0–3，下：0–0.2，y 刻度 0/1/2/3 与 0/0.1/0.2）
  frame(LX0, LX1, UY0, UY1, (116.7, 162.3), labely: 412)
  frame(LX0, LX1, LY0, LY1, (308.5,), labely: 412)
  // 右列上/下（上：0–3，下：0–2）；右列横轴数字原图更低（y≈425）
  frame(RX0, RX1, UY0, UY1, (116.7, 162.3), labely: 425)
  frame(RX0, RX1, LY0, LY1, (308.5,), labely: 425)

  // ------------------- 刻度数字 -------------------
  ylabels(LX0, (("3", 71), ("2", 116.7), ("1", 162.3), ("0", 208)))
  ylabels(LX0, (("0.2", 240), ("0.1", 308.5), ("0", 377)))
  ylabels(RX0, (("3", 71), ("2", 116.7), ("1", 162.3), ("0", 208)))
  ylabels(RX0, (("2", 240), ("1", 308.5), ("0", 377)))

  // 轴标题
  ytitle(25)
  ytitle(551)
  xtitle(260)
  xtitle(790)

  // ------------------- 条件标签（顶部圆角框） -------------------
  draw.rect(P(226, 12), P(352, 51), radius: 5 * u, fill: white, stroke: 1pt + c-ink)
  draw.content(P(289, 31), anchor: "center", text(size: 12.5pt, fill: c-ink)[γ=4%])
  draw.rect(P(753, 12), P(879, 51), radius: 5 * u, fill: white, stroke: 1pt + c-ink)
  draw.content(P(816, 31), anchor: "center", text(size: 12.5pt, fill: c-ink)[L:M=2])

  // =================== 左列数据（γ=4%） ===================
  // 上部：1-dodecene（黑）与 tridecanal（红）
  // 拟合线
  line(((104, 102.5), (474, 133.5)), c-ink)
  line(((104, 206.0), (474, 178.0)), c-red)
  // 数据点（逐点测量）
  for p in ((105.5, 101.5), (196.4, 105.6), (289.4, 109.6), (382.5, 114.5), (475.5, 118.5)) { sq(p.at(0), p.at(1), c-ink) }
  for p in ((105.9, 207.5), (196.3, 201.9), (289.4, 198.6), (382.5, 196.5), (475.5, 192.5)) { sq(p.at(0), p.at(1), c-red) }

  // 下部：iso-dodecene（灰）、iso-tridecanal（蓝）、dodecane（黄）
  line(((104, 305.5), (474, 289.5)), c-grey, thick: 1.4pt)
  line(((104, 378.0), (474, 374.0)), c-blue)
  line(((104, 374.0), (474, 362.5)), c-yellow)
  for p in ((107.3, 306.6), (197.3, 299.0), (286.4, 294.9), (383.6, 292.4), (473.4, 290.0)) { sq(p.at(0), p.at(1), c-grey) }
  for p in ((106.7, 378.4), (196.5, 377.5), (289.4, 376.5), (382.5, 374.5), (475, 374.5)) { sq(p.at(0), p.at(1), c-blue) }
  for p in ((108, 372.6), (196.5, 370.5), (289.4, 368.5), (382.5, 366.0), (475, 366.0)) { sq(p.at(0), p.at(1), c-yellow) }

  // =================== 右列数据（L:M=2） ===================
  // 上部：1-dodecene（黑）与 tridecanal（红）
  line(((630, 108.0), (1000, 135.0)), c-ink)
  line(((630, 206.0), (1000, 182.0)), c-red)
  for p in ((631.5, 105.5), (722.5, 135.5), (815.5, 162.5), (908.5, 184.0), (1001.5, 196.5)) { sq(p.at(0), p.at(1), c-ink) }
  for p in ((632.2, 207.6), (722.7, 198.5), (815.7, 190.6), (908.5, 181.9), (1001.5, 175.5)) { sq(p.at(0), p.at(1), c-red) }

  // 下部：iso-dodecene（灰）、iso-tridecanal（蓝）、dodecane（黄）
  line(((630, 363.5), (1000, 363.5)), c-grey, thick: 1.4pt)
  // 蓝线原图贴近横轴（几乎水平），仅数据点上升
  line(((630, 377.5), (1000, 377.5)), c-blue)
  line(((630, 376.5), (1000, 376.5)), c-yellow)
  for p in ((631.6, 368.6), (722.5, 340.5), (815.5, 319.5), (908.5, 300.5), (1001.5, 294.0)) { sq(p.at(0), p.at(1), c-grey) }
  // 蓝点在 t=0/1 处被黄点遮挡（同值），先画蓝再画黄
  for p in ((631.5, 375.5), (722.5, 375.5), (815.5, 370.5), (908.5, 369.0), (1001.5, 365.5)) { sq(p.at(0), p.at(1), c-blue) }
  for p in ((631.5, 375.0), (722.5, 375.0), (815.5, 375.0), (908.5, 375.0), (1001.5, 374.0)) { sq(p.at(0), p.at(1), c-yellow) }

  // =================== 底部图例（圆角框） ===================
  draw.rect(P(61, 490), P(1012, 525), radius: 6 * u, fill: white, stroke: 1pt + c-ink)
  // 五条线段 + 名称
  line(((76, 510), (129, 510)), c-ink)
  draw.content(P(136, 510), anchor: "west", text(size: 10.5pt, fill: c-ink)[1-dodecene])
  line(((274, 510), (327, 510)), c-grey)
  draw.content(P(334, 510), anchor: "west", text(size: 10.5pt, fill: c-ink)[iso-dodecene])
  line(((465, 510), (521, 510)), c-blue)
  draw.content(P(526, 510), anchor: "west", text(size: 10.5pt, fill: c-ink)[iso-tridecanal])
  line(((666, 510), (721, 510)), c-yellow)
  draw.content(P(726, 510), anchor: "west", text(size: 10.5pt, fill: c-ink)[dodecane])
  line(((839, 510), (894, 510)), c-red)
  draw.content(P(904, 510), anchor: "west", text(size: 10.5pt, fill: c-ink)[tridecanal])
})
