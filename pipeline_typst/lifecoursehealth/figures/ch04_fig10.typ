// ============================================================
//  图 4.10（原 ch04_fig10.png） 表观遗传修饰与转录调控的简化示意：
//  启动子区甲基化、转录因子/转录复合体、编码序列转录为 mRNA、
//  翻译为蛋白质并执行细胞功能。原图 1054×810。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1054
#let H = 810
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  // ---------- 左上：灯泡（外界信号/环境）----------
  circle(185, 105, 42, fill: rgb("#fff9b0"), stroke: st(luma(150), 1.2pt))
  rect(168, 144, 202, 168, fill: luma(175), stroke: st(luma(110), 1.0pt), radius: 2pt)
  ln((172, 154), (198, 154), stroke: st(luma(90), 0.9pt))
  ln((172, 160), (198, 160), stroke: st(luma(90), 0.9pt))
  // 灯丝
  pl(((178, 125), (178, 95), (190, 108), (198, 92), (198, 125)), stroke: st(luma(120), 1.2pt))

  // 开关
  rect(168, 205, 206, 310, fill: luma(225), stroke: st(luma(140), 1.0pt), radius: 2pt)
  rect(180, 225, 194, 278, fill: luma(245), stroke: st(luma(120), 0.8pt), radius: 2pt)
  rect(178, 228, 196, 255, fill: luma(190), stroke: st(luma(110), 0.8pt), radius: 1pt)

  // ---------- 顶部：染色质纤维（串珠状核小体）----------
  let bead-colors = (rgb("#7fa8c9"), rgb("#9dbb7a"), rgb("#c98a8a"), rgb("#d9c57a"), rgb("#b58fb8"))
  for i in range(24) {
    let t = i / 23
    let x = 350 + t * 560
    // 拱形轨迹：先上升后缓降
    let y = 230 - 150 * calc.sin(t * calc.pi * 0.80) + 20 * t
    let col = bead-colors.at(calc.rem(i, bead-colors.len()))
    ln((x, y - 10), (x, y - 46 - 20 * calc.sin(t * calc.pi)), stroke: st(rgb("#3b2a22"), 2.4pt))
    circle(x, y, 14, fill: col, stroke: none)
    circle(x - 4, y - 4, 5, fill: col.lighten(35%), stroke: none)
  }
  curve(((350, 185), (500, 85), (680, 45), (900, 105)), stroke: st(rgb("#3b2a22"), 5pt))

  // ---------- 基因结构轨道 ----------
  let ty0 = 332
  let ty1 = 354
  // 启动子：橙黄渐变（用分段色块示意）
  let prom-cols = (rgb("#f4b72a"), rgb("#f8d65a"), rgb("#fbe58a"))
  for (i, col) in prom-cols.enumerate() {
    let xa = 50 + i * 62
    rect(xa, ty0, xa + 62, ty1, fill: col, stroke: none)
  }
  // 起始位点（绿色短段）
  rect(250, ty0, 278, ty1, fill: rgb("#38a852"), stroke: none)
  // 编码序列（青蓝色）
  rect(278, ty0, 858, ty1, fill: rgb("#59a8ae"), stroke: none)
  // 终止密码子（红色）
  rect(858, ty0, 914, ty1, fill: rgb("#c0392b"), stroke: none)
  // 轨道基线与外框
  ln((40, ty0), (940, ty0), stroke: st(luma(170), 0.7pt))
  ln((40, ty1), (940, ty1), stroke: st(luma(170), 0.7pt))

  // 轨道上的标签
  mtext(133, 396, ([启动子], [区域]), dy: 29, size: 9.0pt)
  txt(300, 305, [起始], size: 9.2pt)
  txt(570, 305, [编码序列], size: 9.4pt)
  txt(886, 305, [终止], size: 9.2pt)

  // 转录因子与转录复合体
  // 粉色菱形 TF
  pl(((256, 276), (284, 304), (256, 332), (228, 304)), fill: rgb("#e8a0c0"), stroke: none, close: true)
  txt(256, 304, [TF], size: 8.6pt)
  // 绿色小菱形 TF
  pl(((270, 316), (290, 336), (270, 356), (250, 336)), fill: rgb("#a8d08d"), stroke: none, close: true)
  txt(270, 336, [TF], size: 7.4pt)
  txt(272, 274, [TF], size: 8.6pt)
  // 青色圆形 TF
  circle(310, 366, 24, fill: rgb("#5fbcc4"), stroke: st(luma(90), 1.0pt))
  txt(310, 366, [TF], size: 9.0pt)
  // RNA 聚合酶 II 黄色圆角框
  rect(340, 350, 420, 410, fill: rgb("#f7ec7a"), stroke: st(luma(150), 1.0pt), radius: 6pt)
  mtext(380, 368, ([RNA], [聚合酶]), dy: 22, size: 8.4pt)
  txt(380, 442, [转录复合体], size: 9.2pt)
  // 启动子区域的抑制箭头（甲基化导致沉默）
  curve(((268, 500), (258, 460), (262, 405), (270, 362)), stroke: st(luma(50), 2.0pt))
  arr((266, 402), (272, 356), t: 2.0pt, scale: 0.5)

  // ---------- 转录 ----------
  arr((640, 364), (640, 448), t: 2.6pt, scale: 0.6)
  txt(655, 415, [转录], size: 10.0pt, anchor: "west")
  // mRNA 条带（蓝色渐变分段）
  let mrna-cols = (rgb("#9fd0e8"), rgb("#6fa8d6"), rgb("#3f6fb5"), rgb("#4f86c2"), rgb("#8ec4e2"))
  for (i, col) in mrna-cols.enumerate() {
    let xa = 360 + i * 108
    rect(xa, 480, xa + 108, 506, fill: col, stroke: none)
  }
  txt(916, 493, [mRNA], size: 10.0pt, anchor: "west")

  // ---------- 翻译 ----------
  arr((640, 515), (640, 578), t: 2.6pt, scale: 0.6)
  txt(655, 550, [翻译], size: 10.0pt, anchor: "west")
  // 蛋白质条带（绿色）
  rect(545, 590, 800, 616, fill: rgb("#2f9e55"), stroke: none)
  txt(812, 603, [蛋白质], size: 10.0pt, anchor: "west")

  // ---------- 细胞功能 ----------
  arr((640, 626), (640, 672), t: 2.6pt, scale: 0.6)
  txt(640, 704, [细胞功能], size: 10.0pt)

  // ---------- 左下：甲基化标记与家庭/环境 ----------
  txt(60, 532, [甲基标记], size: 9.8pt, anchor: "west")
  txt(232, 536, [CH₃], size: 17pt, fill: rgb("#c0392b"), weight: "bold")
  // 从家庭指向 CH3 的弧线箭头
  curve(((160, 620), (190, 585), (205, 560), (215, 548)), stroke: st(luma(40), 2.2pt))
  // 家庭剪影（四口之家）
  let person-sil(x, y, s, female: false) = {
    circle(x, y - 34 * s, 11 * s, fill: luma(30), stroke: none)
    if female {
      pl(((x - 9 * s, y - 20 * s), (x + 9 * s, y - 20 * s), (x + 20 * s, y + 18 * s), (x - 20 * s, y + 18 * s)), fill: luma(30), stroke: none, close: true)
    } else {
      rect(x - 11 * s, y - 20 * s, x + 11 * s, y + 18 * s, fill: luma(30), stroke: none, radius: 3pt)
    }
    ln((x - 6 * s, y + 18 * s), (x - 6 * s, y + 52 * s), stroke: st(luma(30), 7pt * s))
    ln((x + 6 * s, y + 18 * s), (x + 6 * s, y + 52 * s), stroke: st(luma(30), 7pt * s))
  }
  person-sil(55, 715, 0.75, female: true)
  person-sil(110, 690, 0.60, female: true)
  person-sil(175, 725, 0.85, female: false)
  person-sil(135, 720, 0.55, female: false)
}, length: 1cm))
