// =====================================================================
// 图 4.5 —— 搅拌频率对体积传质系数 k_L a 的影响（水/十二烷/TMS 体系）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_5.png（1047×438 px）
//
// 左侧：实验点（Exp.，带误差棒）与 van't Riet (1979)、Smith et al. (1977)、
//        Baczkiewicz & Michalski (1988) 关联式曲线；曲线自 n≈450 rpm 起绘制。
// 右侧：p = 30 bar, T = 90 °C 条件下的图例表格（灰分隔线、白底圆角框）。
// 坐标、曲线、数据点与误差棒均按原图像素实测。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 18
#let u = W / 1047
#set page(width: W * 1cm, height: 438 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en", fill: black)

#let P(x, y) = (x * u, -y * u)

// 颜色（原图像素取样）
#let c-blk = rgb("#221F20")
#let c-blu = rgb("#18AEE4")
#let c-yel = rgb("#FDBD29")
#let c-grn = rgb("#89C763")
#let c-gry = rgb("#939597")
#let c-grid = rgb("#CCCCCC")

// 像素坐标 <-> 数据坐标：框 (93,21)-(520,354)，n∈[400,1000]，k_La∈[0,0.6]
#let X(n) = 93 + (n - 400) * 0.71125
#let Y(v) = 354 - v * 555

// 折线绘制
#let curve(pts, c, thick: 1.5pt, dash: none) = {
  let p = pts.map(((n, v)) => P(X(n), Y(v)))
  draw.line(..p, stroke: if dash == none { (paint: c, thickness: thick) } else { (paint: c, thickness: thick, dash: dash) })
}

// 实验点图元（带黑边）
#let diamond(x, y, c, r: 5.5) = {
  draw.line(P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y), close: true,
    fill: c, stroke: (paint: c-blk, thickness: 0.8pt))
}
#let circle(x, y, c, r: 5.5) = {
  draw.circle(P(x, y), radius: r * u, fill: c, stroke: (paint: c-blk, thickness: 0.8pt))
}
#let square(x, y, c, r: 4.5) = {
  draw.rect(P(x - r, y - r), P(x + r, y + r), fill: c, stroke: (paint: c-blk, thickness: 0.8pt))
}
// 误差棒（竖线 + 上下端横帽，实测半长 err px、帽半宽 5 px）
#let errbar(x, y, err, cap: 5) = {
  draw.line(P(x, y - err), P(x, y + err), stroke: (paint: c-blk, thickness: 1pt))
  draw.line(P(x - cap, y - err), P(x + cap, y - err), stroke: (paint: c-blk, thickness: 1pt))
  draw.line(P(x - cap, y + err), P(x + cap, y + err), stroke: (paint: c-blk, thickness: 1pt))
}

// ---- 数据（按原图像素逐列取样）----------------------------------------
// van't Riet (1979) / Smith et al. (1977) 关联式曲线
#let ble-vr = ((449, 0.042), (475, 0.048), (500, 0.054), (525, 0.062), (550, 0.069), (575, 0.077),
  (600, 0.085), (625, 0.093), (650, 0.100), (675, 0.109), (700, 0.118), (725, 0.129),
  (750, 0.140), (775, 0.150), (800, 0.161), (825, 0.173), (850, 0.186), (875, 0.198),
  (900, 0.210), (925, 0.223), (950, 0.239), (975, 0.253), (1000, 0.267))
#let ble-sm = ((449, 0.031), (475, 0.033), (500, 0.036), (525, 0.039), (550, 0.042), (575, 0.045),
  (600, 0.048), (625, 0.051), (650, 0.056), (675, 0.061), (700, 0.067), (725, 0.070),
  (750, 0.074), (775, 0.077), (800, 0.081), (825, 0.086), (850, 0.092), (875, 0.098),
  (900, 0.104), (925, 0.108), (950, 0.114), (975, 0.119), (1000, 0.124))
#let grn-vr = ((449, 0.036), (475, 0.041), (500, 0.045), (525, 0.050), (550, 0.054), (575, 0.060),
  (600, 0.067), (625, 0.074), (650, 0.082), (675, 0.090), (700, 0.098), (725, 0.105),
  (750, 0.112), (775, 0.122), (800, 0.132), (825, 0.141), (850, 0.151), (875, 0.162),
  (900, 0.173), (925, 0.184), (950, 0.196), (975, 0.207), (1000, 0.218))
