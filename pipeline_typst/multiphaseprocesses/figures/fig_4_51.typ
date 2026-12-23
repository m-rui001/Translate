// =====================================================================
// 图 4.51 —— 表面活性剂浓度对颗粒沉降速度与界面张力的影响（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_51.png（860×914 px）
//
// 上下两联图，共用对数横轴：表面活性剂浓度 c_TX-100 / (mmol L^-1)，1e-3..1e4
//   (a) 归一化沉降速度 v_p/v_{p,St} [-]：黑色实心菱形数据点，
//       并画出 fluid particle（黑实线，≈1.14）与 solid particle（红实线，=1.0）
//       两条参考线；蓝色虚线标出 c = 1 mmol/L。
//   (b) 左轴：界面张力 γ / (mN m^-1)，空心菱形数据点（TX-100，d_p=2.0 mm，
//       1-octanol/water 体系）；右轴：表面覆盖率 Φ=I/I_max [-]，黑色实线。
//       图内左右箭头分别指示数据点对应的左/右纵轴。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 860
#let H = 914
#let u = 16 / W // 画布宽 16 cm
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板（取自原图） -------------------------
#let c-ink  = rgb("#221F20") // 坐标框、文字、黑线
#let c-red  = rgb("#ED1C24") // solid particle 参考线
#let c-blue = rgb("#0EAEE5") // c = 1 mmol/L 的蓝色虚线

// 线型
#let st-frame = stroke(paint: c-ink, thickness: 2pt, join: "miter")
#let st-tick  = stroke(paint: c-ink, thickness: 1.6pt)
#let st-curve = stroke(paint: c-ink, thickness: 2.2pt, join: "round", cap: "round")
#let st-mark  = stroke(paint: c-ink, thickness: 2.2pt, join: "round")

// ------------------------- 坐标框几何（原图像素） -------------------------
#let xl = 149
#let xr = 740
// (a) 上图：顶 23（1.2）、底 308（≈0.90）；1.0 对应 y=215，每 0.1 对应 96 px
#let at = 23
#let ab = 308
#let ay(v) = 215 - (v - 1.0) * 960
// (b) 下图：左轴 0..10，0 在 y=812，每 1 单位 45.8 px
#let bt = 351
#let bb = 816
#let byL(v) = 812 - v * 45.8
// (b) 右轴 0..1.0，0 在 y=815，每 1.0 对应 462 px
#let byR(phi) = 815 - phi * 462
// 横轴（对数）：c = 10^-3 对应 x=150，每增加 1 个数量级右移 83 px
#let tx(decade) = 150 + decade * 83

// 折线
#let poly(pts, st) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}

// 实心菱形（上图数据点，半对角线 10 px）
#let diamond-filled(cx, cy) = {
  draw.line(
    P(cx, cy - 7.5), P(cx + 7.5, cy), P(cx, cy + 7.5), P(cx - 7.5, cy),
    close: true, fill: c-ink, stroke: none,
  )
}
// 空心菱形（下图数据点，半对角线 8.5 px，白底粗黑边）
#let diamond-open(cx, cy) = {
  draw.line(
    P(cx, cy - 8.5), P(cx + 8.5, cy), P(cx, cy + 8.5), P(cx - 8.5, cy),
    close: true, fill: white, stroke: st-mark,
  )
}
// 开放式箭头（`dir` = -1 向左 / +1 向右），尖端在 x_end
#let open-arrow(x_start, x_end, y, dir) = {
  draw.line(P(x_start, y), P(x_end, y), stroke: stroke(paint: c-ink, thickness: 1.6pt))
  draw.line(
    P(x_end, y), P(x_end - dir * 15, y - 9),
    P(x_end, y), P(x_end - dir * 15, y + 9),
    stroke: stroke(paint: c-ink, thickness: 1.6pt),
  )
}

