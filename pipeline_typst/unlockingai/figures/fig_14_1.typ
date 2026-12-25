// =====================================================================
// 图 14.1  直流微电网试验台：AC 电网、PV、线缆/EMI 滤波、DC/DC 与负载
// 原图：fig_14_1.png（932×724 px）。上下两条 ±375 V DC 母线；左侧 AC
// 源经双有源桥（DAB）隔离；PV 与电池经 Boost 变换器接入母线；
// 线缆 π 型模型、EMI 滤波器；右侧 DC/DC 与负载；左下 PRBS 测量板（示意）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 932
#let H = 724
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#let blk = rgb("#f2f2f2")
#let blue = rgb("#2b5fa8")
#let red = rgb("#b03a3a")

#canvas({
  draw.rect(P(0, 0), P(932, 724), fill: white, stroke: none)
  let box(x1, y1, x2, y2, t, fs: 7.5pt, fill: white) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: 1pt + black)
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: fs, t), anchor: "center")
  }
  // 左侧 AC 电网与 DAB
  box(8, 170, 92, 270, [交流], fs: 12pt)
  box(8, 274, 92, 370, [电网], fs: 11pt)
  draw.line(P(92, 270), P(142, 270), stroke: 1.2pt + black)
  box(142, 236, 250, 320, [DAB], fs: 12pt)
  // ±375V 母线（上下两条）
  draw.line(P(250, 248), P(560, 248), stroke: 1.6pt + black)
  draw.line(P(250, 312), P(560, 312), stroke: 1.6pt + black)
  let dot(x, y) = draw.circle(P(x, y), radius: 4 * u, fill: black, stroke: none)
  dot(264, 248); dot(264, 312); dot(470, 248); dot(470, 312); dot(548, 248); dot(548, 312)
  // PV → Boost
  box(20, 430, 120, 560, [光伏], fs: 12pt)
  box(170, 420, 290, 570, [], fill: blk)
  draw.content(P(230, 440), text(size: 8pt)[升压], anchor: "center")
  // Boost 内电感/开关符号（简化）
  draw.line(P(188, 500), P(212, 500), stroke: 1pt + black)
  draw.rect(P(212, 488), P(230, 512), fill: none, stroke: 1pt + black)
  draw.line(P(230, 500), P(254, 500), stroke: 1pt + black)
  draw.line(P(254, 480), P(254, 520), stroke: 1pt + black)
  draw.line(P(270, 480), P(270, 520), stroke: 1pt + black)
  draw.line(P(120, 495), P(170, 495), stroke: 1.2pt + black)
  draw.line(P(230, 420), P(230, 312), stroke: 1.2pt + black)
  draw.line(P(230, 570), P(230, 620), stroke: 1.2pt + black)
  // 电池
  box(170, 620, 290, 680, [电池], fs: 10pt)
  // 线缆 π 型模型（两条母线之间的 L 与 C）
  let cable(x, y, lbl) = {
    draw.line(P(x, y - 30), P(x, y + 30), stroke: 1.2pt + black)
    draw.line(P(x - 14, y - 22), P(x - 14, y + 22), stroke: 1pt + black)
    draw.line(P(x + 14, y - 22), P(x + 14, y + 22), stroke: 1pt + black)
    draw.content(P(x, y + 44), text(size: 7pt, lbl), anchor: "center")
  }
  cable(310, 248, [电缆 1]); cable(400, 312, [电缆 2])
  // EMI 滤波器
  box(560, 210, 700, 350, [], fill: blk)
  draw.content(P(630, 230), text(size: 8.5pt)[EMI 滤波器], anchor: "center")
  // 滤波器内电感/电容
  draw.line(P(580, 262), P(620, 262), stroke: 1pt + black)
  draw.circle(P(630, 262), radius: 9 * u, fill: none, stroke: 1pt + black)
  draw.circle(P(650, 262), radius: 9 * u, fill: none, stroke: 1pt + black)
  draw.line(P(660, 262), P(686, 262), stroke: 1pt + black)
  draw.line(P(620, 300), P(630, 300), stroke: 1pt + black)
  draw.line(P(630, 286), P(630, 314), stroke: 1pt + black)
  draw.line(P(640, 300), P(686, 300), stroke: 1pt + black)
  draw.line(P(630, 300), P(630, 312), stroke: 1pt + black)
  // 正负母线流入滤波器
  draw.line(P(548, 248), P(560, 248), stroke: 1.6pt + black)
  draw.line(P(548, 312), P(560, 312), stroke: 1.6pt + black)
  // 线缆元件
  box(320, 360, 420, 420, [$L_("line")$], fs: 9pt)
  box(336, 444, 424, 502, [$C_("line")$], fs: 9pt)
  draw.line(P(398, 312), P(398, 444), stroke: 1.2pt + black)
  // 右侧：DC/DC 变换器
  box(700, 190, 810, 370, [DC/DC], fs: 12pt)
  // DC/AC 负载
  box(842, 180, 924, 280, [负载], fs: 11pt)
  box(842, 286, 924, 372, [交流负载], fs: 9pt)
  draw.line(P(810, 248), P(842, 230), stroke: 1.4pt + black)
  draw.line(P(810, 312), P(842, 322), stroke: 1.4pt + black)
  // 底部 PRBS 测量（板卡示意）
  draw.rect(P(10, 630), P(210, 716), fill: rgb("#e8e8e8"), stroke: 1pt + black)
  for k in range(3) {
    draw.rect(P(24 + k * 58, 646), P(68 + k * 58, 700), fill: rgb("#d0d8e0"), stroke: 0.8pt + black)
  }
  draw.content(P(110, 724 - 6), text(size: 7pt)[PRBS 测量], anchor: "center")
  // 蓝色/红色测量标注
  draw.content(P(430, 178), text(size: 8.5pt, fill: blue)[$i_("光伏")$, $v_("光伏")$], anchor: "center")
  draw.content(P(430, 392), text(size: 8.5pt, fill: blue)[$v_("bat")$], anchor: "center")
  draw.content(P(720, 392), text(size: 8.5pt, fill: red)[$v_("bus")$, $i_("bus")$], anchor: "center")
  // 底部坐标/图框
  draw.rect(P(250, 400), P(920, 720), fill: none, stroke: 0.8pt + luma(170))
})
