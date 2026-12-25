// =====================================================================
// 图 16.7 —— 血液中氧的运输形式（CeTZ 手绘矢量重绘）
// 原图：figures/fig16.7.png（1500×1320 px）
// 横轴：PO2（mmHg，0–100，右侧经断轴到 600）；
// 左轴：血红蛋白氧饱和度（%）；右轴：O2 浓度（mL/100 mL 血液）。
// 实线（栗色）= 与血红蛋白结合的 O2（97.5% 饱和 ≈ 20.5 mL/100 mL）；
// 下方点线 = 物理溶解的 O2（约 0.3 mL/100 mL 每 100 mmHg）；
// 上方点线（棕色）= 总 O2 含量 = 结合 + 溶解。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1320
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#ffffff")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")
#let TAN = rgb("#9a7a58")
#let GRAY = rgb("#d9d9d9")

#let t(x, y, body, size: 12pt, fill: INK, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}
#let pl(pts, col: INK, th: 1pt, dash: none, mark: none) = {
  let st = if dash == none { (paint: col, thickness: th) } else { (paint: col, thickness: th, dash: dash) }
  let xy = pts.map(p => P(p.at(0), p.at(1)))
  if mark != none { draw.line(..xy, stroke: st, mark: (end: mark)) } else { draw.line(..xy, stroke: st) }
}

// 坐标换算
#let OX = 200
#let OY = 1067
#let SX = 9.55        // 每 mmHg（0–100 段）
#let SY = 9.5         // 左轴每 1% 饱和度
#let RX = 1291         // 右纵轴 x
#let RY = 44.5         // 右轴每 1 mL/100 mL
#let X(p) = OX + p * SX
#let Y(s) = OY - s * SY

// Hill 方程：饱和度百分比（p50 = 27 mmHg，n = 2.4）
#let sat(p) = 100 * calc.pow(p, 2.4) / (calc.pow(p, 2.4) + calc.pow(27, 2.4))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 断轴灰色带 ----------
  draw.rect(P(1162, 25), P(1235, 1075), fill: GRAY, stroke: none)

  // ---------- 坐标轴 ----------
  pl(((OX, 117), (OX, OY), (X(100), OY)), th: 2.2pt)
  // 右纵轴（断轴右侧，PO2 = 600 处）
  pl(((RX, 40), (RX, OY)), th: 2.2pt)
  // 横轴刻度 0–100
  for i in (0, 20, 40, 60, 80, 100) {
    let x = X(i)
    pl(((x, OY), (x, OY - 24)), th: 1.8pt)
    t(x, OY + 55, str(i), size: 10.5pt)
  }
  // 断轴右端 600 标签
  t(RX, OY + 55, [600], size: 10.5pt)
  // 左轴刻度 0–100
  for i in (0, 20, 40, 60, 80, 100) {
    let y = Y(i)
    pl(((OX, y), (OX + 24, y)), th: 1.8pt)
    t(OX - 18, y + 7, str(i), size: 10.5pt, anchor: "east")
  }
  // 右轴刻度 0–22（每 2 mL/100 mL）
  for i in range(12) {
    let y = OY - 2 * i * RY
    pl(((RX, y), (RX + 26, y)), th: 1.8pt)
    t(RX + 36, y + 7, str(2 * i), size: 10.5pt, anchor: "west")
  }

  // ---------- 轴标题 ----------
  t(790, 1205, [PO#sub[2]], size: 15pt, weight: "bold")
  t(790, 1285, [(mmHg)], size: 15pt, weight: "bold")
  draw.content(P(52, 590), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 15pt, weight: "bold", fill: INK)[血红蛋白饱和度 (%)]))
  draw.content(P(1470, 590), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 15pt, weight: "bold", fill: INK)[O#sub[2] concentration (mL/100 mL)]))

  // ---------- 与 Hb 结合的 O2（栗色实线）----------
  let comb = ()
  for k in range(51) { let i = 2 * k; comb.push((X(i), Y(sat(i)))) }
  pl(comb, col: MAR, th: 4pt)
  // 断轴右侧：结合 O2 水平段（≈20.5 mL/100 mL）
  pl(((1235, OY - 20.5 * RY), (RX - 32, OY - 20.5 * RY)), col: MAR, th: 4pt)

  // ---------- 总 O2（棕色点线 = 结合 + 溶解）----------
  let tot = ()
  for k in range(51) {
    let i = 2 * k
    // 换算到左轴像素：与结合曲线同位置略高
    tot.push((X(i), Y(sat(i)) - 0.003 * i * RY))
  }
  pl(tot, col: TAN, th: 3pt, dash: (3pt, 3pt))
  pl(((1235, OY - 23.0 * RY), (RX - 28, OY - 23.0 * RY)), col: TAN, th: 3pt, dash: (3pt, 3pt))

  // ---------- 溶解的 O2（棕色点线，近线性）----------
  pl(((OX, OY), (1162, OY - 0.29 * RY)), col: TAN, th: 3pt, dash: (3pt, 3pt))
  pl(((1235, OY - 1.8 * RY), (RX - 20, OY - 1.8 * RY)), col: TAN, th: 3pt, dash: (3pt, 3pt))

  // ---------- 断轴锯齿 ----------
  for y0 in (70, 160, 985, 1040) {
    pl(((1168, y0), (1188, y0), (1199, y0 - 26), (1210, y0 + 26), (1221, y0), (1230, y0)), col: INK, th: 2pt)
  }

  // ---------- 标注与箭头 ----------
  // Total O2
  t(1010, 42, [Total O#sub[2]], size: 11pt)
  pl(((1100, 42), (1138, 42)), col: INK, th: 2.2pt, mark: (symbol: ">", fill: INK))
  pl(((998, 70), (998, 132)), col: INK, th: 2.2pt, mark: (symbol: ">", fill: INK))
  // O2 combined with hemoglobin (Hb)
  t(900, 350, [O#sub[2] combined with], size: 11pt)
  t(900, 415, [血红蛋白 (Hb)], size: 11pt)
  pl(((930, 300), (930, 230)), col: INK, th: 2.2pt, mark: (symbol: ">", fill: INK))
  pl(((930, 510), (930, 440)), col: INK, th: 2.2pt, mark: (symbol: ">", fill: INK))
  // Dissolved O2
  t(965, 920, [Dissolved O#sub[2]], size: 11pt)
  pl(((978, 948), (978, 1022)), col: INK, th: 2.2pt, mark: (symbol: ">", fill: INK))
  pl(((1065, 935), (1140, 998)), col: INK, th: 2.2pt, mark: (symbol: ">", fill: INK))
})
