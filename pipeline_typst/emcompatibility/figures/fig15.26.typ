// 图 15.26 数字滤波：时域卷积与 z 域相乘的等价关系
#import "./_kit.typ": *
#fig(579, 254, 12.0, u => {
  let dk = rgb("#333333")
  // 时域框
  rect(u, 166, 36, 268, 112, fill: white, stroke: 1.0pt + dk)
  txt(u, 217, 56, "筛选", size: 8pt)
  txt(u, 217, 74, "$h[n]$", size: 8pt)
  txt(u, 217, 24, "时域", size: 8pt)
  // z 域框
  rect(u, 166, 172, 268, 248, fill: white, stroke: 1.0pt + dk)
  txt(u, 217, 192, "筛选", size: 8pt)
  txt(u, 217, 210, "$H(z)$", size: 8pt)
  txt(u, 217, 262, "频域", size: 8pt)
  // 输入
  txt(u, 26, 72, "$x[n]$", size: 9pt)
  arr(u, (64, 74), (160, 74), t: 0.9pt)
  txt(u, 26, 208, "$X(z)$", size: 9pt)
  arr(u, (64, 210), (160, 210), t: 0.9pt)
  // z-transform 竖箭头（输入侧）
  ln(u, (54, 88), (54, 188), stroke: 0.8pt + dk, mark: (end: "stealth", scale: 0.4))
  txt(u, 54, 126, "z 变换", size: 8pt)
  // 滤波器间 z-transform
  arr(u, (217, 112), (217, 168), t: 0.8pt)
  txt(u, 217, 134, "z 变换", size: 8pt)
  // 输出
  arr(u, (268, 74), (350, 74), t: 0.9pt)
  txt(u, 358, 74, "$y[n] = sum_(k=0)^infinity h(k) x(n-k)$", size: 9pt, anchor: "left")
  arr(u, (268, 210), (350, 210), t: 0.9pt)
  txt(u, 358, 210, "$Y(z) = H(z) dot X(z)$", size: 9pt, anchor: "left")
  // Inverse z-transform
  ln(u, (456, 86), (456, 190), stroke: 0.8pt + dk, mark: (end: "stealth", scale: 0.4))
  txt(u, 456, 132, "z 逆变换", size: 8pt)
})
