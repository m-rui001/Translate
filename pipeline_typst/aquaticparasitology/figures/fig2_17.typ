// =====================================================================
// 图 2.17  隐孢子虫（Cryptosporidium）传播途径信息图
// 原图 1500 x 2356 px；绘图坐标采用 998 x 1568 的等比工作坐标
// （与原图纵横比完全一致，y 向下）；全部为扁平卡通矢量绘制。
// =====================================================================
#set page(width: 14cm, height: 21.997cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 998
#let H = 1568
#let u = 14cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 8.5pt, fill: black, bold: false, italic: false, anchor: "center", ang: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" }, style: if italic { "italic" } else { "normal" }, rotate(ang, reflow: true, body)), anchor: anchor)
#let TL(x, y, body, size: 8.5pt, bold: false) = draw.content(
  P(x, y), text(size: size, weight: if bold { "bold" } else { "regular" }, body), anchor: "west")
#let circ(x, y, r, fill: none, stroke: none, sw: 0.9pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 0.9pt, angle: 0deg) = draw.circle(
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
// 平涂色块（黑描边）
#let blob(pts, fill: none, stroke: 1.6pt + rgb("#1c1c1c"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
// 折线填充
#let poly(pts, fill: none, stroke: 1.6pt + rgb("#1c1c1c")) = draw.line(
  ..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
// 曲线
#let curve(pts, stroke: 1.4pt + rgb("#1c1c1c")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)
// 直线
#let line(x1, y1, x2, y2, stroke: 1.6pt + rgb("#1c1c1c")) = draw.line(P(x1, y1), P(x2, y2), stroke: stroke)

// 黑边实心箭头（三角形头）
#let arrow(pts, w: 2.2pt, head: 12) = {
  let sm = smooth(pts, closed: false, n: 10)
  draw.line(..sm.map(p => P(p.at(0), p.at(1))), stroke: w + rgb("#1c1c1c"))
  let e = sm.last()
  let b = sm.at(sm.len() - 3)
  let a = calc.atan2(e.at(1) - b.at(1), e.at(0) - b.at(0))
  let p1 = (e.at(0) - calc.cos(a - 0.42rad) * head, e.at(1) - calc.sin(a - 0.42rad) * head)
  let p2 = (e.at(0) - calc.cos(a + 0.42rad) * head, e.at(1) - calc.sin(a + 0.42rad) * head)
  let tip = (e.at(0) + calc.cos(a) * head * 0.35, e.at(1) + calc.sin(a) * head * 0.35)
  draw.line(P(tip.at(0), tip.at(1)), P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), close: true, fill: rgb("#1c1c1c"), stroke: w + rgb("#1c1c1c"))
}
// 虚线箭头
#let darrow(pts, w: 2pt, head: 12) = {
  let sm = smooth(pts, closed: false, n: 10)
  draw.line(..sm.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#1c1c1c"), thickness: w, dash: (4pt, 4pt)))
  let e = sm.last()
  let b = sm.at(sm.len() - 3)
  let a = calc.atan2(e.at(1) - b.at(1), e.at(0) - b.at(0))
  let p1 = (e.at(0) - calc.cos(a - 0.42rad) * head, e.at(1) - calc.sin(a - 0.42rad) * head)
  let p2 = (e.at(0) - calc.cos(a + 0.42rad) * head, e.at(1) - calc.sin(a + 0.42rad) * head)
  let tip = (e.at(0) + calc.cos(a) * head * 0.35, e.at(1) + calc.sin(a) * head * 0.35)
  draw.line(P(tip.at(0), tip.at(1)), P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), close: true, fill: rgb("#1c1c1c"), stroke: w + rgb("#1c1c1c"))
}

// 隐孢子虫卵囊图标：3 个青绿色小圆（一大两小，白边深青轮廓）
#let oocysts(x, y, sc: 1.0) = {
  for q in ((0, 0, 8), (-12, 10, 6.5), (12, 12, 6.5)) {
    circ(x + q.at(0) * sc, y + q.at(1) * sc, q.at(2) * sc, fill: rgb("#a8ddd4"), stroke: rgb("#1c6a64"), sw: 1.2pt)
    circ(x + q.at(0) * sc - 2 * sc, y + q.at(1) * sc - 2 * sc, q.at(2) * 0.38 * sc, fill: rgb("#e6f6f2"))
  }
}
// 水中卵囊图标：波浪线 + 3 个青色圆
#let water-oocysts(x, y, sc: 1.0) = {
  for k in range(3) {
    let yy = y + k * 6 * sc
    curve(((x - 30 * sc, yy), (x - 18 * sc, yy - 4 * sc), (x - 6 * sc, yy), (x + 6 * sc, yy + 4 * sc), (x + 18 * sc, yy), (x + 30 * sc, yy - 4 * sc), (x + 38 * sc, yy)), stroke: 1.4pt + rgb("#2a6a9a"))
  }
  oocysts(x + 2 * sc, y - 4 * sc, sc: sc)
}

