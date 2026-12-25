// 图 3.6 case-1 与 case-2 的原子应变/晶体旋转分布及晶格缺陷示意
// 原图 967×509 px；按像素坐标（左上原点、y 向下）量取重绘。
// 版式：左列两个滑移系小图与剪切角 γ=0.2；(a)(b) 原子应变灰度图（含滑移系标记、双向箭头、文字）；
//       (c)(d) 晶体旋转灰度图（含白色虚线选区与 θ_ave 文字、色标 |θ|）；(e)(f) 晶格网格与向错/位错符号。
// 灰度照片类子图为示意近似（保留形状、位置、标注）。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let u = W / 967
#let P(x, y) = (x * u, -y * u)
#let px(k) = k * u * 1cm

#let ink = rgb("#111111")
#let grayline = rgb("#8c8c8c")

#set page(width: W * 1cm, height: 509 * u * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 9pt, lang: "zh", region: "cn")

#let seg(a, b, w: 1pt, c: ink, dash: none) = {
  if dash == none {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: c, thickness: w))
  } else {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: c, thickness: w, dash: dash))
  }
}
#let poly(pts, w: 1pt, c: ink, fill: none, closed: false) = {
  draw.line(..pts.map(q => P(q.at(0), q.at(1))), close: closed, fill: fill, stroke: (paint: c, thickness: w))
}
#let ahead(tip, dir, len, hw, c: ink) = {
  let n = calc.sqrt(dir.at(0) * dir.at(0) + dir.at(1) * dir.at(1))
  let ux = dir.at(0) / n
  let uy = dir.at(1) / n
  let bx = tip.at(0) - ux * len
  let by = tip.at(1) - uy * len
  let qx = -uy * hw
  let qy = ux * hw
  poly(((tip.at(0), tip.at(1)), (bx - qx, by - qy), (bx + qx, by + qy)), w: 0.4pt, c: c, fill: c, closed: true)
}
#let arrow(a, b, w: px(4), head: 12, hw: 6, c: ink) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let n = calc.sqrt(dx * dx + dy * dy)
  seg(a, (b.at(0) - dx / n * head * 0.8, b.at(1) - dy / n * head * 0.8), w: w, c: c)
  ahead(b, (dx, dy), head, hw, c: c)
}
// 黑色向错符号（白描边）：T 形（bar 在上、stem 向下）或倒 T（stem 在上、bar 在下）
// 参数：竖杆顶端 (x, y0)、底端 y1；bar 半宽 hb；白边宽 ow
#let tsym(x, y0, y1, hb: 9, ow: 0.9, c: ink) = {
  // 先画白色粗轮廓，再画黑色
  seg((x, y0), (x, y1), w: px(6) + (2 * ow) * 1pt, c: white)
  seg((x - hb, y1), (x + hb, y1), w: px(6) + (2 * ow) * 1pt, c: white)
  seg((x, y0), (x, y1), w: px(6), c: c)
  seg((x - hb, y1), (x + hb, y1), w: px(6), c: c)
}
// 灰阶纹理块：基础灰度 + 若干深/浅色多边形，示意显微组织
#let micro(x0, y0, x1, y1, base, patches) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: base, stroke: none)
  for p in patches {
    let (pts, col) = p
    poly(pts, w: 0.2pt, c: col, fill: col, closed: true)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(967, 509), fill: white, stroke: none)

  // ==================== 左列：两个滑移系小图 ====================
  // ---------- 小图 1（case-1）----------
  draw.rect(P(14, 31), P(163, 185), fill: white, stroke: (paint: ink, thickness: px(3.2)))
  // 原子（缩小的 case-1 排布）
  for c in ((73, 65), (97, 66), (57, 90), (122, 91), (74, 126), (98, 128), (85, 97)) {
    draw.circle(P(c.at(0), c.at(1)), radius: px(5.2), fill: rgb("#3d3d3d"), stroke: (paint: ink, thickness: 0.6pt))
  }
  for c in ((85, 79), (80, 107), (105, 107)) {
    draw.circle(P(c.at(0), c.at(1)), radius: px(5.2), fill: rgb("#c8c8c8"), stroke: (paint: rgb("#555555"), thickness: 0.6pt))
  }
  // 灰细箭头（滑移方向）
  arrow((64, 142), (76, 112), w: px(1.4), head: 6, hw: 2.4, c: rgb("#666666"))
  arrow((72, 143), (82, 115), w: px(1.4), head: 6, hw: 2.4, c: rgb("#666666"))
  arrow((82, 142), (89, 117), w: px(1.4), head: 6, hw: 2.4, c: rgb("#666666"))
  // 粗箭头（iii 水平向右、i 右上、ii 右下）
  arrow((60, 86), (132, 86), w: px(2.6), head: 9, hw: 4, c: ink)
  arrow((81, 130), (127, 52), w: px(2.6), head: 9, hw: 4, c: ink)
  arrow((70, 62), (112, 130), w: px(2.6), head: 9, hw: 4, c: ink)
  draw.content(P(52, 86), anchor: "east", text(size: 9pt)[iii])
  draw.content(P(131, 46), text(size: 9pt)[i])
  draw.content(P(110, 142), text(size: 9pt)[ii])
  draw.content(P(67, 154), text(font: "Arial", size: 6.5pt)[滑移系])
  draw.content(P(91, 168), text(font: "Arial", size: 10pt)[情况 1])

  // γ = 0.2 的剪切角三角形（小图 1 右侧）
  poly(((219, 92), (219, 150), (237, 150)), w: px(2), c: ink, closed: true)
  draw.content(P(195, 176), text(font: "Arial", size: 9pt)[γ = 0.2])

  // ---------- 小图 2（case-2）----------
  draw.rect(P(13, 272), P(162, 428), fill: white, stroke: (paint: ink, thickness: px(3.2)))
  for c in ((78, 297), (52, 321), (119, 320), (85, 345), (63, 361), (120, 360), (80, 385)) {
    draw.circle(P(c.at(0), c.at(1)), radius: px(5.2), fill: rgb("#3d3d3d"), stroke: (paint: ink, thickness: 0.6pt))
  }
  for c in ((63, 308), (102, 336), (97, 362)) {
    draw.circle(P(c.at(0), c.at(1)), radius: px(5.2), fill: rgb("#c8c8c8"), stroke: (paint: rgb("#555555"), thickness: 0.6pt))
  }
  arrow((48, 398), (64, 372), w: px(1.4), head: 6, hw: 2.4, c: rgb("#666666"))
  arrow((58, 400), (70, 376), w: px(1.4), head: 6, hw: 2.4, c: rgb("#666666"))
  arrow((70, 399), (78, 378), w: px(1.4), head: 6, hw: 2.4, c: rgb("#666666"))
  // 粗箭头：III 竖直向下、II 右上、I 左上
  arrow((85, 290), (85, 370), w: px(2.6), head: 9, hw: 4, c: ink)
  arrow((40, 363), (105, 302), w: px(2.6), head: 9, hw: 4, c: ink)
  arrow((108, 360), (48, 318), w: px(2.6), head: 9, hw: 4, c: ink)
  draw.content(P(85, 278), text(size: 9pt)[III])
  draw.content(P(34, 340), anchor: "east", text(size: 9pt)[II])
  draw.content(P(112, 362), text(size: 9pt)[I])
  draw.content(P(80, 398), text(font: "Arial", size: 6.5pt)[滑移系])
  draw.content(P(88, 411), text(font: "Arial", size: 10pt)[情况 2])

  // ==================== (a) 原子应变（case-1） ====================
  // 灰度显微图（示意）：中等灰底 + 深色斑块/条带 + 浅色划痕
  let a-patches = (
    (((222, 32), (300, 32), (280, 80), (245, 95), (222, 70)), rgb("#6e6e6e")),
    (((300, 32), (400, 32), (420, 70), (360, 105), (310, 80)), rgb("#7f7f7f")),
    (((222, 150), (280, 130), (330, 170), (300, 230), (240, 253), (222, 220)), rgb("#6a6a6a")),
    (((300, 180), (400, 150), (445, 190), (445, 253), (320, 253)), rgb("#737373")),
    (((245, 180), (300, 140), (345, 190), (300, 253), (250, 253)), rgb("#3c3c3c")),   // 深色滑移带
    (((330, 100), (380, 60), (415, 95), (370, 140)), rgb("#4a4a4a")),
    (((395, 200), (445, 170), (445, 253), (400, 253)), rgb("#565656")),
  )
  micro(222, 32, 445, 253, rgb("#9a9a9a"), a-patches)
  // 浅色细划痕
  for (a, b, cc) in (((235, 60), (290, 45), "#bcbcbc"), ((350, 200), (420, 150), "#b4b4b4"), ((255, 220), (300, 190), "#b0b0b0")) {
    seg(a, b, w: px(1.6), c: rgb(cc))
  }
  // 标签 (a) 与“原子应变”标题
  draw.rect(P(203, 22), P(236, 52), fill: white, stroke: none)
  draw.content(P(208, 26), anchor: "north-west", text(size: 12pt)[(a)])
  draw.content(P(318, 17), text(font: "Arial", size: 8pt)[原子应变])
  // 黑色 T 形标记（白描边）+ 水平双向白箭头 + 文字
  tsym(332.5, 118, 142, hb: 17, ow: 0.9)
  arrow((303, 144), (393, 144), w: px(4.2), head: 13, hw: 7, c: white)
  ahead((303, 144), (-1, 0), 13, 7, c: white)
  draw.content(P(353, 162), text(font: "Arial", size: 7.5pt, weight: "bold", fill: black, stroke: 1.2pt + white)[滑移系 iii])

  // ==================== (b) 原子应变（case-2） ====================
  let b-patches = (
    (((222, 277), (300, 277), (290, 330), (250, 350), (222, 330)), rgb("#676767")),
    (((300, 277), (445, 277), (445, 340), (380, 360), (330, 320)), rgb("#7c7c7c")),
    (((222, 380), (280, 350), (330, 400), (300, 450), (222, 460)), rgb("#5e5e5e")),
    (((300, 420), (380, 380), (430, 420), (445, 460), (330, 502), (290, 480)), rgb("#6f6f6f")),
    (((240, 400), (300, 360), (335, 420), (280, 470), (235, 450)), rgb("#3a3a3a")),
    (((360, 300), (415, 290), (430, 330), (385, 350)), rgb("#515151")),
  )
  micro(222, 277, 445, 502, rgb("#969696"), b-patches)
  for (a, b, cc) in (((240, 310), (290, 290), "#b8b8b8"), ((380, 450), (430, 420), "#b0b0b0"), ((250, 480), (300, 450), "#acacac")) {
    seg(a, b, w: px(1.6), c: rgb(cc))
  }
  draw.content(P(222, 284), anchor: "north-west", text(size: 12pt)[(b)])
  draw.content(P(318, 258), text(font: "Arial", size: 8pt)[原子应变])
  // 黑色 T 形标记（顺时针转 90°：竖杆在右、横杆向左）+ 竖直双向白箭头 + 文字
  // 绘制：竖向粗条（白边）+ 自其向左伸出的横向短杆
  let tpoly(pts) = {
    poly(pts, w: px(6), c: white, closed: true)
    poly(pts, w: px(5), c: ink, closed: true)
  }
  // 白描边矩形与黑矩形
  draw.rect(P(268, 330), P(282, 362), fill: white, stroke: none)
  draw.rect(P(262, 337), P(274, 357), fill: white, stroke: none)
  draw.rect(P(270, 333), P(279, 360), fill: ink, stroke: none)
  draw.rect(P(250, 341), P(270, 351), fill: ink, stroke: none)
  draw.rect(P(264, 337), P(274, 356), fill: white, stroke: none)
  draw.rect(P(266, 338), P(276, 355), fill: ink, stroke: none)
  arrow((296, 338), (296, 392), w: px(4.2), head: 13, hw: 7, c: white)
  ahead((296, 338), (0, -1), 13, 7, c: white)
  draw.content(P(358, 431), text(font: "Arial", size: 7.5pt, weight: "bold", fill: black, stroke: 1.2pt + white)[滑移系 III])

  // ==================== (c) 晶体旋转（case-1） ====================
  let c-patches = (
    (((492, 32), (540, 32), (520, 120), (492, 130)), rgb("#4a4a4a")),
    (((560, 32), (640, 32), (650, 90), (590, 110), (545, 80)), rgb("#b8b8b8")),
    (((640, 32), (672, 32), (672, 110), (650, 95)), rgb("#6c6c6c")),
    (((520, 130), (600, 110), (640, 160), (620, 200), (540, 195)), rgb("#6f6f6f")),
    (((540, 160), (590, 140), (610, 180), (560, 210)), rgb("#3f3f3f")),
    (((600, 190), (672, 170), (672, 253), (610, 253)), rgb("#7a7a7a")),
  )
  micro(492, 32, 672, 253, rgb("#a6a6a6"), c-patches)
  draw.rect(P(660, 32), P(672, 195), fill: rgb("#242424"), stroke: none)   // 右侧黑条带
  draw.rect(P(492, 215), P(545, 253), fill: rgb("#2b2b2b"), stroke: none)  // 左下暗块
  poly(((655, 190), (700, 200), (700, 253), (655, 253)), fill: rgb("#1f1f1f"), c: rgb("#1f1f1f"), closed: true, w: 0.1pt)
  draw.rect(P(478, 28), P(514, 64), fill: white, stroke: none)
  draw.content(P(496, 46), text(size: 12pt)[(c)])
  draw.content(P(576, 19), text(font: "Arial", size: 8pt)[晶体转动])
  // 白色虚线选区与 θ_ave 文字
  draw.rect(P(505, 124), P(672, 197), fill: none, stroke: (paint: white, thickness: px(3), dash: (5pt, 3.5pt)))
  draw.content(P(585, 160), text(size: 8.5pt, style: "italic", fill: white)[θ#text(size: 6pt, style: "normal", baseline: -1.6pt)[ave]=5.0°])
  // 比例文字
  draw.content(P(516, 240), text(font: "Arial", size: 7.5pt)[1.5 pt])

  // ==================== (d) 晶体旋转（case-2） ====================
  let d-patches = (
    (((492, 277), (540, 277), (530, 350), (492, 360)), rgb("#555555")),
    (((560, 277), (640, 277), (650, 330), (580, 350), (545, 320)), rgb("#b2b2b2")),
    (((520, 360), (610, 340), (650, 400), (620, 450), (540, 440)), rgb("#6b6b6b")),
    (((560, 400), (620, 380), (640, 430), (590, 460)), rgb("#3c3c3c")),
    (((600, 440), (672, 420), (672, 499), (610, 499)), rgb("#787878")),
  )
  micro(492, 277, 672, 499, rgb("#a2a2a2"), d-patches)
  draw.rect(P(660, 277), P(672, 440), fill: rgb("#242424"), stroke: none)
  draw.rect(P(492, 460), P(545, 499), fill: rgb("#2b2b2b"), stroke: none)
  poly(((655, 435), (700, 445), (700, 499), (655, 499)), fill: rgb("#1f1f1f"), c: rgb("#1f1f1f"), closed: true, w: 0.1pt)
  draw.rect(P(478, 272), P(514, 308), fill: white, stroke: none)
  draw.content(P(496, 291), text(size: 12pt)[(d)])
  draw.content(P(576, 258), text(font: "Arial", size: 8pt)[晶体转动])
  draw.rect(P(505, 352), P(672, 432), fill: none, stroke: (paint: white, thickness: px(3), dash: (5pt, 3.5pt)))
  draw.content(P(585, 392), text(size: 8.5pt, style: "italic", fill: white)[θ#text(size: 6pt, style: "normal", baseline: -1.6pt)[ave]=6.9°])
  draw.content(P(516, 486), text(font: "Arial", size: 7.5pt)[1.5 pt])

  // ==================== 色标 |θ| ====================
  // 由深到浅的灰度圆点列（示意连续色标）
  for k in range(30) {
    let yy = 42 + k * 6.2
    let f = k / 29
    let v = 26 + f * 210
    let col = rgb(v / 255 * 100%, v / 255 * 100%, v / 255 * 100%)
    draw.circle(P(726, yy), radius: px(6.3), fill: col, stroke: none)
  }
  draw.content(P(725, 18), text(font: "Arial", size: 7pt)[10°])
  draw.content(P(724, 244), text(font: "Arial", size: 7pt)[0°])
  draw.content(P(772, 128), text(size: 10pt)[$|theta|$])

  // ==================== (e) 晶格网格（完整） ====================
  // 外轮廓（中心线）
  let e-out = ((770, 33), (937, 33), (937, 126), (955, 180), (955, 237), (789, 237), (789, 186), (770, 124))
  // 晶格：竖向 9 条，横向 11 条（细灰线）
  for xx in (789.5, 807, 825.5, 844, 863, 881.5, 900.5, 919, 937.5) {
    seg((xx, 33), (xx, 237), w: px(1.4), c: grayline)
  }
  for yy in (53, 70.5, 89, 106.5, 125, 142.5, 162.5, 181, 200, 219) {
    seg((770, yy), (938, yy), w: px(1.4), c: grayline)
  }
  // 外框粗线
  poly(e-out, w: px(3.4), c: ink, closed: true)
  // 向错/位错符号与箭头
  tsym(782, 130, 146, hb: 9, ow: 0)                 // ⊥（竖杆在上，底横杆）
  // T 形（横杆在上 y=126，竖杆向下到 137）
  seg((896, 126.5), (906, 126.5), w: px(5), c: ink)
  seg((901, 126.5), (901, 137), w: px(5), c: ink)
  arrow((838, 119.5), (895, 119.5), w: px(4), head: 10, hw: 5, c: ink)
  arrow((807, 155), (765, 155), w: px(4), head: 10, hw: 5, c: ink)
  seg((914, 158), (930, 158), w: px(5), c: ink)
  seg((922, 158), (922, 170), w: px(5), c: ink)
  tsym(787, 166, 187, hb: 9, ow: 0)
  arrow((813, 188), (771, 188), w: px(4), head: 10, hw: 5, c: ink)
  draw.content(P(758, 47), text(size: 12pt)[(e)])

  // ==================== (f) 晶格网格（含剪切带） ====================
  let f-out = ((771, 277), (938.5, 277), (938.5, 368), (957, 425), (957, 499), (789, 499), (789, 430), (771, 360))
  // 上部正规格（y 277..365）
  for xx in (789.5, 807, 825.5, 844, 863, 881.5, 900.5, 919, 937.5) {
    seg((xx, 277), (xx, 365), w: px(1.4), c: grayline)
  }
  for yy in (296.5, 315, 332.5, 350) {
    seg((771, yy), (938.5, yy), w: px(1.4), c: grayline)
  }
  // 剪切带（y 365..425）：竖向线向右下倾斜、横向线向右下倾斜（斜切网格）
  for xx in (789.5, 807, 825.5, 844, 863, 881.5, 900.5, 919, 937.5) {
    seg((xx, 365), (xx + 18, 425), w: px(1.4), c: grayline)
  }
  for k in (1, 2, 3) {
    let yL = 365 + 14 * k
    let xL = 771 + 18 * (yL - 365) / 60
    let xR = 938.5 + 18 * (yL + 46 - 365) / 60
    seg((xL, yL), (xR, yL + 46), w: px(1.4), c: grayline)
  }
  // 下部正规格（y 425..499），整体右移 18
  for xx in (807.5, 825.5, 843.5, 862, 881.5, 900.5, 919, 937.5, 955) {
    seg((xx, 425), (xx, 499), w: px(1.4), c: grayline)
  }
  for yy in (443.5, 463.5, 481) {
    seg((789, yy), (957, yy), w: px(1.4), c: grayline)
  }
  // 外框粗线
  poly(f-out, w: px(3.4), c: ink, closed: true)
  // 剪切带上下两排“竖杆+左向短杆”符号（⊥ 旋转 90°，示意向错/位错墙）
  // 上排（沿 y=365）
  for xx in (791, 814, 840, 862, 884, 906, 928, 940) {
    seg((xx, 356), (xx, 374), w: px(6), c: ink)
    seg((xx - 11, 365), (xx, 365), w: px(6), c: ink)
  }
  // 下排（沿 y=425）
  for xx in (791, 813, 839, 862, 885, 907, 930, 952) {
    seg((xx, 416), (xx, 434), w: px(6), c: ink)
    seg((xx - 11, 425), (xx, 425), w: px(6), c: ink)
  }
  draw.content(P(758, 292), text(size: 12pt)[(f)])
})
