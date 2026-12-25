// 图 13.15 带屏蔽层的容性耦合噪声电压 |Vn| 随 log(ω) 变化（实际曲线与低频渐近线）
#import "./_kit.typ": *
#fig(637, 305, 12.0, u => {
  let ox = 150.0
  let oy = 256.0
  arr(u, (ox, oy), (600, oy), t: 1.0pt)
  arr(u, (ox, oy), (ox, 36), t: 1.0pt)
  txt(u, 46, 28, "噪声电压 $|V_n|$ [V]", size: 8pt, anchor: "left")
  txt(u, 590, oy + 18, "$log(omega)$ [弧度/秒]", size: 8pt, anchor: "right")
  // 低频渐近线（虚线）
  ln(u, (ox, 86), (370, 86), stroke: 0.8pt + ink, dash: (5pt, 3pt))
  txt(u, 22, 92, "$|V_n| = frac(C_\"12\" |V_1|, C_\"12\" + C_\"2G\" + C_\"2S\")$", size: 7.5pt, anchor: "left")
  // 高频渐近线
  ln(u, (ox, oy), (420, 40), stroke: 0.8pt + ink, dash: (5pt, 3pt))
  txt(u, 250, 64, "$|V_n| = |j omega Z_2 C_\"12\" V_1|$", size: 8pt)
  arr(u, (350, 76), (340, 86), col: ink, t: 0.5pt, scale: 0.3)
  // 蓝色实际曲线
  curve(u, ((ox, oy), (ox + 92, 210), (ox + 170, 172), (ox + 224, 138), (ox + 262, 108), (ox + 294, 92), (ox + 332, 86), (ox + 396, 86)), stroke: 1.6pt + rgb("#1f6fb2"))
  txt(u, 438, 76, "实际 $|V_n|$", size: 8pt, fill: rgb("#1f6fb2"))
  // 转折频率虚线
  ln(u, (340, oy), (340, 86), stroke: 0.7pt + ink, dash: (4pt, 3pt))
  txt(u, 190, oy + 24, "$omega = frac(1, |Z_2| (C_\"12\" + C_\"2G\" + C_\"2S\"))$", size: 7.5pt)
  // 内嵌等效电路
  rect(u, 350, 140, 580, 230, fill: white, stroke: 0.5pt + rgb("#aaaaaa"))
  // V1
  circ(u, 374, 190, 10, stroke: 0.8pt + ink)
  curve(u, ((368, 192), (372, 186), (377, 186), (381, 192)), stroke: 0.7pt + ink)
  txt(u, 362, 204, "$V_1$", size: 5.5pt)
  ln(u, (374, 180), (374, 166), stroke: 0.8pt + ink)
  ln(u, (374, 200), (374, 214), stroke: 0.8pt + ink)
  ln(u, (366, 214), (382, 214), stroke: 0.8pt + ink)
  // C12
  ln(u, (374, 166), (450, 166), stroke: 0.8pt + ink)
  ln(u, (450, 166), (450, 176), stroke: 0.8pt + ink)
  ln(u, (444, 176), (458, 176), stroke: 1.1pt + ink)
  ln(u, (444, 182), (458, 182), stroke: 1.1pt + ink)
  ln(u, (450, 182), (450, 192), stroke: 0.8pt + ink)
  ln(u, (450, 192), (500, 192), stroke: 0.8pt + ink)
  txt(u, 450, 158, "$C_\"12\"$", size: 5pt)
  // 节点
  circ(u, 500, 192, 2.5, fill: ink)
  // C2G+C2S
  ln(u, (500, 192), (500, 200), stroke: 0.8pt + ink)
  ln(u, (494, 200), (506, 200), stroke: 1.1pt + ink)
  ln(u, (494, 206), (506, 206), stroke: 1.1pt + ink)
  ln(u, (500, 206), (500, 214), stroke: 0.8pt + ink)
  ln(u, (490, 214), (510, 214), stroke: 0.8pt + ink)
  txt(u, 486, 186, "$C_\"2G\" + C_\"2S\"$", size: 5pt, anchor: "right")
  // Z2
  ln(u, (500, 192), (540, 192), stroke: 0.8pt + ink)
  ln(u, (540, 192), (540, 200), stroke: 0.8pt + ink)
  rect(u, 534, 200, 546, 216, fill: white, stroke: 0.8pt + ink)
  txt(u, 552, 210, "$Z_2$", size: 5.5pt, anchor: "left")
  ln(u, (540, 216), (540, 224), stroke: 0.8pt + ink)
  ln(u, (530, 224), (550, 224), stroke: 0.9pt + ink)
  // Vn 蓝色箭头
  ln(u, (568, 180), (568, 206), stroke: 1.2pt + rgb("#1f6fb2"), mark: (end: "stealth", scale: 0.4, fill: rgb("#1f6fb2")))
  txt(u, 574, 194, "$V_n$", size: 5.5pt, fill: rgb("#1f6fb2"))
})
