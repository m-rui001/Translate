// =====================================================================
// 图 11.5  三导联（I, II, V6）干净 ECG 与含肌电噪声/基线漂移的增广 ECG
// 原图：fig_11_5.png（990×361 px）。2 行 × 3 列小面板：
// 上排为干净信号（中段叠加高频肌电噪声），下排为基线漂移 + 噪声版本。
// 波形为按原图形态的合成近似（周期性 QRS + 高频噪声包）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 990
#let H = 361
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh")

// 合成 ECG 值：t∈[0,1]，基线 base + 心率 + 可选噪声包
#let ecg(t, lead, burst: false, wander: false) = {
  let base = if wander { -0.10 + 0.34 * calc.min(1.0, calc.max(0.0, (t - 0.48) * 6)) } else { 0.0 }
  let amp = if lead == 2 { 1.15 } else { 1.0 }
  let n = 13
  let phase = calc.rem(t * n, 1)
  let p = 0.10 * calc.exp(-((phase - 0.22) / 0.055) * ((phase - 0.22) / 0.055))
  let q = -0.14 * calc.exp(-((phase - 0.33) / 0.018) * ((phase - 0.33) / 0.018))
  let r = 0.95 * amp * calc.exp(-((phase - 0.36) / 0.02) * ((phase - 0.36) / 0.02))
  let s = -0.22 * calc.exp(-((phase - 0.40) / 0.025) * ((phase - 0.40) / 0.025))
  let tw = 0.22 * calc.exp(-((phase - 0.60) / 0.08) * ((phase - 0.60) / 0.08))
  let v = base + p + q + r + s + tw
  if burst and t > 0.30 and t < 0.56 {
    v += 0.42 * calc.sin(t * 1180) * (0.6 + 0.4 * calc.sin(t * 470))
  }
  if wander and t > 0.48 and calc.rem(t * 44, 1) > 0.5 { v += 0.05 }
  v
}

#canvas({
  draw.rect(P(0, 0), P(990, 361), fill: white, stroke: none)
  // 6 个面板：x0, y0, lead(1/2/V6=3), burst, wander
  let panels = (
    (8, 6, 1, true, false), (340, 6, 2, true, false), (668, 6, 3, true, false),
    (8, 190, 1, false, true), (340, 190, 2, false, true), (668, 190, 3, false, true),
  )
  let pw = 310; let ph = 150
  for (idx, pn) in panels.enumerate() {
    let (x0, y0, lead, burst, wander) = pn
    draw.rect(P(x0, y0), P(x0 + pw, y0 + ph), fill: white, stroke: 0.7pt + luma(90))
    // 淡绿竖向网格
    for k in range(1, 25) {
      let gx = x0 + k * pw / 25
      draw.line(P(gx, y0), P(gx, y0 + ph), stroke: 0.25pt + rgb("#bfe3bf"))
    }
    // 波形
    let pts = ()
    for i in range(0, 311) {
      let t = i / 310
      let v = ecg(t, lead, burst: burst, wander: wander)
      let yy = y0 + ph * 0.62 - v * ph * 0.34
      pts.push(P(x0 + 2 + t * (pw - 4), yy))
    }
    draw.line(..pts, stroke: 0.75pt + black)
    // 导联标签
    let lab = if lead == 1 { [I] } else if lead == 2 { [II] } else { [$V_6$] }
    draw.content(P(x0 - 14, y0 + ph / 2), text(size: 9pt, lab), anchor: "center")
  }
  // 说明文字
  draw.content(P(495, 176), text(size: 10pt)[(b) 加入肌电噪声和基线漂移的增强版本。], anchor: "center")
})
