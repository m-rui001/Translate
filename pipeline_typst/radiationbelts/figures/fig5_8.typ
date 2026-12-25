// =====================================================================
// 图 5.8 —— Wind 航天器观测到的大幅哨声波包（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig5_8.png（1161×554 px）
// 左：WIND-WAVES 时域采样波形（mV/m ~ 0–260 ms，振幅约 ±200 mV/m）；
// 右：仪器信息栏（WIND-WAVES TIME DOMAIN SAMPLER、EVENT NO. 27520209、
//     CHANNEL 2、P/A EYAC、SAMPLE RATE 7.50 kHz、L.P.FILTER 3125. HZ）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 1161
#let H = 554
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)

#canvas({
  bg(W, H, u)

  // 绘图框：x 110..990，y 55..475
  let x0 = 110
  let x1 = 990
  let y0 = 55
  let y1 = 475
  let ymid = 265
  let X(t) = x0 + t / 270 * (x1 - x0)
  let Y(amp) = ymid - amp / 200 * 195

  draw.rect(P(x0, y0, u), P(x1, y1, u), fill: none, stroke: (paint: ink, thickness: lw(1.2, u)))
  // 纵轴刻度
  for amp in (-200, -100, 0, 100, 200) {
    let yy = Y(amp)
    draw.line(P(x0, yy, u), P(x0 + 12, yy, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.content(P(x0 - 12, yy, u), anchor: "east", text(font: sfont, size: 11pt)[#amp])
  }
  draw.content(P(42, ymid, u), anchor: "center", rotate(-90deg, reflow: true,
    text(font: sfont, size: 14pt)[mV/m]))
  // 横轴刻度（0,50,...250）
  for t in (0, 50, 100, 150, 200, 250) {
    let xx = X(t)
    draw.line(P(xx, y1, u), P(xx, y1 - 12 * u, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.content(P(xx, y1 + 18, u), anchor: "center", text(font: sfont, size: 11pt)[#t])
  }
  draw.content(P((x0 + x1) / 2, y1 + 44, u), anchor: "center", text(font: sfont, size: 14pt)[毫秒])

  // 波形：用小振幅高频噪声叠加包络，以确定性伪随机相位生成
  let amp(t) = {
    // 包络：在 t≈135 ms 处最大（+185/-205 mV/m），两侧衰减
    let g1 = calc.exp(-((t - 135) / 32) * ((t - 135) / 32))
    let g2 = 0.25 * calc.exp(-((t - 72) / 45) * ((t - 72) / 45))
    let g3 = 0.20 * calc.exp(-((t - 185) / 25) * ((t - 185) / 25))
    (190 * g1 + 55 * g2 + 50 * g3)
  }
  // 以 0.5 ms 采样，叠加两组正弦（载波 + 调制），绘制上下包络内的密集振荡
  let ps = ()
  for k in range(0, 1080) {
    let t = k * 0.25
    let env = amp(t)
    let s = calc.sin(t * 2.1) * 0.55 + calc.sin(t * 4.7 + 0.8) * 0.35 + calc.sin(t * 8.3 + 1.7) * 0.25
    // 背景微噪
    let base = 6 * calc.sin(t * 11.3)
    let a = env * s + base
    ps.push((X(t), Y(a)))
  }
  draw.line(..tr(ps, u), stroke: (paint: ink, thickness: lw(0.55, u)))

  // 顶部时间标签与右侧仪器信息栏
  draw.content(P(620, 32, u), anchor: "center", text(font: pfont, size: 9pt)[FILL  (#super[WIND]TDSPRO.PUBCOMBO 12-NOV-08 15:10:18)])
  let tx = 1030
  draw.content(P(tx, 62, u), anchor: "center", text(font: sfont, size: 13pt)[WIND–WAVES])
  draw.content(P(tx, 92, u), anchor: "center", text(font: sfont, size: 13pt)[时域])
  draw.content(P(tx, 122, u), anchor: "center", text(font: sfont, size: 13pt)[采样器])
  draw.content(P(tx, 162, u), anchor: "center", text(font: sfont, size: 11pt)[事件号])
  draw.content(P(tx, 186, u), anchor: "center", text(font: sfont, size: 13pt)[27520209])
  draw.content(P(tx, 222, u), anchor: "center", text(font: sfont, size: 11pt)[通道 2])
  draw.content(P(tx, 246, u), anchor: "center", text(font: sfont, size: 11pt)[P/A EYAC])
  draw.content(P(tx, 270, u), anchor: "center", text(font: sfont, size: 11pt)[采样率])
  draw.content(P(tx, 294, u), anchor: "center", text(font: sfont, size: 13pt)[7.50 kHz])
  draw.content(P(tx, 328, u), anchor: "center", text(font: sfont, size: 11pt)[低通滤波])
  draw.content(P(tx, 352, u), anchor: "center", text(font: sfont, size: 11pt)[3125. HZ])
})
