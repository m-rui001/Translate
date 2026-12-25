// =====================================================================
// 图 4.4  蛙类皮肤壶菌（Batrachochytrium 类）生活史示意图
// 原图 1250 x 1207 px；坐标沿用原图像素（左上原点，y 向下）。
// 中央：叶上的树蛙；四角圆图：1 水中游动孢子；2 皮肤细胞内
// 孢子囊（早期）；3–4 皮肤细胞内成熟孢子囊（含游动孢子）与游动孢子释出。
// =====================================================================
#set page(width: 16cm, height: 15.45cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1207
#let u = 16cm / W
#let px = u
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, anchor: "center") = draw.content(P(x, y), text(size: size, body), anchor: anchor)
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
#let blob(pts, fill: none, stroke: 1.2pt + rgb("#333333"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1.2pt + rgb("#333333")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 皮肤细胞组织圆盘：粉白底色 + 六边形细胞网格 + 褐色细胞核
#let skin(cx, cy, r, rim: rgb("#4e6a8a")) = {
  circ(cx, cy, r, fill: rgb("#f6e4d8"), stroke: rim, sw: 5pt)
  let s = 46
  let hx = s * 1.732
  let hy = s * 1.5
  for row in range(-9, 10) {
    for col in range(-9, 10) {
      let x = cx + col * hx + (if calc.rem(row, 2) != 0 { hx / 2 } else { 0 })
      let y = cy + row * hy
      if calc.sqrt((x - cx) * (x - cx) + (y - cy) * (y - cy)) < r - 12 {
        let pts = ()
        for k in range(6) {
          let a = (k * 60 + 30) * calc.pi / 180
          pts.push((x + calc.cos(a) * s * 0.94, y + calc.sin(a) * s * 0.94))
        }
        blob(pts, fill: rgb("#f9ece2"), stroke: 1.8pt + rgb("#dba898"), n: 1)
        circ(x, y, 10, fill: rgb("#b88a70").transparentize(20%))
      }
    }
  }
}
// 树状假根（游动孢子囊基部的根状结构）
#let rhizoids(x, y, n: 5, len: 44, col: rgb("#b8a45e")) = {
  for k in range(n) {
    let a0 = (200 + k * 34) * calc.pi / 180
    let tx = x + calc.cos(a0) * len
    let ty = y - calc.sin(a0) * len
    curve(((x, y), (x + calc.cos(a0) * len * 0.4 + 6 * calc.sin(k * 1.4), y - calc.sin(a0) * len * 0.4), (tx, ty)), stroke: 2pt + col)
    draw.line(P(tx, ty), P(tx + 8 * calc.cos(a0 + 0.8), ty - 8 * calc.sin(a0 + 0.8)), stroke: 1.5pt + col)
    draw.line(P(tx, ty), P(tx - 9 * calc.cos(a0 - 0.6), ty - 9 * calc.sin(a0 - 0.6)), stroke: 1.5pt + col)
  }
}
// 游动孢子（金褐色椭圆 + 单根长鞭毛）
#let zoospore(cx, cy, rx, ry, ang, flen: 80, fang: 20deg) = {
  ell(cx, cy, rx, ry, fill: rgb("#c8a84e"), stroke: rgb("#6e5a22"), sw: 1.4pt, angle: ang)
  ell(cx - rx * 0.2, cy - ry * 0.25, rx * 0.45, ry * 0.4, fill: rgb("#e6d492"), stroke: none, angle: ang)
  let a = ang / 1deg * calc.pi / 180
  let bx = cx + calc.cos(a) * rx * 0.9
  let by = cy + calc.sin(a) * ry * 0.9
  let fa = (fang / 1deg + ang / 1deg) * calc.pi / 180
  curve(((bx, by), (bx + calc.cos(fa) * flen * 0.5 + 12, by - calc.sin(fa) * flen * 0.5), (bx + calc.cos(fa) * flen, by - calc.sin(fa) * flen)), stroke: 2pt + rgb("#7a6632"))
}