// ------------------------- 数据点（原图像素坐标） -------------------------
// (a) 黑色实心菱形：v_p/v_p,St 随浓度变化
#let pts-a = (
  (155, 118), (234, 156), (319, 177), (344, 184), (403, 213), (486, 213),
)
// (b) 空心菱形：界面张力数据点
#let pts-b = (
  (232, 440.5), (318, 443), (402, 471), (442, 488), (468, 507),
  (487, 523.5), (511, 564), (527.5, 597.5), (537, 623.5),
  (544.3, 678.3), (551.5, 711.5), (558.5, 737.5), (563.2, 756.7),
  (570.3, 789.8), (596.7, 789.7),
)
// (b) 表面覆盖率实线（数字化点列）
#let phi-curve = (
  (455, 814), (470, 813), (480, 813), (490, 810), (500, 808), (510, 807),
  (520, 804), (530, 800), (540, 796), (550, 789), (560, 781), (570, 772),
  (580, 760), (590, 742), (600, 725), (610, 706), (620, 682), (630, 650),
  (640, 622), (650, 591), (660, 560), (670, 532), (680, 502), (690, 475),
  (700, 450), (710, 431), (720, 415), (730, 400), (738, 389),
)

// 横轴对数刻度（主刻度每数量级、次刻度 2..9），画在 y0 处、向内（向 plot 内）伸出
#let log-ticks(y0, dir) = {
  for k in range(0, 8) {
    // 主刻度
    draw.line(P(tx(k), y0), P(tx(k), y0 + dir * 14), stroke: st-tick)
    // 次刻度 2..9
    for m in range(2, 10) {
      let px = tx(k) + 83 * calc.log(m, base: 10)
      // 只画落在绘图区内（右框 x=740 以左）的次刻度
      if px < 739 {
        draw.line(P(px, y0), P(px, y0 + dir * 7), stroke: st-tick)
      }
    }
  }
}

