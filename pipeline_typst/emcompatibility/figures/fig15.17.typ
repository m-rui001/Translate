// 图 15.17 EFT（电快速瞬变脉冲群）能量与峰值脉冲电压关系
#import "./_kit.typ": *
#fig(267, 210, 10.5, u => {
  let bc = rgb("#1f4e9c")
  let x0 = 78.0
  let y0 = 176.0
  let x1 = 246.0
  let y1 = 26.0
  // 网格
  for i in range(0, 9) {
    let x = x0 + i * (x1 - x0) / 8.0
    ln(u, (x, y1), (x, y0), stroke: 0.35pt + rgb("#d0d0d0"))
    txt(u, x, y0 + 10, str(calc.round(i * 0.5 * 10) / 10), size: 5.5pt)
  }
  for i in range(0, 10) {
    let y = y0 - i * (y0 - y1) / 9.0
    ln(u, (x0, y), (x1, y), stroke: 0.35pt + rgb("#d0d0d0"))
    txt(u, x0 - 5, y, str(calc.round(i * 0.5 * 10) / 10), size: 5.5pt, anchor: "right")
  }
  ln(u, (x0, y1), (x0, y0), stroke: 0.6pt + rgb("#555555"))
  ln(u, (x0, y0), (x1, y0), stroke: 0.6pt + rgb("#555555"))
  txt(u, 162, y0 + 34, "标称 EFT 开路", size: 7pt)
  txt(u, 162, y0 + 46, "峰值脉冲电压 $V_p$ [电压]", size: 7pt)
  txt(u, 20, 110, "EFT 最大值m", size: 7pt, angle: 90deg)
  txt(u, 32, 110, "脉冲能量 $E$ [毫焦耳]]", size: 7pt, angle: 90deg)
  // 曲线 E = 0.26 * V^2（V 0..4 kV）
  let pts = range(0, 80).map(i => {
    let v = i / 79.0 * 4.0
    (x0 + v / 4.0 * (x1 - x0), y0 - 0.26 * v * v / 4.5 * (y0 - y1))
  })
  curve(u, pts, stroke: 1.4pt + bc)
})
