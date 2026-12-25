// =====================================================================
// 图 8.42 —— 后处理窗口 BeranekJBL-VSpeaker(Plot).ip：扬声器频响四曲线对比
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_42.png（1120×850 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1120
#let Hp = 850
#let Wc = 15
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.4pt, lang: "en")

#let ink = luma(15)
#let blue = rgb("#1a2a9a")
#let brown = rgb("#8a3a5a")
#let panel = rgb("#d8d4cc")

#let polyline(pts, stroke, X, Y) = {
  for i in range(0, pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    draw.line(P(X(a.at(0)), Y(a.at(1))), P(X(b.at(0)), Y(b.at(1))), stroke: stroke)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ------- 标题栏 -------
  for i in range(0, 28) {
    let t = i / 27
    let col = rgb(int(10 + (60 - 10) * t), int(40 + (120 - 40) * t), int(120 + (190 - 120) * t))
    draw.rect(P(i * 40, 0), P(i * 40 + 40, 26), fill: col, stroke: none)
  }
  draw.content(P(520, 13), text(size: 5.8pt, fill: white)[BeranekJBL-VSpeaker(Plot).ip], anchor: "center")
  draw.rect(P(1070, 2), P(1096, 24), fill: luma(230), stroke: 0.5pt + luma(120))
  draw.line(P(1078, 20), P(1088, 20), stroke: 1.2pt + ink)
  draw.rect(P(1098, 2), P(1118, 24), fill: rgb("#e05545"), stroke: 0.5pt + rgb("#a52a1c"))
  draw.line(P(1102, 7), P(1113, 19), stroke: 1.3pt + white)
  draw.line(P(1113, 7), P(1102, 19), stroke: 1.3pt + white)

  // ------- 菜单栏 -------
  draw.rect(P(0, 26), P(Wp, 56), fill: luma(242), stroke: 0.5pt + luma(170))
  for (mx, s) in ((14, "文件"), (72, "选项"), (150, "视图"), (220, "外层"), (292, "帮助")) {
    draw.content(P(mx, 41), text(size: 5.6pt)[#s], anchor: "west")
  }

  // ------- 控制面板 -------
  draw.rect(P(4, 58), P(1116, 168), fill: panel, stroke: 0.6pt + luma(120))
  let groups = (
    (8, 122, "BEGIN:Freq @0b"),
    (134, 48, "0d"),
    (184, 48, "0e"),
    (236, 128, "VSPEA:|U| @1C"),
    (368, 142, "RPN:Ohms @2A"),
    (514, 148, "IMPED:|U| @5C"),
    (666, 152, "RPN:m^3/se @7A"),
    (822, 54, "7B"),
  )
  for (gx, gw, title) in groups {
    draw.rect(P(gx, 64), P(gx + gw, 88), fill: white, stroke: 0.5pt + luma(150))
    draw.content(P(gx + 4, 76), text(size: 5.0pt)[#title], anchor: "west")
  }
  // Y/X 单选框 + 下拉框
  for (gx, gw) in ((8, 122), (368, 142), (514, 148), (666, 152)) {
    draw.circle(P(gx + 8, 104), radius: 5 * u, stroke: 0.6pt + luma(120), fill: white)
    draw.circle(P(gx + 8, 104), radius: 2.5 * u, fill: ink, stroke: none)
    draw.content(P(gx + 16, 104), text(size: 5.0pt)[Y], anchor: "west")
    draw.circle(P(gx + 8, 134), radius: 5 * u, stroke: 0.6pt + luma(120), fill: white)
    draw.content(P(gx + 16, 134), text(size: 5.0pt)[X], anchor: "west")
    draw.rect(P(gx + 34, 98), P(gx + gw - 18, 122), fill: white, stroke: 0.5pt + luma(120))
    let unit = if gx == 8 { "分" } else if gx == 514 { "分" } else { "厘" }
    draw.content(P(gx + 38, 110), text(size: 5.0pt)[#unit], anchor: "west")
    draw.line(P(gx + gw - 26, 108), P(gx + gw - 21, 113), P(gx + gw - 16, 108), stroke: 0.8pt + ink)
    // 小曲线框
    draw.rect(P(gx + 50, 128), P(gx + gw - 24, 158), fill: white, stroke: 0.5pt + luma(120))
  }
  // 小曲线示意（蓝虚线/黑线/蓝点线/棕点线）
  draw.line(P(292, 140), P(300, 146), P(310, 144), P(320, 150), P(330, 148), P(340, 152), P(346, 146), stroke: (paint: blue, thickness: 1.2pt, dash: (4pt, 2pt)))
  draw.line(P(438, 142), P(448, 140), P(460, 150), P(470, 148), P(480, 144), P(490, 150), P(498, 144), stroke: (paint: blue, thickness: 1.2pt, dash: (4pt, 2pt)))
  draw.line(P(592, 140), P(604, 150), P(616, 142), P(628, 148), P(640, 146), P(652, 142), stroke: (paint: brown, thickness: 1.2pt, dash: (1.2pt, 2pt)))
  draw.line(P(744, 142), P(756, 148), P(768, 144), P(780, 148), P(792, 142), P(804, 146), stroke: 1.4pt + ink)
  // 0d/0e/7B 组
  for gx in (134, 184, 822) {
    draw.circle(P(gx + 8, 104), radius: 5 * u, stroke: 0.6pt + luma(120), fill: white)
    draw.content(P(gx + 16, 104), text(size: 5.0pt)[Y], anchor: "west")
    draw.circle(P(gx + 8, 134), radius: 5 * u, stroke: 0.6pt + luma(120), fill: white)
    draw.content(P(gx + 16, 134), text(size: 5.0pt)[X], anchor: "west")
  }

  // ------- 绘图区 -------
  draw.rect(P(4, 172), P(1116, 846), fill: white, stroke: 0.6pt + luma(140))
  draw.content(P(530, 196), text(size: 10pt)[BeranekJBL-VSpeaker(Plot).ip], anchor: "center")

  let x0 = 86
  let x1 = 886
  let yt = 228
  let yb = 780
  let X(f) = x0 + (f - 10) / 90 * (x1 - x0)
  let Y(v) = yb - v / 10 * (yb - yt)
  draw.rect(P(x0, yt), P(x1, yb), stroke: 0.7pt + ink, fill: white)
  // x 刻度 10..100
  for i in range(10, 101) {
    if calc.rem(i, 10) != 0 { continue }
    draw.line(P(X(i), yb), P(X(i), yb + 5), stroke: 0.6pt + ink)
    draw.content(P(X(i), yb + 18), text(size: 6pt)[#i], anchor: "center")
  }
  // y 刻度 0..10 step 2（及次刻度 0.5）
  for i in range(0, 11) {
    let v = i * 1
    draw.line(P(x0, Y(v)), P(x0 + 7, Y(v)), stroke: 0.6pt + ink)
    if calc.rem(i, 2) == 0 {
      let lab = if i == 0 { "0.0" } else { str(i) }
      draw.content(P(x0 - 8, Y(v)), text(size: 6pt)[#lab], anchor: "east")
    }
  }
  for i in range(0, 21) {
    let v = i * 0.5
    draw.line(P(x0, Y(v)), P(x0 + 3, Y(v)), stroke: 0.4pt + luma(130))
  }
  draw.content(P((x0 + x1) / 2, yb + 46), text(size: 7pt, "BEGIN:Freq @0b(-Hz)"), anchor: "center")

  // ---- 曲线（逐点采样） ----
  // 黑色实线 RPN:m^3/se @7A
  let c1 = (
    (10, 0.3), (15, 0.55), (20, 1.0), (25, 1.65), (30, 2.65), (35, 3.9), (40, 5.6),
    (44, 7.0), (47, 8.1), (49, 8.55), (50.5, 8.6), (53, 8.35), (57, 7.55), (62, 6.8),
    (68, 6.2), (75, 5.75), (82, 5.4), (90, 5.05), (96, 4.85), (100, 4.72),
  )
  polyline(c1, 1.7pt + ink, X, Y)

  // 蓝色点划线 RPN:Ohms @2A
  let c2 = (
    (10, 1.0), (15, 1.5), (20, 2.0), (23, 2.65), (26, 3.55), (27.5, 3.9), (30, 3.6),
    (33, 2.9), (37, 2.2), (42, 1.68), (48, 1.5), (53, 1.8), (57, 2.6), (60, 3.6),
    (61.5, 4.3), (63.5, 5.15), (65, 5.2), (67, 4.5), (70, 3.8), (75, 3.0), (82, 2.35),
    (90, 1.75), (96, 1.42), (100, 1.25),
  )
  polyline(c2, (paint: blue, thickness: 1.4pt, dash: (5pt, 2.5pt)), X, Y)

  // 蓝色虚线 VSPEA:|U| @1C
  let c3 = (
    (10, 3.25), (15, 3.45), (20, 3.58), (26, 3.55), (32, 3.42), (38, 3.18), (44, 2.9),
    (49, 2.85), (54, 3.05), (58, 3.45), (62, 3.72), (70, 3.82), (80, 3.86), (90, 3.82), (100, 3.72),
  )
  polyline(c3, (paint: blue, thickness: 1.6pt, dash: (7pt, 3pt)), X, Y)

  // 棕色点线 IMPED:|U| @5C
  let c4 = (
    (10, 3.35), (15, 3.75), (20, 4.25), (26, 5.0), (32, 5.95), (38, 7.0), (42, 7.85),
    (45, 8.45), (46, 8.6), (48, 8.55), (51, 8.15), (55, 7.2), (60, 6.15), (65, 5.1),
    (70, 4.15), (76, 3.2), (82, 2.55), (90, 1.85), (96, 1.45), (100, 1.18),
  )
  polyline(c4, (paint: brown, thickness: 1.4pt, dash: (1.2pt, 2.2pt)), X, Y)

  // 图例
  let lx = 906
  let ly = 236
  let lh = 22
  draw.line(P(lx, ly), P(lx + 42, ly), stroke: (paint: blue, thickness: 1.6pt, dash: (7pt, 3pt)))
  draw.content(P(lx + 48, ly), text(size: 5.0pt , fill: blue, "VSPEA:|U| @1C（10⁻² m³/s）"), anchor: "west")
  draw.line(P(lx, ly + lh), P(lx + 42, ly + lh), stroke: (paint: blue, thickness: 1.4pt, dash: (5pt, 2.5pt)))
  draw.content(P(lx + 48, ly + lh), text(size: 5.0pt , fill: blue, "RPN:Ohms @2A(deca-)"), anchor: "west")
  draw.line(P(lx, ly + 2 * lh), P(lx + 42, ly + 2 * lh), stroke: (paint: brown, thickness: 1.4pt, dash: (1.2pt, 2.2pt)))
  draw.content(P(lx + 48, ly + 2 * lh), text(size: 5.0pt , fill: brown, "IMPED:|U| @5C（10⁻² m³/s）"), anchor: "west")
  draw.line(P(lx, ly + 3 * lh), P(lx + 42, ly + 3 * lh), stroke: 1.7pt + ink)
  draw.content(P(lx + 48, ly + 3 * lh), text(size: 5.0pt, "RPN:m^3/se @7A（10⁻²）"), anchor: "west")
})
