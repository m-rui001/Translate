// =====================================================================
// 图 4.99 —— 两种表面活性剂（S25N-18G / S25N-10G）体系的 Sauter 平均粒径
//            （CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_99.png（1058×565 px）
//
// 两个并排双对数散点图：
//   (a) d_3,2 随能量耗散率 ε 变化：圆点 S25N-18G、方点 S25N-10G，
//       小黑点给出关联式 d_3,2 ~ ε^-0.45（R²=0.85）；
//   (b) d_3,2 随尖端速度/间隙宽度 w_tip/d_gap 变化：关联式
//       d_3,2 ~ (w_tip/d_gap)^-1.67（R²=0.95），虚线为拟合线。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 1058
#let H = 565
#let u = 20 / W // 画布宽 20 cm
#set page(width: 20cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.31pt, lang: "zh", region: "cn")

// 原图像素 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板与线型 -------------------------
#let c-ink  = rgb("#221F20")
#let c-grid = rgb("#B0B0B0")
#let st-frame = stroke(paint: c-ink, thickness: 1.6pt, join: "miter")
#let st-tick  = stroke(paint: c-ink, thickness: 1.4pt)
#let st-mark  = stroke(paint: c-ink, thickness: 2pt, join: "round")
#let st-box   = stroke(paint: c-ink, thickness: 1.8pt)
#let st-dash  = stroke(paint: c-ink, thickness: 1.6pt, dash: (8pt, 5pt), cap: "butt")

// ------------------------- 坐标框几何（原图像素） -------------------------
#let ytop = 93
#let ybot = 480
// (a)：x 104..496 对应 10^2..10^5（每数量级 130.67 px）；y 1..100（每数量级 193.5 px）
#let ax0 = 104
#let ax1 = 496
// (b)：x 635..1027 对应 10^4..10^5（每数量级 392 px）
#let bx0 = 635
#let bx1 = 1027
#let ay(v) = ybot - calc.log(v, base: 10) * 193.5 // v=1→480, 10→286.5, 100→93
#let axl(dec) = ax0 + dec * 130.67
#let bxl(dec) = bx0 + dec * 392

// ------------------------- 数据点 -------------------------
// (a) 方点 S25N-10G
#let sq-a = (
  (199, 147), (237, 160), (270, 191), (270, 206), (297, 213), (296, 236),
  (318, 230), (318, 245),
)
// (a) 圆点 S25N-18G
#let ci-a = (
  (283, 232), (283, 255), (323, 271), (354, 276), (354, 290), (380, 288),
  (403, 268), (403, 285), (403, 300),
)
// (a) 关联式上的小黑点（d ~ ε^-0.45，对数坐标中的直线）
#let dots-a = range(0, 18).map(k => {
  let x = 201 + k * 12
  (x, 163 + (x - 201) * 0.667)
})
// (b) 方点
#let sq-b = (
  (654, 151), (692, 163), (727, 200), (752, 222), (770, 235), (795, 250),
)
// (b) 圆点
#let ci-b = (
  (753, 242), (779, 259), (802, 271), (822, 280), (840, 279), (865, 288),
  (888, 277),
)

