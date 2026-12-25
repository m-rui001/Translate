// ============================================================
//  ch5_fig5_5_a —— 图 5.5(a) 细胞 141 膜电位时间序列（爆发放电）
//  原图 769×564 px。蓝色曲线：基线约 −62 mV，在 t≈38–72 s 与
//  t≈178–217 s 出现两次高频爆发放电（−67 至 −11 mV）。
//  波形按原图形态定性重绘。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 769
#let H = 564
#let u = 12.0cm / W
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let (x0, x1, y0, y1) = (172, 720, 47, 463)
#let X(t) = x0 + t / 300 * (x1 - x0)
#let Y(v) = y1 - (v + 70) / 60 * (y1 - y0)

// 基线段（慢漂移）
#let base(t) = {
  if t < 30 { -62 + 2 * t / 30 }
  else if t < 38 { -60 + 14 * (t - 30) / 8 }
  else if t < 74 { -46 }
  else if t < 110 { -46 - 17 * (t - 74) / 36 }
  else if t < 168 { -63 + 2.6 * (t - 110) / 58 }
  else if t < 180 { -60.4 + 14.4 * (t - 168) / 12 }
  else if t < 218 { -46 }
  else if t < 254 { -46 - 17 * (t - 218) / 36 }
  else { -63 + 2 * (t - 254) / 46 }
}

#context canvas({
  p-rect(u, 0, 0, W, H, fill: white)

  // 爆发区：高频尖峰（用密集正弦模拟）
  for (t0, t1) in ((38, 73), (177, 218)) {
    let pts = ()
    for i in range(360) {
      let t = t0 + (t1 - t0) * i / 359
      let ph = (t - t0) * 2 * 3.14159 * 4.6
      let v = -39 + 26 * calc.sin(ph) - 2 * calc.cos(ph * 0.5)
      pts.push((X(t), Y(v)))
    }
    p-line(u, pts, color: blue, thickness: 0.55pt)
  }
  // 基线段
  let bp = ()
  for i in range(601) {
    let t = 300 * i / 600
    bp.push((X(t), Y(base(t))))
  }
  p-line(u, bp, color: blue, thickness: 1.6pt)

  // 坐标框
  p-frame(u, x0, y0, x1, y1, boxed: true, lw: 0.9pt)
  // 刻度
  let yts = (-70, -60, -50, -40, -30, -20, -10).map(v => Y(v))
  p-yticks(u, yts, ("−70", "−60", "−50", "−40", "−30", "−20", "−10"), x0, fs: 8.6pt, len: 5, lw: 0.9pt)
  let xts = (0, 50, 100, 150, 200, 250, 300).map(v => X(v))
  p-xticks(u, xts, ("0", "50", "100", "150", "200", "250", "300"), y1, fs: 8.6pt, len: 5, lw: 0.9pt)
  // 轴标题
  p-text(u, (x0 + x1) / 2, y1 + 42, [时间 (s)], size: 11pt)
  p-text(u, x0 - 66, (y0 + y1) / 2, [膜电位 (mV)], size: 11pt, angle: -90deg)
})