// =====================================================================
#canvas({
  // 白色底板固定整页边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 浅灰网格（原图每个数量级与纵轴刻度处） =================
  let grid = stroke(paint: rgb("#D9D9D9"), thickness: 0.8pt)
  for k in range(0, 8) {
    draw.line(P(tx(k), at), P(tx(k), ab), stroke: grid)
    draw.line(P(tx(k), bt), P(tx(k), bb), stroke: grid)
  }
  for v in (0.9, 1.0, 1.1, 1.2) {
    draw.line(P(xl, ay(v)), P(xr, ay(v)), stroke: grid)
  }
  for v in range(0, 11) {
    draw.line(P(xl, byL(v)), P(xr, byL(v)), stroke: grid)
  }

  // ================================================================
  // (a) 上图：归一化沉降速度
  // ================================================================
  // 蓝色虚线：c = 1 mmol/L，贯穿上下两联图（原图为一条连续虚线）
  draw.line(P(401, 25), P(401, 811), stroke: stroke(paint: c-blue, thickness: 1.8pt, dash: (8pt, 4pt)))

  // 两条水平参考线
  draw.line(P(xl, 82.5), P(xr, 82.5), stroke: stroke(paint: c-ink, thickness: 2.4pt)) // fluid particle ≈1.14
  draw.line(P(xl, 213.5), P(xr, 213.5), stroke: stroke(paint: c-red, thickness: 2.2pt)) // solid particle = 1.0

  // 数据点
  for (cx, cy) in pts-a { diamond-filled(cx, cy) }

  // 上图坐标框
  draw.rect(P(xl, at), P(xr, ab), stroke: st-frame)
  // 上下框对数刻度（向内）
  log-ticks(ab, -1)
  // 左右框纵轴刻度（1.2、1.1、1.0、0.9）
  for v in (1.2, 1.1, 1.0, 0.9) {
    let py = ay(v)
    draw.line(P(xl, py), P(xl + 10, py), stroke: st-tick)
    draw.line(P(xr - 10, py), P(xr, py), stroke: st-tick)
  }

  // 上图纵轴刻度数字（右对齐）
  draw.content(P(122, ay(1.2)), text(size: 12pt, fill: c-ink)[1.2], anchor: "east")
  draw.content(P(122, ay(1.1)), text(size: 12pt, fill: c-ink)[1.1], anchor: "east")
  draw.content(P(122, ay(1.0)), text(size: 12pt, fill: c-ink)[1.0], anchor: "east")
  draw.content(P(122, ay(0.9)), text(size: 12pt, fill: c-ink)[0.9], anchor: "east")

  // 上图纵轴标题（两行，逆时针旋转 90°）
  // 第一行：Normalized sedimentation
  draw.content(P(26, 165), angle: 90deg,
    text(size: 14pt, fill: c-ink)[Normalized sedimentation])
  // 第二行：velocity v_p / v_{p,St} [-]
  draw.content(P(62, 165), angle: 90deg,
    text(size: 14pt, fill: c-ink)[
      velocity #emph[v]#sub[p]/#emph[v]#sub[p,St] [−]
    ])

  // ================================================================
  // (b) 下图：界面张力与表面覆盖率
  // ================================================================
  // 表面覆盖率实线（对应右轴）
  poly(phi-curve, st-curve)

  // 界面张力空心菱形数据点
  for (cx, cy) in pts-b { diamond-open(cx, cy) }

  // 下图坐标框
  draw.rect(P(xl, bt), P(xr, bb), stroke: st-frame)
  // 下框对数刻度（向内）；上框无刻度
  log-ticks(bb, -1)

  // 左轴刻度（0..10，每 1 一档，向内侧）
  for v in range(0, 11) {
    let py = byL(v)
    draw.line(P(xl, py), P(xl + 9, py), stroke: st-tick)
    draw.line(P(xr - 9, py), P(xr, py), stroke: st-tick)
  }

  // 左轴刻度数字（0..10，右对齐）
  for v in range(0, 11) {
    draw.content(P(124, byL(v)), text(size: 12pt, fill: c-ink)[#v], anchor: "east")
  }
  // 右轴刻度数字（1.0 → 0.0，保留一位小数，左对齐）
  for k in range(0, 11) {
    let phi = 1.0 - k * 0.1
    let lab = ("1.0", "0.9", "0.8", "0.7", "0.6", "0.5", "0.4", "0.3", "0.2", "0.1", "0.0").at(k)
    draw.content(P(764, byR(phi)), text(size: 12pt, fill: c-ink)[#lab], anchor: "west")
  }

  // 横轴对数刻度标签：10^-3 … 10^4
  for k in range(0, 8) {
    let e = k - 3
    draw.content(P(tx(k), 852),
      text(size: 13pt, fill: c-ink, math.equation(block: false, $10^(#e)$)),
      anchor: "center")
  }

  // 左轴标题（逆时针旋转 90°）：Interfacial tension γ [mN m^-1]
  draw.content(P(62, 584), angle: 90deg,
    text(size: 14pt, fill: c-ink)[
      Interfacial tension #math.equation(block: false, $gamma$) [mN m#super[−1]]
    ])
  // 右轴标题（逆时针旋转 90°）：Surface coverage Φ = I / I_max [-]
  draw.content(P(826, 584), angle: 90deg,
    text(size: 14pt, fill: c-ink)[
      Surface coverage #math.equation(block: false, $Phi = I \/ I_("max")$) [−]
    ])

  // 横轴标题（位于刻度标签下方，居中）
  draw.content(P(447, 886),
    text(size: 14pt, fill: c-ink)[
      Surfactant concentration #emph[c]#sub[TX-100] [mmol L#super[−1]]
    ], anchor: "center")

  // 图内左右箭头（指示数据点读左轴 / 曲线读右轴）
  open-arrow(510, 403, 564, -1) // 向左，指向左轴
  open-arrow(592, 726, 609, 1) // 向右，指向右轴

  // ================= 图例框 =================
  draw.rect(P(182, 604), P(514, 802),
    radius: 10 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.6pt))
  // 体系与表面活性剂信息
  draw.content(P(186, 631), text(size: 14pt, fill: c-ink)[1-octanol/water], anchor: "west")
  draw.content(P(182, 665), text(size: 14pt, fill: c-ink)[TX-100], anchor: "west")
  draw.content(P(182, 698),
    text(size: 14pt, fill: c-ink)[#emph[d]#sub[p] = 2.0 mm], anchor: "west")
  // 线型说明：fluid particle（黑实线）/ solid particle（红实线）
  draw.line(P(182, 742), P(225, 742), stroke: stroke(paint: c-ink, thickness: 2.4pt))
  draw.content(P(254, 742), text(size: 14pt, fill: c-ink)[fluid particle], anchor: "west")
  draw.line(P(182, 784), P(225, 784), stroke: stroke(paint: c-red, thickness: 2.2pt))
  draw.content(P(254, 784), text(size: 14pt, fill: c-ink)[solid particle], anchor: "west")
})
