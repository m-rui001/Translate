// =====================================================================
// 图 2.48 —— 黏菌（slime mold）单倍体与无性繁殖生活史（10 个编号阶段）
// 原图：2.48.jpg（864×856）
// 说明：右上角成熟子实体照片以矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 864
#let H = 856
#let k = kit(W, H, wcm: 13.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.0pt, lang: "zh")

#let amo = rgb("#f2dc90")
#let amo-d = rgb("#b89a40")
#let amo-l = rgb("#faf0c0")
#let nucp = rgb("#8a6ab0")
#let nucp-d = rgb("#5a4080")
#let pink = rgb("#f4c8e0")
#let pink-d = rgb("#b06a96")
#let boxbg = rgb("#fdf2d8")
#let numc = rgb("#e8a050")
#let numcd = rgb("#a86020")
#let gray = rgb("#b8a890")

// 编号文本框
#let numbox(x, y, n, lines, w: 190) = {
  let h = 14 + lines.len() * 20 + 8
  rect(x, y, x + w, y + h, fill: boxbg, stroke: st(rgb("#f0e0c0"), 0.6pt), radius: 3pt)
  circle(x + 16, y + 16, 11, fill: rgb("#fbe8d0"), stroke: st(numcd, 1.1pt))
  txt(x + 16, y + 15, str(n), size: 8.6pt, weight: "bold")
  for i in range(lines.len()) {
    txt(x + 32, y + 8 + i * 20, lines.at(i), size: 7.2pt, anchor: "west")
  }
}
// 变形虫小个体（米黄色不规则团 + 紫核）
#let amoeba(cx, cy, r: 22, fill: amo) = {
  let pts = range(20).map(i => {
    let t = i / 20 * 2 * calc.pi
    let rr = r * (1 + 0.16 * calc.sin(3 * t + 0.5) + 0.10 * calc.cos(5 * t))
    (cx + rr * calc.cos(t), cy + rr * 0.8 * calc.sin(t))
  })
  curve(pts, fill: fill, stroke: st(amo-d, 1.4pt), close: true)
  circle(cx + 1, cy, r * 0.32, fill: nucp, stroke: st(nucp-d, 1pt))
}
// 灰色弧形箭头
#let garrow(pts, tip, dir) = {
  curve(pts, stroke: st(gray, 5.5pt))
  let l = calc.sqrt(dir.at(0) * dir.at(0) + dir.at(1) * dir.at(1))
  let (dx, dy) = (dir.at(0) / l, dir.at(1) / l)
  let (px, py) = (-dy, dx)
  let s = 9
  let bx = tip.at(0) - dx * s
  let by = tip.at(1) - dy * s
  pl((tip, (bx + px * s * 0.8, by + py * s * 0.8), (bx - px * s * 0.8, by - py * s * 0.8)),
     fill: gray, stroke: none, close: true)
}
// 粉色阶段标签框
#let pinklab(x, y, w: 118, h: 28, label) = {
  rect(x, y, x + w, y + h, fill: pink, stroke: st(pink-d, 1.4pt))
  txt(x + w / 2, y + h / 2, label, size: 8.4pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(430, 14, [单倍体与无性繁殖], size: 9.6pt, weight: "bold")

  // ---- 右上：成熟子实体照片示意 ----
  draw.rect(P(728, 72), P(858, 192), fill: rgb("#3a3a3e"), stroke: st(rgb("#1e1e20"), 1.4pt))
  let fb = range(30).map(i => {
    let t = i / 30 * 2 * calc.pi
    let r = 1 + 0.10 * calc.sin(3 * t) + 0.06 * calc.cos(5 * t)
    (793 + 46 * r * calc.cos(t), 136 + 40 * r * calc.sin(t))
  })
  curve(fb, fill: rgb("#e8c89a"), stroke: st(rgb("#c09860"), 1.4pt), close: true)
  // 表面颗粒斑与中央孔
  for i in range(26) {
    let a = i * 2.399
    let rr = calc.sqrt(calc.rem(i * 0.618, 1.0))
    circle(793 + 36 * rr * calc.cos(a), 136 + 30 * rr * calc.sin(a), 3.2, fill: rgb("#f4e0c0"), stroke: none)
  }
  curve(((776, 126), (792, 118), (806, 130), (800, 148), (782, 146)), fill: rgb("#5a4a34"), stroke: st(rgb("#3a2e1e"), 1.2pt), close: true)
  circle(812, 140, 8, fill: rgb("#c8a878"), stroke: none)

  // ---- 阶段编号文本框 ----
  numbox(548, 88, 10, ("迁移停止，", "聚集体在柄", "末端形成", "子实体。"), w: 170)
  numbox(398, 222, 9, ("蛞蝓以每小时", "2 mm 的速率", "迁移。"), w: 156)
  numbox(78, 342, 8, ("变形虫聚集成", "称为蛞蝓的", "结构。"), w: 160)
  numbox(560, 200, 1, ("成熟子实体", "产生孢子。"), w: 128)
  numbox(2, 594, 7, ("新的单倍体", "变形虫释放。"), w: 140)
  numbox(500, 548, 5, ("两个变形虫", "融合成合子。"), w: 134)
  numbox(2, 772, 6, ("合子生长并经历", "减数分裂和多轮", "有丝分裂。"), w: 228)
  numbox(734, 760, 2, ("成熟子实体", "释放孢子。"), w: 128)
  numbox(630, 784, 3, ("孢子", "萌发。"), w: 104)
  numbox(332, 746, 4, ("萌发形成", "变形虫，它们", "分裂产生更多", "个体细胞。"), w: 172)

  // ================= 各阶段图形 =================
  // ---- 右上：成熟子实体（菌柄 + 孢子囊）----
  // 基部
  curve(((786, 480), (800, 462), (836, 462), (852, 480), (830, 490), (806, 490)),
        fill: amo, stroke: st(amo-d, 1.4pt), close: true)
  draw.line(P(820, 464), P(818, 420), stroke: st(rgb("#d8b860"), 7pt))
  // 孢子囊（圆形颗粒团，带红褐斑）
  circle(816, 372, 26, fill: rgb("#f4e0b8"), stroke: st(amo-d, 1.6pt))
  for i in range(18) {
    let a = i * 2.399
    let rr = calc.sqrt(calc.rem(i * 0.618, 1.0))
    circle(816 + 20 * rr * calc.cos(a), 372 + 20 * rr * calc.sin(a), 2.6, fill: rgb("#b87a48"), stroke: none)
  }
  // 粉色 Meiosis 标签
  pinklab(732, 502, w: 120, h: 28, [减数分裂])
  // 照片 → 子实体弯箭头
  garrow(((800, 196), (806, 250), (824, 300)), (822, 318), (0.1, 1))
  // 子实体 → 孢子（向下）
  garrow(((840, 440), (856, 520), (820, 580)), (806, 596), (-0.5, 0.7))
  // 文字 phase

  // ---- 右下：孢子释放（阶段 2）----
  // 孢子囊破裂，孢子散出
  for (x, y, r) in ((776, 628, 5), (790, 640, 4.6), (764, 646, 4.6), (804, 618, 4.4), (778, 606, 4.4),
                    (748, 634, 4.2), (796, 660, 4.4), (760, 668, 4), (780, 678, 4.4), (820, 640, 4.2)) {
    circle(x, y, r, fill: rgb("#e8c890"), stroke: st(amo-d, 1.2pt))
  }
  // 底部柄残余
  curve(((750, 720), (766, 706), (806, 706), (822, 720), (800, 730), (768, 730)),
        fill: amo, stroke: st(amo-d, 1.4pt), close: true)
  draw.line(P(786, 706), P(784, 674), stroke: st(rgb("#d8b860"), 4pt))
  // 阶段 2 → 阶段 3：向右下到萌发
  garrow(((808, 734), (792, 756), (756, 770)), (742, 774), (-0.9, 0.4))

  // ---- 阶段 3：孢子萌发（右下偏中）----
  circle(716, 712, 12, fill: rgb("#e8c890"), stroke: st(amo-d, 1.4pt))
  // 萌发出的小变形虫（黄）
  let ga = range(18).map(i => {
    let t = i / 18 * 2 * calc.pi
    let r = 1 + 0.20 * calc.sin(3 * t + 0.4)
    (686 + 30 * r * calc.cos(t), 690 + 22 * r * calc.sin(t))
  })
  curve(ga, fill: amo, stroke: st(amo-d, 1.4pt), close: true)
  circle(680, 690, 6, fill: nucp, stroke: st(nucp-d, 1pt))
  txt(612, 642, [成熟], size: 7.6pt)
  txt(608, 658, [孢子], size: 7.6pt)
  txt(604, 674, [(n)], size: 7.6pt)
  // 指向下一阶段（←）
  garrow(((650, 700), (600, 704), (566, 706)), (550, 708), (-1, 0.1))

  // ---- 阶段 4：萌发形成的变形虫（中下）----
  amoeba(500, 700, r: 34)
  // 分裂中的第二个细胞（出芽）
  amoeba(446, 720, r: 22)
  txt(536, 652, [细胞核], size: 7.8pt)
  draw.line(P(546, 660), P(512, 684), stroke: st(ink, 1pt))
  // 阶段 4 → 阶段 5（向上）：提出箭头
  garrow(((470, 664), (452, 636), (462, 608)), (468, 596), (0.3, -0.9))

  // ---- 阶段 5：两个变形虫融合成合子（中部）----
  amoeba(448, 616, r: 26)
  amoeba(468, 664, r: 26)
  txt(352, 640, [融合], size: 8pt)
  // 指向生存合子（左下）的灰色箭头
  garrow(((420, 676), (386, 716), (342, 750)), (328, 762), (-0.7, 0.7))

  // ---- 阶段 6：合子（2n）----
  amoeba(270, 786, r: 30)
  txt(298, 806, [2n], size: 8pt)
  // 阶段 6 → 阶段 7（左上的粉色 Meiosis 框与释放）
  garrow(((244, 772), (206, 748), (176, 730)), (166, 726), (-0.9, -0.4))
  pinklab(102, 700, w: 112, h: 26, [减数分裂])
  // ---- 阶段 7：释放的新单倍体变形虫 ----
  garrow(((150, 690), (150, 668), (158, 650)), (162, 638), (0.2, -0.9))
  amoeba(170, 618, r: 20)
  for (x, y, r) in ((206, 634, 4.6), (214, 646, 4.2), (202, 652, 4.4), (220, 630, 4), (196, 624, 4)) {
    circle(x, y, r, fill: amo-l, stroke: st(amo-d, 1.1pt))
  }

  // ---- 阶段 8：聚集成团（中左）----
  garrow(((206, 594), (300, 540), (374, 496)), (386, 488), (0.6, -0.8))
  // 星团：中心小变形虫 + 放射状 14 个小个体
  for i in range(14) {
    let a = i * 360 / 14 * 1deg + 10deg
    let r0 = 24 + 6 * calc.sin(i * 1.7)
    if calc.rem(i, 2) == 0 { r0 = r0 + 24 }
    amoeba(412 + r0 * calc.cos(a), 436 + r0 * 0.8 * calc.sin(a), r: 12)
  }
  amoeba(412, 436, r: 16)

  // ---- 阶段 9：蛞蝓（slug）迁移（中上）----
  garrow(((420, 392), (446, 366), (468, 344)), (478, 336), (0.6, -0.8))
  let slug = ((480, 344), (494, 322), (522, 314), (556, 320), (580, 336), (588, 352),
              (566, 360), (534, 354), (504, 362), (486, 356))
  curve(slug, fill: rgb("#f0d870"), stroke: st(amo-d, 1.4pt), close: true)
  curve(((506, 340), (530, 328), (558, 330)), stroke: st(rgb("#f8ecb0"), 4pt))
  // 指向右侧子实体/原质团
  garrow(((596, 346), (646, 350), (694, 360)), (708, 362), (1, 0.2))

  // ---- 阶段 10：原质团 → 子实体（右上偏中）----
  let fb2 = ((662, 384), (682, 370), (708, 372), (724, 384), (750, 386), (756, 398), (730, 404),
             (702, 400), (680, 404), (664, 396))
  curve(fb2, fill: rgb("#f0d870"), stroke: st(amo-d, 1.4pt), close: true)
  // 两根长柄小孢子囊
  for (bx, tx, ty) in ((700, 692, 344), (726, 722, 336)) {
    draw.line(P(bx, 378), P(tx, ty + 14), stroke: st(rgb("#e0b850"), 6pt))
    circle(tx, ty, 13, fill: rgb("#f4e0a8"), stroke: st(amo-d, 1.4pt))
    circle(tx, ty, 5, fill: rgb("#e8a860"), stroke: st(amo-d, 0.8pt))
  }
  txt(676, 416, [原质团], size: 8.4pt)
  // 原质团 → 照片（向上弯箭头）
  garrow(((720, 366), (748, 260), (780, 210)), (786, 198), (0.5, -0.9))

  // ================= 中央 Fertilization 标签 =================
  pinklab(318, 548, w: 148, h: 28, [受精])
  // 受精框向上箭头 → 聚集体/发育
  garrow(((392, 540), (392, 516), (392, 494)), (392, 482), (0, -1))
  // 从阶段 7 向上指向 Fertilization 的弧箭头
  garrow(((186, 604), (236, 574), (290, 562)), (306, 560), (0.95, -0.3))
  // 从阶段 5 区域向上回到 Fertilization 的箭头
  garrow(((430, 592), (430, 582), (408, 576)), (398, 574), (-0.9, -0.3))
})
