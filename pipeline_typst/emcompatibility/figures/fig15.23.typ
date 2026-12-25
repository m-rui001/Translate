// 图 15.23 时域滤波与频域滤波的等价关系（傅里叶变换/逆变换）
#import "./_kit.typ": *
#fig(497, 254, 12.0, u => {
  let dk = rgb("#333333")
  let bc = rgb("#1f4e9c")
  // 时域框
  rect(u, 132, 36, 236, 112, fill: white, stroke: 1.0pt + dk)
  txt(u, 184, 56, "筛选", size: 8pt)
  txt(u, 184, 74, "$h(t)$", size: 8pt)
  txt(u, 184, 24, "时域", size: 8pt)
  // 频域框
  rect(u, 132, 172, 236, 248, fill: white, stroke: 1.0pt + dk)
  txt(u, 184, 192, "筛选", size: 8pt)
  txt(u, 184, 210, "$H(j omega)$", size: 8pt)
  txt(u, 184, 236, "", size: 6pt)
  txt(u, 184, 260, "频域", size: 8pt)
  // 输入 x(t) / X(jω)
  txt(u, 24, 72, "$x(t)$", size: 9pt)
  arr(u, (52, 74), (128, 74), t: 0.9pt)
  txt(u, 24, 208, "$X(j omega)$", size: 9pt)
  arr(u, (62, 210), (128, 210), t: 0.9pt)
  // Fourier 竖箭头
  ln(u, (44, 90), (44, 188), stroke: 0.8pt + dk, mark: (end: "stealth", scale: 0.4))
  txt(u, 44, 126, "傅立叶", size: 8pt)
  txt(u, 44, 142, "变换", size: 8pt)
  // 滤波器之间的 Fourier
  arr(u, (184, 112), (184, 168), t: 0.8pt)
  txt(u, 184, 134, "傅立叶", size: 8pt)
  // 输出
  arr(u, (236, 74), (318, 74), t: 0.9pt)
  txt(u, 326, 74, "$y(t) = h(t) * x(t)$", size: 9pt, anchor: "left")
  arr(u, (236, 210), (318, 210), t: 0.9pt)
  txt(u, 326, 210, "$Y(j omega) = H(j omega) dot X(j omega)$", size: 9pt, anchor: "left")
  // 右侧 Inverse Fourier 竖直箭头（从 y 到 Y）
  ln(u, (398, 86), (398, 190), stroke: 0.8pt + dk, mark: (end: "stealth", scale: 0.4))
  txt(u, 398, 132, "逆傅里叶", size: 8pt)
})
