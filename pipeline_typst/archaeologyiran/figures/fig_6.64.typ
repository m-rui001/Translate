// =====================================================================
// 图 6.64 —— 印痕、刻纹与小型器物图录（A–FF）
// 原图：figures/fig_6.64.jpg（676×877）
// 说明：按原图分 7 排排列：A–F 小型印面/锥形物与圆印；G–I 虚线框内
//       两鸟与狮群、大型交错卷曲纹（H）；J–M 刻纹陶片；N–Q 陶片与圆印；
//       R–V 刻纹陶片（V 右附斜线剖面）；W–AA 陶片与含人物/兽的圆印；
//       BB–FF 小三角陶、长条刻纹器（CC 下附黑色截面）、圆印（DD）、
//       刻纹陶片（EE）、长方形刻板与菱形纹带（FF）。中部 0–5 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 676
#let H = 877
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#161616")
#let ln = (paint: ink, thickness: 0.7pt)
#let ln2 = (paint: ink, thickness: 0.45pt)
#let dash = (paint: ink, thickness: 0.5pt, dash: (4pt, 3pt))

#let lab(x, y, s) = draw.content(P(x, y), text(size: 7.5pt)[#s], anchor: "center")
// 不规则陶片外轮廓
#let shard(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
// 刻划短竖线列
#let ticks(x0, x1, y0, y1, n: 4) = {
  for k in range(n) {
    let x = x0 + (x1 - x0) * k / calc.max(1, n - 1)
    draw.line(P(x, y0), P(x + 1.5, y1), stroke: (paint: ink, thickness: 1.1pt))
  }
}
// 圆印面（内含简笔人/兽）
#let disc(cx, cy, r, kind: 1) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: ln)
  if kind == 1 {
    // 简笔人形 + 树枝/符号
    draw.circle(P(cx - 4, cy - r * 0.35), radius: r * 0.14 * u, fill: white, stroke: ln2)
    draw.line(P(cx - 4, cy - r * 0.2), P(cx - 4, cy + r * 0.4), stroke: ln2)
    draw.line(P(cx - 4, cy), P(cx - r * 0.45, cy - r * 0.1), stroke: ln2)
    draw.line(P(cx - 4, cy), P(cx + r * 0.3, cy - r * 0.25), stroke: ln2)
    draw.line(P(cx - 4, cy + r * 0.4), P(cx - r * 0.3, cy + r * 0.62), stroke: ln2)
    draw.line(P(cx - 4, cy + r * 0.4), P(cx + r * 0.25, cy + r * 0.62), stroke: ln2)
    // 右侧弧线/兽
    draw.hobby(P(cx + r * 0.2, cy - r * 0.5), P(cx + r * 0.7, cy - r * 0.2), P(cx + r * 0.5, cy + r * 0.4), stroke: ln2)
  } else if kind == 2 {
    // 人物群（多人并立）
    for k in range(4) {
      let x = cx - r * 0.55 + k * r * 0.36
      draw.circle(P(x, cy - r * 0.4), radius: r * 0.1 * u, fill: white, stroke: ln2)
      draw.line(P(x, cy - r * 0.3), P(x, cy + r * 0.35), stroke: ln2)
      draw.line(P(x, cy + r * 0.35), P(x - r * 0.1, cy + r * 0.6), stroke: ln2)
      draw.line(P(x, cy + r * 0.35), P(x + r * 0.1, cy + r * 0.6), stroke: ln2)
      draw.line(P(x, cy - r * 0.2), P(x - r * 0.14, cy), stroke: ln2)
      draw.line(P(x, cy - r * 0.2), P(x + r * 0.14, cy), stroke: ln2)
    }
    draw.line(P(cx - r * 0.7, cy + r * 0.5), P(cx + r * 0.7, cy + r * 0.5), stroke: ln2)
  } else if kind == 3 {
    // 奔兽/鸟
    draw.line(P(cx - r * 0.6, cy + r * 0.1), P(cx - r * 0.1, cy - r * 0.4), P(cx + r * 0.4, cy - r * 0.3),
      P(cx + r * 0.6, cy + r * 0.1), P(cx + r * 0.3, cy + r * 0.35), P(cx - r * 0.2, cy + r * 0.3), close: true,
      stroke: ln2)
    draw.line(P(cx + r * 0.55, cy - r * 0.2), P(cx + r * 0.8, cy - r * 0.4), stroke: ln2)
    draw.line(P(cx - r * 0.3, cy + r * 0.3), P(cx - r * 0.5, cy + r * 0.7), stroke: ln2)
    draw.line(P(cx + r * 0.2, cy + r * 0.35), P(cx + r * 0.25, cy + r * 0.75), stroke: ln2)
  } else {
    // 动物群（多只小兽）
    for k in range(3) {
      let x = cx - r * 0.5 + k * r * 0.46
      draw.line(P(x - r * 0.2, cy), P(x, cy - r * 0.22), P(x + r * 0.22, cy), P(x, cy + r * 0.2), close: true,
        stroke: ln2)
      draw.line(P(x, cy + r * 0.2), P(x - r * 0.12, cy + r * 0.5), stroke: ln2)
      draw.line(P(x, cy + r * 0.2), P(x + r * 0.12, cy + r * 0.5), stroke: ln2)
      draw.line(P(x + r * 0.2, cy - r * 0.1), P(x + r * 0.36, cy - r * 0.3), stroke: ln2)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 第 1 排：A–F =================
  // A：三角锥形物（顶部浅色、下部深色点）
  draw.line(P(18, 40), P(40, 30), P(52, 44), P(40, 62), P(20, 58), close: true, fill: rgb("#d8d8d8"), stroke: ln)
  for k in range(5) { draw.circle(P(28 + calc.rem(k * 5, 16), 36 + k * 5), radius: 2 * u, fill: white, stroke: ln2) }
  draw.line(P(26, 48), P(44, 44), stroke: ln)
  lab(28, 58, "A")
  // B：椭圆印面（带兽纹）
  draw.line(P(74, 20), P(98, 16), P(116, 24), P(114, 40), P(92, 46), P(72, 38), close: true, fill: white, stroke: ln)
  draw.line(P(84, 30), P(100, 24), P(108, 34), P(94, 40), stroke: ln2)
  lab(88, 46, "B")
  // C：椭圆印面（算珠/点与网格）
  draw.line(P(140, 18), P(166, 14), P(184, 22), P(180, 38), P(156, 44), P(138, 34), close: true, fill: white, stroke: ln)
  for k in range(3) { for j in range(2) {
    draw.circle(P(150 + k * 10, 24 + j * 8), radius: 2.4 * u, fill: white, stroke: ln2)
  } }
  lab(158, 46, "C")
  // D：刻划纹带 + 方格（内有圆圈/点）
  draw.line(P(208, 20), P(288, 16), P(288, 42), P(208, 44), close: true, fill: white, stroke: ln)
  for r in range(3) {
    draw.line(P(212, 26 + r * 6), P(276, 24 + r * 6), stroke: ln2)
  }
  for k in range(4) {
    let x = 216 + k * 16
    draw.line(P(x, 20), P(x + 8, 30), P(x, 40), stroke: ln2)
    draw.line(P(x + 8, 20), P(x, 30), P(x + 8, 40), stroke: ln2)
  }
  // 右侧小方框（内 3 个圈，顶上一圈）
  draw.rect(P(300, 18), P(322, 44), fill: white, stroke: ln)
  for (cx, cy) in ((306, 26), (316, 26), (311, 36)) {
    draw.circle(P(cx, cy), radius: 3.4 * u, fill: white, stroke: ln2)
  }
  draw.circle(P(334, 12), radius: 9 * u, fill: white, stroke: ln2)
  draw.line(P(330, 10), P(338, 10), stroke: ln2); draw.line(P(334, 6), P(334, 14), stroke: ln2)
  lab(232, 48, "D")
  // E：两件扁椭圆物（网格与黑条）
  draw.line(P(330, 30), P(352, 22), P(376, 30), P(372, 42), P(350, 46), P(330, 40), close: true,
    fill: white, stroke: ln)
  for k in range(4) { draw.line(P(340 + k * 7, 28), P(344 + k * 7, 42), stroke: ln2) }
  draw.line(P(334, 50), P(374, 46), P(378, 56), P(338, 60), close: true, fill: rgb("#333333"), stroke: ln)
  lab(342, 62, "E")
  // F：圆印（鸟纹）
  disc(400, 32, 26, kind: 3)
  lab(406, 60, "F")

  // ================= 第 2 排：G、H、I =================
  // G：虚线框内两鸟/双头兽
  draw.rect(P(96, 72), P(226, 112), fill: none, stroke: dash)
  draw.line(P(120, 100), P(136, 84), P(160, 82), P(170, 92), P(160, 102), P(138, 104), close: true,
    fill: white, stroke: ln)
  draw.line(P(140, 102), P(136, 108), stroke: ln2); draw.line(P(154, 102), P(156, 108), stroke: ln2)
  draw.line(P(170, 96), P(190, 90), P(208, 96), P(210, 104), stroke: ln)
  draw.line(P(196, 102), P(192, 108), stroke: ln2)
  lab(98, 100, "G")
  // H：大型交错卷曲纹（三重叠卷）
  draw.hobby(P(226, 96), P(250, 72), P(288, 70), P(310, 86), P(310, 112), P(286, 128),
    P(252, 128), P(232, 114), stroke: (paint: ink, thickness: 3pt))
  draw.hobby(P(248, 112), P(266, 94), P(290, 96), P(296, 110), P(282, 118), P(266, 116), stroke: (paint: ink, thickness: 2pt))
  // 下方坐/卧兽
  draw.line(P(228, 120), P(260, 132), P(296, 130), P(310, 118), P(318, 134), P(292, 144),
    P(252, 144), P(232, 134), close: true, fill: white, stroke: ln)
  draw.circle(P(300, 122), radius: 4 * u, fill: white, stroke: ln2)
  lab(254, 158, "H")
  // I：虚线框内双狮行进
  draw.rect(P(320, 76), P(470, 112), fill: none, stroke: dash)
  for k in range(2) {
    let x = 352 + k * 70
    draw.line(P(x - 26, 96), P(x, 84), P(x + 26, 90), P(x + 32, 100), P(x + 20, 106), P(x - 16, 106), close: true,
      fill: white, stroke: ln)
    draw.line(P(x - 18, 106), P(x - 28, 114), stroke: ln2)
    draw.line(P(x - 4, 106), P(x - 2, 116), stroke: ln2)
    draw.line(P(x + 12, 106), P(x + 10, 116), stroke: ln2)
    draw.line(P(x + 24, 100), P(x + 40, 94), stroke: ln2)
    draw.hobby(P(x - 24, 88), P(x - 36, 84), P(x - 38, 96), stroke: ln2)
  }
  lab(466, 104, "I")

  // ================= 第 3 排：J–M + 比例尺 =================
  // J：陶片（内刻飞禽/符号）
  shard(((24, 128), (58, 116), (74, 132), (70, 172), (42, 180), (22, 162)))
  draw.line(P(36, 158), P(48, 140), P(60, 146), P(56, 164), stroke: ln2)
  draw.line(P(44, 146), P(40, 166), stroke: ln2)
  lab(35, 194, "J")
  // K：陶片（内并列三角/斜线带）
  shard(((86, 140), (128, 136), (134, 150), (130, 172), (104, 176), (84, 164)))
  for k in range(4) {
    let x = 94 + k * 9
    draw.line(P(x, 148), P(x + 4, 166), P(x + 8, 148), stroke: ln2)
  }
  draw.line(P(94, 144), P(126, 142), stroke: ln2)
  lab(104, 188, "K")
  // 比例尺 0–5 cm（位于中部偏下）
  let sx0 = 236
  let sy = 182
  draw.line(P(sx0, sy), P(sx0 + 84, sy), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(sx0, sy - 5), P(sx0, sy + 5), stroke: ink)
  draw.line(P(sx0 + 42, sy - 4), P(sx0 + 42, sy + 4), stroke: ink)
  draw.line(P(sx0 + 84, sy - 5), P(sx0 + 84, sy + 5), stroke: ink)
  draw.content(P(sx0, sy - 12), text(size: 7pt)[0], anchor: "center")
  draw.content(P(sx0 + 84, sy - 12), text(size: 7pt)[5 cm], anchor: "center")
  // L：小三角形片
  shard(((160, 164), (184, 158), (198, 170), (188, 182), (164, 178)))
  for k in range(3) { draw.line(P(170 + k * 7, 164), P(172 + k * 7, 178), stroke: ln2) }
  lab(206, 186, "L")
  // M：陶片（刻划多只小动物）
  shard(((286, 146), (322, 136), (356, 150), (360, 178), (330, 194), (292, 184), (280, 164)))
  for (bx, by) in ((300, 166), (320, 158), (336, 172)) {
    draw.line(P(bx - 10, by), P(bx, by - 8), P(bx + 10, by - 2), P(bx + 6, by + 8), P(bx - 8, by + 6), close: true, stroke: ln2)
    draw.line(P(bx - 6, by + 8), P(bx - 10, by + 16), stroke: ln2)
    draw.line(P(bx + 2, by + 8), P(bx + 4, by + 16), stroke: ln2)
  }
  lab(322, 204, "M")

  // ================= 第 4 排：N–Q =================
  // N：长椭圆陶片，内刻划人形/符号排
  shard(((18, 214), (60, 202), (110, 208), (130, 226), (120, 246), (70, 252), (26, 242)))
  for k in range(4) {
    let x = 42 + k * 20
    draw.line(P(x, 214), P(x, 244), stroke: (paint: ink, thickness: 2pt))
    draw.circle(P(x, 210), radius: 3.4 * u, fill: white, stroke: ln2)
  }
  draw.line(P(32, 236), P(60, 230), P(90, 240), P(116, 232), stroke: ln2)
  draw.line(P(70, 214), P(64, 230), P(80, 238), stroke: ln2)
  lab(76, 258, "N")
  // O：圆卵形陶片，内密集刻划纹（动物/树）
  shard(((140, 210), (176, 198), (212, 208), (226, 228), (216, 250), (186, 258), (150, 250), (136, 232)))
  for k in range(6) {
    let x = 152 + k * 12
    draw.line(P(x, 212 + calc.rem(k, 2) * 6), P(x + 2, 248), stroke: ln2)
  }
  draw.line(P(160, 240), P(180, 220), P(200, 238), stroke: (paint: ink, thickness: 1.2pt))
  draw.circle(P(178, 230), radius: 6 * u, fill: white, stroke: ln2)
  lab(180, 264, "O")
  // P：长条陶片（稀疏刻纹，右端残）
  shard(((250, 214), (310, 204), (360, 212), (364, 236), (320, 248), (262, 242), (248, 228)))
  draw.line(P(262, 222), P(300, 216), P(330, 228), P(356, 220), stroke: ln2)
  draw.line(P(282, 232), P(300, 238), stroke: ln2)
  lab(288, 254, "P")
  // Q：方陶片（粗竖划）
  shard(((400, 208), (444, 200), (460, 214), (456, 244), (414, 250), (396, 234)))
  for k in range(5) { draw.line(P(410 + k * 8, 212), P(412 + k * 8, 246), stroke: (paint: ink, thickness: 2pt)) }
  lab(430, 256, "Q")

  // ================= 第 5 排：R–V =================
  // R：陶片（两行刻划兽）
  shard(((20, 272), (54, 264), (74, 276), (68, 306), (40, 310), (18, 296)))
  draw.line(P(28, 286), P(44, 278), P(62, 284), P(60, 296), stroke: ln2)
  draw.line(P(28, 300), P(44, 292), P(62, 298), P(60, 304), stroke: ln2)
  lab(40, 316, "R")
  // S：三块拼接陶片（内有兽纹）
  shard(((90, 276), (132, 268), (156, 280), (152, 306), (118, 312), (86, 300)))
  draw.line(P(96, 292), P(110, 280), P(128, 284), P(132, 298), P(116, 304), close: true, stroke: ln2)
  draw.line(P(134, 286), P(148, 290), P(146, 302), stroke: ln2)
  draw.line(P(96, 300), P(140, 304), stroke: dash)
  lab(118, 318, "S")
  // T：长条三角陶片（纵刻纹）
  shard(((180, 262), (202, 250), (214, 270), (210, 318), (188, 326), (176, 300)))
  draw.line(P(188, 262), P(186, 320), stroke: ln2)
  draw.line(P(196, 256), P(198, 322), stroke: ln2)
  draw.line(P(204, 262), P(204, 316), stroke: ln2)
  lab(192, 334, "T")
  // U：两片（上片网格，下片横条）
  shard(((250, 272), (296, 262), (322, 274), (310, 294), (268, 298), (248, 288)))
  for k in range(4) { draw.line(P(262 + k * 12, 270), P(268 + k * 12, 294), stroke: ln2) }
  shard(((258, 306), (300, 300), (328, 308), (324, 322), (282, 328), (256, 320)))
  draw.line(P(262, 314), P(320, 312), stroke: ln2)
  lab(286, 334, "U")
  // V：陶片（粗刻折线）+ 右侧斜线剖面块
  shard(((354, 266), (392, 258), (416, 270), (422, 292), (404, 310), (370, 308), (350, 290)))
  draw.line(P(364, 272), P(376, 282), P(388, 270), P(400, 284), P(410, 274), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(362, 290), P(380, 280), P(398, 296), P(412, 286), stroke: ln2)
  // 斜线剖面（右缘）
  let hatchp = ((438, 264), (460, 258), (464, 302), (444, 310))
  draw.line(..hatchp.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  for k in range(7) { draw.line(P(440 + k * 4, 306 - k * 2), P(448 + k * 4, 300 - k * 2), stroke: ln2) }
  lab(384, 320, "V")

  // ================= 第 6 排：W–AA =================
  // W：大陶片（刻划树/兽）
  shard(((10, 336), (50, 324), (86, 330), (100, 352), (90, 386), (52, 396), (14, 380), (4, 360)))
  draw.line(P(24, 366), P(50, 356), P(76, 364), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(40, 356), P(36, 386), stroke: ln2)
  draw.line(P(56, 356), P(60, 382), stroke: ln2)
  for k in range(3) { draw.line(P(28 + k * 8, 376), P(34 + k * 8, 390), stroke: ln2) }
  lab(54, 404, "W")
  // X：两件：上为深色点/网格圆块，下为条纹块
  draw.line(P(130, 322), P(162, 314), P(186, 326), P(178, 346), P(146, 350), P(128, 338), close: true,
    fill: rgb("#555555"), stroke: ln)
  for k in range(5) { draw.circle(P(140 + k * 8, 328 + calc.rem(k, 2) * 8), radius: 2 * u, fill: white, stroke: none) }
  draw.line(P(136, 356), P(168, 350), P(190, 360), P(184, 380), P(152, 384), P(134, 372), close: true,
    fill: white, stroke: ln)
  for k in range(5) { draw.line(P(142 + k * 8, 358), P(144 + k * 8, 378), stroke: ln2) }
  lab(162, 394, "X")
  // Y：三角形陶片（顶有两个放射纹圆）
  shard(((212, 326), (242, 316), (260, 330), (256, 372), (232, 386), (212, 366)))
  for cx in (226, 244) {
    draw.circle(P(cx, 338), radius: 8 * u, fill: white, stroke: ln2)
    for k in range(6) {
      let a = k * 60deg
      draw.line(P(cx, 338), P(cx + 6 * calc.cos(a), 338 + 6 * calc.sin(a)), stroke: ln2)
    }
  }
  draw.line(P(224, 362), P(240, 346), stroke: ln2)
  lab(236, 398, "Y")
  // Z：陶片（刻划跑步人形）
  shard(((300, 336), (344, 326), (384, 338), (388, 368), (360, 392), (320, 390), (298, 370)))
  draw.circle(P(340, 344), radius: 5 * u, fill: white, stroke: ln2)
  draw.line(P(340, 350), P(344, 368), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(342, 356), P(326, 350), stroke: ln2)
  draw.line(P(344, 356), P(362, 348), stroke: ln2)
  draw.line(P(344, 368), P(330, 388), stroke: ln2)
  draw.line(P(344, 368), P(360, 384), stroke: ln2)
  lab(346, 400, "Z")
  // AA：大圆印（人物列与山羊群）
  draw.circle(P(440, 362), radius: 44 * u, fill: white, stroke: ln)
  // 上行：人物列（5 个）
  for k in range(5) {
    let x = 408 + k * 16
    draw.circle(P(x, 338), radius: 4 * u, fill: white, stroke: ln2)
    draw.line(P(x, 342), P(x, 356), stroke: ln2)
    draw.line(P(x, 350), P(x - 7, 346), stroke: ln2)
    draw.line(P(x, 350), P(x + 7, 346), stroke: ln2)
    draw.line(P(x, 356), P(x - 5, 366), stroke: ln2)
    draw.line(P(x, 356), P(x + 5, 366), stroke: ln2)
  }
  // 下行：山羊（3 只）
  for k in range(3) {
    let x = 414 + k * 26
    draw.line(P(x - 12, 382), P(x, 376), P(x + 12, 380), P(x + 14, 388), P(x, 390), P(x - 12, 388), close: true,
      stroke: ln2)
    draw.line(P(x - 8, 390), P(x - 10, 398), stroke: ln2)
    draw.line(P(x + 6, 390), P(x + 8, 398), stroke: ln2)
    draw.line(P(x + 12, 380), P(x + 18, 374), stroke: ln2)
  }
  lab(440, 414, "AA")

  // ================= 第 7 排：BB–FF =================
  // BB：小三角陶片（内刻划圆/斜线）
  shard(((160, 426), (192, 418), (204, 440), (194, 464), (166, 462), (154, 444)))
  for (dx, dy) in ((176, 436), (186, 446), (170, 450)) {
    draw.circle(P(dx, dy), radius: 5 * u, fill: white, stroke: ln2)
    draw.line(P(dx - 3, dy), P(dx + 3, dy), stroke: ln2)
  }
  lab(172, 474, "BB")
  // CC：长条刻纹器（内四道粗竖槽）+ 下方黑色截面
  draw.line(P(10, 472), P(52, 462), P(104, 466), P(126, 482), P(122, 512), P(96, 530),
    P(44, 534), P(12, 514), close: true, fill: rgb("#e8e8e8"), stroke: ln)
  for k in range(4) {
    let x = 36 + k * 22
    draw.line(P(x, 476), P(x - 2, 526), P(x + 8, 528), P(x + 10, 478), close: true, fill: rgb("#9a9a9a"), stroke: ln2)
  }
  draw.line(P(14, 540), P(100, 536), P(126, 548), P(116, 560), P(28, 562), P(8, 552), close: true,
    fill: ink, stroke: ink)
  lab(150, 512, "CC")
  // DD：圆印（人物群环绕）
  draw.circle(P(190, 500), radius: 30 * u, fill: white, stroke: ln)
  for k in range(5) {
    let a = k * 72deg
    let x = 190 + 16 * calc.cos(a)
    let y = 500 + 16 * calc.sin(a)
    draw.circle(P(x, y - 5), radius: 3.4 * u, fill: white, stroke: ln2)
    draw.line(P(x, y - 1), P(x, y + 9), stroke: ln2)
    draw.line(P(x, y + 9), P(x - 4, y + 16), stroke: ln2)
    draw.line(P(x, y + 9), P(x + 4, y + 16), stroke: ln2)
  }
  draw.circle(P(190, 500), radius: 5 * u, fill: white, stroke: ln2)
  lab(190, 538, "DD")
  // EE：陶片（刻划带点三角与弧线）
  draw.line(P(258, 434), P(306, 424), P(332, 436), P(336, 470), P(310, 494), P(270, 496),
    P(252, 474), close: true, fill: white, stroke: ln)
  draw.line(P(266, 444), P(322, 438), stroke: ln2)
  for k in range(3) {
    let x = 276 + k * 18
    draw.line(P(x, 462), P(x + 8, 450), P(x + 16, 462), close: true, fill: white, stroke: ln2)
    draw.circle(P(x + 8, 458), radius: 1.8 * u, fill: ink, stroke: none)
  }
  for k in range(4) { draw.line(P(262 + k * 16, 470), P(268 + k * 16, 486), stroke: ln2) }
  lab(294, 504, "EE")
  // FF：长方形刻板 + 下方菱形纹带
  draw.line(P(434, 458), P(466, 452), P(502, 456), P(518, 472), P(520, 496), P(500, 512),
    P(462, 514), P(438, 498), close: true, fill: rgb("#f4f4f4"), stroke: ln)
  // 板内两条斜向刻纹带（条纹）
  draw.line(P(454, 470), P(476, 462), P(480, 500), P(458, 508), close: true, fill: white, stroke: ln2)
  for k in range(4) { draw.line(P(458 + k * 5, 470 - k * 2), P(460 + k * 5, 500 - k * 2), stroke: ln2) }
  draw.line(P(490, 462), P(510, 470), P(512, 500), P(492, 506), close: true, fill: white, stroke: ln2)
  for k in range(3) { draw.line(P(494 + k * 5, 466 + k * 2), P(496 + k * 5, 502 + k * 2), stroke: ln2) }
  // 右侧斜线剖面
  let fhatch = ((526, 464), (548, 456), (552, 502), (530, 512))
  draw.line(..fhatch.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  for k in range(8) { draw.line(P(528 + k * 3, 508 - k * 5), P(534 + k * 3, 510 - k * 5), stroke: ln2) }
  // 下方菱形纹带
  draw.line(P(450, 526), P(476, 520), P(520, 522), P(524, 540), P(478, 546), P(448, 540), close: true,
    fill: white, stroke: ln)
  for k in range(4) {
    let x = 462 + k * 15
    draw.line(P(x, 528), P(x + 7, 532), P(x, 538), P(x - 7, 532), close: true, fill: rgb("#cfcfcf"), stroke: ln2)
  }
  lab(444, 520, "FF")
})
