// ============================================================
//  ch4_fig4_2 —— 图 4.2 15 导联体表心电图（3 行 × 5 列）
//  原图 1471×631 px。行为 3 个心动周期/导联组：I、aVR、V1、V4、A41；
//  II、aVL、V2、V5、A52；III、aVF、V3、V6、A63。每幅子图顶部有黑色
//  倒三角心搏标记，曲线为绿色，y 轴 -0.1–0.1 mV。
//  波形按 ECG 的 P–QRS–T 合成函数生成（形态定性近似原图）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 1471
#let H = 631
#let u = 14.2cm / W
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#let green = rgb("#2e9a3a")
#let boxc = rgb("#222222")

// 高斯脉冲
#let gauss(t, tc, w) = calc.exp(-((t - tc) / w) * ((t - tc) / w))

// 合成单导联 ECG：t 为时间(s)，aR/aT 为 R 波与 T 波幅度，sgn 控制极性
#let ecg(t, aR, aT, aS) = {
  // 4 个心搏，起始 ~0.35 s，周期 0.62 s
  let y = 0
  for k in range(4) {
    let tc = 0.35 + k * 0.62
    // P 波
    y += 0.006 * gauss(t, tc - 0.13, 0.035)
    // Q 波
    y += aS * 0.35 * gauss(t, tc - 0.018, 0.008)
    // R 波
    y += aR * gauss(t, tc, 0.010)
    // S 波
    y += aS * gauss(t, tc + 0.020, 0.010)
    // T 波
    y += aT * gauss(t, tc + 0.24, 0.075)
  }
  y
}

// 导联参数：(标签, R 幅度, T 幅度, S 幅度)
#let leads = (
  ([I], 0.008, 0.004, -0.002), ([aVR], -0.026, -0.018, 0.004), ([V1], -0.072, 0.045, 0.012), ([V4], 0.030, 0.010, -0.008), ([A41], 0.006, 0.008, -0.002),
  ([II], 0.046, 0.015, -0.008), ([aVL], -0.022, -0.003, 0.004), ([V2], -0.082, 0.050, 0.014), ([V5], 0.016, 0.008, -0.004), ([A52], 0.004, 0.002, -0.001),
  ([III], 0.042, 0.012, -0.006), ([aVF], 0.038, 0.011, -0.006), ([V3], -0.052, 0.040, 0.010), ([V6], 0.020, 0.006, -0.004), ([A63], -0.010, -0.003, 0.002),
)

#let xb = ((139, 350), (417, 627), (695, 906), (973, 1183), (1251, 1462))
#let yb = ((19, 173), (219, 373), (419, 573))

#context canvas({
  p-rect(u, 0, 0, W, H, fill: white)

  for row in range(3) {
    for col in range(5) {
      let idx = row * 5 + col
      let ld = leads.at(idx)
      let (x0, x1) = xb.at(col)
      let (y0, y1) = yb.at(row)
      // 坐标框
      draw.rect(p-pt(x0, y0, u), p-pt(x1, y1, u), fill: white, stroke: 1.0pt + boxc)

      // 数据坐标映射：x: 0..2.7 s, y: -0.105..0.105
      let X(t) = x0 + t / 2.7 * (x1 - x0)
      let Y(v) = (y0 + y1) / 2 - v / 0.21 * (y1 - y0)

      // 波形（采样 220 点）
      let pts = ()
      for i in range(221) {
        let t = 2.7 * i / 220
        pts.push((X(t), Y(ecg(t, ld.at(1), ld.at(2), ld.at(3)))))
      }
      p-line(u, pts, color: green, thickness: 1.1pt)

      // 顶部倒三角心搏标记
      for k in range(4) {
        let tx = X(0.35 + k * 0.62)
        let ty = Y(0.088)
        p-line(u, ((tx - 5.5, ty), (tx + 5.5, ty), (tx, ty + 9)), color: rgb("#111111"), thickness: 1.0pt, closed: true)
      }

      // 左列 y 刻度
      if col == 0 {
        p-yticks(u, (Y(0.1), Y(0.0), Y(-0.1)), ("0.1", "0.0", "−0.1"), x0, fs: 7.2pt, len: 5, lw: 0.9pt)
      }
      // 底行 x 刻度
      if row == 2 {
        p-xticks(u, (X(0), X(1), X(2)), ("0", "1", "2"), y1, fs: 7.2pt, len: 5, lw: 0.9pt)
      }
      // 导联名（左侧竖排）
      p-text(u, x0 - 16, (y0 + y1) / 2, ld.at(0), size: 10pt, anchor: "east", angle: -90deg)
    }
  }
})