// 十二烷 van't Riet 实线几乎被 TMS 绿线压住，仅在 n≳860 处略低 ~0.004 露出
#let yel-vr = grn-vr.map(((n, v)) => (n, v - 0.004))
// Smith 虚线：TMS（绿）与十二烷（黄）几乎重合，绿略低 0.001；水（蓝）在上方
#let grn-sm = ((449, 0.027), (500, 0.030), (550, 0.035), (600, 0.043), (650, 0.050), (700, 0.057),
  (750, 0.063), (800, 0.073), (850, 0.080), (900, 0.089), (950, 0.100), (980, 0.105), (1000, 0.107))
#let yel-sm = grn-sm.map(((n, v)) => (n, v + 0.001))
// Baczkiewicz & Michalski (1988) 黑色点划曲线（略上凸）
#let bm = ((449, 0.128), (486, 0.150), (524, 0.176), (579, 0.216), (615, 0.248), (669, 0.293),
  (721, 0.345), (768, 0.395), (813, 0.446), (863, 0.508), (885, 0.536), (925, 0.589))

// 实验点：(n, k_La, 误差棒半长 px, 标记半径 px)
#let pts-blu = ((600, 0.057, 6, 5.5), (700, 0.096, 6, 5.5), (800, 0.117, 6.5, 5.5),
  (900, 0.155, 6, 5.5), (1000, 0.200, 5.5, 5.5))
#let pts-yel = ((1000, 0.345, 6, 6),)
#let pts-grn = ((500, 0.011, 5.2, 4.5), (600, 0.099, 5.2, 4.5), (800, 0.389, 5, 4.5),
  (1000, 0.517, 5, 4.5))

