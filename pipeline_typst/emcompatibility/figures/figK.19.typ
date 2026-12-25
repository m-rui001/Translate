// 图 K.19 公共市电电流失真示例（电压正弦波与非线性负载脉冲电流波形）
#import "./_kit.typ": *

#fig(546, 309, 12.6, u => {
  let bl = rgb("#1f4e9c")
  let dk = rgb("#222222")
  let x0 = 31.0
  let x1 = 513.0
  let y0 = 155.0
  let V(k) = y0 - k * 0.3175
  let Ia(k) = y0 - k * 317.5
  // 坐标轴
  ln(u, (x0, y0), (x1, y0), stroke: 1.0pt + dk)
  ln(u, (x0, 303), (x0, 5), stroke: 1.0pt + dk, mark: (end: "stealth", scale: 0.45, fill: dk))
  ln(u, (x1, 298), (x1, 5), stroke: 1.0pt + bl, mark: (end: "stealth", scale: 0.45, fill: bl))
  // 左轴 V 刻度
  for k in (-400, -300, -200, -100, 0, 100, 200, 300, 400) {
    ln(u, (x0 - 4, V(k)), (x0, V(k)), stroke: 0.8pt + dk)
    txt(u, x0 - 9, V(k), str(k), size: 7pt, anchor: "right")
  }
  // 右轴 A 刻度（蓝色）
  for (k, s) in ((0.4, "0,4"), (0.3, "0,3"), (0.2, "0,2"), (0.1, "0,1"), (0, "0"), (-0.1, "-0,1"), (-0.2, "-0,2"), (-0.3, "-0,3"), (-0.4, "-0,4")) {
    ln(u, (x1, Ia(k)), (x1 + 4, Ia(k)), stroke: 0.8pt + bl)
    txt(u, x1 + 9, Ia(k), s, size: 7pt, fill: bl, anchor: "left")
  }
  txt(u, x0 - 4, 7, "V", size: 8pt, anchor: "right")
  txt(u, x1 + 4, 7, "A", size: 8pt, fill: bl, anchor: "left")
  // 黑色电压正弦波（一个周期）
  let vsine = range(0, 97).map(i => {
    let x = x0 + (x1 - x0) * i / 96.0
    (x, y0 - 103.0 * calc.sin(2 * calc.pi * (x - x0) / (x1 - x0)))
  })
  pl(u, vsine, stroke: 1.6pt + dk)
  // 蓝色脉冲电流波形（含零线附近的小纹波）
  let ripple = range(0, 61).map(i => {
    let x = x0 + (x1 - x0) * i / 60.0
    (x, y0 - 1.6 * calc.sin(i * 2.7) * calc.cos(i * 1.3))
  })
  pl(u, ripple, stroke: 1.2pt + bl)
  // 正半周电流脉冲
  let ppos = ((101, y0), (108, y0 - 55), (115, y0 - 73), (121, y0 - 80), (130, y0 - 68), (142, y0 - 46), (155, y0 - 22), (167, y0))
  curve(u, ppos, stroke: 1.5pt + bl)
  // 负半周电流脉冲
  let pneg = ((340, y0), (347, y0 + 52), (354, y0 + 72), (360, y0 + 80), (369, y0 + 68), (381, y0 + 44), (394, y0 + 20), (406, y0))
  curve(u, pneg, stroke: 1.5pt + bl)
})
