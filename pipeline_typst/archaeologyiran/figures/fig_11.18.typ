// =====================================================================
// 图 11.18 —— 哈桑卢低土丘，第五行动，“工匠之家”破坏级别（Danti 2011: 图 5）
// 原图：figures/fig_11.18.jpg（452×382）
// 说明：发掘平面：粗黑块为泥砖/夯土墙（Mudbrick/Pise Wall），斜线填充为台/护墙
//       （Bench/Revetment），灰色为石块（Stone），虚线为发掘边界（As Excavated）；
//       方格编号 Q42–Q44（上）、R42–R44（下）；房间 Room 1–4、Building XIII；
//       遗迹与遗物标注 Canid Skeleton、Equid Skeleton、3 Canid Skeletons、
//       Human Skeleton、Pit/Pit?、Stone Disc、Stone Mold、Crucible、
//       位置编号 Va–Vh；左侧指北针，左下角图例，底部 0–1–5 m 比例尺。
//       墙块按原图位置量取近似（简化平面示意）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 452
#let H = 382
#let u = 11.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let ink = rgb("#151515")
#let stone = rgb("#bdbdbd")
#let grey = rgb("#7a7a7a")

// 折线
#let pl(pts, th: 0.8pt, col: ink, close: false, dash: none, fill: none) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if dash == none { draw.line(close: close, ..arr, stroke: (paint: col, thickness: th), fill: fill) }
  else { draw.line(close: close, ..arr, stroke: (paint: col, thickness: th, dash: dash), fill: fill) }
}
// 实心多边形/墙块
#let wall(pts) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(close: true, ..arr, fill: ink, stroke: ink)
}
// 斜线填充矩形（旋转角可选）
#let bench(cx, cy, w, h, ang: 0deg, step: 4) = {
  // 局部旋转：在矩形内画若干斜线
  let n = int((w + h) / step)
  for i in range(n) {
    let t = i * step
    let xa = -w / 2 + calc.max(0, t - h)
    let xb = -w / 2 + calc.min(t, w)
    let ya = -h / 2 + calc.max(0, t - w)
    let yb = -h / 2 + calc.min(t, h)
    let ca = calc.cos(ang)
    let sa = calc.sin(ang)
    let p1 = (cx + xa * ca - yb * sa, cy + xa * sa + yb * ca)
    let p2 = (cx + xb * ca - ya * sa, cy + xb * sa + ya * ca)
    draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: (paint: ink, thickness: 0.7pt))
  }
  // 边框
  let ca = calc.cos(ang)
  let sa = calc.sin(ang)
  let cs = ((-w / 2, -h / 2), (w / 2, -h / 2), (w / 2, h / 2), (-w / 2, h / 2))
  let q = ()
  for c in cs { q.push((cx + c.at(0) * ca - c.at(1) * sa, cy + c.at(0) * sa + c.at(1) * ca)) }
  pl(q, th: 0.7pt, close: true)
}
// 石块（灰色不规则椭圆）
#let stonepatch(x, y, rx, ry, rot: 0deg) = {
  draw.circle(P(x, y), radius: (rx * L, ry * L), fill: stone, stroke: (paint: grey, thickness: 0.6pt))
}
// 文字
#let t(x, y, s, sz: 6pt, anchor: "center", bg: 0) = {
  if bg > 0 { draw.rect(P(x - bg, y - 3.6), P(x + bg, y + 3.6), fill: white, stroke: none) }
  draw.content(P(x, y), text(size: sz)[#s], anchor: anchor)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 浅色方格线 ====================
  draw.line(P(0, 190), P(W, 190), stroke: (paint: rgb("#c9c9c9"), thickness: 0.5pt))
  draw.line(P(100, 0), P(100, H), stroke: (paint: rgb("#c9c9c9"), thickness: 0.5pt))
  draw.line(P(185, 0), P(185, H), stroke: (paint: rgb("#c9c9c9"), thickness: 0.5pt))
  draw.line(P(365, 0), P(365, H), stroke: (paint: rgb("#c9c9c9"), thickness: 0.5pt))

  // ==================== 发掘边界（虚线） ====================
  pl(((128, 70), (200, 40), (290, 28), (380, 22), (440, 30), (448, 80), (462, 160), (470, 200), (452, 270), (438, 330), (410, 350), (360, 330), (300, 350), (240, 358), (150, 352), (98, 345), (88, 300), (92, 240), (98, 190), (108, 130), (120, 85)), th: 1.0pt, dash: (5pt, 3pt), close: true)

  // ==================== 泥砖/夯土墙（粗黑块） ====================
  // 顶部 V 形短墙
  wall(((235, 52), (252, 60), (262, 72), (282, 58), (298, 54), (292, 68), (270, 82), (254, 76), (240, 64)))
  // 右上大墙：T 形 + 斜向翼墙
  wall(((322, 42), (352, 24), (368, 20), (374, 34), (346, 52), (330, 62)))
  wall(((362, 30), (390, 40), (426, 58), (430, 76), (410, 74), (372, 46)))
  wall(((372, 58), (392, 52), (430, 92), (424, 104), (402, 90), (366, 70)))
  // 一小段斜墙（Q44 左侧）
  wall(((346, 80), (360, 66), (372, 78), (356, 94)))
  // 台/护墙（顶部右侧斜线带）
  bench(366, 62, 80, 14, ang: 26deg)

  // 中央主墙（斜向横墙）+ 向下分支
  wall(((252, 146), (300, 150), (356, 168), (420, 180), (420, 196), (352, 186), (296, 172), (252, 166)))
  // 中央主墙左端向上/向下小墙
  wall(((252, 146), (262, 138), (274, 146), (270, 166), (254, 170)))
  // 主墙中部向下分支（通往 Room 1/3 的长墙）
  wall(((330, 182), (350, 190), (336, 254), (318, 246)))
  wall(((298, 228), (318, 220), (332, 252), (310, 260)))
  // 中央偏下长斜墙（Room 3 左侧）
  wall(((288, 238), (306, 246), (282, 300), (270, 330), (250, 326), (262, 292), (278, 248)))
  // 左下短墙
  wall(((252, 280), (268, 276), (274, 296), (252, 306)))
  // 右侧墙（Room 2 上方/下方）
  wall(((376, 246), (410, 254), (452, 276), (446, 292), (410, 274), (374, 262)))
  wall(((392, 284), (420, 300), (448, 326), (438, 340), (414, 320), (390, 300)))
  // 右下大墙（Room 2/3 之间，斜向粗墙）
  wall(((400, 300), (458, 352), (450, 366), (392, 314)))
  wall(((452, 300), (476, 290), (486, 310), (462, 322)))
  // 底部中央墙（Building XIII 上方）
  wall(((288, 320), (340, 312), (360, 326), (356, 342), (330, 336), (288, 338)))
  wall(((330, 336), (344, 344), (340, 360), (326, 352)))

  // ==================== 石块（灰色） ====================
  stonepatch(196, 152, 22, 10)
  stonepatch(214, 140, 14, 8)
  stonepatch(228, 176, 10, 10)
  stonepatch(300, 216, 12, 14)
  stonepatch(342, 144, 9, 8)
  stonepatch(310, 298, 10, 9)
  stonepatch(256, 232, 6, 6)
  stonepatch(360, 300, 8, 12)
  stonepatch(230, 250, 6, 7)
  stonepatch(380, 318, 7, 10)

  // ==================== 骨架/遗物小符号 ====================
  // Canid skeleton（虚线小圈 + 骨点）
  draw.circle(P(214, 68), radius: 4 * L, stroke: (paint: grey, thickness: 0.6pt, dash: (2pt, 1.5pt)))
  draw.circle(P(228, 64), radius: 3 * L, stroke: (paint: grey, thickness: 0.6pt, dash: (2pt, 1.5pt)))
  // Equid skeleton（小圈与骨）
  draw.circle(P(228, 96), radius: 5 * L, stroke: (paint: grey, thickness: 0.6pt, dash: (2pt, 1.5pt)))
  draw.circle(P(240, 102), radius: 3 * L, stroke: (paint: grey, thickness: 0.6pt, dash: (2pt, 1.5pt)))
  // Pit? 与 Pit（虚线椭圆）
  draw.circle(P(282, 96), radius: (12 * L, 7 * L), stroke: (paint: grey, thickness: 0.6pt, dash: (2pt, 1.5pt)))
  draw.circle(P(328, 130), radius: (9 * L, 7 * L), stroke: (paint: grey, thickness: 0.6pt, dash: (2pt, 1.5pt)))
  draw.circle(P(150, 160), radius: 4 * L, stroke: (paint: grey, thickness: 0.6pt, dash: (2pt, 1.5pt)))
  // 3 Canid skeletons（三小圈）
  draw.circle(P(160, 225), radius: 4 * L, stroke: (paint: grey, thickness: 0.6pt, dash: (2pt, 1.5pt)))
  draw.circle(P(172, 222), radius: 4 * L, stroke: (paint: grey, thickness: 0.6pt, dash: (2pt, 1.5pt)))
  draw.circle(P(166, 234), radius: 4 * L, stroke: (paint: grey, thickness: 0.6pt, dash: (2pt, 1.5pt)))
  // Equid skeleton（下方）
  draw.circle(P(206, 306), radius: 5 * L, stroke: (paint: grey, thickness: 0.6pt, dash: (2pt, 1.5pt)))
  draw.circle(P(216, 300), radius: 4 * L, stroke: (paint: grey, thickness: 0.6pt, dash: (2pt, 1.5pt)))
  // Human skeleton（小圈 + 骨）
  draw.circle(P(352, 216), radius: 6 * L, stroke: (paint: grey, thickness: 0.6pt, dash: (2pt, 1.5pt)))
  draw.line(P(348, 214), P(358, 218), stroke: (paint: grey, thickness: 0.7pt))
  // Stone Disc
  draw.circle(P(398, 214), radius: 5 * L, stroke: (paint: ink, thickness: 0.7pt))
  draw.circle(P(398, 214), radius: 1.6 * L, fill: ink, stroke: none)
  // Stone Mold / Crucible（小方块/小点）
  draw.rect(P(374, 238), P(382, 246), stroke: (paint: ink, thickness: 0.7pt))
  draw.circle(P(382, 256), radius: 2.4 * L, fill: ink, stroke: none)
  // Pit（底部虚线椭圆）
  draw.circle(P(282, 314), radius: (12 * L, 7 * L), stroke: (paint: grey, thickness: 0.6pt, dash: (2pt, 1.5pt)))
  // 其他小骨/石块符号
  for (cx, cy) in ((78, 68), (88, 84), (96, 60), (112, 104), (120, 118)) {
    draw.circle(P(cx, cy), radius: 3 * L, stroke: (paint: grey, thickness: 0.5pt))
  }
  draw.line(P(218, 224), P(250, 208), stroke: (paint: grey, thickness: 0.7pt))
  draw.line(P(250, 208), P(286, 200), stroke: (paint: grey, thickness: 0.7pt))

  // ==================== 方格编号 ====================
  t(76, 10, "Q42", sz: 6.4pt)
  t(162, 10, "Q43", sz: 6.4pt)
  t(366, 10, "Q44", sz: 6.4pt)
  t(96, 362, "R42", sz: 6.4pt)
  t(162, 362, "R43", sz: 6.4pt)
  t(366, 362, "R44", sz: 6.4pt)
  // 细刻度线
  draw.line(P(62, 0), P(62, 6), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(0, 190), P(452, 190), stroke: (paint: rgb("#bdbdbd"), thickness: 0.5pt))

  // ==================== 指北针 ====================
  draw.line(P(70, 76), P(70, 112), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(70, 112), P(56, 112), stroke: (paint: ink, thickness: 0.8pt))
  wall(((70, 76), (78, 100), (70, 100), (62, 100)))
  t(70, 122, "N", sz: 6.4pt)

  // ==================== 标注 ====================
  t(262, 30, "Vd", sz: 5.4pt)
  t(276, 28, "Va", sz: 5.4pt)
  t(288, 30, "Vc", sz: 5.4pt)
  t(210, 70, "犬科动物 骨架", sz: 6pt)
  t(208, 96, "马科动物骨架", sz: 6pt)
  t(282, 104, "坑?", sz: 5.4pt)
  t(200, 118, "Vg", sz: 6.4pt)
  t(398, 122, "房间 4", sz: 6.4pt)
  t(372, 100, "Vc", sz: 6.4pt)
  t(328, 140, "坑", sz: 5.6pt)
  t(152, 158, "坑", sz: 5.6pt)
  t(440, 150, "Vb", sz: 6.2pt)
  t(442, 136, "Vc", sz: 5.8pt)
  t(286, 204, "房间 1", sz: 6.4pt)
  t(148, 180, "Va", sz: 6pt)
  t(140, 190, "Vh", sz: 6pt)
  t(362, 210, "人类", sz: 5.8pt)
  t(362, 220, "骨架", sz: 5.8pt)
  t(402, 208, "石盘", sz: 5.6pt)
  t(162, 232, "3 犬科动物", sz: 5.6pt)
  t(162, 242, "骨架", sz: 5.6pt)
  t(246, 236, "Vf", sz: 6.4pt)
  t(250, 262, "坑", sz: 5.6pt)
  t(410, 236, "Vb", sz: 6.4pt)
  t(380, 236, "石范", sz: 5.4pt)
  t(386, 260, "Crucible", sz: 5.4pt)
  t(424, 266, "房间 2", sz: 6.4pt)
  t(214, 276, "Vf", sz: 6.4pt)
  t(302, 292, "房间 3", sz: 6.4pt)
  t(212, 306, "马科动物骨架", sz: 5.8pt)
  t(278, 326, "坑", sz: 5.6pt)
  t(308, 334, "Ve", sz: 5.6pt)
  t(324, 328, "Vd", sz: 5.6pt)
  t(432, 352, "建筑 XIII", sz: 6.2pt)

  // ==================== 图例（左下角） ====================
  draw.rect(P(8, 270), P(172, 366), stroke: (paint: ink, thickness: 1.0pt), fill: rgb("#f4f4f4"))
  // 台/护墙
  draw.rect(P(16, 280), P(36, 300), fill: white, stroke: (paint: ink, thickness: 0.7pt))
  for i in range(7) {
    draw.line(P(18 + i * 3, 299), P(24 + i * 3, 281), stroke: (paint: ink, thickness: 0.6pt))
  }
  t(46, 290, "台/Revetment", sz: 5.8pt, anchor: "west")
  // 泥砖墙
  draw.rect(P(16, 306), P(36, 324), fill: ink, stroke: ink)
  t(46, 315, "泥砖/夯土墙", sz: 5.8pt, anchor: "west")
  // 石块
  draw.circle(P(26, 336), radius: (10 * L, 6 * L), fill: stone, stroke: (paint: grey, thickness: 0.6pt))
  t(46, 336, "石", sz: 5.8pt, anchor: "west")
  // 发掘边界虚线
  draw.line(P(12, 354), P(40, 354), stroke: (paint: ink, thickness: 0.8pt, dash: (5pt, 3pt)))
  t(46, 354, "As 已发掘", sz: 5.8pt, anchor: "west")

  // ==================== 比例尺 0–1–5 m ====================
  draw.rect(P(228, 346), P(248, 352), fill: ink, stroke: (paint: ink, thickness: 0.6pt))
  draw.rect(P(248, 346), P(268, 352), fill: white, stroke: (paint: ink, thickness: 0.6pt))
  draw.rect(P(268, 346), P(288, 352), fill: ink, stroke: (paint: ink, thickness: 0.6pt))
  draw.rect(P(288, 346), P(312, 352), fill: white, stroke: (paint: ink, thickness: 0.6pt))
  t(228, 358, "0", sz: 5.6pt)
  t(248, 358, "1", sz: 5.6pt)
  t(312, 358, "5 米", sz: 5.6pt)
})
