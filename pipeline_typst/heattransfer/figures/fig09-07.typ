// =====================================================================
// 图 9.7 —— 池沸腾实验数据与式 (9.4) 的比较（双对数坐标）
// 原图：figures/fig09-07.png（1072×1510）
// 数据点按原图像素位置换算为对数值后标绘，保留全部图例、刻度与侧边示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1072
#let H = 1510
#let wcm = 10.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.0pt, lang: "zh", region: "cn")

// 坐标框与对数刻度换算
#let X0 = 260.0
#let X1 = 1015.0
#let Y0 = 40.0
#let Y1 = 1325.0
#let lx(v) = X0 + (calc.log(v / 0.005, base: 10) / calc.log(0.3 / 0.005, base: 10)) * (X1 - X0)
#let ly(v) = Y1 - (calc.log(v / 0.1, base: 10) / 3.0) * (Y1 - Y0)
#let px(x, y) = (lx(x), ly(y))

// 数据点标记
#let marker(kind, x, y) = {
  let p = px(x, y)
  if kind == "o-open" {
    draw.circle(P(p.at(0), p.at(1)), radius: 6.2 * u, fill: white, stroke: st(ink, 0.9pt))
  } else if kind == "o-fill" {
    draw.circle(P(p.at(0), p.at(1)), radius: 6.2 * u, fill: ink, stroke: st(ink, 0.9pt))
  } else if kind == "t-open" {
    pl(((p.at(0), p.at(1) - 7), (p.at(0) - 6.5, p.at(1) + 5.5), (p.at(0) + 6.5, p.at(1) + 5.5)),
      stroke: st(ink, 0.9pt), fill: white, close: true)
  } else if kind == "t-fill" {
    pl(((p.at(0), p.at(1) - 7), (p.at(0) - 6.5, p.at(1) + 5.5), (p.at(0) + 6.5, p.at(1) + 5.5)),
      stroke: st(ink, 0.9pt), fill: ink, close: true)
  } else if kind == "cross" {
    draw.line(P(p.at(0) - 5, p.at(1) - 5), P(p.at(0) + 5, p.at(1) + 5), stroke: st(ink, 1.1pt))
    draw.line(P(p.at(0) - 5, p.at(1) + 5), P(p.at(0) + 5, p.at(1) - 5), stroke: st(ink, 1.1pt))
  } else if kind == "sq" {
    rect(p.at(0) - 6, p.at(1) - 6, p.at(0) + 6, p.at(1) + 6, fill: white, stroke: st(ink, 0.9pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 坐标框 =================
  rect(X0, Y0, X1, Y1, stroke: st(ink, 1.2pt))
  // 主刻度与标签
  for (v, lab) in ((0.1, [0.1]), (1.0, [1.0]), (10.0, [10]), (100.0, [100])) {
    let y = ly(v)
    pl(((X0 - 14, y), (X0, y)), stroke: st(ink, 1.0pt))
    txt(X0 - 20, y, lab, size: 7.5pt, anchor: "east")
  }
  for (v, lab) in ((0.005, [0.005]), (0.01, [0.01]), (0.1, [0.1]), (0.3, [0.3])) {
    let x = lx(v)
    pl(((x, Y1), (x, Y1 + 14)), stroke: st(ink, 1.0pt))
    txt(x, Y1 + 34, lab, size: 7.5pt)
  }
  // 对数次刻度（底、左、顶、右）
  for i in range(-30, 0) {
    let v = calc.pow(10, i / 10)
    if v >= 0.1 and v <= 100 {
      let y = ly(v)
      let tl = if calc.rem(i, 10) == 0 { 14 } else { 8 }
      pl(((X0, y), (X0 + tl, y)), stroke: st(ink, 0.7pt))
      pl(((X1 - tl, y), (X1, y)), stroke: st(ink, 0.7pt))
    }
  }
  for i in range(-27, -5) {
    let v = calc.pow(10, i / 10)
    if v >= 0.005 and v <= 0.3 {
      let x = lx(v)
      let tl = if calc.rem(i, 10) == 0 { 14 } else { 8 }
      pl(((x, Y0), (x, Y0 + tl)), stroke: st(ink, 0.7pt))
      pl(((x, Y1 - tl), (x, Y1)), stroke: st(ink, 0.7pt))
    }
  }

  // ================= 式 (9.4) 直线 =================
  let a = px(0.0076, 0.115)
  let b = px(0.052, 68)
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(ink, 1.0pt))
  // 引线标注
  arr((700, 590), (560, 510), t: 0.9pt)
  txt(710, 595, [式 (9.4)], size: 7.5pt, anchor: "west")

  // ================= 实验数据点 =================
  // 1 atm：空心圆
  for (x, y) in ((0.0060, 0.14), (0.0070, 0.38), (0.0090, 1.5), (0.0128, 3.2), (0.0152, 4.4), (0.0178, 5.6)) {
    marker("o-open", x, y)
  }
  // 2.6 atm：空心三角
  for (x, y) in ((0.0096, 0.34), (0.0110, 0.30), (0.0155, 1.32), (0.0245, 4.4), (0.0305, 8.4),
    (0.0375, 11.2), (0.0420, 15.8), (0.0550, 24.5), (0.0605, 14.6), (0.0690, 22.5)) {
    marker("t-open", x, y)
  }
  // 52.4 atm：实心圆
  for (x, y) in ((0.0098, 0.32), (0.0118, 1.05), (0.0210, 2.6), (0.0255, 5.2), (0.0335, 12.0),
    (0.0460, 24.0), (0.0580, 37.5)) {
    marker("o-fill", x, y)
  }
  // 82 atm：实心三角
  for (x, y) in ((0.0130, 1.85), (0.0200, 5.2), (0.0385, 18.5), (0.0470, 17.5), (0.0500, 44.0),
    (0.0580, 50.0), (0.0660, 63.0)) {
    marker("t-fill", x, y)
  }
  // 109 atm：×
  for (x, y) in ((0.0100, 0.55), (0.0165, 2.55), (0.0215, 3.6), (0.0280, 11.8), (0.0350, 13.5),
    (0.0450, 31.0), (0.0525, 37.0), (0.0620, 68.0)) {
    marker("cross", x, y)
  }
  // 167.7 atm：方块
  for (x, y) in ((0.0118, 0.74), (0.0215, 3.1), (0.0290, 10.8), (0.0380, 17.5), (0.0410, 24.5),
    (0.0520, 29.5), (0.0580, 44.0), (0.0620, 60.0)) {
    marker("sq", x, y)
  }

  // ================= 图例 =================
  let legx = 0.045
  let items = (("o-open", [1 atm]), ("t-open", [2.6 atm]), ("o-fill", [52.4 atm]),
    ("t-fill", [82 atm]), ("cross", [109 atm]), ("sq", [167.7 atm]))
  for (i, (kind, lab)) in items.enumerate() {
    let yy = 0.62 / calc.pow(1.35, i)
    marker(kind, legx, yy)
    let pp = px(legx, yy)
    txt(pp.at(0) + 26, pp.at(1), lab, size: 7.5pt, anchor: "west")
  }

  // ================= 侧边形状因子示意 =================
  // 竖直基线
  draw.line(P(25, 500), P(25, 720), stroke: st(ink, 1.0pt))
  draw.line(P(25, 720), P(160, 760), stroke: st(ink, 1.0pt))
  draw.line(P(25, 500), P(95, 500), stroke: st(ink, 1.0pt))
  arr((70, 740), (130, 750), t: 0.9pt)
  // 旋转文字：σ 与 g(ρ_f−ρ_g)/σ
  txt(62, 610, [$sigma$], size: 7pt, angle: 90deg)
  txt(118, 610, [$g (rho_f - rho_g) \/ sigma$], size: 7pt, angle: 90deg)
  txt(95, 870, [$a / (mu h_"fg")$], size: 7pt, angle: 90deg)

  // ================= 坐标轴标题 =================
  // 纵轴标题（旋转放在图左侧、侧边示意下方）
  txt(48, 830, [$a / (mu h_"fg")$], size: 7.5pt, angle: 90deg)
  // 横轴标题
  txt((X0 + X1) / 2, 1430, [$c_p (T_w - T_"sat") / (h_"fg" Pr^(1.0))$], size: 8pt)
})
