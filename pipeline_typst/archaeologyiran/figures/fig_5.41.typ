// =====================================================================
// 图 5.41 —— 特佩·叶海亚（Tepe Yahya），VIIB.2 期建筑（Period VIIB, Phase 2）
// 原图：figures/fig_5.41.jpg（382×758）
// 说明：上半部为建筑平面图：粗灰墙表示较早阶段房间，双线/细线表示
//       Phase 2 增建；标注 Room 1–34、Courtyard 23、Wall 1、Wall 21、
//       Hearth 38、各灰泥地面与探沟 C / D / E / CDE；右上有标题、指北针、
//       0–2 m 比例尺与图例。下半部为发掘现场黑白照片（灰阶矢量示意，
//       白色箭头指向探沟内的隔墙）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 382
#let H = 758
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.2pt, lang: "zh", region: "cn")

#let ink = rgb("#151515")
#let wallg = rgb("#9a9a9a")
#let wall-l = rgb("#c9c9c9")

// 一个房间：白底 + 灰色墙体（stroke 宽度即墙厚）
#let room(x0, y0, x1, y1, label: none, old: true, thick: 3.0pt, fs: 5.2pt) = {
  if old {
    draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: wallg, thickness: thick))
  } else {
    draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: 0.7pt))
    draw.rect(P(x0 + 1.6, y0 + 1.6), P(x1 - 1.6, y1 - 1.6), fill: none, stroke: (paint: ink, thickness: 0.45pt))
  }
  if label != none {
    if label.contains("|") {
      let parts = label.split("|")
      draw.content(P((x0 + x1) / 2, (y0 + y1) / 2 - 3.2), text(size: fs)[#parts.at(0)], anchor: "center")
      draw.content(P((x0 + x1) / 2, (y0 + y1) / 2 + 3.6), text(size: fs)[#parts.at(1)], anchor: "center")
    } else {
      draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: fs)[#label], anchor: "center")
    }
  }
}

// 图例符号
#let leg-row(y, sym, label) = {
  // 符号区 x 266-286
  if sym == "房间-旧" {
    draw.rect(P(268, y - 4), P(284, y + 4), fill: white, stroke: (paint: wallg, thickness: 2.2pt))
  } else if sym == "房间-新" {
    draw.rect(P(268, y - 4), P(284, y + 4), fill: white, stroke: (paint: ink, thickness: 0.9pt))
  } else if sym == "recon" {
    draw.line(P(266, y - 3), P(286, y - 3), P(286, y + 3), P(266, y + 3), close: true, stroke: (paint: ink, thickness: 0.7pt, dash: (2pt, 1.5pt)))
  } else if sym == "平台" {
    draw.rect(P(268, y - 3), P(284, y + 3), fill: wall-l, stroke: (paint: ink, thickness: 0.5pt))
  } else if sym == "边缘-exc" {
    draw.line(P(266, y), P(286, y), stroke: (paint: ink, thickness: 1.8pt))
  } else if sym == "边缘-土丘" {
    draw.line(P(266, y), P(286, y), stroke: (paint: ink, thickness: 0.8pt, dash: (4pt, 2pt, 1pt, 2pt)))
  } else if sym == "火塘" {
    draw.rect(P(270, y - 3.5), P(282, y + 3.5), fill: wall-l, stroke: (paint: ink, thickness: 0.6pt))
    draw.line(P(272, y - 2), P(280, y + 2), stroke: (paint: ink, thickness: 0.4pt))
    draw.line(P(280, y - 2), P(272, y + 2), stroke: (paint: ink, thickness: 0.4pt))
  } else if sym == "灰烬" {
    for k in range(7) {
      draw.circle(P(270 + calc.rem(k * 5, 13), y - 2 + calc.rem(k * 3, 5)), radius: 0.9 * u, fill: ink, stroke: none)
    }
  } else if sym == "grind" {
    draw.rect(P(272, y - 3), P(282, y + 3), fill: rgb("#777777"), stroke: (paint: ink, thickness: 0.5pt))
  } else if sym == "赭石" {
    draw.line(P(273, y + 2), P(279, y - 3), P(283, y + 1), close: true, fill: ink, stroke: none)
  } else if sym == "小雕像" {
    draw.line(P(277, y - 4), P(280, y - 1), P(280, y + 2), P(274, y + 4), P(274, y - 1), P(277, y - 2), close: true, fill: ink, stroke: none)
  } else if sym == "探沟" {
    draw.line(P(266, y), P(270, y), stroke: (paint: ink, thickness: 0.8pt, dash: (3pt, 2pt)))
    draw.line(P(274, y), P(280, y), stroke: (paint: ink, thickness: 0.8pt, dash: (3pt, 2pt)))
    draw.line(P(284, y), P(286, y), stroke: (paint: ink, thickness: 0.8pt, dash: (3pt, 2pt)))
  }
  draw.content(P(290, y), text(size: 5.3pt)[#label], anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 平面图外框 =================
  // 主探方框（左侧至 x=250）与右侧 CDE 探沟框
  draw.line(P(8, 14), P(250, 14), P(250, 470), P(8, 470), close: true, stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(250, 205), P(378, 205), P(378, 470), P(250, 470), stroke: (paint: ink, thickness: 1.0pt))

  // ---------- 顶部：Wall 1、Brick fall、Hearth 38 ----------
  draw.rect(P(10, 15), P(72, 30), fill: wallg, stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(42, 22), text(size: 4.6pt)[墙 1], anchor: "center")
  // Brick fall 虚线弧
  let bf = ()
  for i in range(10) { bf.push(P(95 + i * 9, 40 - i * 1.6 - 3 * calc.sin(i * 0.6))) }
  draw.line(..bf, stroke: (paint: ink, thickness: 0.6pt, dash: (3pt, 2pt)))
  draw.content(P(130, 32), text(size: 4.8pt)[砖块倒塌], anchor: "center")
  // Hearth 38
  draw.line(P(218, 18), P(236, 18), stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(232, 12), text(size: 4.8pt)[火塘 38], anchor: "center")

  // ---------- 上部房间群 ----------
  room(132, 42, 162, 92, label: "房间|2")
  room(166, 40, 196, 92, label: "房间|3")
  room(200, 22, 238, 64, label: "房间|4")
  room(180, 34, 198, 66, label: "房间|5", fs: 4.8pt)
  draw.content(P(199, 68), text(size: 4.6pt)[门 6], anchor: "center")
  room(200, 68, 222, 108, label: "房间|7", fs: 4.8pt)
  room(226, 60, 246, 98, label: "房间|8", fs: 4.8pt)
  room(228, 102, 246, 138, label: "房间|9", fs: 4.8pt)
  room(234, 142, 250, 168, label: "房间|21", fs: 4.2pt)
  room(130, 98, 160, 130, label: "房间|26", fs: 4.6pt)
  room(164, 98, 196, 130, label: "房间|24", fs: 4.6pt)
  draw.content(P(148, 116), text(size: 3.6pt)[门], anchor: "center")

  // Courtyard 23
  draw.content(P(160, 152), text(size: 5.4pt)[庭院], anchor: "center")
  draw.content(P(160, 162), text(size: 5.4pt)[23], anchor: "center")

  // ---------- 左中：Wall 21 与石块填充区 ----------
  draw.line(P(10, 150), P(78, 150), P(78, 215), P(10, 215), close: true, fill: wallg, stroke: (paint: ink, thickness: 0.6pt))
  // 内部石块点纹
  for i in range(11) {
    for j in range(6) {
      draw.circle(P(16 + i * 6 + calc.rem(j, 2) * 2, 160 + j * 8), radius: 1.1 * u, fill: rgb("#e0e0e0"), stroke: (paint: ink, thickness: 0.35pt))
    }
  }
  draw.content(P(42, 156), text(size: 4.4pt)[墙 21], anchor: "center")
  // 洗蚀区（左下小点）
  for i in range(12) {
    draw.circle(P(14 + calc.rem(i * 7, 32), 222 + calc.rem(i * 5, 24)), radius: 0.8 * u, fill: ink, stroke: none)
  }
  draw.content(P(24, 290), rotate(-90deg, reflow: true, text(size: 4.6pt)[冲蚀]), anchor: "center")

  // ---------- 左中下：Phase 1 较晚/较早灰色房间 ----------
  room(72, 262, 108, 286, label: "房间|28", fs: 4.6pt)
  room(110, 260, 148, 286, label: "房间|26", fs: 4.6pt)
  room(72, 290, 108, 314, label: "房间|30", fs: 4.6pt)
  room(110, 290, 148, 316, label: "房间|25", fs: 4.6pt)
  room(72, 318, 108, 342, label: "房间|27", fs: 4.6pt)
  // 灰泥地面标注
  draw.content(P(90, 274), text(size: 3.4pt)[黄色黏土], anchor: "center")
  draw.content(P(90, 281), text(size: 3.4pt)[抹灰地面], anchor: "center")
  draw.content(P(126, 270), text(size: 3.4pt)[绿色黏土], anchor: "center")
  draw.content(P(126, 277), text(size: 3.4pt)[抹灰地面], anchor: "center")

  // ---------- 中部偏右：Room 29–34（Phase 2 细墙） ----------
  room(158, 286, 190, 320, label: "房间|29", old: false, fs: 4.6pt)
  room(196, 288, 226, 314, label: "房间|30", old: false, fs: 4.6pt)
  draw.content(P(160, 282), text(size: 3.6pt)[抹灰], anchor: "center")
  draw.content(P(160, 288), text(size: 3.6pt)[face], anchor: "center")
  // 斜向探沟边线
  draw.line(P(200, 250), P(236, 330), P(238, 400), stroke: (paint: ink, thickness: 0.7pt, dash: (3pt, 2pt)))
  room(190, 318, 222, 346, label: "房间|1", old: false, fs: 4.2pt)
  room(226, 318, 252, 342, label: "房间|31", old: false, fs: 4.2pt)
  room(190, 350, 222, 382, label: "房间|33", old: false, fs: 4.6pt)
  room(228, 356, 252, 386, label: "房间|32", old: false, fs: 4.4pt)
  // 绿色灰泥地面（Room 33 左侧）
  draw.content(P(174, 358), text(size: 3.4pt)[绿], anchor: "center")
  draw.content(P(174, 365), text(size: 3.4pt)[黏土 灰泥], anchor: "center")
  draw.content(P(174, 372), text(size: 3.4pt)[地面], anchor: "center")

  // ---------- 下部房间网格（旧墙，粗灰） ----------
  room(36, 330, 64, 360, label: "房间|10B", fs: 4.4pt)
  room(68, 330, 96, 360, label: "房间|11", fs: 4.6pt)
  room(100, 330, 124, 360, label: "房间|12", fs: 4.6pt)
  room(128, 330, 154, 360, label: "房间|13", fs: 4.6pt)
  room(36, 365, 64, 395, label: "房间|14", fs: 4.6pt)
  room(68, 365, 96, 395, label: "房间|15", fs: 4.6pt)
  room(100, 365, 124, 395, label: "房间|16", fs: 4.6pt)
  room(128, 365, 154, 395, label: "房间|17", fs: 4.6pt)
  room(36, 400, 96, 430, label: "房间|18", fs: 4.6pt)
  room(100, 400, 124, 430, label: "房间|19", fs: 4.6pt)
  room(128, 400, 154, 430, label: "房间|20", fs: 4.6pt)
  // 小雕像（star）
  draw.line(P(137, 418), P(139, 424), P(145, 424), P(140, 428), P(142, 434), P(137, 430), P(132, 434), P(134, 428), P(129, 424), P(135, 424), close: true, fill: ink, stroke: none)

  // ---------- 探沟虚线：C / D / E / CDE ----------
  draw.line(P(8, 290), P(250, 290), stroke: (paint: ink, thickness: 0.7pt, dash: (4pt, 2pt, 1pt, 2pt)))
  draw.line(P(8, 462), P(378, 462), stroke: (paint: ink, thickness: 0.7pt, dash: (4pt, 2pt, 1pt, 2pt)))
  draw.content(P(11, 20), text(size: 5.2pt)[C], anchor: "west")
  draw.content(P(11, 286), text(size: 5.2pt)[D], anchor: "west")
  draw.content(P(11, 458), text(size: 5.2pt)[E], anchor: "west")
  draw.content(P(246, 286), text(size: 5.2pt)[D], anchor: "east")
  draw.content(P(246, 458), text(size: 5.2pt)[E], anchor: "east")
  draw.content(P(372, 210), text(size: 5.2pt)[CDE], anchor: "east")
  // 右侧探沟内的黄灰泥地面
  draw.content(P(295, 232), text(size: 4.6pt)[黄 灰泥 地面], anchor: "center")

  // ---------- 标题、指北针、比例尺 ----------
  draw.content(P(335, 46), text(size: 6.0pt)[时期 VIIB, 第 2 期], anchor: "center")
  // 指北针（细长箭头）
  draw.line(P(346, 160), P(336, 104), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(336, 104), P(333, 118), P(342, 114), close: true, fill: ink, stroke: none)
  draw.content(P(348, 132), text(size: 6.0pt)[N], anchor: "center")
  // 比例尺 0 1 2m
  draw.line(P(300, 178), P(348, 178), stroke: (paint: ink, thickness: 0.9pt))
  for i in range(3) {
    draw.line(P(300 + i * 24, 175), P(300 + i * 24, 181), stroke: (paint: ink, thickness: 0.6pt))
    draw.content(P(300 + i * 24, 169), text(size: 5.2pt)[#i], anchor: "center")
  }
  draw.content(P(352, 169), text(size: 5.2pt)[2m], anchor: "west")

  // ---------- 图例框 ----------
  draw.rect(P(256, 344), P(380, 506), fill: white, stroke: (paint: ink, thickness: 1.0pt))
  let legs = (
    ("房间-旧", "房间 来自 VIIB, Phases 6–4"),
    ("房间-新", "时期 VIIB, 第 2 期 additions"),
    ("recon", "复原墙"),
    ("平台", "平台"),
    ("边缘-exc", "发掘区边缘"),
    ("边缘-土丘", "土丘边缘"),
    ("火塘", "火塘"),
    ("灰烬", "灰烬"),
    ("grind", "磨石"),
    ("赭石", "赭石片"),
    ("小雕像", "小雕像"),
    ("探沟", "边缘 的 探沟 C, D, 与 CDE"),
  )
  for (i, l) in legs.enumerate() {
    leg-row(358 + i * 12.6, l.at(0), l.at(1))
  }

  // ================= 下半部：发掘现场照片（灰阶示意） =================
  draw.rect(P(2, 520), P(380, 752), fill: rgb("#b9b5ae"), stroke: (paint: ink, thickness: 0.8pt))
  // 背景土层明暗块
  let patches = (
    (40, 550, 70, 40, rgb("#9b968e")), (180, 560, 90, 34, rgb("#aaa69e")),
    (310, 600, 60, 70, rgb("#8e8a82")), (60, 680, 80, 54, rgb("#a5a199")),
    (250, 700, 100, 40, rgb("#c2beb7")), (150, 520, 70, 26, rgb("#d0ccc5")),
    (330, 540, 46, 30, rgb("#c9c5be")), (20, 600, 40, 60, rgb("#807c74")),
  )
  for (px, py, pw, ph, col) in patches {
    draw.rect(P(px, py), P(px + pw, py + ph), fill: col, stroke: none)
  }
  // 探沟：三个纵向深沟与隔墙（深灰/黑色厚墙带）
  let walls = (
    // (x0,y0,x1,y1, thickness, shade)
    (110, 592, 110, 712), (152, 582, 146, 708), (210, 596, 204, 720),
    (252, 590, 246, 716), (292, 620, 288, 726),
    (96, 606, 150, 596), (146, 640, 214, 636), (206, 620, 256, 640),
    (104, 676, 150, 670), (146, 700, 210, 696), (204, 660, 250, 676),
    (300, 650, 360, 690), (300, 700, 364, 720),
  )
  for (i, w) in walls.enumerate() {
    draw.line(P(w.at(0), w.at(1)), P(w.at(2), w.at(3)), stroke: (paint: rgb("#5c574f"), thickness: if i < 5 { 9pt } else { 6pt }, cap: "round"))
  }
  // 沟内阴影（较深）
  draw.line(P(126, 606), P(122, 704), stroke: (paint: rgb("#3f3b35"), thickness: 6pt, cap: "round"))
  draw.line(P(176, 598), P(172, 710), stroke: (paint: rgb("#45413b"), thickness: 6pt, cap: "round"))
  draw.line(P(230, 612), P(226, 716), stroke: (paint: rgb("#4a463f"), thickness: 6pt, cap: "round"))
  // 散落小石块
  for i in range(26) {
    let sx = 14 + calc.rem(i * 53, 350)
    let sy = 532 + calc.rem(i * 37, 208)
    draw.circle(P(sx, sy), radius: (1.2 + calc.rem(i, 3)) * u, fill: rgb("#6b675f"), stroke: none)
  }
  // 白色箭头（指向沟内隔墙）
  draw.line(P(196, 648), P(204, 640), stroke: (paint: rgb("#222222"), thickness: 2.6pt, cap: "round"))
  draw.line(P(208, 636), P(199, 640), P(205, 648), close: true, fill: rgb("#f4f4f4"), stroke: none)
  draw.line(P(196, 648), P(206, 636), stroke: (paint: rgb("#f4f4f4"), thickness: 1.8pt, cap: "round"))
})
