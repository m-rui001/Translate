// 图 11.13 实际电容的阻抗-频率曲线（容性区 -20 dB/dec，ESR 最低点，感性区 +20 dB/dec）
#import "./_kit.typ": *
#fig(621, 367, 11.5, u => {
  let x0 = 48.0
  let y0 = 330.0
  let x1 = 612.0
  let y1 = 44.0
  // 网格（f: 1..10^7，|Z|: 8 个十倍频）
  let lx(f) = x0 + calc.log(f) / 7.0 * (x1 - x0)
  for i in range(0, 8) {
    let x = x0 + i * (x1 - x0) / 7.0
    ln(u, (x, y1), (x, y0), stroke: 0.35pt + rgb("#bdbdbd"))
    txt(u, x, y0 + 12, if i == 0 { "1" } else { "1" + "0" * i }, size: 6pt)
  }
  for i in range(0, 9) {
    let y = y1 + i * (y0 - y1) / 8.0
    ln(u, (x0, y), (x1, y), stroke: 0.35pt + rgb("#bdbdbd"))
  }
  rect(u, x0, y1, x1, y0, stroke: 0.6pt + ink)
  txt(u, (x0 + x1) / 2, y0 + 24, "频率/[赫兹]", size: 7pt)
  txt(u, x0 - 14, (y0 + y1) / 2, "阻抗 $|Z|$ [$Omega$]", size: 7pt, angle: 90deg)
  // 曲线：V 形
  let fr = 360.0
  let ymin = 200.0
  ln(u, (lx(5), y1), (lx(fr), ymin), stroke: 1.2pt + blue)
  ln(u, (lx(fr), ymin), (lx(1e6), y1), stroke: 1.2pt + blue)
  // 最低点标注框
  rect(u, 306, 214, 452, 236, fill: white, stroke: 0.5pt + dgray)
  txt(u, 379, 225, "$|Z| = R_s = \"ESR\"$", size: 6.5pt)
  rect(u, 462, 214, 590, 236, fill: white, stroke: 0.5pt + dgray)
  txt(u, 526, 225, "$f = 1 \\/ (2 pi sqrt(L_s C)) = 1 \\/ (2 pi sqrt(\"ESL\" C))$", size: 6.2pt)
  // 标注
  txt(u, 160, 98, "-20 dB/十倍频程", size: 7pt)
  arr(u, (200, 104), (188, 128), col: ink, t: 0.5pt, scale: 0.35)
  txt(u, 530, 92, "+20 dB/十倍频程", size: 7pt)
  arr(u, (524, 98), (510, 122), col: ink, t: 0.5pt, scale: 0.35)
  // 区域分界
  ln(u, (lx(fr), ymin + 6), (lx(fr), y0 - 16), stroke: 0.5pt + gray, dash: (3pt, 2pt))
  txt(u, 170, 306, "电容区", size: 6.5pt)
  txt(u, 490, 306, "感应区", size: 6.5pt)
})
