// =====================================================================
// 图 5.6  复殖吸虫（Digenea）典型生活史环形示意图
// 原图 1250 x 837 px；坐标沿用原图像素（左上原点，y 向下）。
// 外环（浅蓝）：外界自由生活阶段；中环（灰白）：宿主环；
// 内圆（米色）：宿主体内阶段。三段弧：Final host / First intermediate
// host / Second intermediate host；右下为图例。
// =====================================================================
#set page(width: 20cm, height: 13.392cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 837
#let u = 20cm / W
#let px = u
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, anchor: "center", bold: false) = draw.content(
  P(x, y), text(size: size, weight: if bold { "bold" } else { "regular" }, body), anchor: anchor)
#let circ(x, y, r, fill: none, stroke: none, sw: 1pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 1pt, angle: 0deg) = draw.circle(
  P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke }, angle: angle)

// Catmull-Rom 平滑采样
#let smooth(pts, closed: true, n: 8) = {
  let m = pts.len()
  let out = ()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  for i in (if closed { range(m) } else { range(m - 1) }) {
    let p0 = pts.at(idx(i - 1))
    let p1 = pts.at(idx(i))
    let p2 = pts.at(idx(i + 1))
    let p3 = pts.at(idx(i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let a0 = -0.5 * t3 + t2 - 0.5 * t
      let a1 = 1.5 * t3 - 2.5 * t2 + 1
      let a2 = -1.5 * t3 + 2 * t2 + 0.5 * t
      let a3 = 0.5 * t3 - 0.5 * t2
      out.push((
        a0 * p0.at(0) + a1 * p1.at(0) + a2 * p2.at(0) + a3 * p3.at(0),
        a0 * p0.at(1) + a1 * p1.at(1) + a2 * p2.at(1) + a3 * p3.at(1),
      ))
    }
  }
  if not closed { out.push(pts.at(m - 1)) }
  out
}
#let blob(pts, fill: none, stroke: 1.6pt + rgb("#1e1e1e"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1.6pt + rgb("#1e1e1e")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)
// 宿主剪影颜色
#let hc = rgb("#a8784e")
// 环形箭头（灰色粗弧 + 黑色三角头）
#let ringarrow(x1, y1, x2, y2, cx: 490, cy: 420, r: 392) = {
  let a1 = calc.atan2(y1 - cy, x1 - cx) / 1rad
  let a2 = calc.atan2(y2 - cy, x2 - cx) / 1rad
  let pts = ()
  let n = 16
  for k in range(n + 1) {
    let a = (a1 + (a2 - a1) * k / n) * 1deg
    pts.push((cx + calc.cos(a) * r, cy + calc.sin(a) * r))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 7pt + rgb("#4e4e58"))
  let a = pts.at(n)
  let b = pts.at(n - 1)
  let ang = calc.atan2(a.at(1) - b.at(1), a.at(0) - b.at(0)) / 1rad
  let hl = 34
  draw.line(
    P(a.at(0), a.at(1)),
    P(a.at(0) - calc.cos(ang * 1deg) * hl - calc.sin(ang * 1deg) * hl * 0.55, a.at(1) - calc.sin(ang * 1deg) * hl + calc.cos(ang * 1deg) * hl * 0.55),
    P(a.at(0) - calc.cos(ang * 1deg) * hl + calc.sin(ang * 1deg) * hl * 0.55, a.at(1) - calc.sin(ang * 1deg) * hl - calc.cos(ang * 1deg) * hl * 0.55),
    close: true, fill: rgb("#141414"), stroke: none)
}
// 粉色虫体（椭圆 / 梭形）
#let pworm(cx, cy, rx, ry, ang, col: rgb("#e8a8a8"), dots: 10) = {
  ell(cx, cy, rx, ry, fill: col, stroke: 1.6pt + rgb("#5e2a2a"), angle: ang)
  let r = ang / 1deg * calc.pi / 180
  for k in range(dots) {
    let t = (k + 0.5) / dots - 0.5
    let s = if calc.rem(k, 2) == 0 { -1 } else { 1 }
    let dx = t * rx * 1.5
    let dy = s * ry * 0.42 * (0.6 + 0.4 * calc.rem(k * 5, 4) / 4)
    circ(cx + dx * calc.cos(r) - dy * calc.sin(r), cy + dx * calc.sin(r) + dy * calc.cos(r), 3.6, fill: rgb("#7a2a2a"))
  }
  circ(cx - rx * 0.62 * calc.cos(r), cy - rx * 0.62 * calc.sin(r), 5, fill: rgb("#7a2a2a"))
}

