// F13115：量子-经典通信速率区域图（EAC/CEF-TP/EAQ/LSD/CEQ 等边界点与 I、II、III 区域）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 937 / 1681, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1681
#let H = 937
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt

#let ink = rgb("#111111")
#let gray = rgb("#8a8a8a")
#let purple = rgb("#b39ddb")
#let pink = rgb("#ffb3a1")

// 数据坐标 → 像素：绘图区 x 120..1560（量子通信率 0..1.1），y 885..120（纠缠消耗率 0..0.95）
#let X(q) = 120 + q / 1.1 * 1440
#let Y(e) = 885 - e / 0.95 * 765
#let D(q, e) = P(X(q), Y(e))

#let T(x, y, body, sz: 26, anchor: "center", rot: 0deg, fnt: "Arial") = draw.content(
  P(x, y), anchor: anchor, rotate(rot, text(font: fnt, size: L(sz), fill: ink, body))
)

// 关键顶点（数据坐标）
#let EAC = (0.0, 0.80)
#let CEFTP = (1.0, 0.27)
#let LSD = (0.93, 0.235)
#let EAQ = (0.93, 0.175)
#let CEQ = (0.74, 0.12)
#let CEFSD = (0.22, 0.14)
#let ED = (0.46, 0.16)
#let TOPR = (1.05, 0.80)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 填充区域 =====
  // I（紫）：顶部大三角形区域
  draw.line(D(EAC.at(0), EAC.at(1)), D(TOPR.at(0), TOPR.at(1)), D(CEFTP.at(0), CEFTP.at(1)), D(CEQ.at(0), CEQ.at(1)), close: true, fill: purple, stroke: (paint: ink, thickness: L(3)))
  // III（粉）：下方大区域
  draw.line(D(EAC.at(0), EAC.at(1)), D(CEQ.at(0), CEQ.at(1)), D(CEFSD.at(0), CEFSD.at(1)), D(0.05, 0.05), close: true, fill: pink, stroke: (paint: ink, thickness: L(3)))
  // II（蓝）：CEF-TP 附近小三角形
  draw.line(D(CEFTP.at(0), CEFTP.at(1)), D(EAQ.at(0), EAQ.at(1)), D(LSD.at(0), LSD.at(1)), close: true, fill: rgb("#7b9be0"), stroke: (paint: ink, thickness: L(3)))
  // 绿色小区域（CEF-TP 东北）
  draw.line(D(LSD.at(0), LSD.at(1)), D(CEFTP.at(0), CEFTP.at(1)), D(1.0, 0.33), close: true, fill: rgb("#8fd18f"), stroke: (paint: ink, thickness: L(3)))

  // 内部连线：EAC→CEQ、EAC→CEF-TP、CEQ→CEF-TP、CEQ→CEF-SD、CEQ→EAQ、CEQ→ED
  draw.line(D(EAC.at(0), EAC.at(1)), D(CEQ.at(0), CEQ.at(1)), stroke: (paint: ink, thickness: L(3)))
  draw.line(D(EAC.at(0), EAC.at(1)), D(CEFTP.at(0), CEFTP.at(1)), stroke: (paint: ink, thickness: L(3)))
  draw.line(D(CEQ.at(0), CEQ.at(1)), D(CEFTP.at(0), CEFTP.at(1)), stroke: (paint: ink, thickness: L(3)))
  draw.line(D(CEQ.at(0), CEQ.at(1)), D(CEFSD.at(0), CEFSD.at(1)), stroke: (paint: ink, thickness: L(3)))
  draw.line(D(CEQ.at(0), CEQ.at(1)), D(EAQ.at(0), EAQ.at(1)), stroke: (paint: ink, thickness: L(3)))
  draw.line(D(CEQ.at(0), CEQ.at(1)), D(ED.at(0), ED.at(1)), stroke: (paint: ink, thickness: L(3)))

  // ===== 坐标轴 =====
  draw.line(D(0, 0), D(1.12, 0), stroke: (paint: ink, thickness: L(3)))
  draw.line(D(0, 0), D(0, 0.95), stroke: (paint: ink, thickness: L(3)))
  for i in range(12) {
    let q = i * 0.1
    draw.line(D(q, 0), D(q, -0.012), stroke: (paint: ink, thickness: L(2.5)))
    if i < 11 { T(X(q), 905, str(calc.round(q * 10) / 10), sz: 24) }
  }
  for i in range(10) {
    let e = i * 0.1
    draw.line(D(0, e), D(-0.012, e), stroke: (paint: ink, thickness: L(2.5)))
    T(100, Y(e) + 4, str(calc.round(e * 10) / 10), sz: 24, anchor: "end")
  }
  T(820, 960, "量子通信速率", sz: 28)
  T(60, 500, "纠缠消耗速率", sz: 28, rot: -90deg)

  // ===== 区域数字标签 =====
  T(X(0.75), Y(0.55), "I", sz: 40)
  T(X(0.93), Y(0.15), "II", sz: 34)
  T(X(0.45), Y(0.32), "III", sz: 40)

  // ===== 边界点标签 =====
  T(X(0.02), Y(0.81) - 22, "EAC", sz: 26)
  T(X(0.22), Y(0.12) + 26, "CEF-SD", sz: 24)
  T(X(0.46), Y(0.15) + 26, "ED", sz: 26)
  T(X(0.74), Y(0.10) + 28, "CEQ", sz: 24)
  T(X(0.95), Y(0.17) + 30, "EAQ", sz: 26)
  T(X(0.92), Y(0.24) + 2, "LSD", sz: 24)
  T(X(1.02), Y(0.28) - 4, "CEF-TP", sz: 26, anchor: "start")
  T(X(0.88), Y(0.26) - 4, "CEF", sz: 24)
})