#context canvas({
  draw.rect(P(0, 0), P(1047, 438), fill: white, stroke: none)

  // ---- 一、网格线（浅灰，位于数据下方）------------------------------
  for vv in (0.1, 0.2, 0.3, 0.4, 0.5) {
    draw.line(P(93, Y(vv)), P(520, Y(vv)), stroke: (paint: c-grid, thickness: 0.8pt))
  }
  for nn in (600, 800) {
    draw.line(P(X(nn), 21), P(X(nn), 354), stroke: (paint: c-grid, thickness: 0.8pt))
  }

  // ---- 二、坐标框、刻度与刻度标签 -----------------------------------
  draw.rect(P(93, 21), P(520, 354), fill: none, stroke: (paint: c-blk, thickness: 1.1pt))
  // x 主刻度：400/600/800/1000（400 与 1000 分别落在左/右边框上，仅有标签）
  for (nn, lab) in ((400, "400"), (600, "600"), (800, "800"), (1000, "1000")) {
    let xx = X(nn)
    if nn != 400 and nn != 1000 { draw.line(P(xx, 354), P(xx, 349), stroke: (paint: c-blk, thickness: 1pt)) }
    draw.content(P(xx - 2.5, 379), anchor: "center", text(size: 8.2pt, lab))
  }
  // y 主刻度：0.0..0.6，步长 0.1（刻度在框内侧，无次刻度）
  for (k, lab) in ((0, "0.0"), (1, "0.1"), (2, "0.2"), (3, "0.3"), (4, "0.4"), (5, "0.5"), (6, "0.6")) {
    let yy = Y(k * 0.1)
    if k > 0 and k < 6 { draw.line(P(93, yy), P(99, yy), stroke: (paint: c-blk, thickness: 1pt)) }
    draw.content(P(72, yy + 0.5), anchor: "east", text(size: 8.2pt, lab))
  }

  // ---- 三、关联式曲线 ------------------------------------------------
  // 实线：十二烷（黄）在 TMS（绿）之下；水（蓝）在最上
  curve(yel-vr, c-yel)
  curve(grn-vr, c-grn)
  curve(ble-vr, c-blu)
  // 虚线（Smith）：十二烷/ TMS 几乎重合，水在上方
  let dash-sm = (5pt, 3pt)
  curve(yel-sm, c-yel, dash: dash-sm)
  curve(grn-sm, c-grn, dash: dash-sm)
  curve(ble-sm, c-blu, dash: dash-sm)
  // 黑色点划曲线（长划 + 两点）
  curve(bm, c-blk, thick: 1.7pt, dash: (12.5pt, 5.2pt, 1.2pt, 5.2pt, 1.2pt, 5.2pt))

  // ---- 四、实验点 + 误差棒 ------------------------------------------
  for (nn, vv, er, rr) in pts-blu {
    errbar(X(nn), Y(vv), er)
    diamond(X(nn), Y(vv), c-blu, r: rr)
  }
  for (nn, vv, er, rr) in pts-yel {
    errbar(X(nn), Y(vv), er)
    circle(X(nn), Y(vv), c-yel, r: rr)
  }
  for (nn, vv, er, rr) in pts-grn {
    errbar(X(nn), Y(vv), er)
    square(X(nn), Y(vv), c-grn, r: rr)
  }

  // ---- 五、轴标题 ----------------------------------------------------
  draw.content(P(306, 416), anchor: "center", text(size: 10.2pt)[Stirring frequency n [rpm]])
  draw.content(P(25, 196), anchor: "center",
    text(size: 9.7pt, rotate(-90deg, reflow: true)[Vol. mass transfer coefficient k#sub[L] a [s#super[−1]]]))

  // ---- 六、右侧图例表格 ----------------------------------------------
  // 白底圆角框 + 灰色分隔线（横 3 条、竖 1 条）
  draw.rect(P(531, 20), P(1033, 355), radius: 8 * u, fill: white, stroke: (paint: c-blk, thickness: 1.3pt))
  for yy in (56.5, 144.5, 241) {
    draw.line(P(533, yy), P(1031, yy), stroke: (paint: c-gry, thickness: 1pt))
  }
  draw.line(P(646.5, 57), P(646.5, 355), stroke: (paint: c-gry, thickness: 1pt))
  // 表头
  draw.content(P(549, 42), anchor: "west", text(size: 10.3pt)[p = 30 bar, T = 90 °C])
  // 左列：体系名
  draw.content(P(587, 100), anchor: "center", text(size: 10pt)[water])
  draw.content(P(587, 191), anchor: "center", text(size: 10pt)[dodecane])
  draw.content(P(587, 289), anchor: "center", text(size: 10pt)[TMS])
  draw.content(P(585, 317), anchor: "center", text(size: 10pt)[(systeml)])

  // 右列：图标 + 文字（图标 x=664..704，标记中心 684，文字左沿 719.5）
  let tx = 719.5
  let lt = 10pt
  // water
  diamond(684, 76, c-blu, r: 7.5)
  draw.content(P(tx, 75), anchor: "west", text(size: lt)[Exp.])
  draw.line(P(664, 104), P(704, 104), stroke: (paint: c-blu, thickness: 1.5pt))
  draw.content(P(tx, 104), anchor: "west", text(size: lt)[van't Riet, 1979])
  draw.line(P(664, 131), P(704, 131), stroke: (paint: c-blu, thickness: 1.5pt, dash: (8pt, 3.4pt)))
  draw.content(P(tx, 131), anchor: "west", text(size: lt)[Smith et al., 1977])
  // dodecane
  circle(683.5, 166, c-yel, r: 7)
  draw.content(P(tx, 166), anchor: "west", text(size: lt)[Exp.])
  draw.line(P(664, 193.5), P(704, 193.5), stroke: (paint: c-yel, thickness: 1.5pt))
  draw.content(P(tx, 194), anchor: "west", text(size: lt)[van't Riet, 1979])
  draw.line(P(664, 222), P(704, 222), stroke: (paint: c-yel, thickness: 1.5pt, dash: (8pt, 3.4pt)))
  draw.content(P(tx, 222), anchor: "west", text(size: lt)[Smith et al., 1977])
  // TMS
  square(682, 257, c-grn, r: 6.5)
  draw.content(P(tx, 258), anchor: "west", text(size: lt)[Exp.])
  draw.line(P(664, 286.5), P(704, 286.5), stroke: (paint: c-grn, thickness: 1.5pt))
  draw.content(P(tx, 286), anchor: "west", text(size: lt)[van't Riet, 1979])
  draw.line(P(664, 313.5), P(704, 313.5), stroke: (paint: c-grn, thickness: 1.5pt, dash: (8pt, 3.4pt)))
  draw.content(P(tx, 314), anchor: "west", text(size: lt)[Smith et al., 1977])
  // 黑色关联式
  draw.line(P(664, 341), P(704, 341), stroke: (paint: c-blk, thickness: 1.7pt))
  draw.content(P(tx, 341), anchor: "west", text(size: lt)[Baczkiewicz and Michalski, 1988])
})
