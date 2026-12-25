// =====================================================================
// 图 ch04_fig05 —— 两种模型训练/验证/测试 MSE 损失曲线与统计指标
// 原图 923×432：a 43 个 epoch，b 22 个 epoch；纵轴对数坐标 Mean Squared Error
// 曲线按原图趋势近似量取，原图绿色圈标出 Best 位置
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 923
#let H = 432
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh", region: "cn")

// 对数坐标映射：y 数据域 [0.005, 1]（log10 -2.3..0），像素 [bottom, top]
#let logmap(y0, y1, v) = y1 - (calc.log(v, base: 10) + 2.3) / 2.3 * (y1 - y0)
// 折线绘制
#let plot(x0, x1, y0, y1, xs-data, data, col, thick: 0.9pt) = {
  let pp = ()
  for i in range(data.len()) {
    let x = x0 + xs-data.at(i) / xs-data.at(xs-data.len() - 1) * (x1 - x0)
    pp.push((x, logmap(y0, y1, data.at(i))))
  }
  ln(pp, stroke: (paint: col, thickness: thick))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 面板 a（左：43 epochs） =================
  let ax0 = 70; let ax1 = 446; let ay0 = 24; let ay1 = 344
  rect(ax0, ay0, ax1, ay1, fill: white, stroke: 0.8pt)
  // y 对数刻度 10^0, 10^-1, 10^-2
  for p in (0, -1, -2) {
    let y = ay1 - (p + 2.3) / 2.3 * (ay1 - ay0)
    txt(ax0 - 6, y, [$10^#(p)$], size: 7.5pt, anchor: "east")
    ln(((ax0, y), (ax0 + 4, y)), stroke: 0.6pt)
  }
  // x 刻度 0,5,...,40
  for xv in (0, 5, 10, 15, 20, 25, 30, 35, 40) {
    let x = ax0 + xv / 43 * (ax1 - ax0)
    ln(((x, ay1), (x, ay1 - 4)), stroke: 0.6pt)
    txt(x, ay1 + 12, str(xv), size: 7.5pt)
  }
  draw.content(P(22, (ay0 + ay1) / 2), anchor: "center", text(size: 9pt, rotate(-90deg, reflow: true)[均方误差（MSE）]))
  txt((ax0 + ax1) / 2, ay1 + 34, [43 轮], size: 9pt)
  // 数据曲线（42 点）
  let xs-a = range(42)
  let train-a = (0.92, 0.85, 0.82, 0.80, 0.62, 0.30, 0.095, 0.065, 0.048, 0.042, 0.036, 0.032, 0.029, 0.026, 0.024, 0.022, 0.021, 0.019, 0.018, 0.016, 0.014, 0.013, 0.012, 0.0115, 0.011, 0.0105, 0.010, 0.0095, 0.009, 0.0088, 0.0085, 0.0082, 0.0080, 0.0078, 0.0076, 0.0075, 0.0074, 0.0073, 0.0072, 0.0071, 0.0070, 0.0066)
  let val-a = (0.92, 0.88, 0.84, 0.82, 0.68, 0.32, 0.105, 0.070, 0.050, 0.046, 0.040, 0.038, 0.036, 0.034, 0.033, 0.032, 0.031, 0.030, 0.030, 0.029, 0.028, 0.027, 0.026, 0.025, 0.024, 0.024, 0.023, 0.022, 0.022, 0.0225, 0.0225, 0.023, 0.0235, 0.024, 0.024, 0.0235, 0.023, 0.022, 0.021, 0.020, 0.019, 0.0185)
  let test-a = (0.93, 0.90, 0.87, 0.84, 0.70, 0.34, 0.14, 0.09, 0.062, 0.060, 0.056, 0.055, 0.052, 0.050, 0.047, 0.045, 0.043, 0.041, 0.040, 0.039, 0.037, 0.035, 0.034, 0.032, 0.031, 0.030, 0.029, 0.028, 0.027, 0.026, 0.025, 0.024, 0.024, 0.0235, 0.023, 0.0225, 0.022, 0.0215, 0.021, 0.0205, 0.020, 0.0195)
  plot(ax0, ax1, ay0, ay1, xs-a, train-a, black, thick: 1.1pt)
  plot(ax0, ax1, ay0, ay1, xs-a, val-a, rgb("#d04040"), thick: 0.9pt)
  plot(ax0, ax1, ay0, ay1, xs-a, test-a, rgb("#e07020"), thick: 0.9pt)
  // 绿色竖线（epoch 36）与绿圈
  let bx = ax0 + 36 / 43 * (ax1 - ax0)
  ln(((bx, ay0), (bx, ay1)), stroke: (paint: rgb("#40a040"), thickness: 0.7pt))
  circ(bx, logmap(ay0, ay1, 0.023), 7, fill: none, stroke: (paint: rgb("#40a040"), thickness: 1.1pt))
  // 统计文字
  let stat-a = ("训练样本：952", "测试样本：238", "训练 RMSE = 0.19 m/s", "测试 RMSE = 0.20 m/s", "训练 R = 0.90", "测试 R = 0.88")
  for i in range(stat-a.len()) { txt(220, 48 + i * 14, stat-a.at(i), size: 7.2pt, anchor: "west") }
  // 图例
  rect(372, 32, 440, 92, fill: white, stroke: 0.6pt)
  let leg-a = ((black, "训练"), (rgb("#d04040"), "验证"), (rgb("#e07020"), "测试"), (rgb("#40a040"), "最佳"))
  for i in range(4) {
    ln(((376, 42 + i * 13), (396, 42 + i * 13)), stroke: (paint: leg-a.at(i).at(0), thickness: 1.0pt))
    txt(400, 42 + i * 13, leg-a.at(i).at(1), size: 6.8pt, anchor: "west")
  }
  txt(56, 400, [a], size: 11pt, weight: "bold")

  // ================= 面板 b（右：22 epochs） =================
  let bx0 = 520; let bx1 = 896; let by0 = 24; let by1 = 344
  rect(bx0, by0, bx1, by1, fill: white, stroke: 0.8pt)
  for p in (0, -1, -2, -3) {
    let y = by1 - (p + 3) / 3.0 * (by1 - by0)
    txt(bx0 - 6, y, [$10^#(p)$], size: 7.5pt, anchor: "east")
    ln(((bx0, y), (bx0 + 4, y)), stroke: 0.6pt)
  }
  for xv in (0, 2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22) {
    let x = bx0 + xv / 22 * (bx1 - bx0)
    ln(((x, by1), (x, by1 - 4)), stroke: 0.6pt)
    txt(x, by1 + 12, str(xv), size: 7.5pt)
  }
  draw.content(P(472, (by0 + by1) / 2), anchor: "center", text(size: 9pt, rotate(-90deg, reflow: true)[均方误差（MSE）]))
  txt((bx0 + bx1) / 2, by1 + 34, [22 轮], size: 9pt)
  let xs-b = range(22)
  // 面板 b 对数范围 [0.001, 1]，重新用统一映射
  let lm(y, v) = by1 - (calc.log(v, base: 10) + 3) / 3 * (by1 - by0)
  let pb(xs-data, data, col, thick: 0.9pt) = {
    let pp = ()
    for i in range(data.len()) {
      let x = bx0 + xs-data.at(i) / 21 * (bx1 - bx0)
      pp.push((x, lm(by1, data.at(i))))
    }
    ln(pp, stroke: (paint: col, thickness: thick))
  }
  let train-b = (0.55, 0.20, 0.12, 0.075, 0.030, 0.018, 0.011, 0.008, 0.006, 0.005, 0.0042, 0.0038, 0.0034, 0.0030, 0.0028, 0.0026, 0.0024, 0.0022, 0.0021, 0.0020, 0.0019, 0.0018)
  let val-b = (0.70, 0.25, 0.13, 0.080, 0.032, 0.019, 0.012, 0.009, 0.007, 0.006, 0.0052, 0.0047, 0.0042, 0.0038, 0.0036, 0.0034, 0.0032, 0.0030, 0.0029, 0.0028, 0.0027, 0.0026)
  let test-b = (0.72, 0.27, 0.14, 0.085, 0.034, 0.020, 0.013, 0.010, 0.008, 0.007, 0.0060, 0.0054, 0.0049, 0.0045, 0.0042, 0.0040, 0.0038, 0.0036, 0.0035, 0.0034, 0.0033, 0.0032)
  pb(xs-b, train-b, black, thick: 1.1pt)
  pb(xs-b, val-b, rgb("#d04040"), thick: 0.9pt)
  pb(xs-b, test-b, rgb("#e07020"), thick: 0.9pt)
  let bxx = bx0 + 16 / 22 * (bx1 - bx0)
  ln(((bxx, by0), (bxx, by1)), stroke: (paint: rgb("#40a040"), thickness: 0.7pt))
  circ(bxx, lm(by1, 0.0033), 7, fill: none, stroke: (paint: rgb("#40a040"), thickness: 1.1pt))
  let stat-b = ("训练样本：952", "测试样本：238", "训练 RMSE = 8.15 *", "测试 RMSE = 8.72*", "训练 R = 0.99", "测试 R = 0.99")
  for i in range(stat-b.len()) { txt(660, 48 + i * 14, stat-b.at(i), size: 7.2pt, anchor: "west") }
  rect(822, 32, 890, 92, fill: white, stroke: 0.6pt)
  for i in range(4) {
    ln(((826, 42 + i * 13), (846, 42 + i * 13)), stroke: (paint: leg-a.at(i).at(0), thickness: 1.0pt))
    txt(850, 42 + i * 13, leg-a.at(i).at(1), size: 6.8pt, anchor: "west")
  }
  txt(506, 400, [b], size: 11pt, weight: "bold")
})
