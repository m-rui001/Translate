// =====================================================================
// 图 11.85 —— 亚述王（萨尔贡二世？）浮雕残块的拼合复原图与照片
// 原图：figures/fig_11.85.jpg（586×382）
// 说明：左侧三张照片：上＝part I（头冠/面部残块），左下＝Part III（袍服残块），
//       右下＝Part II（窄长残块）；中部为石碑正/侧面（side–front–side）拼合线图，
//       标出各残块（Fr. 1 Col. I A / Fr. 1 Col. III A / Fr. 3 Col. II B /
//       Fr. 3 Col. I B / Fr. 2 / Fr. 2 Col. III B）与三处 missing（缺失）区域；
//       右侧为修复后浮雕石碑的整幅照片（灰色石面 + 浅浮雕人物）。
//       照片与线描以灰阶/矢量线稿示意近似重绘，文字与布局照原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 586
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 5.6pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let stone = rgb("#8d8d8d")
#let stone-d = rgb("#555555")
#let stone-l = rgb("#c9c9c9")

// 点在多边形内（射线法）——用于在轮廓内均匀撒点模拟石面/照片颗粒
#let inside(pt, poly) = {
  let (x, y) = pt
  let c = false
  let n = poly.len()
  for i in range(n) {
    let (x1, y1) = poly.at(i)
    let (x2, y2) = poly.at(calc.rem(i + 1, n))
    if ((y1 > y) != (y2 > y)) and (x < (x2 - x1) * (y - y1) / (y2 - y1) + x1) {
      c = not c
    }
  }
  c
}

// 内部颗粒（照片/石面质感），保持确定性伪随机
#let speckle(poly, n, seed, col, r: 0.55) = {
  let st = 7 + seed * 977
  let xs = poly.map(p => p.at(0))
  let ys = poly.map(p => p.at(1))
  let x0 = calc.min(..xs); let x1 = calc.max(..xs)
  let y0 = calc.min(..ys); let y1 = calc.max(..ys)
  let k = 0
  let guard = 0
  while k < n and guard < n * 12 {
    guard += 1
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fx = st / 2147483
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fy = st / 2147483
    let pt = (x0 + fx * (x1 - x0), y0 + fy * (y1 - y0))
    if inside(pt, poly) {
      draw.circle(P(pt.at(0), pt.at(1)), radius: r * L, fill: col, stroke: none)
      k += 1
    }
  }
}

// 多边形填充（像素坐标）
#let poly(pts, fill: none, stroke: none, th: 0.7pt) = {
  let q = pts.map(p => P(p.at(0), p.at(1)))
  draw.line(close: true, ..q, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
}

// 照片残块：多边形 + 灰阶填充 + 颗粒 + 若干高光/阴影折线（示意石面）
#let shard(pts, seed, base: stone, hi: stone-l, dark: stone-d, n: 140) = {
  poly(pts, fill: base, stroke: ink, th: 0.6pt)
  speckle(pts, n, seed, rgb("#6a6a6a"), r: 0.5)
  speckle(pts, n / 2, seed + 11, rgb("#bdbdbd"), r: 0.45)
  // 顶部/左缘高光与右缘阴影（用短折线示意）
  let xs = pts.map(p => p.at(0)); let ys = pts.map(p => p.at(1))
  let x0 = calc.min(..xs); let x1 = calc.max(..xs)
  let y0 = calc.min(..ys); let y1 = calc.max(..ys)
  draw.line(P(x0 + 2, y0 + 4), P(x1 - 4, y0 + 3), stroke: (paint: hi, thickness: 1.2pt))
  draw.line(P(x1 - 2, y0 + 8), P(x1 - 1, y1 - 6), stroke: (paint: dark, thickness: 1.0pt))
}

// 石碑残块上的浅浮雕线描（示意）：脸/冠/胡须/衣纹
#let fragment-lines() = {
  // 由调用方在各残块内单独绘制
}

