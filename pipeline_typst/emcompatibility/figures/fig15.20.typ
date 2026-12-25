// 图 15.20 模数转换链路：模拟抗混叠滤波器 → ADC → 数字滤波器（含各节点波形）
#import "./_kit.typ": *
#fig(805, 198, 13.0, u => {
  let bc = rgb("#1f4e9c")
  let dk = rgb("#333333")
  // ---------- 顶部框图 ----------
  let by0 = 10.0
  let by1 = 54.0
  txt(u, 44, 36, "$x(t)$", size: 7.5pt)
  arr(u, (66, 32), (88, 32), t: 0.7pt)
  rect(u, 88, by0, 240, by1, fill: white, stroke: 1.0pt + dk)
  txt(u, 164, 24, "模拟低通抗", size: 7pt)
  txt(u, 164, 36, "混叠滤波器 $f_c < (f_s \\/ 2)$", size: 7pt)
  arr(u, (240, 32), (270, 32), t: 0.7pt)
  rect(u, 270, by0, 398, by1, fill: white, stroke: 1.0pt + dk)
  txt(u, 334, 24, "模拟转数字", size: 7pt)
  txt(u, 334, 36, "转换器与 $f_s$", size: 7pt)
  arr(u, (398, 32), (430, 32), t: 0.7pt)
  rect(u, 430, by0, 548, by1, fill: white, stroke: 1.0pt + dk)
  txt(u, 489, 24, "数字滤波器", size: 7pt)
  txt(u, 489, 36, "$h[n]$", size: 7pt)
  arr(u, (548, 32), (580, 32), t: 0.7pt)
  txt(u, 590, 36, "$y[n]$", size: 7.5pt)

  // ---------- 下方四个小波形 ----------
  let plot(x0, y0, lab, kind) = {
    arr(u, (x0, y0), (x0 + 150, y0), t: 0.8pt)
    arr(u, (x0, y0), (x0, y0 - 92), t: 0.8pt)
    txt(u, x0 - 4, y0 - 102, lab, size: 7pt, anchor: "left")
    if kind == "模拟" {
      let pts = range(0, 80).map(i => {
        let t = i / 79.0
        (x0 + 6 + t * 138, y0 - 46 - 24 * calc.sin(t * 9.0) * calc.pow(calc.e, -1.2 * t) - 8 * calc.sin(t * 23))
      })
      curve(u, pts, stroke: 1.1pt + dk)
    } else if kind == "过滤的" {
      let pts = range(0, 80).map(i => {
        let t = i / 79.0
        (x0 + 6 + t * 138, y0 - 46 - 22 * calc.sin(t * 8.0) * calc.pow(calc.e, -1.0 * t))
      })
      curve(u, pts, stroke: 1.1pt + dk)
    } else if kind == "样品" {
      for i in range(0, 17) {
        let x = x0 + 10 + i * 8.0
        let h = 22 + 16 * calc.sin(i * 0.8) * calc.pow(calc.e, -0.05 * i)
        ln(u, (x, y0), (x, y0 - h), stroke: 0.8pt + bc)
        circ(u, x, y0 - h, 2.2, fill: bc)
      }
    } else {
      for i in range(0, 14) {
        let x = x0 + 10 + i * 9.5
        let h = 30 + 10 * calc.sin(i * 0.8) * calc.pow(calc.e, -0.05 * i)
        ln(u, (x, y0), (x, y0 - h), stroke: 0.8pt + bc)
        circ(u, x, y0 - h, 2.2, fill: bc)
      }
    }
  }
  plot(40, 176, "$x(t)$", "模拟")
  txt(u, 180, 184, "$t$", size: 7pt)
  plot(224, 176, "$x_\"filtered\"(t)$", "过滤的")
  txt(u, 364, 184, "$t$", size: 7pt)
  plot(410, 176, "$x[n]$", "样品")
  txt(u, 548, 184, "$n$", size: 7pt)
  // Ts 标注
  ln(u, (420, 160), (470, 160), stroke: 0.7pt + dk, mark: (start: "stealth", end: "stealth", scale: 0.25))
  txt(u, 430, 196, "$T_s = 1 \\/ f_s$", size: 7pt)
  plot(592, 176, "$y[n]$", "数字化")
  txt(u, 730, 184, "$n$", size: 7pt)
})
