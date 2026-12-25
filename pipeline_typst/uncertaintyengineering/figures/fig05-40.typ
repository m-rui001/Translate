// =====================================================================
// 图 5.40 —— 压力机闭环控制框图（逆运动学控制 + 冲头/压机观测器 + 编码器）
// 原图：figures/fig05-40.png（901×603）
// 说明：右侧背景为压力机照片的灰度轮廓示意近似；虚线框为控制器与压机分区。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 901
#let H = 603
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
#let arr(a, b, t: 0.8pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (end: "stealth", fill: black, scale: 0.42),
)
#let blk(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st(0.8pt, black))
#let sum(cx, cy, r: 8) = draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: st(0.8pt, black))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 右侧压力机照片背景（灰度轮廓示意）----------
  draw.rect(P(486, 36), P(520, 580), fill: rgb("#d8d8d8"), stroke: none)
  draw.rect(P(830, 36), P(866, 580), fill: rgb("#d8d8d8"), stroke: none)
  draw.rect(P(480, 36), P(890, 60), fill: rgb("#e2e2e2"), stroke: none)
  draw.rect(P(480, 556), P(890, 588), fill: rgb("#e2e2e2"), stroke: none)
  // 上部电机/飞轮
  draw.rect(P(600, 40), P(740, 78), fill: rgb("#cfcfcf"), stroke: none)
  draw.circle(P(670, 60), radius: 20 * u, fill: rgb("#c4c4c4"), stroke: none)
  // 中间滑块（深灰模糊块）
  draw.rect(P(570, 210), P(770, 300), fill: rgb("#c0c0c0"), stroke: none)
  draw.rect(P(620, 320), P(720, 420), fill: rgb("#cccccc"), stroke: none)
  // 若干支撑横梁
  draw.rect(P(520, 95), P(830, 108), fill: rgb("#d2d2d2"), stroke: none)
  draw.rect(P(520, 470), P(640, 486), fill: rgb("#d2d2d2"), stroke: none)

  // ---------- 虚线分区 ----------
  draw.rect(P(62, 46), P(322, 494), fill: none, stroke: (paint: black, thickness: 0.6pt, dash: "dashed"))
  txt(102, 68, [闭环压力机], size: 10.5pt, anchor: "west", style: "italic")
  txt(102, 92, [控制器], size: 10.5pt, anchor: "west", style: "italic")
  draw.rect(P(390, 46), P(922, 502), fill: none, stroke: (paint: black, thickness: 0.6pt, dash: "dashed"))
  txt(402, 68, [压力机], size: 10.5pt, anchor: "west", style: "italic")

  // ---------- 控制器侧 ----------
  // 输入 p_des
  draw.content(P(16, 152), text(size: 10pt, style: "italic")[#h(0pt)], anchor: "center", padding: 0pt)
  txt(22, 150, [$p_"des"$], size: 10pt)
  arr((48, 150), (120, 150))
  sum(131, 150)
  txt(126, 162, [-], size: 10pt)
  txt(152, 130, [$e$], size: 10pt)
  // 逆运动学控制框
  blk(178, 110, 324, 202)
  txt(251, 134, [逆向], size: 11pt, style: "italic")
  txt(251, 158, [运动学控制], size: 11pt, style: "italic")
  txt(251, 186, [$C(q hat, e)$], size: 10pt, style: "italic")
  arr((140, 150), (178, 150))
  // 输出 q̂_ctrl
  arr((324, 150), (420, 150))
  txt(366, 130, [$q hat_"ctrl"$], size: 10pt)
  // 冲头观测器
  blk(178, 342, 324, 462)
  txt(251, 368, [滑块], size: 11pt, style: "italic")
  txt(251, 392, [观测器], size: 11pt, style: "italic")
  txt(251, 428, [$f hat (D hat_y, q hat)$], size: 10pt, style: "italic")
  // 观测器上/下连接
  arr((251, 342), (251, 204))
  // p̂ 反馈到求和点
  draw.line(P(178, 400), P(131, 400), P(131, 162), stroke: st(0.8pt, black), mark: (end: "stealth", fill: black, scale: 0.42))
  txt(158, 374, [$p hat$], size: 10pt)
  // q̂ 分支：编码器 → 逆运动学 / 观测器
  draw.line(P(392, 165), P(340, 165), P(340, 242), stroke: st(0.8pt, black))
  draw.circle(P(392, 165), radius: 3.5 * u, fill: black, stroke: none)
  txt(366, 186, [$q hat$], size: 10pt)
  draw.line(P(340, 242), P(251, 242), stroke: st(0.8pt, black))
  arr((251, 242), (251, 204))
  arr((251, 242), (251, 340))
  txt(300, 232, [$q hat$], size: 10pt)

  // ---------- 压机侧 ----------
  // 伺服驱动 + 旋转编码器（上下两框）
  blk(420, 110, 592, 160)
  txt(506, 124, [伺服驱动], size: 11pt, style: "italic")
  txt(506, 150, [$G_d (s)$], size: 10pt, style: "italic")
  blk(420, 162, 592, 202)
  txt(506, 182, [旋转编码器], size: 11pt, style: "italic")
  // 输出 q
  arr((592, 130), (636, 130))
  txt(616, 112, [$q$], size: 10pt, style: "italic")
  // 齿轮运动学
  blk(636, 112, 786, 210)
  txt(711, 140, [齿轮], size: 11pt, style: "italic")
  txt(711, 164, [运动学], size: 11pt, style: "italic")
  txt(711, 192, [$f_"gear" (q)$], size: 10pt, style: "italic")
  // 向下箭头 D_y 到求和点
  arr((711, 210), (711, 242))
  txt(690, 226, [$D_y$], size: 10pt, style: "italic")
  sum(711, 252, r: 8)
  txt(718, 266, [-], size: 10pt)
  // 线性编码器（从 D_y 分支向左）
  draw.line(P(711, 252), P(711, 258), stroke: st(0.8pt, black))
  arr((711, 252), (592, 252))
  blk(420, 240, 592, 278)
  txt(506, 260, [直线编码器], size: 11pt, style: "italic")
  // D̂_y → 观测器
  arr((420, 260), (324, 260))
  txt(362, 272, [$D hat_y$], size: 10pt, style: "italic")
  // 冲头运动学
  arr((711, 262), (711, 270))
  blk(636, 270, 786, 358)
  txt(711, 296, [滑块], size: 11pt, style: "italic")
  txt(711, 320, [运动学], size: 11pt, style: "italic")
  txt(711, 344, [$f_"ram" (D_y)$], size: 10pt, style: "italic")
  arr((711, 358), (711, 394))
  sum(711, 402, r: 7)
  txt(718, 416, [-], size: 10pt)
  txt(690, 384, [$p$], size: 10pt, style: "italic")
  // 过程框
  arr((711, 410), (711, 432))
  blk(636, 434, 786, 488)
  txt(711, 462, [过程], size: 11pt, style: "italic")
  // 输出 l 与反馈
  draw.line(P(786, 462), P(890, 462), P(890, 198), stroke: st(0.8pt, black))
  draw.line(P(890, 198), P(886, 198), stroke: st(0.8pt, black), mark: (end: "stealth", fill: black, scale: 0.42))
  txt(824, 444, [$l$], size: 10pt, style: "italic")
  // Λ_gear(q) 框
  blk(800, 180, 886, 218)
  txt(843, 200, [$Lambda_"gear" (q)$], size: 10pt, style: "italic")
  // Λ_ram(q) 框
  blk(800, 322, 886, 360)
  txt(843, 342, [$Lambda_"ram" (q)$], size: 10pt, style: "italic")
  // 反馈箭头：l 分支到两框（右侧）
  draw.circle(P(890, 390), radius: 3 * u, fill: black, stroke: none)
  draw.line(P(890, 390), P(886, 390), stroke: st(0.8pt, black), mark: (end: "stealth", fill: black, scale: 0.42))
  // Λ 输出到求和点
  arr((800, 198), (720, 198))
  draw.line(P(720, 198), P(714, 198), stroke: st(0.8pt, black))
  draw.line(P(720, 198), P(720, 244), stroke: st(0.8pt, black))
  arr((720, 244), (716, 248))
  arr((800, 342), (720, 342))
  draw.line(P(720, 342), P(720, 394), stroke: st(0.8pt, black))
  arr((720, 394), (716, 398))
  // 右下返回线（l 沿底部到 Λ_ram）
  draw.line(P(890, 462), P(890, 470), stroke: st(0.8pt, black))
})