// 站立人物：头 + 发型 + 躯干 + 双臂 + 双腿 + 鞋 + 面部
#let person(x, y, top: rgb("#e05a55"), pants: rgb("#4a4a7a"), shoe: rgb("#f0c05a"), hair: rgb("#1e1e1e"), flip: false, sick: false, hand-hip: true) = {
  let dir = if flip { -1 } else { 1 }
  // 腿（两条）
  blob(((x - 34, y + 180), (x - 26, y + 188), (x - 21, y + 246), (x - 32, y + 296), (x - 62, y + 296), (x - 54, y + 246), (x - 50, y + 190)), fill: pants, stroke: 1.6pt + rgb("#1c1c1c"))
  blob(((x + 6, y + 184), (x + 26, y + 184), (x + 34, y + 240), (x + 40, y + 294), (x + 10, y + 296), (x + 4, y + 240)), fill: pants, stroke: 1.6pt + rgb("#1c1c1c"))
  // 鞋
  blob(((x - 64, y + 294), (x - 30, y + 294), (x - 26, y + 308), (x - 70, y + 310), (x - 76, y + 302)), fill: shoe, stroke: 1.6pt + rgb("#1c1c1c"))
  blob(((x + 8, y + 294), (x + 42, y + 294), (x + 50, y + 306), (x + 10, y + 310), (x + 4, y + 304)), fill: shoe, stroke: 1.6pt + rgb("#1c1c1c"))
  // 手臂（后侧，伸出）
  blob(((x + dir * 20, y + 54), (x + dir * 70, y + 40), (x + dir * 96, y + 6), (x + dir * 108, y + 14), (x + dir * 76, y + 62), (x + dir * 26, y + 86)), fill: top, stroke: 1.6pt + rgb("#1c1c1c"))
  circ(x + dir * 102, y + 6, 9, fill: rgb("#f2d4c2"), stroke: rgb("#1c1c1c"), sw: 1.4pt)
  // 躯干（梯形/椭圆上衣）
  blob(((x - 32, y + 38), (x - 10, y + 24), (x + 24, y + 24), (x + 38, y + 46), (x + 30, y + 130), (x + 4, y + 144), (x - 26, y + 136), (x - 40, y + 122), (x - 36, y + 76)), fill: top, stroke: 1.6pt + rgb("#1c1c1c"))
  // 另一只手臂（叉腰）
  let hx = x - dir * 66
  let hy = if hand-hip { y + 120 } else { y + 96 }
  blob(((x - dir * 26, y + 46), (x - dir * 54, y + 70), (hx - dir * 10, hy - 16), (hx, hy + 2), (x - dir * 40, y + 104), (x - dir * 16, y + 82)), fill: top, stroke: 1.6pt + rgb("#1c1c1c"))
  circ(hx, hy + 2, 8, fill: rgb("#f2d4c2"), stroke: rgb("#1c1c1c"), sw: 1.4pt)
  // 颈部
  ell(x + 2, y + 22, 12, 14, fill: rgb("#f2d4c2"), stroke: rgb("#1c1c1c"), sw: 1.4pt)
  // 头（脸）
  ell(x + 3, y - 10, 27, 32, fill: rgb("#f2d4c2"), stroke: rgb("#1c1c1c"), sw: 1.6pt)
  // 头发（顶部 + 后侧，可选发髻）
  blob(((x - 26, y - 8), (x - 24, y - 34), (x - 4, y - 48), (x + 26, y - 44), (x + 36, y - 22), (x + 30, y - 2), (x + 24, y - 20), (x + 6, y - 28), (x - 12, y - 22), (x - 22, y - 4)), fill: hair, stroke: 1.6pt + rgb("#1c1c1c"))
  circ(x - 8, y - 48, 12, fill: hair, stroke: rgb("#1c1c1c"), sw: 1.4pt)
  // 眼睛与嘴
  circ(x - 4, y - 10, 2.6, fill: rgb("#1c1c1c"))
  circ(x + 14, y - 10, 2.6, fill: rgb("#1c1c1c"))
  if sick {
    curve(((x - 2, y + 10), (x + 5, y + 4), (x + 12, y + 10), (x + 18, y + 6)), stroke: 1.6pt + rgb("#1c1c1c"))
    circ(x + 4, y + 2, 5, fill: rgb("#6ab88e"), stroke: none)
    circ(x + 16, y + 10, 4, fill: rgb("#6ab88e"), stroke: none)
  } else {
    curve(((x - 2, y + 6), (x + 5, y + 12), (x + 14, y + 6)), stroke: 1.6pt + rgb("#1c1c1c"))
  }
}

