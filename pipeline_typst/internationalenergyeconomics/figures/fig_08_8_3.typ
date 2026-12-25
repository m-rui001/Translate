// ============================================================
// 图 8.3：7 月 1–31 日逐时/逐日发电量与用电量（正负双向柱）
// 原图 878×498 px；灰色为 Consumption，深灰为 Generation
// 说明：原图为高频尖峰序列，采用确定性公式生成形状相近的矢量尖峰
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 9.08cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 878
#let H = 498

#canvas(length: 16cm / 878, {
  rect(0, 0, W, H, fill: white)
  let x0 = 76.0
  let x1 = 858.0
  let y0 = 262.0
  let ky = (262.0 - 22.0) / 1000.0   // 1000 对应 240px
  // 水平网格与 y 轴 -1000..1000，每 200
  for i in range(-5, 6) {
    let y = y0 - i * 200 * ky
    seg(68, y, 862, y, col: rgb("#e2e2e2"), w: 0.6pt)
    let v = i * 200
    let s = if v == 0 { "0.000" } else if v > 0 { str(v) + ".000" } else { str(v) + ".000" }
    txt(62, y, s, size: 7.2pt, fill: ink, anchor: "east")
  }
  seg(68, y0, 862, y0, col: rgb("#bfbfbf"), w: 0.7pt)
  // x 轴日期 1 Jul – 31 Jul
  for d in range(1, 32) {
    let x = x0 + (d - 1) * (x1 - x0) / 30.0
    rtxt(x, 282, str(d) + " Jul", size: 6.8pt, fill: ink, angle: -90deg)
  }
  // 尖峰数据：每天若干小时，生成正负双向细柱
  let cgen = rgb("#9e9e9e")
  let ccon = rgb("#d4d4d4")
  let n = 31 * 12
  for i in range(n) {
    let t = i / 12.0
    let x = x0 + t / 31.0 * (x1 - x0)
    // 几个典型日期附近出现大幅正/负尖峰
    let spike = 0.0
    if t >= 18.6 and t <= 20.2 { spike = 320 }
    if t >= 23.6 and t <= 25.4 { spike = 430 }
    if t >= 24.0 and t <= 25.9 { spike = 430 }
    if t >= 10.4 and t <= 11.4 { spike = 220 }
    if t >= 3.2 and t <= 5.4 { spike = 180 }
    let u = i * 1.0
    let gv = calc.max(0, spike + calc.abs(calc.sin(u * 1.7) * 120 + calc.sin(u * 0.53) * 80) * (if spike > 0 { 1.0 } else { 0.45 }))
    let cv = calc.max(0, spike * 0.95 + calc.abs(calc.sin(u * 2.1 + 1) * 90 + calc.sin(u * 0.77) * 70) * (if spike > 0 { 1.2 } else { 0.9 }))
    // 生成（深灰，向上）
    rect(x - 0.7, y0 - gv * ky, 1.4, gv * ky, fill: cgen)
    // 消费（浅灰，向下）
    rect(x - 0.4, y0, 0.8, cv * ky, fill: ccon)
  }
  // 图例
  rect(292, 462, 11, 11, fill: ccon)
  txt(308, 468, "消费", size: 8pt, fill: ink, anchor: "west")
  rect(444, 462, 11, 11, fill: cgen)
  txt(460, 468, "发电", size: 8pt, fill: ink, anchor: "west")
})
