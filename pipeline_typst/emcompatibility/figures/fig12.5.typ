// 图 12.5 容性耦合噪声电压 |Vn| 随角频率的变化（低频近似与实际曲线）
#import "./_kit.typ": *
#fig(470, 243, 11.0, u => {
  let ox = 116.0
  let oy = 198.0
  arr(u, (ox, oy), (440, oy), t: 0.9pt)
  arr(u, (ox, oy), (ox, 36), t: 0.9pt)
  txt(u, 20, 28, "噪声电压 $|V_n|$ [V]", size: 8pt, anchor: "left")
  txt(u, 428, oy + 18, "$log(omega)$ [弧度/秒]", size: 8pt, anchor: "right")
  // 蓝色实际曲线（S 形趋于平台）
  curve(u, ((ox, oy), (ox + 70, 172), (ox + 124, 140), (ox + 190, 106), (ox + 246, 82), (ox + 286, 74), (ox + 330, 72), (ox + 380, 72)), stroke: 1.5pt + rgb("#1f6fb2"))
  // 虚线渐近线
  ln(u, (ox, oy), (ox + 252, 52), stroke: 0.9pt + ink, dash: (4pt, 3pt))
  ln(u, (ox, 72), (ox + 380, 72), stroke: 0.9pt + ink, dash: (4pt, 3pt))
  // 公式标注
  txt(u, 222, 44, "$V_n = j omega R C_\"12\" V_1$", size: 7pt)
  txt(u, 336, 58, "实际 $V_n$", size: 8pt, fill: rgb("#1f6fb2"))
  txt(u, 70, 76, "$V_n = frac(C_\"12\" V_1, C_\"12\" + C_\"2G\")$", size: 7pt, anchor: "right")
  // 转折频率虚线
  ln(u, (ox + 252, oy), (ox + 252, 72), stroke: 0.6pt + ink, dash: (3pt, 2pt))
  txt(u, ox + 252, oy + 28, "$omega = frac(1, R (C_\"12\" + C_\"2G\"))$", size: 7pt)
  // 内嵌电路图（白底）
  rect(u, 286, 94, 428, 174, fill: white, stroke: 0.5pt + rgb("#777777"))
  let cy = 115.0
  // 源 V1
  circ(u, 308, 142, 9, stroke: 0.7pt + ink)
  txt(u, 298, 146, "$V_1$", size: 5.5pt)
  ln(u, (308, 133), (308, cy), stroke: 0.7pt + ink)
  ln(u, (308, 151), (308, 162), stroke: 0.7pt + ink)
  ln(u, (300, 162), (316, 162), stroke: 0.8pt + ink)
  // 主横线
  ln(u, (308, cy), (352, cy), stroke: 0.7pt + ink)
  circ(u, 352, cy, 2.5, fill: ink)
  // C1G
  ln(u, (352, cy), (352, 134), stroke: 0.7pt + ink)
  ln(u, (345, 134), (359, 134), stroke: 1.0pt + ink)
  ln(u, (345, 140), (359, 140), stroke: 1.0pt + ink)
  ln(u, (352, 140), (352, 162), stroke: 0.7pt + ink)
  ln(u, (344, 162), (360, 162), stroke: 0.8pt + ink)
  txt(u, 340, 130, "$C_\"1G\"$", size: 5pt, anchor: "right")
  // C12
  ln(u, (352, cy), (370, cy), stroke: 0.7pt + ink)
  ln(u, (370, cy), (370, 106), stroke: 1.2pt + ink)
  ln(u, (376, cy), (376, 106), stroke: 1.2pt + ink)
  ln(u, (376, cy), (404, cy), stroke: 0.7pt + ink)
  txt(u, 373, 100, "$C_\"12\"$", size: 5pt)
  arr(u, (354, cy), (367, cy), t: 0.5pt, scale: 0.3)
  txt(u, 356, cy + 10, "$I_n$", size: 5pt)
  circ(u, 404, cy, 2.5, fill: ink)
  // C2G
  ln(u, (404, cy), (404, 134), stroke: 0.7pt + ink)
  ln(u, (397, 134), (411, 134), stroke: 1.0pt + ink)
  ln(u, (397, 140), (411, 140), stroke: 1.0pt + ink)
  ln(u, (404, 140), (404, 162), stroke: 0.7pt + ink)
  ln(u, (396, 162), (412, 162), stroke: 0.8pt + ink)
  txt(u, 414, 132, "$C_\"2G\"$", size: 5pt, anchor: "left")
  // R
  ln(u, (404, cy), (418, cy), stroke: 0.7pt + ink)
  ln(u, (418, cy), (418, 126), stroke: 0.7pt + ink)
  rect(u, 412, 126, 424, 150, fill: white, stroke: 0.7pt + ink)
  txt(u, 426, 138, "$R$", size: 5.5pt, anchor: "left")
  ln(u, (418, 150), (418, 162), stroke: 0.7pt + ink)
  ln(u, (410, 162), (426, 162), stroke: 0.8pt + ink)
  // Vn 蓝色箭头
  ln(u, (432, 116), (432, 140), stroke: 1.2pt + rgb("#1f6fb2"), mark: (end: "stealth", scale: 0.4, fill: rgb("#1f6fb2")))
  txt(u, 436, 130, "$V_n$", size: 5.5pt, fill: rgb("#1f6fb2"))
})