#context canvas({
  draw.rect((0pt, 0pt), (14cm, -21.997cm), fill: white, stroke: none)

  // 常用颜色
  let teal = rgb("#4fb8b2")
  let red = rgb("#e05a55")
  let yellow = rgb("#f0c05a")
  let navy = rgb("#4a4a7a")
  let cream = rgb("#f5e8c8")
  let pink = rgb("#f2b8b0")
  let skin = rgb("#f2d4c2")
  let ol = 1.6pt + rgb("#1c1c1c")

  // ===================== 顶部：农场动物群 =====================
  // --- 大牛（左中，白底青斑）---
  // 腿
  for lx in (120, 150, 232, 262) {
    blob(((lx, 262), (lx + 18, 262), (lx + 16, 340), (lx - 2, 340)), fill: rgb("#f4f4f0"), stroke: ol)
  }
  // 身体
  blob(((96, 196), (128, 170), (196, 162), (258, 168), (292, 190), (300, 236), (284, 272), (240, 282), (180, 280), (128, 274), (102, 250)), fill: rgb("#f4f4f0"), stroke: ol)
  // 青色斑块
  blob(((118, 204), (156, 192), (170, 222), (150, 248), (120, 240)), fill: teal, stroke: none)
  blob(((204, 190), (242, 180), (254, 206), (232, 224), (206, 214)), fill: teal, stroke: none)
  // 尾巴
  curve(((98, 208), (78, 214), (64, 246), (68, 270)), stroke: 3pt + rgb("#1c1c1c"))
  // 头（朝前偏右，长脸）
  blob(((278, 128), (300, 112), (336, 112), (358, 132), (362, 176), (352, 210), (322, 224), (296, 214), (282, 180)), fill: rgb("#f4f4f0"), stroke: ol)
  // 角
  curve(((296, 114), (288, 96), (298, 82)), stroke: 3pt + rgb("#1c1c1c"))
  curve(((344, 112), (352, 94), (344, 80)), stroke: 3pt + rgb("#1c1c1c"))
  // 耳
  ell(282, 138, 12, 6, fill: rgb("#f4f4f0"), stroke: ol, angle: -30deg)
  ell(364, 138, 12, 6, fill: rgb("#f4f4f0"), stroke: ol, angle: 20deg)
  // 眼睛与鼻吻（青色）
  circ(306, 158, 5, fill: rgb("#1c1c1c"))
  circ(338, 156, 5, fill: rgb("#1c1c1c"))
  blob(((304, 186), (324, 178), (344, 186), (346, 208), (324, 218), (304, 208)), fill: teal, stroke: ol)
  circ(316, 198, 3, fill: rgb("#1c1c1c"))
  circ(332, 198, 3, fill: rgb("#1c1c1c"))

  // --- 小牛（左前，白底青斑，大眼）---
  blob(((90, 310), (100, 294), (130, 290), (162, 294), (176, 310), (172, 340), (140, 348), (102, 342)), fill: rgb("#f4f4f0"), stroke: ol)
  blob(((108, 310), (128, 304), (136, 322), (118, 332)), fill: teal, stroke: none)
  blob(((168, 326), (184, 326), (186, 346), (172, 348)), fill: pink, stroke: ol)
  for lx in (108, 136) { blob(((lx, 338), (lx + 14, 338), (lx + 12, 368), (lx, 368)), fill: rgb("#f4f4f0"), stroke: ol) }
  blob(((88, 278), (92, 260), (112, 252), (136, 258), (142, 278), (132, 298), (108, 302), (92, 294)), fill: rgb("#f4f4f0"), stroke: ol)
  blob(((112, 264), (134, 266), (142, 280), (130, 292), (112, 290)), fill: teal, stroke: none)
  circ(104, 274, 7, fill: rgb("#f4f4f0"), stroke: ol, sw: 1.2pt)
  circ(104, 274, 3, fill: rgb("#1c1c1c"))
  curve(((100, 262), (92, 252), (84, 256)), stroke: 2.4pt + rgb("#1c1c1c"))
  curve(((122, 262), (130, 250), (140, 254)), stroke: 2.4pt + rgb("#1c1c1c"))
  ell(96, 282, 5, 9, fill: pink, stroke: ol)
  circ(126, 288, 3, fill: rgb("#1c1c1c"))

  // --- 绵羊（后方，云朵状白毛）---
  blob(((420, 192), (428, 166), (452, 154), (478, 148), (504, 152), (522, 166), (530, 188), (522, 214), (500, 228), (470, 232), (444, 224), (424, 210)), fill: rgb("#f4f4f0"), stroke: ol)
  for p in ((438, 178), (456, 164), (480, 158), (502, 166), (516, 184), (510, 206), (486, 216), (458, 214), (440, 202)) {
    circ(p.at(0), p.at(1), 12, fill: rgb("#f4f4f0"), stroke: 1.2pt + rgb("#1c1c1c"))
  }
  ell(466, 200, 26, 30, fill: rgb("#c8d8dc"), stroke: ol)
  circ(456, 194, 4, fill: rgb("#1c1c1c"))
  circ(478, 194, 4, fill: rgb("#1c1c1c"))
  curve(((462, 210), (468, 214), (474, 210)), stroke: 1.6pt + rgb("#1c1c1c"))
  ell(440, 176, 7, 12, fill: rgb("#c8d8dc"), stroke: ol, angle: -40deg)

  // --- 山羊（中，白底青斑，角 + 须）---
  for lx in (312, 340, 424, 452) {
    blob(((lx, 302), (lx + 14, 302), (lx + 12, 358), (lx, 358)), fill: rgb("#f4f4f0"), stroke: ol)
  }
  blob(((300, 240), (322, 222), (384, 214), (440, 224), (470, 248), (478, 286), (456, 312), (402, 320), (344, 318), (312, 300), (298, 268)), fill: rgb("#f4f4f0"), stroke: ol)
  blob(((332, 246), (368, 234), (388, 256), (366, 278), (336, 270)), fill: teal, stroke: none)
  // 头
  blob(((360, 212), (376, 190), (404, 184), (424, 200), (428, 232), (414, 254), (390, 258), (370, 246)), fill: rgb("#f4f4f0"), stroke: ol)
  // 角
  curve(((376, 190), (366, 166), (388, 148), (410, 156)), stroke: 3pt + rgb("#1c1c1c"))
  // 眼、须
  circ(384, 214, 4.5, fill: rgb("#1c1c1c"))
  circ(410, 214, 4.5, fill: rgb("#1c1c1c"))
  blob(((388, 246), (402, 246), (404, 272), (394, 278), (386, 266)), fill: teal, stroke: ol)
  // 尾巴
  curve(((472, 244), (486, 234), (492, 252)), stroke: 3pt + rgb("#1c1c1c"))

  // --- 小羊（前方，白色蓬毛）---
  blob(((388, 300), (398, 282), (430, 274), (462, 280), (486, 298), (490, 330), (472, 348), (430, 352), (398, 342)), fill: rgb("#f4f4f0"), stroke: ol)
  blob(((392, 300), (398, 322), (414, 336), (398, 334), (386, 316)), fill: teal, stroke: none)
  for lx in (410, 436, 462) { blob(((lx, 344), (lx + 14, 344), (lx + 12, 380), (lx, 380)), fill: rgb("#f4f4f0"), stroke: ol) }
  blob(((440, 286), (442, 262), (460, 252), (482, 256), (496, 274), (492, 298), (474, 308), (452, 302)), fill: rgb("#f4f4f0"), stroke: ol)
  circ(460, 274, 4, fill: rgb("#1c1c1c"))
  circ(480, 272, 4, fill: rgb("#1c1c1c"))
  blob(((456, 288), (472, 286), (472, 300), (462, 302)), fill: pink, stroke: ol)
  ell(440, 264, 8, 5, fill: rgb("#f4f4f0"), stroke: ol, angle: -30deg)

  // --- 第二只山羊（右前，白色，青须，角）---
  for lx in (536, 562, 594, 620) {
    blob(((lx, 330), (lx + 14, 330), (lx + 12, 388), (lx, 388)), fill: rgb("#f4f4f0"), stroke: ol)
  }
  blob(((520, 280), (546, 258), (596, 250), (636, 262), (652, 288), (648, 324), (622, 344), (578, 350), (540, 342), (520, 316)), fill: rgb("#f4f4f0"), stroke: ol)
  blob(((540, 286), (566, 274), (584, 292), (568, 312), (544, 306)), fill: teal, stroke: none)
  blob(((570, 250), (584, 228), (608, 222), (626, 238), (628, 268), (614, 286), (590, 288), (574, 276)), fill: rgb("#f4f4f0"), stroke: ol)
  curve(((584, 228), (576, 204), (596, 188), (616, 194)), stroke: 3pt + rgb("#1c1c1c"))
  circ(590, 250, 4.5, fill: rgb("#1c1c1c"))
  circ(612, 250, 4.5, fill: rgb("#1c1c1c"))
  blob(((590, 278), (604, 278), (606, 302), (596, 308), (588, 296)), fill: teal, stroke: ol)

  // --- 狗（左前，白底青斑）---
  blob(((160, 318), (176, 306), (214, 304), (244, 312), (256, 332), (250, 358), (222, 366), (182, 362), (162, 346)), fill: rgb("#f4f4f0"), stroke: ol)
  blob(((182, 322), (206, 316), (214, 332), (196, 344), (180, 338)), fill: teal, stroke: none)
  for lx in (176, 198, 228, 244) { blob(((lx, 356), (lx + 12, 356), (lx + 10, 384), (lx, 384)), fill: rgb("#f4f4f0"), stroke: ol) }
  blob(((148, 292), (154, 276), (176, 270), (194, 278), (198, 300), (190, 318), (168, 320), (152, 310)), fill: rgb("#f4f4f0"), stroke: ol)
  ell(142, 292, 8, 14, fill: teal, stroke: ol, angle: -24deg)
  circ(158, 292, 9, fill: rgb("#f4f4f0"), stroke: ol, sw: 1.2pt)
  circ(158, 292, 4, fill: rgb("#1c1c1c"))
  circ(184, 292, 3, fill: rgb("#1c1c1c"))
  curve(((168, 308), (176, 312), (184, 306)), stroke: 1.6pt + rgb("#1c1c1c"))
  curve(((250, 322), (268, 306), (272, 322)), stroke: 3pt + rgb("#1c1c1c"))

  // --- 两个人（右上）---
  person(672, 78, top: red, pants: navy, shoe: yellow, hand-hip: true)
  person(820, 74, top: yellow, pants: teal, shoe: red, flip: false, hand-hip: true)

  // ===================== 顶部文字 =====================
  T(238, 410, [卵囊被动物和], size: 9pt, bold: true)
  T(238, 430, [人摄入], size: 9pt, bold: true)
  TL(462, 460, [卵囊随粪便排出，存在于], size: 9pt, bold: true)
  TL(462, 480, [粪浆、粪肥和废水中], size: 9pt, bold: true)

  // ===================== 箭头（顶部→中部） =====================
  arrow(((128, 446), (84, 600), (44, 800), (44, 1020), (76, 1006)), w: 2.4pt, head: 14)
  arrow(((236, 450), (232, 560), (232, 660), (226, 680)), w: 2.4pt, head: 14)
  arrow(((350, 640), (360, 600), (356, 540), (352, 462)), w: 2.4pt, head: 14)
  arrow(((502, 470), (522, 580), (508, 660), (484, 700)), w: 2.4pt, head: 14)
  arrow(((818, 462), (862, 560), (874, 660), (876, 760)), w: 2.4pt, head: 14)
  // 顶部到下方的大弧线（左侧）
  // 卵囊小图标
  oocysts(294, 506, sc: 1.1)
  oocysts(446, 534, sc: 1.1)
  oocysts(902, 526, sc: 1.1)

  // ===================== 中部：土壤/作物/水 =====================
  // --- 草/作物地（左，x 160..396）---
  draw.rect(P(164, 709), P(398, 726), fill: rgb("#e8a89a"), stroke: ol)
  draw.rect(P(164, 688), P(398, 710), fill: rgb("#8a5a3c"), stroke: ol)
  // 草叶（青绿细长叶 + 粉色穗）
  for k in range(22) {
    let x = 172 + k * 10.4
    let h = 40 + calc.rem(k * 37, 24)
    curve(((x, 690), (x + 4, 690 - h * 0.5), (x + 10, 690 - h)), stroke: 2pt + rgb("#5a9a8a"))
    if calc.rem(k, 3) == 0 {
      ell(x + 10, 690 - h, 3.6, 9, fill: rgb("#e8a8b8"), stroke: rgb("#a86a7a"), sw: 0.8pt, angle: 20deg)
    }
  }
  // --- 蔬菜地（中，x 414..652）---
  draw.rect(P(414, 710), P(652, 726), fill: rgb("#e8a89a"), stroke: ol)
  draw.rect(P(414, 688), P(652, 710), fill: rgb("#8a5a3c"), stroke: ol)
  // 一排蔬菜：生菜/西兰花（青绿簇）+ 胡萝卜（橙色）
  for cx in (438, 604, 630) {
    draw.line(P(cx, 692), P(cx, 668), stroke: 2.4pt + rgb("#4a9a7a"))
    for a in (-50deg, -20deg, 10deg, 40deg) {
      ell(cx + calc.cos(a - 90deg) * 15, 660 + calc.sin(a - 90deg) * 10, 14, 7, fill: rgb("#4fb8a8"), stroke: rgb("#1c6a64"), sw: 1pt, angle: a)
    }
  }
  for cx in (486, 512, 548, 572) {
    // 胡萝卜
    blob(((cx - 9, 664), (cx + 9, 664), (cx + 3, 706), (cx, 712), (cx - 3, 706)), fill: rgb("#f08a3c"), stroke: ol)
    for a in (-30deg, 0deg, 30deg) {
      curve(((cx, 664), (cx + calc.sin(a) * 18, 664 - calc.cos(a) * 24 - 4)), stroke: 2pt + rgb("#3c9a6c"))
    }
  }
  // --- 水（右，x 676..922）---
  draw.rect(P(678, 694), P(922, 718), fill: rgb("#3c5a8a"), stroke: ol)
  draw.rect(P(678, 674), P(922, 696), fill: rgb("#5a8ab8"), stroke: ol)
  // 波浪纹
  for row in range(3) {
    for k in range(7) {
      let x = 692 + k * 32 + calc.rem(row, 2) * 12
      let y = 682 + row * 13
      curve(((x, y), (x + 6, y - 4), (x + 12, y), (x + 18, y + 4), (x + 24, y)), stroke: 1.6pt + rgb("#f2f6fa"))
    }
  }
  // 水上方波纹与水中卵囊图标
  curve(((690, 610), (706, 596), (722, 610), (738, 624), (754, 610)), stroke: 2pt + rgb("#2a6a9a"))
  water-oocysts(734, 600, sc: 1.05)
  curve(((668, 616), (690, 600), (704, 616), (724, 630)), stroke: 2pt + rgb("#2a6a9a"))
  arrow(((650, 640), (676, 632), (700, 620), (712, 612)), w: 2.2pt, head: 12)

  // 中部文字
  TL(152, 738, [被卵囊污染的土壤、水、蔬菜和作物], size: 8pt, bold: true)
  T(500, 738, [ ], size: 9pt)

  // ===================== 左中：未清洗的水果蔬菜 =====================
  oocysts(30, 800, sc: 1.1)
  oocysts(506, 782, sc: 1.1)
  T(176, 874, [卵囊存在于], size: 9pt, bold: true)
  T(176, 894, [未清洗的水果], size: 9pt, bold: true)
  T(176, 914, [和蔬菜上], size: 9pt, bold: true)
  // 箭头：土壤 → 水果
  arrow(((290, 734), (286, 780), (282, 810), (276, 830)), w: 2.2pt, head: 12)
  // 水果：梨 + 草莓 + 葡萄/叶
  // 叶子（青绿）
  blob(((252, 962), (272, 940), (306, 936), (334, 950), (348, 974), (332, 998), (300, 1004), (268, 992)), fill: rgb("#3caaa2"), stroke: ol)
  for k in range(5) { curve(((270 + k * 12, 1000), (284 + k * 10, 972), (304 + k * 8, 950)), stroke: 1.4pt + rgb("#1c6a64")) }
  // 梨（黄褐）
  blob(((318, 880), (334, 862), (356, 858), (372, 872), (382, 900), (392, 940), (388, 986), (368, 1010), (340, 1014), (316, 998), (304, 966), (306, 918)), fill: rgb("#e8c88a"), stroke: ol)
  curve(((346, 858), (350, 842), (360, 834)), stroke: 3pt + rgb("#5a3c1c"))
  ell(364, 850, 16, 8, fill: rgb("#5a9a52"), stroke: ol, angle: -20deg)
  // 草莓（红）
  blob(((330, 1000), (372, 982), (416, 994), (436, 1024), (420, 1066), (388, 1092), (354, 1090), (330, 1052)), fill: red, stroke: ol)
  for k in range(12) {
    let x = 346 + calc.rem(k * 13, 68)
    let y = 1008 + calc.rem(k * 17, 66)
    draw.line(P(x, y), P(x + 4, y + 5), stroke: 1.4pt + rgb("#1c1c1c"))
  }
  blob(((340, 998), (356, 976), (384, 970), (408, 978), (424, 996), (392, 1006), (362, 1002)), fill: rgb("#3caaa2"), stroke: ol)

  // ===================== 右中：清洗产品（生菜袋）/ 贝类 =====================
  // 循环符号
  curve(((596, 782), (586, 800), (596, 818), (612, 814)), stroke: 3pt + rgb("#1c1c1c"))
  curve(((632, 792), (640, 774), (630, 758), (614, 760)), stroke: 3pt + rgb("#1c1c1c"))
  water-oocysts(732, 786, sc: 0.95)
  // 袋子（生菜）
  draw.rect(P(596, 850), P(668, 950), fill: rgb("#e8dcc2"), stroke: ol)
  draw.rect(P(596, 850), P(668, 878), fill: teal, stroke: ol)
  // 袋内生菜
  blob(((608, 910), (614, 884), (634, 876), (654, 886), (660, 912), (650, 934), (628, 940), (610, 930)), fill: rgb("#4fb8a2"), stroke: ol)
  curve(((622, 930), (630, 904), (642, 886)), stroke: 1.4pt + rgb("#1c6a64"))
  curve(((636, 934), (640, 908), (650, 892)), stroke: 1.4pt + rgb("#1c6a64"))
  draw.rect(P(596, 930), P(668, 950), fill: teal, stroke: ol)
  T(630, 940, [生菜], size: 6.5pt, bold: true, fill: white)
  T(742, 900, [清洗后], size: 9pt, bold: true)
  T(742, 920, [产品中的], size: 9pt, bold: true)
  T(742, 940, [卵囊], size: 9pt, bold: true)
  // 箭头：土壤→生菜袋
  arrow(((516, 736), (530, 790), (560, 836), (588, 866)), w: 2.2pt, head: 12)
  // 箭头：水→生菜袋（从上方弯入）
  arrow(((830, 736), (806, 770), (760, 806), (704, 822)), w: 2.2pt, head: 12)

  // --- 贝类（右侧，x 848..990, y 1030..1170）---
  water-oocysts(928, 880, sc: 0.95)
  // 外壳（深蓝紫，层叠波纹）
  blob(((852, 1080), (866, 1042), (906, 1022), (952, 1028), (986, 1054), (994, 1094), (980, 1132), (944, 1158), (896, 1158), (862, 1136)), fill: rgb("#4a4a7a"), stroke: ol)
  blob(((870, 1074), (886, 1048), (922, 1036), (956, 1046), (976, 1072), (978, 1104), (960, 1132), (924, 1146), (890, 1140), (872, 1112)), fill: rgb("#6a6a9a"), stroke: 1.4pt + rgb("#1c1c1c"))
  curve(((886, 1056), (922, 1048), (952, 1058), (966, 1080)), stroke: 2pt + rgb("#2a2a4a"))
  curve(((878, 1076), (914, 1070), (946, 1080), (960, 1100)), stroke: 2pt + rgb("#2a2a4a"))
  curve(((880, 1098), (914, 1094), (942, 1102), (954, 1120)), stroke: 2pt + rgb("#2a2a4a"))
  // 贝肉（橙黄）
  blob(((884, 1090), (900, 1068), (930, 1062), (954, 1076), (958, 1104), (942, 1128), (912, 1134), (890, 1120)), fill: rgb("#f0b85a"), stroke: ol)
  // 箭头：水 → 贝类
  arrow(((856, 736), (888, 830), (886, 950), (874, 1050)), w: 2.2pt, head: 14)
  arrow(((936, 736), (930, 820), (916, 900), (900, 960)), w: 2.2pt, head: 12)
  T(910, 1192, [贝类中的], size: 9pt, bold: true)
  T(910, 1212, [卵囊], size: 9pt, bold: true)

  // ===================== 左下：肉类 / 乳制品 =====================
  // 牛奶瓶
  blob(((128, 1056), (136, 1052), (152, 1052), (160, 1058), (174, 1076), (180, 1090), (180, 1180), (150, 1192), (122, 1180), (122, 1090), (126, 1074)), fill: rgb("#f4f4f0"), stroke: ol)
  ell(144, 1052, 16, 7, fill: teal, stroke: ol)
  ell(148, 1084, 6, 9, fill: rgb("#c8d8dc"), stroke: ol)
  // 酸奶杯
  blob(((174, 1100), (196, 1102), (204, 1108), (216, 1168), (200, 1180), (176, 1178), (166, 1160), (164, 1120)), fill: rgb("#bfe8e2"), stroke: ol)
  ell(188, 1104, 28, 9, fill: teal, stroke: ol)
  circ(190, 1136, 12, fill: rgb("#f4f4f0"), stroke: ol)
  // 奶酪（黄色楔形）
  poly(((100, 1180), (176, 1146), (222, 1160), (146, 1198)), fill: yellow, stroke: ol)
  poly(((100, 1180), (146, 1198), (146, 1232), (100, 1212)), fill: rgb("#e0a83c"), stroke: ol)
  poly(((146, 1198), (222, 1160), (222, 1196), (146, 1232)), fill: rgb("#f0c05a"), stroke: ol)
  circ(120, 1196, 5, fill: rgb("#e0a83c"), stroke: ol, sw: 1pt)
  circ(170, 1182, 4, fill: rgb("#e0a83c"), stroke: ol, sw: 1pt)
  circ(190, 1208, 5, fill: rgb("#e0a83c"), stroke: ol, sw: 1pt)
  // 肉/火腿（粉红）
  blob(((216, 1124), (254, 1104), (294, 1112), (310, 1140), (312, 1184), (288, 1208), (246, 1212), (218, 1192)), fill: pink, stroke: ol)
  blob(((226, 1138), (252, 1122), (282, 1128), (292, 1154), (292, 1180), (270, 1192), (240, 1190), (224, 1170)), fill: rgb("#e88a8a"), stroke: none)
  // 水滴/汁液小滴
  blob(((318, 1214), (326, 1204), (334, 1216), (328, 1232), (318, 1228)), fill: pink, stroke: ol)
  T(150, 1252, [生肉、未巴氏消毒], size: 9pt, bold: true)
  T(150, 1272, [牛奶和乳制品], size: 9pt, bold: true)
  T(150, 1292, [上的卵囊], size: 9pt, bold: true)
  // 箭头：土壤文字 → 乳制品/水果
  arrow(((506, 736), (486, 800), (428, 880), (360, 946)), w: 2.2pt, head: 12)

  // ===================== 底部：患病的一对伴侣 =====================
  person(552, 1068, top: red, pants: navy, shoe: yellow, hand-hip: true, sick: true)
  person(680, 1060, top: yellow, pants: teal, shoe: red, hand-hip: true, sick: true)
  // 两人之间手臂（搭肩/扶臂）
  blob(((622, 1178), (646, 1192), (676, 1196), (684, 1212), (650, 1212), (616, 1196)), fill: yellow, stroke: ol)
  oocysts(250, 1036, sc: 1.1)
  oocysts(436, 1262, sc: 1.1)
  // 箭头：水果 → 人
  arrow(((432, 1096), (472, 1114), (506, 1132), (532, 1146)), w: 2.2pt, head: 12)
  // 箭头：乳制品 → 人
  arrow(((400, 1298), (470, 1322), (530, 1340), (580, 1350)), w: 2.2pt, head: 12)
  // 箭头：贝类 → 人（虚线）
  darrow(((962, 1216), (908, 1248), (846, 1276), (754, 1288)), w: 2pt, head: 12)
  // 箭头：水 → 贝类右侧已有；水 → 清洗产品已有
  // 水到贝类的第二支已有

  // ===================== 底部图例框 =====================
  draw.rect(P(14, 1482), P(984, 1554), fill: none, stroke: 2pt + rgb("#1c1c1c"))
  T(62, 1518, [图例], size: 10pt, bold: true)
  T(276, 1518, [_Cryptosporidium_ 卵囊], size: 9.5pt, italic: false)
  oocysts(430, 1514, sc: 1.15)
  draw.line(P(524, 1492), P(524, 1544), stroke: 2pt + rgb("#1c1c1c"))
  T(682, 1518, [水中的 _Cryptosporidium_ 卵囊], size: 9.5pt, italic: false)
  water-oocysts(936, 1512, sc: 1.1)
})
