// 图 1.39：Wenz 曲线：接收噪声级随频率的变化
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 952
#let H = 1238
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 对数坐标：横轴 1–10⁵ Hz，纵轴 −20–120 dB
  let x0 = 105
  let x1 = 915
  let y0 = 65
  let y1 = 1110
  let fx(f) = x0 + (calc.log(f, base: 10)) / 5 * (x1 - x0)
  let fy(v) = y1 - (v + 20) / 140 * (y1 - y0)
  box(P, x0, y0, x1, y1, fill: white, stroke: luma(30), sw: 0.9pt)
  for (f, lab) in ((1, "1"), (10, "10"), (100, "10²"), (1000, "10³"), (10000, "10⁴"), (100000, "10⁵")) {
    let xx = fx(f)
    ln(P, ((xx, y0), (xx, y1)), paint: luma(190), thick: 0.5pt)
    ln(P, ((xx, y1), (xx, y1 + 10)), thick: 0.8pt)
    tx(P, xx, y1 + 28, lab, size: 9pt)
  }
  for v in rstep(-20, 121, 20) {
    let yy = fy(v)
    ln(P, ((x0, yy), (x1, yy)), paint: luma(190), thick: 0.5pt)
    ln(P, ((x0, yy), (x0 - 10, yy)), thick: 0.8pt)
    tx(P, x0 - 16, yy, str(v), size: 9pt, anchor: "east")
  }
  tx(P, 510, y1 + 62, "频率（周/秒）", size: 11pt)
  tx(P, 42, 590, "声压谱级 (dB re 0.0002 dyn/cm²)", size: 10pt, rot: -90deg)
  // 主边界曲线（粗黑线：航运/湍流/风成噪声包络）
  curve(P, ((fx(1), fy(112)), (fx(10), fy(75)), (fx(100), fy(58)), (fx(1000), fy(52)), (fx(10000), fy(30)), (fx(100000), fy(12))), n: 10, paint: ink, thick: 2.2pt)
  // 航运噪声阴影带（约 10–1000 Hz）
  for k in range(0, 9) {
    curve(P, ((fx(4), fy(42 + k * 2.5)), (fx(20), fy(47 + k * 2)), (fx(100), fy(48 + k * 2)), (fx(400), fy(36 + k * 1.2)), (fx(1000), fy(16 + k * 0.7))), n: 8, paint: luma(120), thick: 0.6pt)
  }
  // 风成噪声（Beaufort 1,2,3,5,8）
  for (bf, base) in ((1, 20), (2, 26), (3, 32), (5, 40), (8, 47)) {
    curve(P, ((fx(150), fy(base + 8)), (fx(600), fy(base + 4)), (fx(2000), fy(base + 1)), (fx(8000), fy(base - 12)), (fx(30000), fy(base - 22)), (fx(100000), fy(base - 12))), n: 8, paint: luma(55), thick: 1pt)
    let labx = fx(12000)
    let laby = fy(base - 6)
    circ(P, labx, laby, 11, fill: white, stroke: ink, sw: 0.8pt)
    tx(P, labx, laby, str(bf), size: 8.5pt)
  }
  // 热噪声（高频端上升虚线）
  curve(P, ((fx(15000), fy(0)), (fx(30000), fy(8)), (fx(60000), fy(18)), (fx(100000), fy(24))), n: 8, paint: ink, thick: 1pt, dash: "dashed")
  // 地震/爆炸与降雨
  curve(P, ((fx(1), fy(80)), (fx(5), fy(98)), (fx(20), fy(99)), (fx(50), fy(72)), (fx(100), fy(60))), n: 8, paint: luma(90), thick: 0.8pt, dash: "dashed")
  tx(P, 300, 34, "间歇与局地效应", size: 10pt)
  tx(P, 360, 96, "地震与爆炸", size: 8pt)
  tx(P, 520, 104, "生物噪声", size: 8pt)
  tx(P, 620, 128, "降水", size: 8pt)
  tx(P, 480, 165, "船舶与工业活动", size: 8pt)
  tx(P, 820, 210, "海冰", size: 8pt)
  // KEY 图例框
  box(P, 440, 200, 820, 470, fill: white, stroke: luma(30), sw: 0.8pt)
  tx(P, 630, 222, "图例", size: 10pt, weight: "bold")
  let key = (("主要噪声限值", 2.2pt), ("风生气泡与飞沫噪声", 1pt), ("强降水", 1pt), ("繁忙航运噪声", 1pt), ("通常航运噪声—浅水", 0.7pt), ("通常航运噪声—深水", 0.7pt), ("热噪声", 0.8pt), ("地震与爆炸噪声的总体模式", 0.8pt), ("外推", 0.7pt))
  for (i, (lab, th)) in key.enumerate() {
    let yy = 248 + i * 24
    ln(P, ((455, yy), (540, yy)), paint: ink, thick: th, dash: if i == 7 { "dashed" } else if i == 6 { "dashed" } else { none })
    tx(P, 550, yy, lab, size: 7pt, anchor: "west")
  }
  tx(P, 700, 540, "风力（蒲福风级）", size: 8pt)
  arr(P, 705, 590, 705, 620, paint: ink, thick: 0.8pt)
  tx(P, 115, 720, "主要噪声", size: 9pt)
  tx(P, 180, 850, "湍流压力起伏", size: 8pt)
  tx(P, 360, 940, "远洋航运", size: 8pt)
  tx(P, 560, 1030, "气泡与飞沫", size: 8pt)
  tx(P, 650, 1050, "（海面扰动）", size: 7pt)
  box(P, 110, 1030, 460, 1062, fill: white, stroke: luma(40), sw: 0.6pt)
  tx(P, 285, 1046, "表面波—二阶压力效应", size: 7pt)
  tx(P, 285, 1078, "—（地震背景）", size: 7pt)
  tx(P, 800, 1070, "分子热运动", size: 7pt)
})
