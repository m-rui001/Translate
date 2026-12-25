// 图 5.6 时钟信号的 3 dB 带宽（梯形波频谱包络与理想方波对比）
#import "./_kit.typ": *
#fig(533, 403, 11.0, u => {
  let ox = 68.0
  let oy = 325.0
  // 坐标轴
  arr(u, (ox, oy), (500, oy), t: 0.8pt)
  arr(u, (ox, oy), (ox, 60), t: 0.8pt)
  txt(u, 96, 58, "X(f) [分贝值]", size: 8pt, anchor: "left")
  txt(u, 485, oy + 22, [$f$ [赫兹]], size: 8pt, anchor: "right")
  txt(u, ox - 6, 100, [$20 log ((2 A t_p) / T)$], size: 5.4pt, anchor: "right")
  // 梯形包络：0 dB/dec 水平 -> -20 dB/dec -> -40 dB/dec
  let y0 = 158.0
  let f1 = 205.0
  let f2 = 360.0
  ln(u, (ox, y0), (f1, y0), stroke: 1.1pt + blue)
  ln(u, (f1, y0), (f2, y0 + 44), stroke: 1.1pt + blue)
  ln(u, (f2, y0 + 44), (455, y0 + 112), stroke: 1.1pt + blue)
  // 虚线转折
  ln(u, (f1, oy), (f1, y0), stroke: 0.5pt + gray, dash: (4pt, 3pt))
  ln(u, (f2, oy), (f2, y0 + 44), stroke: 0.5pt + gray, dash: (4pt, 3pt))
  txt(u, f1, oy + 14, [$1 / (pi t_p)$], size: 7pt)
  txt(u, f2, oy + 14, [$1 / (pi t_r)$], size: 7pt)
  ln(u, (f2, 330), (f2, 358), stroke: 0.5pt + gray)
  txt(u, f2, 340, [$0.35 / t_r$], size: 6.5pt, anchor: "left")
  txt(u, (ox + f1) / 2, y0 - 12, "0 dB/十倍频程", size: 6.5pt)
  txt(u, (f1 + f2) / 2 + 6, y0 - 6, "-20 dB/十倍频程", size: 6.5pt, angle: 22deg)
  txt(u, 425, y0 + 60, "-40 dB/十倍频程", size: 6.5pt, angle: 28deg)
  // 理想方波离散谱点（蓝色圆点）
  let yenv(x) = {
    if x < f1 { y0 } else if x < f2 { y0 + (x - f1) * 44 / (f2 - f1) } else { y0 + 44 + (x - f2) * 68 / 95 }
  }
  let xs = (80, 96, 112, 128, 144, 160, 176, 192, 208, 224, 240, 256, 272, 288, 304, 320, 336, 352, 368, 384, 400, 416, 432, 448)
  for x in xs {
    let yy = yenv(x) - 2
    // 位于包络线下方的离散谱点
    circ(u, x, yy + 4, 1.7, fill: blue)
  }
  // 放大镜示意图
  circ(u, 330, 105, 68, fill: white, stroke: 0.7pt + gray)
  ln(u, (285, 155), (240, 192), stroke: 0.5pt + gray)
  ln(u, (370, 158), (405, 210), stroke: 0.5pt + gray)
  // 放大图中两条包络线
  ln(u, (270, 120), (390, 78), stroke: 1.0pt + blue)
  ln(u, (270, 130), (390, 88), stroke: 0.7pt + rgb("#9a9a9a"))
  // 放大图中的离散点
  for i in range(0, 15) {
    circ(u, 275 + i * 7.5, 120 - i * 2.8, 1.8, fill: blue)
  }
  // 3 dB 标注
  ln(u, (347, 88), (347, 142), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.3))
  txt(u, 356, 118, "-3分贝", size: 6.5pt, anchor: "left")
  // 图例
  ln(u, (405, 285), (432, 285), stroke: 1.1pt + blue)
  txt(u, 436, 285, "梯形波", size: 5.2pt, anchor: "left")
  // 点线图例与理想方波标注
  for i in (0, 1, 2, 3) { circ(u, 408 + i * 7, 304, 1.8, fill: blue) }
  txt(u, 436, 307, "理想方波", size: 5.2pt, anchor: "left")
})
