// =====================================================================
// 图 ch15_fig06 —— 舰船长度与宽度的概率分布直方图（a/b）
// 原图 924×444：a 长度（m） 20~400，b 宽度（m） 5~65，淡蓝柱 + 统计标注
// 注：柱高按原图分布（集中于特定船型尺度）以解析式近似重绘
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 444
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let barcol = rgb("#9db4d8")
#let dark = rgb("#2a3a5a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= a 长度分布 =================
  let ax0 = 78; let ax1 = 432; let ay0 = 16; let ay1 = 366
  rect(ax0, ay0, ax1, ay1, fill: white, stroke: 0.6pt)
  // y 轴 0~0.013
  for i in range(7) {
    let v = i * 0.002
    let y = ay1 - v / 0.014 * (ay1 - ay0)
    txt(ax0 - 6, y, if i == 0 { "0.000" } else if i == 1 { "0.002" } else { str(calc.round(v * 1000) / 1000) }, size: 7pt, anchor: "east")
  }
  for v in (50, 100, 150, 200, 250, 300, 350, 400) {
    let x = ax0 + v / 420 * (ax1 - ax0)
    txt(x, ay1 + 14, str(v), size: 7.5pt)
    ln(((x, ay1), (x, ay1 - 4)), stroke: 0.5pt)
  }
  txt((ax0 + ax1) / 2, ay1 + 38, [长度（m）], size: 11pt, weight: "bold")
  txt((ax0 + ax1) / 2, ay1 + 60, [a], size: 10pt)
  // 柱：多峰（~28, 95-110, 155, 190, 230, 300, 335）
  let peaks = ((28, 0.0016, 6), (95, 0.0125, 5), (110, 0.0020, 5), (150, 0.0060, 6), (155, 0.0076, 4), (162, 0.0036, 4), (190, 0.0116, 12), (205, 0.0052, 5), (225, 0.0020, 5), (228, 0.0066, 4), (285, 0.0012, 6), (300, 0.0074, 5), (308, 0.0028, 5), (330, 0.0018, 8), (338, 0.0023, 4), (365, 0.0010, 6))
  for p in peaks {
    let center = p.at(0); let amp = p.at(1); let wd = p.at(2)
    let xa = ax0 + (center - wd) / 420 * (ax1 - ax0)
    let xb = ax0 + (center + wd) / 420 * (ax1 - ax0)
    rect(xa, ay1 - amp / 0.014 * (ay1 - ay0), xb, ay1, fill: barcol, stroke: none)
  }
  // 少量低矮连续柱（升序排列的细条）
  for i in range(14) {
    let c = 40 + i * 7
    let amp = 0.0003 + 0.0002 * (i / 14)
    let xa = ax0 + c / 420 * (ax1 - ax0)
    let xb = ax0 + (c + 6) / 420 * (ax1 - ax0)
    rect(xa, ay1 - amp / 0.014 * (ay1 - ay0), xb, ay1, fill: barcol, stroke: none)
  }
  // 统计文字
  txt(ax0 + 150, 62, [最小值：28 m], size: 11pt, anchor: "west")
  txt(ax0 + 150, 86, [最大值：399 m], size: 11pt, anchor: "west")
  txt(ax0 + 150, 110, [均值：172.48 m], size: 11pt, anchor: "west")

  // ================= b 宽度分布 =================
  let bx0 = 524; let bx1 = 880; let by0 = 16; let by1 = 366
  rect(bx0, by0, bx1, by1, fill: white, stroke: 0.6pt)
  for i in range(8) {
    let v = i * 0.02
    let y = by1 - v / 0.14 * (by1 - by0)
    txt(bx0 - 6, y, if i == 0 { "0.00" } else if i == 1 { "0.02" } else { str(v) }, size: 7pt, anchor: "east")
  }
  for v in (10, 20, 30, 40, 50, 60) {
    let x = bx0 + v / 66 * (bx1 - bx0)
    txt(x, by1 + 14, str(v), size: 7.5pt)
    ln(((x, by1), (x, by1 - 4)), stroke: 0.5pt)
  }
  txt((bx0 + bx1) / 2, by1 + 38, [宽度（m）], size: 11pt, weight: "bold")
  txt((bx0 + bx1) / 2, by1 + 60, [b], size: 10pt)
  let peaksb = ((8, 0.002, 1.5), (12, 0.013, 1.5), (14, 0.024, 1.5), (16, 0.017, 1.5), (18, 0.091, 1.4), (20, 0.044, 1.5), (21, 0.062, 1.5), (23, 0.028, 1.5), (25, 0.032, 1.5), (27, 0.020, 1.5), (29, 0.034, 1.5), (31, 0.140, 1.3), (36, 0.008, 1.5), (39, 0.006, 1.5), (41, 0.012, 1.5), (43, 0.014, 1.5), (45, 0.038, 1.6), (46, 0.008, 1.5), (48, 0.010, 1.5), (52, 0.006, 1.5), (57, 0.003, 1.5))
  for p in peaksb {
    let center = p.at(0); let amp = p.at(1); let wd = p.at(2)
    let xa = bx0 + (center - wd) / 66 * (bx1 - bx0)
    let xb = bx0 + (center + wd) / 66 * (bx1 - bx0)
    rect(xa, by1 - amp / 0.14 * (by1 - by0), xb, by1, fill: barcol, stroke: none)
  }
  txt(bx0 + 150, 62, [最小值：6 m], size: 11pt, anchor: "west")
  txt(bx0 + 150, 86, [最大值：65 m], size: 11pt, anchor: "west")
  txt(bx0 + 150, 110, [均值：26.79 m], size: 11pt, anchor: "west")
})
