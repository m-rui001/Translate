// =====================================================================
// 图 18.1 —— 生物入侵的过程阶段、障碍与术语框架
// 原图：figures/fig18_1.png（1670 × 920 px）
//   · 顶部红色“Terminology”术语轴：Casual/Introduced → Naturalised/
//     Established → Invasive（红色框与双向箭头表示术语适用的区段）；
//   · 中部绿色“Stage”阶段：Transport（运输）→ Introduction（引入）→
//     Establishment（定居）→ Spread（扩散），各阶段以浅灰竖栏表示；
//   · 竖向灰色/粉色窄栏为各阶段的障碍（Barrier A–E、B1–B2、C0a–C5 等），
//     其中“Subsampling effects/low prevalence”“Captivity or cultivation”
//     “Life cycle complexity and specificity”为粉色背景的寄生虫特有障碍；
//   · 底部“Invasion failure”与“‚Boom and Bust‘”浅蓝框表示入侵失败或
//     暴发—崩溃两种结局，虚线箭头由各障碍指向结局；
//   · 最底部黄色“Management”轴：Prevention、Eradication、Containment、
//     Mitigation 的管理区间；右上角图例区分自由生活/寄生生物（白）与
//     寄生生物（粉）的适用范围。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 920
#let u = 14.0 / W
#let S(x) = x * u * 1cm
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(26), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(26), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)
#let rt(x0, y0, x1, y1, fill: white, stroke: black, th: 2) = draw.rect(
  P(x0, y0), P(x1, y1), fill: fill, stroke: (paint: stroke, thickness: S(th)))
#let rtn(x0, y0, x1, y1, fill: white) = draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: none)
// 右向箭头形框（过程框）
#let abox(x0, y0, x1, y1, fill: white, stroke: black, th: 2.4) = draw.line(
  P(x0, y0), P(x1 - 28, y0), P(x1, (y0 + y1) / 2), P(x1 - 28, y1), P(x0, y1),
  close: true, fill: fill, stroke: (paint: stroke, thickness: S(th)))
// 左向箭头形框
#let lbox(x0, y0, x1, y1, fill: white, stroke: black, th: 2.4) = draw.line(
  P(x1, y0), P(x0 + 28, y0), P(x0, (y0 + y1) / 2), P(x0 + 28, y1), P(x1, y1),
  close: true, fill: fill, stroke: (paint: stroke, thickness: S(th)))
