// =====================================================================
// 图 2.56 —— 布氏锥虫（Trypanosoma brucei）生活史：舌蝇阶段与人体阶段
// 原图：2.56.jpg（932×750）
// 说明：舌蝇照片与人体器官以矢量示意图近似；包含 6 个编号说明框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 932
#let H = 750
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.8pt, lang: "zh")

#let boxbg = rgb("#fbeeda")
#let boxbd = rgb("#f0dcb8")
#let numbg = rgb("#f8e4cc")
#let numd = rgb("#a86828")
#let tryp = rgb("#9a8ad0")
#let tryp-l = rgb("#c8bce8")
#let tryp-d = rgb("#5a4a98")
#let arrowc = rgb("#9a6a4a")
#let skin = rgb("#f0d8c8")
#let skin-d = rgb("#c8a890")

// 锥鞭毛体（紫色波浪形虫体 + 鞭毛）
#let trypanosome(x, y, ang, s: 1.0) = {
  let a = ang / 1rad
  let rp(px, py) = (x + px * calc.cos(a) - py * calc.sin(a), y + px * calc.sin(a) + py * calc.cos(a))
  // 体（波浪曲线加粗）
  let pts = range(26).map(i => {
    let t = i / 25
    let xx = (t - 0.5) * 96 * s
    let yy = 12 * s * calc.sin(t * 3.2 * calc.pi + 0.4) + 10 * s * calc.sin(t * 1.4 * calc.pi)
    rp(xx, yy)
  })
  curve(pts, stroke: st(tryp-d, 11pt * s))
  curve(pts, stroke: st(tryp, 7pt * s))
  curve(pts, stroke: st(tryp-l, 2.6pt * s))
  // 鞭毛（细线，沿体侧延伸）
  let fl = range(20).map(i => {
    let t = i / 19
    let xx = (t - 0.5) * 116 * s
    let yy = 12 * s * calc.sin(t * 3.2 * calc.pi + 0.4) + 12 * s * calc.sin(t * 1.4 * calc.pi) - 12 * s
    rp(xx, yy)
  })
  curve(fl, stroke: st(rgb("#6a5aa8"), 2.2pt))
  // 细胞核（紫圆）
  let n = rp(-6 * s, 2 * s)
  circle(n.at(0), n.at(1), 5.6 * s, fill: tryp-d, stroke: st(rgb("#3a2e6a"), 1pt))
  // 动基体（小点）
  let kk = rp(34 * s, 8 * s)
  circle(kk.at(0), kk.at(1), 2.6 * s, fill: rgb("#4a3a8a"), stroke: none)
}
// 褐色弧形箭头
#let barrow(pts, tip, dir) = {
  curve(pts, stroke: st(arrowc, 5.5pt))
  let l = calc.sqrt(dir.at(0) * dir.at(0) + dir.at(1) * dir.at(1))
  let (dx, dy) = (dir.at(0) / l, dir.at(1) / l)
  let (px, py) = (-dy, dx)
  let s = 9
  let bx = tip.at(0) - dx * s
  let by = tip.at(1) - dy * s
  pl((tip, (bx + px * s * 0.8, by + py * s * 0.8), (bx - px * s * 0.8, by - py * s * 0.8)),
     fill: arrowc, stroke: none, close: true)
}
// 编号说明框
#let numbox(x, y, n, lines, w: 190) = {
  let h = 10 + lines.len() * 19 + 10
  rect(x, y, x + w, y + h, fill: boxbg, stroke: st(boxbd, 0.6pt), radius: 3pt)
  circle(x + 15, y + 15, 10, fill: numbg, stroke: st(numd, 1.1pt))
  txt(x + 15, y + 14, str(n), size: 8.2pt, weight: "bold")
  for i in range(lines.len()) {
    txt(x + 30, y + 7 + i * 19, lines.at(i), size: 7.2pt, anchor: "west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 两栏标题 ----
  txt(292, 14, [采采蝇阶段], size: 9.6pt, weight: "bold")
  txt(688, 14, [人体阶段], size: 9.6pt, weight: "bold")

  // ================= 中央：舌蝇与人体示意 =================
  // ---- 舌蝇（灰褐，框内）----
  draw.rect(P(236, 288), P(364, 402), fill: rgb("#eef2f4"), stroke: st(rgb("#c8d0d6"), 1pt))
  let flyc = rgb("#b0a088")
  let flyd = rgb("#6e6048")
  // 身体
  let fbody = ((258, 342), (284, 328), (316, 334), (340, 356), (344, 378), (322, 392), (290, 386), (266, 368))
  curve(fbody, fill: flyc, stroke: st(flyd, 1.4pt), close: true)
  // 腹部条纹
  for i in range(4) {
    draw.line(P(300 + i * 8, 340 - i * 1), P(310 + i * 8, 386 + i * 0.5), stroke: st(flyd, 1.2pt))
  }
  // 头与眼
  circle(252, 348, 10, fill: rgb("#8a7a62"), stroke: st(flyd, 1.2pt))
  circle(249, 345, 4, fill: rgb("#4a3e2a"), stroke: none)
  // 翅（半透明灰）
  let wing1 = ((292, 342), (310, 322), (346, 322), (348, 342), (322, 348))
  curve(wing1, fill: rgb("#d8e2e8"), stroke: st(rgb("#8a9aa8"), 1.1pt), close: true)
  let wing2 = ((286, 360), (306, 392), (336, 398), (342, 378), (314, 366))
  curve(wing2, fill: rgb("#dce6ec"), stroke: st(rgb("#8a9aa8"), 1.1pt), close: true)
  // 足
  for (ax, ay, bx, by) in ((268, 368, 252, 390), (280, 378, 274, 396), (300, 384, 306, 400),
                            (316, 378, 334, 396), (330, 360, 354, 376), (272, 350, 248, 366)) {
    draw.line(P(ax, ay), P(bx, by), stroke: st(flyd, 1.6pt))
  }

  // ---- 人体轮廓（右侧）----
  // 头/颈/躯干
  circle(640, 178, 44, fill: skin, stroke: st(skin-d, 1.6pt))
  pl(((618, 218), (612, 246), (582, 264), (576, 330), (590, 408), (604, 470), (676, 470),
      (688, 408), (702, 330), (696, 264), (666, 246), (660, 218)),
     fill: skin, stroke: st(skin-d, 1.6pt), close: true)
  // 手臂
  draw.line(P(584, 276), P(560, 366), P(568, 424), stroke: (paint: skin, thickness: 22 * k.u * 1cm, cap: "round", join: "round"))
  draw.line(P(694, 276), P(718, 366), P(710, 424), stroke: (paint: skin, thickness: 22 * k.u * 1cm, cap: "round", join: "round"))
  // 脑（粉色）
  let brain = range(20).map(i => {
    let t = i / 20 * 2 * calc.pi
    (640 + 28 * calc.cos(t), 168 + 22 * calc.sin(t))
  })
  curve(brain, fill: rgb("#f2b4c0"), stroke: st(rgb("#c06a7a"), 1.4pt), close: true)
  for i in range(3) {
    curve(((620, 162 + i * 6), (640, 156 + i * 6), (660, 162 + i * 6)), stroke: st(rgb("#d88a98"), 1.2pt))
  }
  // 脊髓（黄色细管）
  draw.line(P(640, 192), P(642, 380), stroke: st(rgb("#f0d060"), 5pt))
  // 肺（紫）
  curve(((612, 258), (600, 248), (592, 272), (594, 314), (608, 326), (614, 298)),
        fill: rgb("#b0a0d0"), stroke: st(rgb("#7a6a9a"), 1.3pt), close: true)
  curve(((668, 258), (682, 248), (690, 272), (688, 314), (672, 326), (666, 298)),
        fill: rgb("#b0a0d0"), stroke: st(rgb("#7a6a9a"), 1.3pt), close: true)
  // 心/肝（红/棕）
  curve(((618, 280), (640, 272), (662, 280), (666, 306), (652, 322), (628, 322), (614, 304)),
        fill: rgb("#c86a60"), stroke: st(rgb("#8a3a32"), 1.3pt), close: true)
  // 肝（棕红）
  curve(((612, 326), (646, 318), (680, 328), (684, 354), (652, 366), (616, 360)),
        fill: rgb("#d88a6a"), stroke: st(rgb("#9a5a3a"), 1.3pt), close: true)
  // 胃肠（粉红曲线团）
  for i in range(4) {
    curve(((614 + i * 4, 372 + i * 14), (640, 366 + i * 14), (664 - i * 3, 374 + i * 14)),
          stroke: st(rgb("#e89a98"), 4.4pt))
  }
  curve(((624, 432), (640, 446), (658, 432)), stroke: st(rgb("#e89a98"), 4pt))
  // 食管（橙色细线）
  draw.line(P(646, 232), P(650, 308), stroke: st(rgb("#e8b060"), 3.4pt))
  // 腹部/腿根线
  draw.line(P(604, 470), P(612, 502), stroke: st(skin-d, 1.4pt))
  draw.line(P(676, 470), P(670, 502), stroke: st(skin-d, 1.4pt))

  // ================= 锥鞭毛体分布 =================
  trypanosome(170, 142, 70deg, s: 0.82)
  trypanosome(80, 320, 60deg, s: 0.80)
  trypanosome(196, 524, 75deg, s: 0.82)
  trypanosome(452, 140, 50deg, s: 0.84)
  trypanosome(678, 116, 30deg, s: 0.80)
  trypanosome(782, 312, 135deg, s: 0.82)
  trypanosome(720, 618, 200deg, s: 0.78)
  trypanosome(454, 286, 80deg, s: 0.58)
  trypanosome(456, 650, 80deg, s: 0.58)

  // ================= 4 个叮咬/采食小框 =================
  // 上框：舌蝇叮咬手臂
  draw.rect(P(386, 160), P(480, 244), fill: white, stroke: st(ink, 1.3pt))
  curve(((388, 238), (410, 200), (440, 186), (482, 172)), stroke: st(skin, 22pt))
  curve(((388, 238), (410, 200), (440, 186), (482, 172)), stroke: st(rgb("#e8c8b0"), 17pt))
  // 小蝇
  curve(((424, 200), (438, 190), (458, 196), (466, 214), (452, 226), (432, 220)),
        fill: rgb("#b0a088"), stroke: st(rgb("#6e6048"), 1.2pt), close: true)
  draw.line(P(424, 200), P(412, 190), stroke: st(rgb("#6e6048"), 1.4pt))
  // 下框：舌蝇采食
  draw.rect(P(386, 588), P(480, 668), fill: white, stroke: st(ink, 1.3pt))
  curve(((388, 660), (420, 640), (450, 630), (482, 622)), stroke: st(rgb("#e8c8b0"), 17pt))
  curve(((424, 636), (438, 624), (458, 630), (466, 648), (452, 660), (432, 654)),
        fill: rgb("#b0a088"), stroke: st(rgb("#6e6048"), 1.2pt), close: true)

  // ================= 编号说明框 =================
  numbox(52, 48, 6, ("布氏锥虫进入", "唾液腺并", "大量增殖。"), w: 146)
  numbox(310, 50, 1, ("采采蝇吸血并将", "布氏锥虫注入", "血流。"), w: 246)
  numbox(774, 300, 2, ("布氏锥虫在", "血液、淋巴", "和脑脊液中", "二分裂增殖。"), w: 132)
  numbox(322, 456, 3, ("采采蝇吸血", "并摄入", "布氏锥虫。"), w: 152)
  numbox(112, 616, 4, ("在蝇中肠内，", "布氏锥虫以", "二分裂增殖。"), w: 226)
  numbox(2, 390, 5, ("布氏锥虫", "转化为", "感染期。"), w: 116)
  // 引线连接眼睛/舌蝇框
  draw.line(P(384, 200), P(356, 200), stroke: st(ink, 1pt))
  draw.line(P(384, 628), P(356, 628), stroke: st(ink, 1pt))

  // ================= 褐色流程箭头 =================
  // ① 上框 → 右（人体 bloodstream）
  barrow(((482, 170), (560, 138), (618, 130)), (632, 130), (1, 0))
  // 上框 → 小 trypanosome 框（向下）
  barrow(((434, 246), (436, 262), (440, 278)), (444, 284), (0.3, 1))
  // ② → ③：人体侧向下弧到下方叮咬框
  barrow(((812, 404), (806, 510), (724, 588), (622, 634)), (606, 640), (-0.9, 0.4))
  // ③ 下方框 → 向下 trypanosome
  barrow(((434, 670), (436, 684), (440, 696)), (444, 702), (0.3, 1))
  // ③ 下方框 → 左（蝇中肠）
  barrow(((386, 640), (344, 640), (306, 612)), (292, 600), (-0.6, -0.6))
  // ④ → ⑤ 向上
  barrow(((150, 610), (108, 552), (82, 480)), (76, 462), (-0.2, -0.95))
  // ⑤ → ⑥ 向上
  barrow(((60, 384), (60, 320), (86, 220), (128, 166)), (138, 154), (0.5, -0.85))
  // ⑥ → ① 向右（经上框）
  barrow(((200, 118), (280, 100), (360, 130)), (376, 140), (0.9, 0.4))
  // ① → ②（右侧人体循环，经右上方 trypanosome）
  barrow(((556, 122), (600, 92), (650, 80)), (662, 80), (1, 0.1))
  // 顶部 trypanosome → 右侧 trypanosome
  barrow(((726, 120), (776, 160), (800, 226)), (806, 244), (0.3, 0.9))
  // 右侧 → 底部 trypanosome
  barrow(((800, 388), (790, 492), (756, 556)), (748, 574), (-0.4, 0.9))
  // 底部 → ③
  barrow(((690, 630), (630, 646), (584, 650)), (568, 650), (-1, 0))
  // ⑤ → 左侧 trypanosome（上：⑥ 下方的）
  barrow(((70, 270), (86, 212), (112, 176)), (122, 164), (0.5, -0.85))
  // ④ → 左下 trypanosome
  barrow(((256, 548), (226, 526), (204, 468)), (198, 454), (-0.2, -0.95))
  // ⑥ 向下到左侧 trypanosome
  barrow(((120, 140), (96, 200), (76, 262)), (74, 276), (-0.1, 0.95))
})