// 石碑整幅照片上的浅浮雕国王（白线示意，按原照片姿态：朝左、高冠、长须、举杯、斜杖、长袍、迈步）
#let relief-king(ox, oy, s, col, th: 1.1pt) = {
  let pt(x, y) = P(ox + x * s, oy + y * s)
  let ln(..pts, th: th, close: false, fill: none) = {
    let q = ()
    for i in range(0, pts.len(), step: 2) { q.push(pt(pts.at(i), pts.at(i + 1))) }
    draw.line(close: close, ..q, fill: fill, stroke: (paint: col, thickness: th))
  }
  // 高冠
  ln(60, 70, 84, 22, 104, 12, 122, 24, 132, 62, 128, 78, 66, 80, close: true)
  ln(70, 78, 88, 26); ln(84, 78, 98, 22); ln(100, 78, 110, 24); ln(114, 78, 122, 34)
  ln(64, 80, 130, 78, th: th * 1.2)
  // 面部侧影
  ln(66, 82, 58, 88, 56, 96, 62, 100, 58, 108, 64, 113, 62, 122, 72, 128)
  ln(64, 92, 74, 90, th: th * 0.8)
  // 长须
  ln(70, 124, 66, 146, 70, 168, 82, 182, 100, 186, 116, 180, 126, 164, 128, 142, 120, 122, 106, 116, 94, 122, 84, 118, close: true)
  for i in range(4) { ln(74 + i * 6, 130, 76 + i * 6, 150, 84 + i * 6, 170, th: th * 0.6) }
  // 上举右臂与杯
  ln(56, 126, 40, 150, 30, 150, 32, 130, 42, 112, 52, 106)
  ln(52, 106, 44, 98, 36, 100, 36, 110, 44, 116)
  ln(24, 78, 42, 76, 44, 88, 38, 98, 28, 96, close: true)
  // 躯干长袍
  ln(60, 120, 44, 134, 34, 148, 30, 200, 34, 260, 42, 300, 56, 312, 84, 316, 112, 312, 128, 300, 136, 250, 136, 190, 130, 142, 116, 126)
  // 左臂与斜杖
  ln(120, 130, 122, 160, 112, 188, 92, 200, 78, 196, 78, 184, 92, 180, 100, 164, 106, 144)
  ln(142, 126, 78, 300, th: th * 1.6)
  // 腰带与斜披带
  ln(38, 196, 134, 190, th: th * 1.1); ln(38, 204, 134, 198, th: th * 0.8)
  ln(128, 136, 46, 262, th: th * 0.8); ln(136, 140, 54, 264, th: th * 0.8)
  // 竖褶
  for i in range(5) { ln(48 + i * 8, 216, 44 + i * 8, 294, th: th * 0.55) }
  // 迈步双足
  ln(48, 314, 42, 326, 24, 334, 14, 334, 14, 326, 26, 322, 36, 314, close: true)
  ln(94, 314, 96, 326, 90, 338, 74, 340, 74, 332, 84, 326, 84, 314, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧三张照片 =================
  // 上：part I（头冠与面部残块，竖长形，上宽下窄）
  shard(((49, 14), (114, 12), (113, 96), (104, 155), (86, 160), (66, 156), (52, 120), (47, 60)), 1, base: rgb("#9c9c9c"), n: 260)
  // 头部/胡须线描示意（冠 + 侧脸 + 长须，与石碑人物一致）
  // 冠（斜顶梯形 + 竖纹 + 冠带）
  draw.line(P(58, 76), P(64, 56), P(96, 54), P(104, 72), P(102, 80), P(60, 82), close: true, fill: rgb("#3a3a3a"), stroke: (paint: ink, thickness: 0.7pt))
  for i in range(4) {
    draw.line(P(66 + i * 9, 62), P(64 + i * 9, 78), stroke: (paint: rgb("#d8d8d8"), thickness: 0.45pt))
  }
  // 面部侧影（朝左）：额、鼻、唇、下颌
  draw.line(P(68, 82), P(60, 88), P(58, 96), P(64, 100), P(60, 106), P(66, 110), P(64, 118), P(74, 124), stroke: (paint: ink, thickness: 0.65pt))
  draw.line(P(66, 90), P(76, 88), stroke: (paint: ink, thickness: 0.5pt))
  draw.circle(P(70, 94), radius: 1.2 * L, fill: ink, stroke: none)
  // 长须（外轮廓 + 斜排须纹）
  draw.line(P(72, 122), P(68, 140), P(76, 154), P(90, 158), P(102, 148), P(106, 130), P(100, 118), P(88, 122), P(80, 118), close: true, stroke: (paint: ink, thickness: 0.65pt))
  for i in range(5) {
    draw.line(P(74 + i * 5, 126 + i * 2), P(72 + i * 6, 146 + i * 2), stroke: (paint: ink, thickness: 0.5pt))
  }
  // 肩线（残块下缘）
  draw.line(P(56, 150), P(70, 144), P(96, 146), P(110, 154), stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(82, 173), [part I], anchor: "center")

  // 左下：Part III（袍服残块，不规则四边形）
  shard(((8, 212), (84, 206), (88, 300), (80, 338), (36, 342), (10, 330)), 2, base: rgb("#777777"), n: 300)
  draw.line(P(34, 214), P(30, 300), P(34, 338), stroke: (paint: rgb("#d8d8d8"), thickness: 0.9pt))
  draw.line(P(40, 216), P(38, 300), P(42, 336), stroke: (paint: rgb("#4a4a4a"), thickness: 0.8pt))
  for i in range(5) {
    draw.line(P(46 + i * 7, 230 + i * 6), P(50 + i * 7, 280 + i * 5), stroke: (paint: rgb("#b0b0b0"), thickness: 0.5pt))
  }
  draw.content(P(48, 353), [Part III], anchor: "center")

  // 右下：Part II（窄长残块）
  shard(((124, 226), (150, 220), (174, 232), (176, 300), (162, 334), (140, 328), (126, 300)), 3, base: rgb("#8a8a8a"), n: 200)
  draw.line(P(146, 224), P(140, 280), P(146, 330), stroke: (paint: rgb("#d0d0d0"), thickness: 0.9pt))
  draw.line(P(154, 226), P(150, 280), P(152, 326), stroke: (paint: rgb("#4c4c4c"), thickness: 0.7pt))
  draw.content(P(149, 353), [Part II], anchor: "center")

  // ================= 中部拼合线图 =================
  // 外框（虚线）
  draw.line(P(194, 22), P(414, 22), P(414, 346), P(194, 346), close: true, stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"))
  // 顶部三栏指示箭头与文字
  draw.line(P(197, 14), P(252, 14), stroke: (paint: ink, thickness: 0.6pt), mark: (end: "stealth", size: 0.5))
  draw.line(P(254, 14), P(199, 14), stroke: (paint: ink, thickness: 0.6pt), mark: (end: "stealth", size: 0.5))
  draw.content(P(226, 11), [侧], anchor: "center", size: 5.4pt)
  draw.line(P(272, 14), P(350, 14), stroke: (paint: ink, thickness: 0.6pt), mark: (end: "stealth", size: 0.5))
  draw.line(P(348, 14), P(274, 14), stroke: (paint: ink, thickness: 0.6pt), mark: (end: "stealth", size: 0.5))
  draw.content(P(309, 11), [前], anchor: "center", size: 5.4pt)
  draw.line(P(362, 14), P(408, 14), stroke: (paint: ink, thickness: 0.6pt), mark: (end: "stealth", size: 0.5))
  draw.line(P(406, 14), P(364, 14), stroke: (paint: ink, thickness: 0.6pt), mark: (end: "stealth", size: 0.5))
  draw.content(P(383, 11), [侧], anchor: "center", size: 5.4pt)

  // 纵向分隔虚线（侧栏 / 正面栏 / 侧栏）
  for x in (218, 242, 270, 334, 346, 396) {
    draw.line(P(x, 24), P(x, 344), stroke: (paint: ink, thickness: 0.5pt, dash: "dashed"))
  }

  // 上部残块轮廓：正面 Fr. 1 Col. I A（顶部圆拱）
  draw.line(P(270, 40), P(334, 40), P(334, 160), P(276, 160), P(268, 148), P(268, 60), close: true, stroke: (paint: ink, thickness: 0.9pt))
  // 右侧 Fr. 1 Col. III A
  draw.line(P(350, 38), P(408, 38), P(408, 160), P(350, 160), close: true, stroke: (paint: ink, thickness: 0.9pt))
  // 内部人物头部（拱形轮廓 + 冠 + 脸 + 胡须）
  draw.line(P(282, 156), P(280, 108), P(290, 88), P(308, 80), P(326, 90), P(334, 112), P(334, 156), stroke: (paint: ink, thickness: 0.6pt))
  // 冠（斜顶桶形）
  draw.line(P(286, 96), P(298, 84), P(322, 86), P(330, 100), P(324, 112), P(292, 110), close: true, fill: rgb("#2f2f2f"), stroke: (paint: ink, thickness: 0.7pt))
  for i in range(6) {
    draw.line(P(290 + i * 6, 98), P(292 + i * 6, 110), stroke: (paint: white, thickness: 0.45pt))
  }
  // 面部与胡须
  draw.line(P(294, 114), P(290, 126), P(296, 132), P(288, 140), P(296, 150), P(312, 152), P(324, 146), P(326, 124), P(318, 116), stroke: (paint: ink, thickness: 0.65pt))
  for i in range(4) {
    draw.line(P(292 + i * 2, 140 + i * 2), P(306 + i * 3, 138 + i * 3), stroke: (paint: ink, thickness: 0.4pt))
  }
  // 冠上方的小圆与新月符号（原图：圆圈、圆点、新月与十字）
  draw.circle(P(298, 72), radius: 3.2 * L, stroke: (paint: ink, thickness: 0.6pt))
  draw.circle(P(309, 70), radius: 2.4 * L, stroke: (paint: ink, thickness: 0.6pt))
  draw.circle(P(309, 70), radius: 0.9 * L, fill: ink, stroke: none)
  draw.line(P(303, 75), P(310, 78), P(306, 82), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(294, 70), P(298, 76), stroke: (paint: ink, thickness: 0.6pt))
  // 右侧残块内的线（残块边线与衣褶）
  draw.line(P(360, 70), P(360, 160), stroke: (paint: ink, thickness: 0.5pt))
  // 手臂/袖子示意（正面残块下部）
  draw.line(P(272, 118), P(282, 112), P(286, 130), P(274, 150), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(276, 120), P(280, 144), stroke: (paint: ink, thickness: 0.5pt))

  // 文字标注：上部残块
  draw.content(P(301, 44), box(fill: white, inset: 0.3pt)[Fr. 1], anchor: "center", size: 5.0pt)
  draw.content(P(301, 57), box(fill: white, inset: 0.3pt)[Col. I A], anchor: "center", size: 5.0pt)
  draw.content(P(380, 46), box(fill: white, inset: 0.3pt)[Fr. 1], anchor: "center", size: 5.0pt)
  draw.content(P(380, 59), box(fill: white, inset: 0.3pt)[Col. III A], anchor: "center", size: 5.0pt)
  // 缺失区域文字
  draw.content(P(240, 165), box(fill: white, inset: 0.3pt)[缺失], anchor: "center", size: 5.4pt)
  draw.content(P(302, 168), box(fill: white, inset: 0.3pt)[缺失], anchor: "center", size: 5.4pt)
  draw.content(P(378, 165), box(fill: white, inset: 0.3pt)[缺失], anchor: "center", size: 5.4pt)
  // 缺失区内的虚线轮廓
  for x in (228, 250, 286, 316) {
    draw.line(P(x, 100), P(x, 205), stroke: (paint: ink, thickness: 0.45pt, dash: "dashed"))
  }

  // 下部残块：左侧 Fr. 3 Col. II B
  draw.line(P(198, 208), P(226, 208), P(232, 220), P(250, 220), P(255, 232), P(255, 290), P(240, 286), P(220, 290), P(198, 292), close: true, stroke: (paint: ink, thickness: 0.9pt))
  // 中下 Fr. 3 Col. I B（略倾斜窄块）
  draw.line(P(255, 228), P(286, 222), P(290, 250), P(276, 320), P(252, 316), P(246, 290), close: true, stroke: (paint: ink, thickness: 0.9pt))
  // 中下 Fr. 2（右侧衣袍块，含斜带状衣纹）
  draw.line(P(290, 222), P(396, 208), P(398, 280), P(380, 318), P(360, 330), P(330, 328), P(320, 300), P(300, 290), close: true, stroke: (paint: ink, thickness: 0.9pt))
  // 右下 Fr. 2 Col. III B（外侧窄块）
  draw.line(P(396, 208), P(406, 230), P(408, 292), P(400, 320), P(380, 318), P(398, 280), close: true, stroke: (paint: ink, thickness: 0.9pt))

  // 衣袍斜带（两道斜向的阴影排线带，示意浮雕衣纹）
  for (yy, ww) in ((244, 10), (286, 11)) {
    draw.line(P(310, yy), P(338, yy - 10), P(340, yy - 10 + ww), P(312, yy + ww), close: true, fill: rgb("#d9d9d9"), stroke: (paint: ink, thickness: 0.55pt))
    for i in range(11) {
      let t = i / 10
      let xa = 313 + t * 25
      let ya = yy + (yy - 10 - yy) * t
      draw.line(P(xa, ya + 1), P(xa - 3, ya + ww - 1), stroke: (paint: ink, thickness: 0.4pt))
    }
  }
  // 人物手臂与手（在下部残块中央的斜向细线）
  draw.line(P(324, 214), P(310, 270), P(298, 300), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(328, 214), P(314, 270), P(302, 300), stroke: (paint: ink, thickness: 0.5pt))
  // 底部虚线残块轮廓（缺失）
  draw.line(P(250, 312), P(300, 322), P(352, 332), P(352, 344), P(250, 344), close: true, stroke: (paint: ink, thickness: 0.5pt, dash: "dashed"))

  // 下部残块文字标注
  draw.content(P(226, 250), box(fill: white, inset: 0.3pt)[Fr. 3], anchor: "center", size: 5.0pt)
  draw.content(P(226, 264), box(fill: white, inset: 0.3pt)[Col. II B], anchor: "center", size: 5.0pt)
  draw.content(P(271, 246), box(fill: white, inset: 0.3pt)[Fr. 3], anchor: "center", size: 5.0pt)
  draw.content(P(271, 274), box(fill: white, inset: 0.3pt)[Col. I B], anchor: "center", size: 5.0pt)
  draw.content(P(320, 258), box(fill: white, inset: 0.3pt)[Fr. 2], anchor: "center", size: 5.0pt)
  draw.content(P(380, 246), box(fill: white, inset: 0.3pt)[Fr. 2], anchor: "center", size: 5.0pt)
  draw.content(P(380, 274), box(fill: white, inset: 0.3pt)[Col. III B], anchor: "center", size: 5.0pt)

  // ================= 右侧整幅浮雕照片 =================
  // 照片底板
  draw.rect(P(444, 16), P(574, 366), fill: rgb("#e6e6e6"), stroke: none)
  // 石碑外形（圆角竖长石面，略不规则）
  let stele = ((452, 40), (470, 24), (532, 22), (558, 34), (565, 70), (563, 330), (554, 356), (500, 362), (458, 356), (450, 320), (450, 80))
  poly(stele, fill: rgb("#8f8f8f"), stroke: rgb("#4c4c4c"), th: 0.8pt)
  speckle(stele, 520, 21, rgb("#6f6f6f"), r: 0.55)
  speckle(stele, 300, 33, rgb("#b8b8b8"), r: 0.5)
  // 石面左侧受光、右侧阴影
  draw.line(P(460, 40), P(458, 340), stroke: (paint: rgb("#c4c4c4"), thickness: 1.6pt))
  draw.line(P(556, 40), P(558, 340), stroke: (paint: rgb("#5a5a5a"), thickness: 2.0pt))
  // 浅浮雕国王（与原图照片姿态一致：朝左、高冠、长须、举杯、斜杖、长袍、迈步）
  relief-king(440, 28, 0.82, rgb("#e0e0e0"), th: 1.15pt)
  // 石面受光/阴影细节
  draw.line(P(462, 60), P(460, 330), stroke: (paint: rgb("#b8b8b8"), thickness: 0.9pt))
  // 石碑底部投影
  draw.line(P(456, 360), P(556, 360), stroke: (paint: rgb("#c9c9c9"), thickness: 2.4pt))

  // 底部灰色版权条与来源小字
  draw.rect(P(444, 352), P(586, 382), fill: rgb("#8f8f8f"), stroke: none)
  draw.content(P(452, 368), text(size: 4.0pt, fill: rgb("#f2f2f2"))[照片：Baloot Noghrei 研究所（Nima Fakoorzadeh）摄], anchor: "west")
})
