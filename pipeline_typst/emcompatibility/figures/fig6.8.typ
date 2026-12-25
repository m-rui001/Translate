// 图 6.8 放大器的 1 dB 压缩点（理想增益与实际增益）
#import "./_kit.typ": *
#fig(435, 189, 10.0, u => {
  let ox = 50.0
  let oy = 148.0
  arr(u, (ox, oy), (395, oy), t: 0.7pt)
  arr(u, (ox, oy), (ox, 30), t: 0.7pt)
  txt(u, 22, 60, "电源", size: 7pt, anchor: "left")
  txt(u, 22, 74, "输出/dBm", size: 7pt, anchor: "left")
  txt(u, 392, oy - 8, "电源输入", size: 7pt, anchor: "right")
  txt(u, 392, oy + 10, "/ dBm", size: 7pt, anchor: "right")
  // 理想增益（黑色斜线）
  ln(u, (ox + 2, oy), (330, 38), stroke: 1.0pt + ink)
  txt(u, 300, 34, "理想增益", size: 7pt, anchor: "left")
  arr(u, (292, 48), (280, 62), col: ink, t: 0.6pt, scale: 0.4)
  // 实际增益曲线（蓝色）：先沿理想线，后饱和
  let act = ((ox + 2, oy), (120, 86), (150, 66), (180, 55), (210, 50), (235, 51), (300, 51), (370, 51))
  curve(u, act, stroke: 1.0pt + blue)
  txt(u, 350, 64, "实际收益", size: 7pt, fill: blue, anchor: "left")
  arr(u, (352, 58), (352, 50), col: blue, t: 0.6pt, scale: 0.35)
  // 1 dB 压缩点
  let px = 190.0
  ln(u, (px, 60), (px, oy), stroke: 0.5pt + gray, dash: (4pt, 3pt))
  ln(u, (ox, 60), (px, 60), stroke: 0.5pt + gray, dash: (4pt, 3pt))
  ln(u, (ox, 70), (px, 70), stroke: 0.5pt + gray, dash: (4pt, 3pt))
  // 1 dB 双向箭头
  ln(u, (110, 60), (110, 70), stroke: 0.6pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.28, fill: ink))
  txt(u, 110, 45, "1分贝", size: 6.5pt)
  // P1dB 标注
  circ(u, 196, 58, 2.2, fill: white, stroke: 0.7pt + blue)
  arr(u, (235, 92), (200, 63), col: blue, t: 0.6pt, scale: 0.4)
  txt(u, 246, 96, "P1dB", size: 7pt, fill: blue, anchor: "left")
})