// ------------------------- 绘图函数 -------------------------
// 空心圆（半径 7.5 px）
#let circ(cx, cy) = {
  draw.circle(P(cx, cy), radius: 7.5 * u, fill: white, stroke: st-mark)
}
// 空心方块（边长 15 px）
#let squ(cx, cy) = {
  draw.rect(P(cx - 7.5, cy - 7.5), P(cx + 7.5, cy + 7.5), fill: white, stroke: st-mark)
}
// 带端帽的误差棒（竖直，半长 h）
#let errbar(cx, cy, h) = {
  draw.line(P(cx, cy - h), P(cx, cy + h), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(cx - 5, cy - h), P(cx + 5, cy - h), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(cx - 5, cy + h), P(cx + 5, cy + h), stroke: stroke(paint: c-ink, thickness: 1.2pt))
}
// 对数坐标轴刻度：decade 起点 x0，step px/数量级，n 个数量级；
//   主刻度每数量级、次刻度 2..9；上下两侧向内
#let log-x-ticks(x0, step, n) = {
  for k in range(0, n + 1) {
    let px = x0 + k * step
    draw.line(P(px, ybot), P(px, ybot - 13), stroke: st-tick)
    draw.line(P(px, ytop), P(px, ytop + 13), stroke: st-tick)
    for m in range(2, 10) {
      if k < n {
        let mx = px + step * calc.log(m, base: 10)
        draw.line(P(mx, ybot), P(mx, ybot - 7), stroke: st-tick)
        draw.line(P(mx, ytop), P(mx, ytop + 7), stroke: st-tick)
      }
    }
  }
}
// 纵轴对数刻度（1..100），左右两侧向内
#let log-y-ticks(x0, x1) = {
  for k in range(0, 3) {
    let py = ybot - k * 193.5
    draw.line(P(x0, py), P(x0 + 13, py), stroke: st-tick)
    draw.line(P(x1 - 13, py), P(x1, py), stroke: st-tick)
    for m in range(2, 10) {
      if k < 2 {
        let my = py - 193.5 * calc.log(m, base: 10)
        draw.line(P(x0, my), P(x0 + 7, my), stroke: st-tick)
        draw.line(P(x1 - 7, my), P(x1, my), stroke: st-tick)
      }
    }
  }
}

