// =====================================================================
// 图 8.10 —— 泥塑/石雕动物小像（1–14，T4.1 K8 各编号）
// 原图：figures/fig_8.10.jpg（767×381）
// 说明：约 14 组小像的线描图与实物照片（灰褐示意）：
//       左上为出土现场照片（带彩色比色卡）；各组旁注印刷编号 1–14 与
//       手写标本号（T4.1 K8 1111、1114、12277、1317、1299、1296、1412、
//       1377、1322、1316、1262、1304、1117、1378、1362、1307、1373、1308），
//       并附 0–3 cm 比例尺若干。线描与照片按原图分区排列。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 767
#let H = 381
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.4pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let ln = (paint: ink, thickness: 0.6pt)
#let thin = (paint: ink, thickness: 0.4pt)
#let clay = rgb("#a88a62")
#let clayd = rgb("#6e5a3c")

// 印刷编号
#let no(x, y, s) = draw.content(P(x, y), text(size: 8pt)[#s], anchor: "center")
// 标本号
#let tid(x, y, s) = {
  draw.content(P(x, y), text(size: 5.4pt)[T4.1], anchor: "center")
  draw.content(P(x, y + 8), text(size: 5.4pt)[K8], anchor: "center")
  draw.content(P(x, y + 16), text(size: 5.4pt)[#s], anchor: "center")
}
// 小比例尺 0–3 cm
#let sbar(x0, y0, w: 50) = {
  draw.line(P(x0, y0), P(x0 + w, y0), stroke: (paint: ink, thickness: 1pt))
  draw.line(P(x0, y0 - 3), P(x0, y0 + 3), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(x0 + w / 2, y0 - 2.4), P(x0 + w / 2, y0 + 2.4), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(x0 + w, y0 - 3), P(x0 + w, y0 + 3), stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(x0, y0 - 8), text(size: 5.4pt)[0], anchor: "center")
  draw.content(P(x0 + w + 8, y0 - 8), text(size: 5.4pt)[3 cm], anchor: "center")
}
// 线描小兽（侧视/正视图，简笔）+ 可选黑斑
#let outline(pts, patches: ()) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  for pt in patches { draw.line(..pt.map(p => P(p.at(0), p.at(1))), close: true, fill: ink, stroke: none) }
}
// 照片小像（灰褐/深褐块面 + 颗粒）
#let photo(pts, tone: rgb("#a88a62")) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: tone, stroke: (paint: rgb("#4e4028"), thickness: 0.5pt))
  // 高光斑
  let xs = pts.map(p => p.at(0))
  let ys = pts.map(p => p.at(1))
  let cx = xs.sum() / pts.len()
  let cy = ys.sum() / pts.len()
  draw.circle(P(cx - (calc.max(..xs) - calc.min(..xs)) * 0.12, cy - (calc.max(..ys) - calc.min(..ys)) * 0.14),
    radius: (calc.max(..xs) - calc.min(..xs)) * 0.18 * u, fill: rgb("#c8ac84"), stroke: none)
  // 深色颗粒
  for i in range(8) {
    let fx = calc.fract(i * 0.6180339 + 0.17)
    let fy = calc.fract(i * 0.7548776 + 0.43)
    draw.circle(P(calc.min(..xs) + (calc.max(..xs) - calc.min(..xs)) * fx,
      calc.min(..ys) + (calc.max(..ys) - calc.min(..ys)) * fy), radius: 1.6 * u, fill: clayd, stroke: none)
  }
}
// 简化四足兽（线描）：cx,cy 中心，s 尺度
#let beastline(cx, cy, s: 1, kind: 1) = {
  if kind == 1 {
    // 侧视：长身、四足
    outline(((cx - 28 * s, cy - 4 * s), (cx - 18 * s, cy - 16 * s), (cx + 8 * s, cy - 20 * s),
      (cx + 26 * s, cy - 12 * s), (cx + 32 * s, cy + 2 * s), (cx + 22 * s, cy + 10 * s),
      (cx - 10 * s, cy + 10 * s), (cx - 26 * s, cy + 6 * s)))
    for dx in (-18, -6, 10, 20) {
      draw.line(P(cx + dx * s, cy + 10 * s), P(cx + (dx - 4) * s, cy + 24 * s), stroke: ln)
    }
    draw.line(P(cx + 30 * s, cy - 2 * s), P(cx + 40 * s, cy - 12 * s), stroke: ln)
  } else {
    // 正视：宽头、垂耳/腿
    outline(((cx - 16 * s, cy - 14 * s), (cx, cy - 22 * s), (cx + 16 * s, cy - 14 * s),
      (cx + 20 * s, cy + 6 * s), (cx + 12 * s, cy + 18 * s), (cx, cy + 22 * s),
      (cx - 12 * s, cy + 18 * s), (cx - 20 * s, cy + 6 * s)))
    draw.circle(P(cx - 7 * s, cy - 6 * s), radius: 2.2 * s * u, fill: ink, stroke: none)
    draw.circle(P(cx + 7 * s, cy - 6 * s), radius: 2.2 * s * u, fill: ink, stroke: none)
    draw.line(P(cx, cy - 2 * s), P(cx - 3 * s, cy + 6 * s), P(cx + 3 * s, cy + 6 * s), stroke: thin)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：出土现场照片 + 比色卡 =================
  draw.rect(P(8, 10), P(108, 68), fill: rgb("#b8ac90"), stroke: none)
  // 土坑
  draw.line(P(14, 34), P(48, 26), P(90, 32), P(98, 46), P(64, 54), P(22, 50), close: true,
    fill: rgb("#7a6e52"), stroke: none)
  // 比色卡（色块条）
  draw.rect(P(10, 52), P(106, 66), fill: rgb("#e8e8e8"), stroke: ln)
  for k in range(9) {
    let cols = (rgb("#d8d8d8"), rgb("#e8c040"), rgb("#e06a40"), rgb("#c83a3a"), rgb("#a04a8a"),
      rgb("#4070c0"), rgb("#40a0a0"), rgb("#50b050"), rgb("#2a2a2a"))
    draw.rect(P(12 + k * 10, 54), P(21 + k * 10, 64), fill: cols.at(k), stroke: (paint: rgb("#888888"), thickness: 0.3pt))
  }
  // 右下小角标
  draw.rect(P(14, 12), P(34, 16), fill: rgb("#f0f0f0"), stroke: none)
  sbar(122, 42, w: 52)

  // ================= 上排 1–6 =================
  // 1：线描（侧视）+ 照片
  beastline(156, 28, s: 0.9, kind: 1)
  no(188, 38, "1")
  photo(((190, 16), (212, 10), (236, 14), (248, 24), (242, 42), (220, 50), (198, 44)), tone: rgb("#b8a486"))
  // 2：两幅线描（正/侧）
  beastline(272, 26, s: 0.72, kind: 2)
  beastline(300, 32, s: 0.72, kind: 1)
  no(281, 58, "2")
  tid(262, 70, "1111")
  // 3：两幅照片（棕褐）
  photo(((332, 30), (350, 16), (372, 14), (384, 28), (378, 54), (354, 58), (334, 48)), tone: rgb("#8a5a3c"))
  photo(((392, 22), (414, 14), (438, 20), (446, 34), (438, 52), (414, 56), (394, 44)), tone: rgb("#7a4e30"))
  no(392, 62, "3")
  // 4/5：线描（两幅）与照片
  beastline(452, 24, s: 0.7, kind: 2)
  beastline(490, 26, s: 0.7, kind: 1)
  no(442, 18, "4")
  tid(450, 68, "1114")
  no(464, 58, "5")
  // 6：线描 + 三幅照片（黑圆、侧视）
  draw.circle(P(572, 22), radius: 14 * u, fill: rgb("#2e2a24"), stroke: ln)
  photo(((600, 30), (620, 20), (640, 26), (646, 42), (630, 54), (606, 50)), tone: rgb("#7a5236"))
  beastline(546, 44, s: 0.66, kind: 1)
  no(588, 48, "6")
  tid(548, 70, "12277")
  sbar(624, 62, w: 40)

  // ================= 中排 7–14 =================
  // 7：两幅照片（深褐）
  photo(((14, 112), (32, 98), (50, 102), (58, 122), (52, 148), (30, 158), (12, 144)), tone: rgb("#6e5238"))
  photo(((64, 104), (86, 94), (106, 104), (112, 128), (104, 154), (82, 162), (64, 148)), tone: rgb("#8a6848"))
  no(34, 174, "7")
  sbar(64, 170, w: 46)
  // 8：两幅线描（侧/正）
  beastline(124, 116, s: 0.72, kind: 1)
  beastline(156, 122, s: 0.66, kind: 2)
  no(142, 164, "8")
  tid(124, 178, "1317")
  // 9：照片（棕褐）
  photo(((188, 110), (210, 98), (238, 104), (250, 122), (242, 150), (216, 160), (192, 146)), tone: rgb("#8a5e40"))
  no(210, 174, "9")
  tid(228, 174, "1299")
  // 10：线描（两幅）+ 照片
  beastline(278, 118, s: 0.7, kind: 1)
  beastline(312, 124, s: 0.66, kind: 2)
  photo(((338, 108), (360, 98), (386, 104), (398, 122), (390, 146), (364, 156), (340, 142)), tone: rgb("#9a7050"))
  no(300, 166, "10")
  // 11：线描（两幅）+ 小照片（黑）
  beastline(424, 116, s: 0.7, kind: 2)
  beastline(458, 118, s: 0.66, kind: 1)
  no(442, 140, "11")
  tid(430, 164, "1296")
  sbar(470, 158, w: 40)
  // 12：照片（褐块 + 黑侧）
  photo(((544, 112), (566, 100), (592, 106), (604, 126), (596, 156), (570, 166), (546, 148)), tone: rgb("#8a5e3e"))
  no(566, 176, "12")
  tid(594, 150, "1377")
  sbar(628, 166, w: 44)
  // 13：线描 + 照片
  beastline(664, 122, s: 0.7, kind: 1)
  no(662, 156, "13")
  // 黑圆（上）与侧视（右）
  draw.circle(P(716, 108), radius: 12 * u, fill: rgb("#2e2a24"), stroke: ln)
  photo(((724, 130), (744, 118), (762, 126), (764, 142), (746, 154), (726, 148)), tone: rgb("#7a5236"))

  // ================= 下排（照片与线描，继续编号 7–14 的对应件） =================
  // 大照片（深褐，左下）
  photo(((14, 228), (36, 212), (66, 206), (94, 220), (104, 250), (94, 278), (66, 292),
    (34, 286), (12, 262)), tone: rgb("#6e5236"))
  no(74, 300, "10")
  sbar(14, 320, w: 54)
  // 线描（两幅）
  beastline(134, 232, s: 0.72, kind: 1)
  beastline(168, 240, s: 0.66, kind: 2)
  no(150, 282, "10")
  // 照片（黄褐）
  photo(((200, 226), (222, 214), (250, 220), (260, 240), (250, 268), (224, 278), (202, 262)), tone: rgb("#a88a52"))
  tid(226, 300, "1378")
  sbar(268, 276, w: 44)
  // 线描小件（两幅）
  beastline(304, 250, s: 0.62, kind: 1)
  beastline(336, 254, s: 0.62, kind: 2)
  tid(332, 302, "1322")
  // 照片（褐）
  photo(((378, 248), (400, 236), (426, 242), (436, 262), (426, 286), (400, 294), (380, 280)), tone: rgb("#8a5e3c"))
  tid(404, 306, "1362")
  sbar(440, 286, w: 46)
  // 线描（两幅，角/翼状）
  outline(((488, 258), (500, 236), (520, 228), (538, 240), (544, 262), (530, 282), (508, 286), (490, 274)))
  draw.line(P(488, 258), P(474, 240), P(484, 236), stroke: ln)
  outline(((552, 262), (566, 240), (592, 232), (614, 246), (620, 268), (602, 286), (574, 288), (554, 278)))
  draw.line(P(592, 236), P(600, 218), P(612, 224), stroke: ln)
  tid(530, 300, "1307")
  // 照片（黑/褐，右下）
  photo(((628, 242), (650, 230), (678, 238), (690, 260), (680, 284), (654, 292), (630, 278)), tone: rgb("#7a5236"))
  tid(658, 308, "1308")
  sbar(694, 292, w: 36)

  // ================= 各处标本号（补充手写编号） =================
  tid(622, 84, "1412")
  tid(500, 186, "1322")
  tid(690, 180, "1316")
})
