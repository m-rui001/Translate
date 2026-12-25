// =====================================================================
// 图 3.16 —— σ_z 分布演化与位错屏蔽因子 k_discli 随偶极距离的关系
// 原图：figures/fig_3_16.png（626×744）
// (a)(b)(c) 三阶段 σ_z（-2～2 GPa）分布图；(d) k_discli / k_gb,11 与
// 发射位错数（上轴）/向错偶极距离 a_dc（下轴）的关系及结构单元插图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 626
#let H = 744
#let wcm = 11.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 5.0pt, lang: "en")

// σ_z 分布小图
#let sz-map(x0, y0, x1, y1, strength: 0, label: "(a)") = {
  rect(x0, y0, x1, y1, fill: rgb("#9a9a9a"), stroke: black + 1.0pt)
  let cx = (x0 + x1) / 2
  let cy = (y0 + y1) / 2
  // 水平晶界带（深色点线）
  rect(x0 + 2, cy - 5, x1 - 2, cy + 5, fill: rgb("#6a6a6a"), stroke: none)
  for k in range(0, int((x1 - x0 - 8) / 7)) {
    circ(x0 + 6 + k * 7, cy, 1.3, fill: rgb("#3a3a3a"), stroke: none)
  }
  // 偶极应变瓣
  if strength >= 1 {
    ell(cx - 26, cy - 20, 22, 34, fill: rgb("#3a3a3a"), stroke: none)
    ell(cx + 26, cy + 20, 22, 34, fill: rgb("#c4c4c4"), stroke: none)
    ell(cx - 12, cy + 24, 16, 22, fill: rgb("#c8c8c8"), stroke: none)
    ell(cx + 12, cy - 24, 16, 22, fill: rgb("#3a3a3a"), stroke: none)
  }
  if strength >= 2 {
    ell(cx - 54, cy - 40, 32, 44, fill: rgb("#333333"), stroke: none)
    ell(cx + 54, cy + 40, 32, 44, fill: rgb("#d0d0d0"), stroke: none)
    ell(cx - 28, cy + 42, 22, 28, fill: rgb("#c8c8c8"), stroke: none)
    ell(cx + 28, cy - 42, 22, 28, fill: rgb("#333333"), stroke: none)
  }
  // 白色位错符号（两个相对小三角）
  ln(((cx - 24, cy - 6), (cx - 14, cy), (cx - 24, cy + 6)), close: true, fill: white, stroke: black + 0.8pt)
  ln(((cx + 24, cy - 6), (cx + 14, cy), (cx + 24, cy + 6)), close: true, fill: white, stroke: black + 0.8pt)
  txt(x0 + 16, y0 + 16, label, size: 7.2pt, fill: white)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =================== (a)(b)(c) ===================
  sz-map(8, 10, 202, 282, strength: 0, label: "(a)")
  sz-map(208, 10, 406, 282, strength: 1, label: "(b)")
  sz-map(412, 10, 616, 282, strength: 2, label: "(c)")

  // (a) 色标（σ_z，2～-2 GPa）
  rect(16, 126, 56, 244, fill: rgb("#f4f4f4"), stroke: rgb("#cccccc") + 0.8pt)
  txt(36, 141, [$sigma_z$], size: 5.2pt)
  txt(36, 157, [2], size: 5.2pt)
  txt(36, 167, [0], size: 5.2pt)
  txt(36, 176, [(GPa)], size: 4.0pt)
  for k in range(0, 8) {
    let v = 40 + k * 26
    rect(26, 186 + k * 6, 34, 192 + k * 6, fill: rgb(v, v, v), stroke: none)
  }
  txt(36, 230, [−2], size: 5.2pt)
  // (a) 中白色菱形含“×”
  ln(((84, 110), (94, 122), (84, 134), (74, 122)), close: true, fill: white, stroke: black + 1.0pt)
  draw.line(P(79, 117), P(89, 127), stroke: black + 1.0pt)
  draw.line(P(89, 117), P(79, 127), stroke: black + 1.0pt)
  // 虚线指向右下 (b)
  draw.line(P(94, 130), P(186, 262), stroke: black + 0.9pt, dash: (3pt, 2pt))
  txt(199, 260, [$S$], size: 7.0pt)
  circ(184, 258, 7.5, fill: none, stroke: black + 1.0pt)
  // (b) 虚线指向右下
  draw.line(P(314, 136), P(388, 282), stroke: black + 0.9pt, dash: (3pt, 2pt))

  // =================== (d) 散点图 ===================
  txt(300, 298, [晶界发射的位错数], size: 6.5pt)
  let x0 = 78
  let x1 = 606
  let y0 = 330
  let y1 = 640
  let X(a) = x0 + (a - 1) / 7 * (x1 - x0)
  let Y(k) = y1 - (k - 1.0) / 5.0 * (y1 - y0)
  rect(x0, y0, x1, y1, fill: none, stroke: black + 1.2pt)
  txt(88, 348, [(d)], size: 7.2pt, anchor: "west")
  // 下轴 a_dc 1..8
  for k in range(1, 9) {
    let xx = X(k)
    draw.line(P(xx, y1), P(xx, y1 + 9), stroke: black + 1.0pt)
    draw.line(P(xx, y0), P(xx, y0 - 9), stroke: black + 1.0pt)
    txt(xx, y1 + 24, str(k), size: 5.8pt)
  }
  // 上轴（发射位错数 2,4,6,8,10，与 5 个数据点对齐）
  for (aa, lab) in ((1.45, "2"), (2.95, "4"), (4.5, "6"), (6.05, "8"), (7.55, "10")) {
    txt(X(aa), y0 - 18, lab, size: 5.8pt)
  }
  // 左轴
  for k in range(10, 61, step: 5) {
    let v = k / 10
    let yy = Y(v)
    draw.line(P(x0, yy), P(x0 + 9, yy), stroke: black + 1.0pt)
    draw.line(P(x1, yy), P(x1 - 9, yy), stroke: black + 1.0pt)
    txt(x0 - 6, yy, if calc.rem(k, 10) == 0 { str(k / 10) + ".0" } else { str(k / 10) }, size: 5.8pt, anchor: "east")
  }
  txt(36, 486, [$k_("discli") \/ k_("gb,11")$], size: 6.4pt, rot: -90deg)
  txt(342, 676, [向错偶极间距，$a_("dc")$（nm）], size: 6.5pt)
  // 数据点与拟合直线
  let pts = ((1.45, 1.42), (2.95, 2.60), (4.5, 3.62), (6.05, 4.52), (7.55, 5.34))
  for p in pts {
    circ(X(p.at(0)), Y(p.at(1)), 5.6, fill: black, stroke: none)
  }
  draw.line(P(X(2.9), Y(2.60)), P(X(7.6), Y(5.35)), stroke: black + 1.2pt)

  // =================== 插图（结构单元与位错壁） ===================
  let ib0 = 508
  let ib1 = 620
  rect(334, ib0, 604, ib1, fill: white, stroke: black + 1.4pt)
  // 第一行：结构单元
  rect(340, ib0 + 8, 347, ib0 + 15, fill: black, stroke: none)
  txt(351, ib0 + 12, [结构单元], size: 4.8pt, anchor: "west")
  txt(343, ib0 + 30, [BBCBBCBBCBBBBBBBBBBBBBCBBCBBC], size: 5.0pt, weight: "bold", anchor: "west")
  // 第二行：半无限晶界位错壁
  rect(340, ib0 + 42, 347, ib0 + 49, fill: black, stroke: none)
  txt(351, ib0 + 46, [半无限晶界位错壁], size: 4.6pt, anchor: "west")
  // 位错符号排（左右两段）
  let yb = ib0 + 60
  for bx in (366, 384, 402, 420) {
    ln(((bx - 6, yb - 4), (bx + 6, yb - 4), (bx + 6, yb + 4), (bx - 6, yb + 4)), close: true,
       fill: white, stroke: black + 0.9pt)
    draw.line(P(bx - 8, yb), P(bx + 8, yb), stroke: black + 0.9pt)
  }
  for bx in (512, 530, 548, 566, 584) {
    ln(((bx - 6, yb - 4), (bx + 6, yb - 4), (bx + 6, yb + 4), (bx - 6, yb + 4)), close: true,
       fill: white, stroke: black + 0.9pt)
    draw.line(P(bx - 8, yb), P(bx + 8, yb), stroke: black + 0.9pt)
  }
  // 第三行：向错偶极
  rect(340, ib0 + 68, 347, ib0 + 75, fill: black, stroke: none)
  txt(351, ib0 + 72, [向错偶极], size: 4.8pt, anchor: "west")
  let yd = ib0 + 84
  ln(((438, yd - 4), (452, yd), (438, yd + 4)), close: true, fill: rgb("#333333"), stroke: none)
  ln(((500, yd - 4), (486, yd), (500, yd + 4)), close: true, fill: rgb("#333333"), stroke: none)
  draw.line(P(456, yd), P(482, yd), stroke: black + 1.2pt)
  ln(((456, yd), (463, yd - 3.5), (463, yd + 3.5)), fill: black, stroke: none)
  ln(((482, yd), (475, yd - 3.5), (475, yd + 3.5)), fill: black, stroke: none)
  txt(469, yd - 9, [$a_("discli")$], size: 5.0pt)
  // 底部原子带与 Σ 标签
  for j in range(0, 2) {
    for i in range(0, 43) {
      circ(342 + i * 6.1 + (if calc.rem(j, 2) == 1 { 3.05 } else { 0 }), ib0 + 95 + j * 4.8, 1.8, fill: rgb("#7a7a7a"), stroke: none)
    }
  }
  txt(362, ib0 + 101, [$Sigma$15], size: 4.4pt)
  txt(448, ib0 + 101, [$Sigma$11], size: 4.4pt)
  txt(556, ib0 + 101, [$Sigma$15], size: 4.4pt)
  // 指向数据点的箭头
  arrow((342, 512), (X(2.95) + 6, Y(2.60) + 7), stroke: black + 1.2pt, fill: black, head: 9, wing: 3.6)
})