#context canvas({
  draw.rect((0pt, 0pt), (16cm, -15.45cm), fill: white, stroke: none)

  // ===================== 中央：叶上的树蛙 =====================
  // 蓝灰大圆（水体/湿润环境示意）
  circ(660, 690, 248, fill: rgb("#8fa8ae"), stroke: rgb("#6e8890"), sw: 2pt)
  for k in range(6) {
    let a = (20 + k * 58) * 1deg
    curve(((660 + calc.cos(a) * 160, 690 + calc.sin(a) * 150), (660 + calc.cos(a) * 196 + 12, 690 + calc.sin(a) * 176 - 8), (660 + calc.cos(a) * 228, 690 + calc.sin(a) * 208 + 4)), stroke: 3pt + rgb("#b8ccd0").transparentize(45%))
  }
  // 绿色叶片（斜向，自左上伸至右下）
  blob(((800, 470), (900, 392), (1040, 356), (1140, 394), (1096, 480), (990, 540), (884, 536)), fill: rgb("#8cc84a"), stroke: 1.8pt + rgb("#4e7a22"))
  blob(((530, 340), (600, 352), (622, 420), (596, 484), (532, 462), (506, 400)), fill: rgb("#8cc84a"), stroke: 1.8pt + rgb("#4e7a22"))
  // 叶柄/茎（竖直浅绿带，位于蛙体后方）
  blob(((470, 360), (506, 350), (488, 700), (462, 1200), (418, 1200), (452, 700)), fill: rgb("#a8d06a"), stroke: 1.8pt + rgb("#4e7a22"))
  // 蛙体（橙红色，背朝上，头朝右上）
  // 后肢（左下方折叠）
  blob(((440, 610), (520, 580), (600, 610), (620, 668), (560, 700), (470, 684), (426, 650)), fill: rgb("#e0643a"), stroke: 2pt + rgb("#7a2e14"))
  // 前肢（右下方）
  blob(((620, 600), (680, 540), (740, 548), (770, 600), (730, 640), (690, 620), (640, 664), (596, 648)), fill: rgb("#e0643a"), stroke: 2pt + rgb("#7a2e14"))
  // 躯干（自左下向右上斜置）
  blob(((420, 590), (470, 500), (560, 430), (650, 372), (720, 344), (790, 342), (850, 372), (874, 414), (840, 462), (790, 500), (740, 530), (680, 556), (600, 588), (520, 608)), fill: rgb("#e0643a"), stroke: 2.2pt + rgb("#7a2e14"))
  // 头/吻部（右上，绿色上缘）
  blob(((700, 352), (780, 336), (850, 350), (880, 386), (872, 414), (840, 420), (790, 398), (740, 386)), fill: rgb("#e0643a"), stroke: 2.2pt + rgb("#7a2e14"))
  // 背部绿色纵带（沿背中线至尾端）
  blob(((842, 430), (800, 450), (740, 482), (660, 520), (590, 552), (548, 566), (560, 580), (600, 568), (676, 534), (750, 496), (816, 460), (850, 444)), fill: rgb("#9ac84e"), stroke: 1.6pt + rgb("#3e6a1e"))
  // 头部绿色带（眼后至背）
  blob(((790, 340), (850, 340), (892, 360), (906, 388), (890, 400), (858, 372), (800, 356)), fill: rgb("#8cc84a"), stroke: 1.4pt + rgb("#3e6a1e"))
  // 眼（右上）
  circ(858, 404, 17, fill: rgb("#d8d0b8"), stroke: rgb("#3a2e1e"), sw: 1.6pt)
  circ(858, 404, 10, fill: rgb("#3a3226"))
  circ(854, 400, 3.4, fill: white)
  // 鼻孔
  circ(894, 390, 3, fill: rgb("#7a2e14"))
  // 前足趾
  for p in ((690, 624, 720, 660), (704, 616, 748, 640), (716, 608, 758, 620)) {
    curve(((p.at(0), p.at(1)), ((p.at(0) + p.at(2)) / 2 + 2, (p.at(1) + p.at(3)) / 2 + 4), (p.at(2), p.at(3))), stroke: 7pt + rgb("#e0643a"))
  }
  // 后足趾
  for p in ((590, 690, 610, 720), (570, 694, 580, 726), (548, 694, 548, 722)) {
    curve(((p.at(0), p.at(1)), ((p.at(0) + p.at(2)) / 2 + 2, (p.at(1) + p.at(3)) / 2 + 3), (p.at(2), p.at(3))), stroke: 7pt + rgb("#e0643a"))
  }
  // 大腿上的蓝色标示圈与引线 → 第 2 期圆图
  circ(468, 590, 30, fill: none, stroke: rgb("#3e5e8a"), sw: 3.4pt)
  draw.line(P(452, 566), P(310, 436), stroke: 2.8pt + rgb("#3e5e8a"))

  // ===================== 第 2 期：皮肤内早期孢子囊（左上圆图） =====================
  T(42, 34, [2], size: 13pt)
  skin(232, 290, 205)
  // 两个金褐色梨形孢子囊（早期，无内部球形孢子）
  blob(((168, 306), (190, 282), (224, 288), (246, 310), (236, 340), (200, 350), (172, 334)), fill: rgb("#c8a84e"), stroke: 1.8pt + rgb("#6e5a22"))
  blob(((214, 218), (238, 172), (280, 152), (322, 166), (342, 198), (324, 240), (278, 258), (236, 248)), fill: rgb("#c8a84e"), stroke: 1.8pt + rgb("#6e5a22"))
  ell(254, 200, 14, 22, fill: rgb("#e6d492"), stroke: none, angle: -30deg)
  ell(196, 312, 10, 16, fill: rgb("#e6d492"), stroke: none, angle: 20deg)
  // 基部假根
  rhizoids(212, 346, n: 4, len: 54)
  rhizoids(300, 246, n: 5, len: 62)

  // ===================== 第 3–4 期：成熟孢子囊与释出（右上圆图） =====================
  T(856, 36, [3–4], size: 13pt)
  skin(1030, 318, 208)
  // 成熟孢子囊 1（圆形，内含浅色小球）
  blob(((1000, 170), (1034, 160), (1062, 176), (1072, 208), (1056, 232), (1020, 236), (996, 216), (988, 190)), fill: rgb("#d2b04e"), stroke: 1.8pt + rgb("#6e5a22"))
  for p in ((1012, 186, 7), (1038, 178, 8), (1050, 204, 7), (1026, 214, 9), (1006, 206, 5)) {
    circ(p.at(0), p.at(1), p.at(2), fill: rgb("#e8d48c"), stroke: rgb("#7a6632"), sw: 1pt)
  }
  rhizoids(1014, 230, n: 5, len: 50)
  // 成熟孢子囊 2（梨形，内含大量深色游动孢子小体）
  blob(((1030, 292), (1060, 260), (1104, 248), (1146, 262), (1164, 300), (1156, 344), (1120, 376), (1072, 380), (1036, 352)), fill: rgb("#c8a84e"), stroke: 1.8pt + rgb("#6e5a22"))
  for row in range(4) {
    for col in range(3) {
      circ(1056 + col * 30 + (if calc.rem(row, 2) != 0 { 12 } else { 0 }), 292 + row * 22, 9, fill: rgb("#7a6632"), stroke: rgb("#4e4018"), sw: 1pt)
    }
  }
  rhizoids(1128, 368, n: 4, len: 48)
  // 小黑色箭头（指向缺口/释出方向）
  draw.line(P(1006, 432), P(1020, 424), P(1020, 440), close: true, fill: rgb("#1e1e1e"), stroke: none)
  // 释出的游动孢子（圆图下方，带鞭毛）
  zoospore(1092, 508, 17, 21, 80deg, flen: 72, fang: 70deg)

  // ===================== 第 1 期：水中游动孢子（左下圆图） =====================
  T(268, 842, [1], size: 13pt)
  circ(430, 1002, 190, fill: rgb("#9fb6bd"), stroke: rgb("#b8ccd0"), sw: 1.5pt)
  for k in range(6) {
    let a = (18 + k * 58) * 1deg
    curve(((430 + calc.cos(a) * 100, 1002 + calc.sin(a) * 100), (430 + calc.cos(a) * 130 + 12, 1002 + calc.sin(a) * 130 - 8), (430 + calc.cos(a) * 160, 1002 + calc.sin(a) * 160 + 4)), stroke: 3pt + rgb("#c4d6da").transparentize(35%))
  }
  zoospore(348, 942, 42, 26, 12deg, flen: 86, fang: 34deg)
  zoospore(530, 904, 22, 14, 30deg, flen: 44, fang: 80deg)
  zoospore(470, 1094, 48, 30, 6deg, flen: 96, fang: 18deg)

  // ===================== 游离游动孢子（右下，放大） =====================
  zoospore(906, 920, 62, 42, -22deg, flen: 250, fang: -44deg)

  // ===================== 蓝绿色循环箭头 =====================
  let teal = rgb("#6ab4ae")
  // 顶部：2 → 3–4
  curve(((500, 112), (560, 86), (620, 84), (668, 102)), stroke: 5pt + teal)
  draw.line(P(668, 102), P(634, 100), P(650, 128), close: true, fill: teal, stroke: none)
  // 右侧：3–4 → 1（向下）
  curve(((1152, 560), (1162, 630), (1152, 700), (1126, 748)), stroke: 5pt + teal)
  draw.line(P(1126, 748), P(1156, 724), P(1124, 708), close: true, fill: teal, stroke: none)
  // 左侧：1 → 2（向上）
  curve(((66, 720), (58, 660), (66, 600), (92, 552)), stroke: 5pt + teal)
  draw.line(P(92, 552), P(62, 576), P(94, 592), close: true, fill: teal, stroke: none)
})