#context canvas({
  draw.rect((0pt, 0pt), (20cm, -13.392cm), fill: white, stroke: none)

  // ===================== 1. 环形底图 =====================
  let cx = 490
  let cy = 420
  circ(cx, cy, 402, fill: rgb("#b8dcd8"), stroke: 2pt + rgb("#3e3e3e"))     // 外环：外界自由生活阶段
  circ(cx, cy, 370, fill: rgb("#ececec"), stroke: 2pt + rgb("#3e3e3e"))     // 中环：宿主
  circ(cx, cy, 290, fill: rgb("#f6ecd4"), stroke: 2pt + rgb("#3e3e3e"))     // 内圆：体内阶段
  // 内圆三段白色分隔线
  for a in (128deg, -86deg, 16deg) {
    draw.line(P(cx, cy), P(cx + calc.cos(a) * 288, cy + calc.sin(a) * 288), stroke: 5pt + rgb("#fbfbf8"))
  }
  // 扇环白线（把宿主环分成三段）
  for a in (128deg, -86deg, 16deg) {
    draw.line(P(cx + calc.cos(a) * 292, cy + calc.sin(a) * 292), P(cx + calc.cos(a) * 368, cy + calc.sin(a) * 368), stroke: 4pt + rgb("#fbfbf8"))
  }

  // ===================== 2. 宿主剪影 =====================
  // --- 终宿主（顶部）---
  // 海豹
  blob(((420, 120), (450, 76), (506, 60), (552, 72), (590, 96), (602, 128), (576, 156), (530, 164), (486, 152), (446, 148)), fill: hc, stroke: none)
  blob(((560, 126), (584, 140), (592, 164), (566, 160)), fill: hc, stroke: none)   // 后鳍
  blob(((448, 128), (424, 142), (430, 160), (458, 148)), fill: hc, stroke: none)   // 前鳍
  // 两条小鱼
  blob(((556, 112), (586, 102), (622, 110), (640, 124), (616, 138), (580, 136), (556, 128)), fill: hc, stroke: none)
  blob(((556, 112), (576, 130), (580, 140)), fill: hc, stroke: none)
  blob(((600, 146), (634, 136), (664, 148), (668, 166), (640, 174), (606, 166)), fill: hc, stroke: none)
  // 海龟
  blob(((690, 138), (722, 112), (766, 106), (802, 122), (816, 150), (804, 176), (766, 184), (720, 172)), fill: hc, stroke: none)
  blob(((682, 150), (702, 146), (706, 162), (686, 164)), fill: hc, stroke: none) // 头
  blob(((700, 174), (730, 190), (748, 204), (716, 190)), fill: hc, stroke: none)  // 鳍
  blob(((790, 172), (818, 188), (830, 200), (800, 188)), fill: hc, stroke: none)
  blob(((740, 168), (766, 186), (752, 194), (732, 180)), fill: hc, stroke: none)
  // 人
  blob(((282, 72), (300, 68), (310, 84), (306, 112), (292, 140), (280, 140), (286, 110), (280, 86)), fill: hc, stroke: none)
  circ(298, 52, 14, fill: hc)
  blob(((276, 80), (268, 110), (258, 142), (270, 146), (286, 114)), fill: hc, stroke: none)
  blob(((308, 82), (324, 108), (336, 132), (324, 138), (306, 112)), fill: hc, stroke: none)
  // 鸟（飞翔）
  blob(((196, 168), (228, 144), (268, 130), (304, 134), (280, 148), (252, 152), (226, 170), (204, 180)), fill: hc, stroke: none)
  blob(((226, 156), (206, 128), (190, 112), (204, 136), (220, 162)), fill: hc, stroke: none)
  blob(((252, 150), (262, 172), (274, 194), (256, 178), (246, 160)), fill: hc, stroke: none)

  // --- 第二中间宿主（左侧）---
  // 带囊蚴的叶片
  blob(((58, 250), (88, 232), (128, 234), (154, 254), (158, 280), (132, 292), (96, 288), (66, 276)), fill: rgb("#a8784e"), stroke: none)
  curve(((58, 266), (104, 260), (156, 268)), stroke: 2.4pt + rgb("#6e4e2e"))
  for p in ((88, 252), (112, 248), (134, 258), (100, 274), (128, 278)) {
    circ(p.at(0), p.at(1), 9.4, fill: rgb("#e8a0a0"), stroke: 1.4pt + rgb("#7a2a2a"))
    circ(p.at(0), p.at(1), 3.4, fill: rgb("#7a2a2a"))
  }
  // 贻贝（双壳）
  blob(((62, 330), (84, 306), (120, 300), (152, 318), (162, 360), (148, 394), (112, 404), (78, 390), (60, 362)), fill: hc, stroke: none)
  for k in range(5) {
    curve(((72 + k * 6, 338 + k * 8), (100 + k * 4, 330 + k * 8), (140 + k * 2, 346 + k * 8)), stroke: 1.6pt + rgb("#6e4e2e"))
  }
  // 大鼠/小型哺乳类
  blob(((78, 470), (110, 452), (156, 456), (186, 478), (202, 504), (184, 524), (146, 528), (114, 516), (84, 500)), fill: hc, stroke: none)
  circ(88, 476, 15, fill: hc)
  circ(80, 462, 8, fill: hc)
  curve(((150, 526), (180, 542), (220, 546)), stroke: 4pt + rgb("#a8784e"))
  blob(((74, 486), (50, 470), (42, 474), (58, 494)), fill: hc, stroke: none)
  // 鱼（鲷/鲤，椭圆）
  blob(((60, 560), (96, 532), (140, 532), (176, 552), (196, 574), (176, 596), (130, 602), (86, 590)), fill: hc, stroke: none)
  blob(((188, 576), (220, 556), (244, 560), (224, 584), (240, 604), (212, 598)), fill: hc, stroke: none)
  curve(((108, 550), (120, 572), (108, 590)), stroke: 1.8pt + rgb("#6e4e2e"))
  circ(80, 566, 5, fill: rgb("#2e1e12"))
  // 虾
  blob(((126, 660), (160, 640), (206, 636), (242, 652), (258, 678), (236, 700), (192, 706), (150, 696), (128, 680)), fill: hc, stroke: none)
  blob(((244, 664), (284, 682), (312, 706), (284, 704), (252, 686)), fill: hc, stroke: none)
  for k in range(4) {
    curve(((160 + k * 22, 702), (156 + k * 22, 720), (146 + k * 22, 732)), stroke: 2.4pt + rgb("#a8784e"))
  }
  curve(((130, 662), (90, 640), (60, 636)), stroke: 2pt + rgb("#a8784e"))
  circ(156, 662, 5, fill: rgb("#2e1e12"))

  // --- 第一中间宿主（右侧）---
  // 螺（有触角）
  circ(790, 490, 44, fill: hc, stroke: 1.6pt + rgb("#6e4e2e"))
  for k in range(4) {
    let a = (k * 1.4) * 1rad
    circ(790 + calc.cos(a) * 22, 490 + calc.sin(a) * 22, 26 - k * 5, fill: none, stroke: 1.6pt + rgb("#6e4e2e"))
  }
  blob(((744, 518), (776, 522), (822, 524), (830, 544), (790, 550), (756, 540)), fill: hc, stroke: none)
  curve(((770, 534), (748, 520), (744, 492)), stroke: 2.4pt + rgb("#a8784e"))
  curve(((786, 530), (776, 512), (782, 490)), stroke: 2.4pt + rgb("#a8784e"))
  circ(744, 490, 4, fill: hc)
  circ(782, 488, 4, fill: hc)
  // 管栖多毛类（缨鳃虫）
  let tw = ((736, 700), (738, 660), (746, 620), (762, 588), (790, 574), (818, 582), (834, 604), (828, 634), (806, 654), (790, 686), (784, 716), (762, 722))
  blob(tw, fill: rgb("#b48a54"), stroke: 1.6pt + rgb("#6e4e2e"))
  for k in range(11) {
    let a = (-70 + k * 14) * 1deg
    curve(((788, 590), (788 + calc.cos(a) * 26, 590 + calc.sin(a) * 26), (788 + calc.cos(a) * 34, 590 + calc.sin(a) * 50 + 10)), stroke: 2pt + rgb("#b48a54"))
  }
  // 扇贝（右下）
  blob(((596, 690), (630, 660), (682, 656), (722, 678), (734, 710), (706, 742), (656, 752), (612, 732)), fill: hc, stroke: none)
  for k in range(7) {
    let a = (-150 + k * 17) * 1deg
    curve(((668, 750), (668 + calc.cos(a) * 40, 750 + calc.sin(a) * 44)), stroke: 1.6pt + rgb("#6e4e2e"))
  }

  // ===================== 3. 外环自由生活阶段（粉色） =====================
  // 卵（右上）
  ell(730, 150, 20, 28, fill: rgb("#f2b8b8"), stroke: 1.6pt + rgb("#7a2a2a"))
  for k in range(5) {
    circ(722 + calc.rem(k * 7, 14), 138 + k * 7, 4, fill: rgb("#c85a5a"))
  }
  // 毛蚴（右上，纤毛椭圆）
  ell(778, 206, 22, 30, fill: rgb("#f2c0c0"), stroke: 1.6pt + rgb("#7a2a2a"), angle: 24deg)
  for k in range(10) {
    let a = k * 36deg
    draw.line(P(778 + calc.cos(a) * 24, 206 + calc.sin(a) * 24), P(778 + calc.cos(a) * 32, 206 + calc.sin(a) * 32), stroke: 1.4pt + rgb("#7a2a2a"))
  }
  // 胞蚴/雷蚴（右侧纵长）
  ell(836, 270, 20, 48, fill: rgb("#f2b8b8"), stroke: 1.6pt + rgb("#7a2a2a"), angle: 8deg)
  for k in range(4) {
    circ(832 + calc.rem(k * 5, 10) - 4, 240 + k * 18, 6, fill: rgb("#c85a5a"))
  }
  ell(890, 318, 18, 34, fill: rgb("#f2b8b8"), stroke: 1.6pt + rgb("#7a2a2a"), angle: 12deg)
  // 尾蚴（右侧）
  ell(868, 372, 16, 28, fill: rgb("#f2b8b8"), stroke: 1.6pt + rgb("#7a2a2a"), angle: 10deg)
  curve(((874, 400), (884, 424), (878, 450)), stroke: 2.4pt + rgb("#c85a5a"))
  // 尾蚴（底部两枚，带尾）
  for p in ((410, 784, -18deg), (510, 780, 10deg)) {
    ell(p.at(0), p.at(1), 26, 14, fill: rgb("#f2b8b8"), stroke: 1.6pt + rgb("#7a2a2a"), angle: p.at(2))
    curve(((p.at(0), p.at(1) + 12), (p.at(0) + 8, p.at(1) + 30), (p.at(0) + 28, p.at(1) + 40)), stroke: 2.4pt + rgb("#c85a5a"))
  }

  // ===================== 4. 内圆：体内阶段 =====================
  // 顶扇区：成虫（3 条）
  pworm(400, 290, 56, 22, -66deg, dots: 10)
  pworm(470, 250, 56, 22, -78deg, dots: 10)
  pworm(530, 300, 60, 24, -50deg, dots: 12)
  // 顶扇区下方的小成虫
  pworm(410, 380, 48, 18, -60deg, dots: 8)
  // 左扇区：卵/囊（圆形，含红色细胞团）
  for p in ((330, 360, 30), (372, 420, 26), (410, 460, 30), (384, 520, 24)) {
    circ(p.at(0), p.at(1), p.at(2), fill: rgb("#f2c4c4"), stroke: 1.6pt + rgb("#7a2a2a"))
    for k in range(5) {
      circ(p.at(0) + calc.cos(k * 1.3) * p.at(2) * 0.4, p.at(1) + calc.sin(k * 1.3) * p.at(2) * 0.4, p.at(2) * 0.24, fill: rgb("#c85a5a"))
    }
  }
  pworm(330, 460, 56, 24, -64deg, dots: 10)
  // 右扇区：幼虫（较长的虫体）
  pworm(620, 440, 62, 24, -60deg, dots: 12)
  pworm(590, 520, 60, 22, -76deg, dots: 12)
  // 顶扇区左上大卵
  circ(286, 378, 34, fill: rgb("#f2c4c4"), stroke: 1.6pt + rgb("#7a2a2a"))
  for k in range(6) {
    circ(286 + calc.cos(k * 1.1) * 14, 378 + calc.sin(k * 1.1) * 14, 9, fill: rgb("#c85a5a"))
  }

  // ===================== 5. 弧上文字 =====================
  draw.content(P(430, 176), rotate(-12deg, reflow: true, text(size: 17pt, weight: "bold", fill: rgb("#1e1e1e"), [终宿主])), anchor: "center")
  draw.content(P(694, 536), rotate(-58deg, reflow: true, text(size: 17pt, weight: "bold", fill: rgb("#1e1e1e"), [第一中间宿主])), anchor: "center")
  draw.content(P(260, 478), rotate(-74deg, reflow: true, text(size: 17pt, weight: "bold", fill: rgb("#1e1e1e"), [第二中间宿主])), anchor: "center")

  // ===================== 6. 环形箭头 =====================
  ringarrow(262, 128, 330, 58, r: 414)   // 鸟 → 人
  ringarrow(646, 68, 720, 80, r: 400)    // 海豹/鱼 → 海龟
  ringarrow(866, 210, 846, 296, r: 392)  // 卵/毛蚴 → 螺
  ringarrow(824, 430, 806, 470, r: 382)  // 螺 → 扇贝旁
  ringarrow(640, 800, 560, 804, r: 402)  // 扇贝 → 尾蚴
  ringarrow(330, 776, 232, 726, r: 408)  // 尾蚴 → 虾
  ringarrow(150, 640, 96, 560, r: 408)   // 虾 → 鱼
  ringarrow(52, 470, 70, 380, r: 404)    // 鱼 → 贻贝
  ringarrow(60, 300, 110, 230, r: 402)   // 贻贝 → 叶
  ringarrow(170, 180, 232, 132, r: 400)  // 叶 → 鸟

  // ===================== 7. 图例（右下） =====================
  draw.rect(P(852, 700), P(962, 756), radius: 5pt, fill: rgb("#f6ecd4"), stroke: none)
  T(976, 728, [体内阶段], size: 12.5pt, bold: true, anchor: "west")
  draw.rect(P(852, 786), P(962, 842), radius: 5pt, fill: rgb("#b8dcd8"), stroke: none)
  T(976, 814, [体外自由生活阶段], size: 12.5pt, bold: true, anchor: "west")
})