// =====================================================================
#canvas({
  // 白色底板固定整页边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================================================================
  // (a) 左图：d_3,2 vs 能量耗散率 ε
  // ================================================================
  // 参考网格线（ε = 1e3、1e4；d = 10 μm）
  draw.line(P(axl(1), ytop), P(axl(1), ybot), stroke: stroke(paint: c-grid, thickness: 1pt))
  draw.line(P(axl(2), ytop), P(axl(2), ybot), stroke: stroke(paint: c-grid, thickness: 1pt))
  draw.line(P(ax0, ay(10)), P(ax1, ay(10)), stroke: stroke(paint: c-grid, thickness: 1pt))

  // 关联式小黑点（d ~ ε^-0.45）
  for (x, y) in dots-a {
    draw.circle(P(x, y), radius: 3.2 * u, fill: c-ink, stroke: none)
  }

  // 误差棒（画在数据点下方）
  errbar(270, 191, 13)
  errbar(296, 236, 13)
  errbar(403, 283, 10)
  errbar(354, 282, 9)

  // 数据点
  for (cx, cy) in sq-a { squ(cx, cy) }
  for (cx, cy) in ci-a { circ(cx, cy) }

  // 坐标框与刻度
  draw.rect(P(ax0, ytop), P(ax1, ybot), stroke: st-frame)
  log-x-ticks(ax0, 130.67, 3)
  log-y-ticks(ax0, ax1)

  // 刻度标签
  for (k, lab) in ("2", "3", "4", "5").enumerate() {
    draw.content(P(axl(k), 505),
      text(size: 8.95pt, fill: c-ink, math.equation(block: false, $10^(#lab)$)), anchor: "center")
  }
  draw.content(P(92, ay(100)), text(size: 8.95pt, fill: c-ink)[100], anchor: "east")
  draw.content(P(92, ay(10)), text(size: 8.95pt, fill: c-ink)[10], anchor: "east")
  draw.content(P(92, ay(1)), text(size: 8.95pt, fill: c-ink)[1], anchor: "east")

  // 面板编号 (a)
  draw.circle(P(32, 29), radius: 18 * u, stroke: stroke(paint: c-ink, thickness: 1.8pt))
  draw.content(P(32, 29),
    text(size: 10.22pt, weight: "bold", style: "italic", fill: c-ink)[a], anchor: "center")

  // 轴标题
  draw.content(P(35, 287), angle: 90deg,
    text(size: 9.59pt, fill: c-ink)[Sauter mean diameter #emph[d]#sub[3,2] [μm]])
  draw.content(P(300, 540),
    text(size: 9.59pt, fill: c-ink)[
      Energy dissipation rate #math.equation(block: false, $epsilon$) [Wkg#super[−1]]
    ], anchor: "center")

  // 图例框（左下角）
  draw.rect(P(117, 405), P(258, 466), radius: 10 * u, fill: white, stroke: st-box)
  circ(134, 424)
  draw.content(P(148, 424), text(size: 7.67pt, fill: c-ink)[S25N-18G], anchor: "west")
  squ(134, 446)
  draw.content(P(148, 446), text(size: 7.67pt, fill: c-ink)[S25N-10G], anchor: "west")

  // 关联式圆角框（右上）
  draw.rect(P(338, 146), P(468, 206), radius: 10 * u, fill: white, stroke: st-box)
  draw.content(P(402, 165),
    text(size: 9.59pt, fill: c-ink)[
      #emph[d]#sub[3,2] ∼ #math.equation(block: false, $epsilon^(-0.45)$)
    ], anchor: "center")
  draw.content(P(402, 190),
    text(size: 9.59pt, fill: c-ink)[R#super[2] = 0.85], anchor: "center")

  // ================================================================
  // (b) 右图：d_3,2 vs 尖端速度/间隙宽度
  // ================================================================
  // 参考网格线（d = 10 μm）
  draw.line(P(bx0, ay(10)), P(bx1, ay(10)), stroke: stroke(paint: c-grid, thickness: 1pt))

  // 拟合虚线（(w_tip/d_gap)^-1.67）
  draw.line(P(636, 141), P(752, 236), stroke: st-dash)

  // 误差棒
  errbar(727, 200, 15)
  errbar(888, 277, 22)

  // 数据点
  for (cx, cy) in sq-b { squ(cx, cy) }
  for (cx, cy) in ci-b { circ(cx, cy) }

  // 坐标框与刻度
  draw.rect(P(bx0, ytop), P(bx1, ybot), stroke: st-frame)
  log-x-ticks(bx0, 392, 1)
  log-y-ticks(bx0, bx1)

  // 刻度标签
  draw.content(P(bx0, 505),
    text(size: 8.95pt, fill: c-ink, math.equation(block: false, $10^4$)), anchor: "center")
  draw.content(P(bx1, 505),
    text(size: 8.95pt, fill: c-ink, math.equation(block: false, $10^5$)), anchor: "center")
  draw.content(P(623, ay(100)), text(size: 8.95pt, fill: c-ink)[100], anchor: "east")
  draw.content(P(623, ay(10)), text(size: 8.95pt, fill: c-ink)[10], anchor: "east")
  draw.content(P(623, ay(1)), text(size: 8.95pt, fill: c-ink)[1], anchor: "east")

  // 面板编号 (b)
  draw.circle(P(545, 29), radius: 18 * u, stroke: stroke(paint: c-ink, thickness: 1.8pt))
  draw.content(P(545, 29),
    text(size: 10.22pt, weight: "bold", style: "italic", fill: c-ink)[b], anchor: "center")

  // 轴标题
  draw.content(P(550, 287), angle: 90deg,
    text(size: 9.59pt, fill: c-ink)[Sauter mean diameter #emph[d]#sub[3,2] [μm]])
  draw.content(P(831, 540),
    text(size: 9.59pt, fill: c-ink)[
      Tip speed #emph[w]#sub[尖端] / gap width [s#super[−1]]
    ], anchor: "center")

  // 关联式圆角框（右上）
  draw.rect(P(836, 158), P(1010, 242), radius: 12 * u, fill: white, stroke: st-box)
  draw.content(P(922, 181),
    text(size: 7.67pt, fill: c-ink)[
      #emph[d]#sub[3,2] ∼ (#emph[w]#sub[尖端]/#emph[d]#sub[间隙])#super[−1.67]
    ], anchor: "center")
  draw.content(P(922, 222),
    text(size: 9.59pt, fill: c-ink)[R#super[2] = 0.95], anchor: "center")
})