// 手动虚线（PyMuPDF 不渲染 dasharray）
#let dline(x1, y1, x2, y2, th: 2.6, col: black, d: 14, g: 10) = {
  let dx = x2 - x1; let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let n = int(len / (d + g)) + 1
  for i in range(0, n) {
    let t0 = i * (d + g) / len
    let t1 = calc.min(1.0, (i * (d + g) + d) / len)
    if t0 < 1 {
      draw.line(P(x1 + dx * t0, y1 + dy * t0), P(x1 + dx * t1, y1 + dy * t1), stroke: (paint: col, thickness: S(th)))
    }
  }
}
// 红色双向/单向水平箭头（带实心三角头）
#let rarrow(x1, x2, y, head: "end", col: rgb("#d62728")) = {
  draw.line(P(x1, y), P(x2, y), stroke: (paint: col, thickness: S(3)))
  let dir = if x2 > x1 { 1 } else { -1 }
  if head == "end" or head == "both" {
    draw.line(P(x2, y), P(x2 - dir * 20, y - 9), P(x2 - dir * 20, y + 9), close: true, fill: col, stroke: none)
  }
  if head == "start" or head == "both" {
    draw.line(P(x1, y), P(x1 + dir * 20, y - 9), P(x1 + dir * 20, y + 9), close: true, fill: col, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 顶部术语轴（Terminology） =====================
  T(55, 55, [术语], size: S(26), fill: rgb("#d62728"), anchor: "west", weight: "bold")
  rarrow(890, 365, 20, head: "end")
  rarrow(890, 1270, 20, head: "end")
  rarrow(530, 455, 58, head: "end")
  rarrow(655, 750, 58, head: "end")
  rarrow(800, 760, 58, head: "end")
  rarrow(1120, 1200, 58, head: "end")
  rarrow(1128, 960, 110, head: "end")
  rarrow(1210, 1280, 110, head: "end")
  rt(812, 2, 890, 38, fill: white, stroke: rgb("#d62728"), th: 3)
  T(851, 20, [外来种], size: S(24), fill: rgb("#d62728"))
  rt(539, 40, 660, 80, fill: white, stroke: rgb("#d62728"), th: 3)
  rt(860, 52, 1120, 94, fill: white, stroke: rgb("#d62728"), th: 3)
  T(990, 75, [归化/建立], size: S(25), fill: rgb("#d62728"))
  rt(1128, 94, 1210, 128, fill: white, stroke: rgb("#d62728"), th: 3)
  T(1169, 112, [入侵], size: S(24), fill: rgb("#d62728"))
  // 修正 Casual/Introduced 两行文字布局
  draw.rect(P(541, 44), P(658, 78), fill: white, stroke: none)
  T(600, 62, [偶见/引入], size: S(18), fill: rgb("#d62728"))

  // ===================== 阶段标题（Stage） =====================
  T(129, 197, [阶段], size: S(28), fill: rgb("#1a8a1a"), anchor: "west", weight: "bold")
  T(317, 197, [运输], size: S(28), fill: rgb("#1a8a1a"), weight: "bold")
  T(474, 197, [引入], size: S(28), fill: rgb("#1a8a1a"), weight: "bold")
  T(698, 197, [建立], size: S(28), fill: rgb("#1a8a1a"), weight: "bold")
  T(1040, 197, [扩散], size: S(28), fill: rgb("#1a8a1a"), weight: "bold")
  for x in (354, 543, 900, 1047) {
    draw.line(P(x, 137), P(x, 250), stroke: (paint: rgb("#1a8a1a"), thickness: S(3)))
  }

  // ===================== 阶段背景竖栏 =====================
  rtn(199, 255, 355, 759, fill: rgb("#ededed"))
  rt(363, 255, 497, 759, fill: rgb("#f4f4f4"), th: 2.2)
  rt(531, 255, 663, 759, fill: rgb("#f4f4f4"), th: 2.2)
  rt(709, 255, 937, 759, fill: rgb("#f4f4f4"), th: 2.2)
  rt(965, 255, 1000, 759, fill: rgb("#f4f4f4"), th: 2.2)
  rt(1098, 255, 1146, 759, fill: rgb("#ededed"), th: 2.2)
  // 白色内部面板
  rt(378, 360, 490, 700, fill: white, th: 2)
  rt(545, 360, 652, 700, fill: white, th: 2)
  rt(722, 360, 925, 700, fill: white, th: 2)

  // ===================== 粉色障碍竖条 =====================
  rt(282, 357, 308, 713, fill: rgb("#e9c6e9"), th: 2)
  rt(474, 380, 501, 713, fill: rgb("#e9c6e9"), th: 2)
  rt(777, 380, 812, 713, fill: rgb("#e9c6e9"), th: 2)

  // ===================== 竖排障碍名称 =====================
  T(231, 500, [地理], size: S(26), ang: -90deg)
  T(296, 510, [抽样效应/低流行率], size: S(24), ang: -90deg)
  T(415, 500, [存活], size: S(26), ang: -90deg)
  T(488, 510, [圈养或培养], size: S(26), ang: -90deg)
  T(615, 500, [存活], size: S(26), ang: -90deg)
  T(694, 500, [繁殖], size: S(26), ang: -90deg)
  T(796, 510, [生活史复杂性与特异性], size: S(24), ang: -90deg)
  T(970, 500, [扩散], size: S(26), ang: -90deg)
  T(1143, 505, [环境], size: S(26), ang: -90deg)

  // ===================== 各障碍编号框 =====================
  T(79, 496, [障碍], size: S(28), anchor: "west", weight: "bold")
  abox(121, 498, 182, 547, fill: white)
  T(150, 522, [A], size: S(28))
  abox(228, 261, 281, 299, fill: rgb("#e9c6e9"))
  T(252, 280, [B0], size: S(26))
  abox(433, 264, 577, 299, fill: white)
  T(481, 281, [C0a], size: S(26))
  abox(747, 279, 785, 304, fill: rgb("#e9c6e9"))
  T(766, 291, [C4], size: S(24))
  abox(830, 273, 921, 310, fill: white)
  T(866, 291, [C5], size: S(26))
  abox(314, 726, 361, 756, fill: white)
  T(337, 741, [B1], size: S(24))
  abox(417, 727, 451, 756, fill: white)
  T(434, 741, [B2], size: S(24))
  abox(519, 729, 595, 759, fill: white)
  T(550, 744, [C0b], size: S(24))
  abox(653, 726, 679, 754, fill: white)
  T(666, 740, [C1], size: S(24))
  abox(763, 735, 903, 765, fill: white)
  T(820, 750, [C3], size: S(26))
  abox(1002, 735, 1075, 765, fill: white)
  T(1032, 750, [D], size: S(26))
  abox(1166, 607, 1257, 650, fill: white)
  T(1205, 628, [E], size: S(28))
  lbox(641, 615, 679, 650, fill: white)
  T(660, 632, [C2], size: S(24))

  // ===================== 阶段内细箭头 =====================
  // B0 与 C0a 之间的右向箭头
  draw.line(P(281, 280), P(360, 280), stroke: (paint: black, thickness: S(3)))
  draw.line(P(360, 280), P(338, 270), P(338, 290), close: true, fill: black, stroke: none)
  // C5 右侧箭头
  draw.line(P(921, 291), P(952, 291), stroke: (paint: black, thickness: S(3)))
  draw.line(P(952, 291), P(932, 281), P(932, 301), close: true, fill: black, stroke: none)

  // ===================== 虚线连接（障碍 → 结局） =====================
  dline(240, 299, 240, 480)
  dline(240, 480, 300, 480)
  dline(430, 299, 430, 480)
  dline(520, 299, 520, 480)
  dline(480, 480, 600, 480)
  dline(770, 304, 770, 480)
  dline(850, 310, 850, 480)
  dline(360, 520, 360, 540)
  dline(300, 520, 300, 540)
  dline(540, 520, 540, 540)
  dline(650, 520, 650, 540)
  dline(1000, 520, 1000, 540)
  dline(1040, 520, 1040, 540)
  dline(320, 756, 320, 790)
  dline(434, 756, 434, 790)
  dline(560, 759, 560, 790)
  dline(666, 754, 666, 790)
  dline(840, 765, 840, 790)
  dline(1035, 765, 1035, 790)
  dline(1210, 650, 1210, 790)
  draw.line(P(1210, 790), P(1200, 770), P(1220, 770), close: true, fill: black, stroke: none)

  // ===================== 结局框 =====================
  rt(349, 790, 979, 836, fill: rgb("#c5d9ef"), th: 2.2)
  T(664, 813, [入侵失败], size: S(30))
  rt(1002, 790, 1313, 836, fill: rgb("#c5d9ef"), th: 2.2)
  T(1157, 813, [“暴发与崩溃”], size: S(30))

  // ===================== 右上角图例 =====================
  T(1302, 235, [适用于：], size: S(26), anchor: "west", weight: "bold")
  rt(1298, 261, 1662, 304, fill: white, th: 2.2)
  T(1480, 282, [自由生活与寄生生物], size: S(24))
  rt(1298, 311, 1662, 352, fill: rgb("#e9c6e9"), th: 2.2)
  T(1480, 331, [寄生生物], size: S(24))

  // ===================== 底部黄色管理带 =====================
  let yel = rgb("#e6c22e")
  T(99, 876, [管理], size: S(28), fill: yel, anchor: "west", weight: "bold")
  // Prevention
  rarrow(352, 213, 852, head: "start", col: yel)
  rarrow(445, 543, 852, head: "end", col: yel)
  T(398, 858, [预防], size: S(26), fill: yel, weight: "bold")
  // Containment
  rarrow(745, 665, 852, head: "start", col: yel)
  rarrow(905, 975, 852, head: "end", col: yel)
  T(825, 858, [遏制], size: S(26), fill: yel, weight: "bold")
  // Mitigation
  rarrow(1095, 1030, 852, head: "start", col: yel)
  rarrow(1188, 1235, 852, head: "end", col: yel)
  T(1142, 858, [缓解], size: S(26), fill: yel, weight: "bold")
  // Eradication
  rarrow(675, 430, 896, head: "start", col: yel)
  rarrow(675, 1215, 896, head: "end", col: yel)
  T(615, 868, [根除], size: S(26), fill: yel, weight: "bold")
})
