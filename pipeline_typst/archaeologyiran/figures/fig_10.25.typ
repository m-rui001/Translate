// =====================================================================
// 图 10.25 —— 伊朗西部埃兰/阿卡德时期岩石浮雕与石碑摹本
// 原图：figures/fig_10.25.jpg（465×757）
// 说明：六幅岩画线图：Sar Pol-e Zahab 1–4（①列队与王、神像；
//       ②持弓王者与持环神；③残缺的王与神；④王踏踩敌）；Bitwata Stele
//       （两重框内立像石碑）；Darband-i BaluLa/Hurin/Shikhan（英雄持弓、
//       两敌倒地与高柱）。以简化矢量线条重绘：岩面轮廓、圆盘/星盘、
//       人物、弓、杖、脚凳、排线文字块与题名位置均与原图对应。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 465
#let H = 757
#let u = 10.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let ink = rgb("#1c1c1c")
#let soft = rgb("#8c8c8c")

// 岩面轮廓
#let rock(pts, th: 0.8pt, col: ink) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: th, join: "round"))
}
// 圆盘（可带星纹）
#let disc(cx, cy, r, star: false, dark: false) = {
  draw.circle(P(cx, cy), radius: r * L, fill: if dark { rgb("#2e2e2e") } else { white }, stroke: (paint: ink, thickness: 0.9pt))
  draw.circle(P(cx, cy), radius: r * 0.55 * L, fill: none, stroke: (paint: ink, thickness: 0.6pt))
  if star {
    for i in range(8) {
      let a = i * 45deg
      draw.line(P(cx, cy), P(cx + r * 0.75 * calc.cos(a), cy + r * 0.75 * calc.sin(a)),
        stroke: (paint: white, thickness: 0.7pt))
    }
    draw.circle(P(cx, cy), radius: r * 0.16 * L, fill: white, stroke: none)
  }
}
// 立像：cx 中轴、top 头顶、h 身高；robe=true 长袍，false 短衣+双腿
#let fig(cx, top, h, robe: true, crown: false, lean: 0) = {
  let r = h * 0.07
  // 头
  draw.circle(P(cx + lean, top + r), radius: r * L, fill: white, stroke: (paint: ink, thickness: 0.9pt))
  if crown {
    draw.line(P(cx + lean - r * 0.9, top + r * 0.7), P(cx + lean, top - r * 0.6), P(cx + lean + r * 0.9, top + r * 0.7),
      stroke: (paint: ink, thickness: 0.8pt))
  }
  let sh = top + 2 * r
  // 上身
  draw.line(close: true, P(cx - h * 0.10, sh), P(cx + h * 0.10, sh), P(cx + h * 0.13, top + h * 0.44),
    P(cx - h * 0.13, top + h * 0.44), fill: white, stroke: (paint: ink, thickness: 0.9pt))
  if robe {
    // 长袍下摆
    draw.line(close: true, P(cx - h * 0.13, top + h * 0.44), P(cx + h * 0.13, top + h * 0.44),
      P(cx + h * 0.20, top + h * 0.88), P(cx - h * 0.20, top + h * 0.88), fill: white,
      stroke: (paint: ink, thickness: 0.9pt))
    // 双脚
    draw.line(P(cx - h * 0.16, top + h * 0.88), P(cx - h * 0.16, top + h * 0.97), P(cx, top + h * 0.97),
      stroke: (paint: ink, thickness: 0.8pt))
    draw.line(P(cx + h * 0.16, top + h * 0.88), P(cx + h * 0.16, top + h * 0.97), P(cx, top + h * 0.97),
      stroke: (paint: ink, thickness: 0.8pt))
  } else {
    // 双腿
    draw.line(P(cx - h * 0.07, top + h * 0.44), P(cx - h * 0.07, top + h * 0.94), P(cx - h * 0.19, top + h * 0.94),
      stroke: (paint: ink, thickness: 0.9pt))
    draw.line(P(cx + h * 0.07, top + h * 0.44), P(cx + h * 0.07, top + h * 0.94), P(cx + h * 0.19, top + h * 0.94),
      stroke: (paint: ink, thickness: 0.9pt))
  }
}
// 弓（弧 + 弦）
#let bow(x0, y0, y1, dx) = {
  let pts = ()
  for i in range(11) {
    let t = i / 10
    pts.push(P(x0 + dx * calc.sin(t * 180deg), y0 + (y1 - y0) * t))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(x0, y0), P(x0, y1), stroke: (paint: ink, thickness: 0.7pt))
}
// 长杖
#let staff(x, y0, y1, th: 1.1pt) = {
  draw.line(P(x, y0), P(x, y1), stroke: (paint: ink, thickness: th))
}
// 小人物（队列中的弓手/步兵）
#let small(cx, top, h) = {
  let r = h * 0.11
  draw.circle(P(cx, top + r), radius: r * L, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(close: true, P(cx - h * 0.14, top + 2 * r), P(cx + h * 0.14, top + 2 * r), P(cx + h * 0.17, top + h * 0.75),
    P(cx - h * 0.17, top + h * 0.75), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(cx - h * 0.10, top + h * 0.75), P(cx - h * 0.14, top + h), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(cx + h * 0.10, top + h * 0.75), P(cx + h * 0.14, top + h), stroke: (paint: ink, thickness: 0.8pt))
}
// 水平排线块（刻辞/石板纹理）
#let lined(x0, y0, x1, y1, rows: 10, col: rgb("#777777")) = {
  for r in range(rows) {
    let yy = y0 + (r + 0.5) * (y1 - y0) / rows
    // 断续短线模拟刻划
    for c in range(6) {
      let xa = x0 + (c + 0.1) * (x1 - x0) / 6
      let xb = x0 + (c + 0.85) * (x1 - x0) / 6
      draw.line(P(xa, yy), P(xb, yy + (if calc.even(r + c) { 1.2 } else { -1.2 })),
        stroke: (paint: col, thickness: 0.45pt))
    }
  }
}
// 垂直密排线（碑面/披风）
#let vlines(x0, y0, x1, y1, n: 12, col: rgb("#8a8a8a")) = {
  for i in range(n) {
    let xx = x0 + (i + 0.5) * (x1 - x0) / n
    draw.line(P(xx, y0), P(xx + 1.5, y1), stroke: (paint: col, thickness: 0.4pt))
  }
}
// 题名
#let lab(x, y, s) = {
  draw.content(P(x, y), text(size: 6.4pt)[#s], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================== 1. Sar Pol-e Zahab 1 ==================
  // 岩面轮廓（左上为拱角，右上阶梯状下延）
  rock(((15, 180), (15, 55), (18, 35), (28, 22), (50, 11), (140, 10), (150, 40), (150, 100),
    (172, 108), (178, 128), (205, 140), (216, 152), (216, 180), (15, 180)))
  // 两层地面线（上层人物 + 下层队列）
  rock(((15, 136), (216, 136)), th: 0.7pt)
  rock(((15, 155), (130, 155)), th: 0.7pt)
  // 站立王者（左）：戴帽、长袍、持杖
  fig(52, 42, 88, robe: true)
  staff(63, 62, 132, th: 1.3pt)
  // 持弓
  bow(66, 62, 108, 8)
  // 对面神/王者（中）：尖帽、持弓、背负箭囊
  fig(112, 36, 88, robe: true, crown: true)
  // 背负箭囊（斜线）
  for i in range(4) {
    draw.line(P(122 + i * 2, 52 + i * 4), P(134 + i * 2, 48 + i * 4), stroke: (paint: ink, thickness: 0.7pt))
  }
  // 神举弓
  bow(132, 58, 104, -6)
  // 倒卧的敌人（中下）
  draw.circle(P(122, 122), radius: 6 * L, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(close: true, P(132, 116), P(160, 118), P(164, 130), P(136, 132), fill: white,
    stroke: (paint: ink, thickness: 0.8pt))
  // 跪坐的两个俘虏（右）
  small(160, 108, 32)
  small(184, 104, 32)
  // 下层：八名行进的弓手队列
  for i in range(8) {
    small(28 + i * 12.5, 157, 22)
  }
  // 右下铭文块（两栏密排竖划）
  draw.rect(P(128, 162), P(211, 228), fill: white, stroke: (paint: ink, thickness: 0.7pt))
  vlines(131, 166, 168, 224, n: 9)
  vlines(172, 166, 208, 224, n: 9)
  lined(132, 190, 207, 225, rows: 5, col: rgb("#555"))
  lab(81, 232, "萨尔波勒扎哈卜 1")

  // ================== 2. Sar Pol-e Zahab 2 ==================
  rock(((256, 90), (266, 55), (282, 38), (305, 32), (330, 34), (400, 34), (422, 40), (436, 56),
    (440, 78), (442, 110), (444, 150), (444, 200), (300, 203), (258, 200), (256, 120)))
  // 上方圆盘
  disc(350, 48, 10)
  // 持弓王者（左）
  fig(302, 45, 92, robe: true)
  bow(300, 70, 140, 22)
  staff(262, 100, 198, th: 1.4pt)
  // 王者脚下/身前的小台
  draw.rect(P(280, 195), P(300, 203), fill: white, stroke: (paint: ink, thickness: 0.7pt))
  // 持环与水流的山神（右）
  fig(414, 58, 146, robe: true, crown: true)
  // 伸出的手臂与环
  draw.line(P(398, 88), P(372, 86), stroke: (paint: ink, thickness: 1.1pt))
  draw.circle(P(356, 94), radius: 8 * L, fill: white, stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(364, 94), P(404, 92), stroke: (paint: ink, thickness: 0.9pt))
  // 环中流下的水线（波浪）
  let wv = ()
  for i in range(14) {
    let t = i / 13
    wv.push(P(360 + 6 * calc.sin(t * 3 * 180deg), 102 + 88 * t))
  }
  draw.line(..wv, stroke: (paint: ink, thickness: 0.8pt))
  // 接水的脚凳/祭台
  draw.rect(P(376, 188), P(404, 198), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(380, 198), P(378, 203), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(400, 198), P(402, 203), stroke: (paint: ink, thickness: 0.8pt))
  lab(330, 237, "萨尔波勒扎哈卜 2")

  // ================== 3. Sar Pol-e Zahab 3 ==================
  rock(((15, 440), (15, 330), (18, 300), (32, 280), (58, 272), (90, 272), (110, 268), (150, 272),
    (176, 286), (188, 310), (192, 360), (196, 430), (190, 445), (15, 445)))
  // 顶部圆盘（双圈）
  disc(100, 286, 10)
  // 左侧王者（较完整）：短衣/长袍 + 弓 + 杖
  fig(56, 292, 100, robe: true)
  bow(68, 305, 355, 18)
  staff(46, 340, 438, th: 1.3pt)
  // 右侧神（残损，仅轮廓 + 持环）
  fig(140, 282, 110, robe: true, crown: true)
  draw.line(P(130, 318), P(108, 322), stroke: (paint: ink, thickness: 1.0pt))
  draw.circle(P(98, 326), radius: 7 * L, fill: white, stroke: (paint: ink, thickness: 0.9pt))
  // 残损虚线补形（身躯下半）
  draw.line(P(120, 392), P(118, 440), stroke: (paint: soft, thickness: 0.6pt, dash: (2pt, 2pt)))
  draw.line(P(168, 392), P(172, 438), stroke: (paint: soft, thickness: 0.6pt, dash: (2pt, 2pt)))
  lab(115, 490, "萨尔波勒扎哈卜 3")

  // ================== 4. Sar Pol-e Zahab 4 ==================
  // 地面双线
  rock(((272, 446), (438, 446)), th: 0.8pt)
  rock(((272, 454), (438, 454)), th: 0.8pt)
  // 右上星盘
  disc(381, 292, 11, star: true, dark: true)
  // 王者（短衣、持弓、执杖踏敌）
  fig(340, 296, 108, robe: false)
  bow(352, 322, 372, -16)
  // 长杖与靴
  staff(314, 344, 424, th: 1.3pt)
  draw.line(close: true, P(306, 412), P(322, 412), P(324, 436), P(308, 436), fill: white,
    stroke: (paint: ink, thickness: 0.8pt))
  // 倒地敌人（右）：躯干 + 大头/盔与抬起的手
  draw.line(close: true, P(352, 404), P(396, 396), P(410, 410), P(404, 428), P(356, 430), fill: white,
    stroke: (paint: ink, thickness: 0.8pt))
  draw.circle(P(404, 400), radius: 10 * L, fill: white, stroke: (paint: ink, thickness: 0.9pt))
  // 盔/耳状突起
  draw.line(close: true, P(410, 394), P(424, 384), P(432, 396), P(420, 408),
    fill: white, stroke: (paint: ink, thickness: 0.9pt))
  // 抬起的手臂
  draw.line(P(360, 402), P(372, 384), P(366, 372), stroke: (paint: ink, thickness: 0.9pt))
  // 腿部
  draw.line(P(356, 430), P(350, 444), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(404, 428), P(410, 444), stroke: (paint: ink, thickness: 0.9pt))
  lab(350, 490, "萨尔波勒扎哈卜 4")

  // ================== 5. Bitwata Stele ==================
  // 不规则石片外轮廓
  rock(((22, 512), (40, 505), (120, 505), (150, 512), (170, 520), (200, 516), (222, 524), (238, 540),
    (242, 580), (236, 620), (244, 655), (236, 690), (220, 710), (200, 720), (160, 722), (140, 715),
    (100, 720), (60, 716), (30, 708), (14, 690), (10, 640), (16, 600), (12, 560), (16, 530), (22, 512)), th: 0.8pt)
  // 左侧内框（刻满符号的窄栏 + 立像）
  draw.rect(P(32, 528), P(122, 700), fill: none, stroke: (paint: ink, thickness: 0.7pt))
  lined(34, 532, 60, 696, rows: 26, col: rgb("#666"))
  fig(82, 548, 120, robe: true)
  bow(96, 566, 606, 14)
  // 右侧内框（披纹斗篷立像）
  draw.rect(P(152, 528), P(236, 690), fill: none, stroke: (paint: ink, thickness: 0.7pt))
  lined(154, 532, 176, 686, rows: 24, col: rgb("#666"))
  vlines(180, 536, 232, 686, n: 10)
  fig(196, 540, 112, robe: true, crown: true)
  // 下部裂片与残块密排线
  lined(70, 640, 130, 712, rows: 10, col: rgb("#555"))
  lined(140, 640, 180, 700, rows: 8, col: rgb("#555"))
  lab(182, 737, "比特瓦塔石碑")

  // ================== 6. Darband-i BaluLa / Hurin / Shikhan ==================
  // 地面线
  rock(((288, 712), (456, 712)), th: 0.8pt)
  // 英雄（左）：戴头带、短衣、持大弓
  fig(326, 498, 150, robe: false)
  // 头带
  draw.line(P(314, 508), P(338, 504), stroke: (paint: ink, thickness: 1.6pt))
  // 胸前圆饰
  draw.circle(P(326, 550), radius: 5 * L, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 大弓（右手举）
  bow(362, 522, 640, 18)
  draw.line(P(348, 558), P(368, 566), stroke: (paint: ink, thickness: 1.0pt))
  // 左手持杖/剑（竖直、带鞘）
  draw.rect(P(294, 598), P(306, 690), fill: white, stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(294, 620), P(306, 620), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(300, 580), P(300, 602), stroke: (paint: ink, thickness: 1.0pt))
  // 右上一名跪倒敌人（举手）
  draw.circle(P(408, 584), radius: 7 * L, fill: white, stroke: (paint: ink, thickness: 0.9pt))
  draw.line(close: true, P(400, 592), P(416, 590), P(422, 628), P(404, 634), fill: white,
    stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(402, 596), P(390, 578), P(394, 566), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(406, 634), P(400, 660), stroke: (paint: ink, thickness: 0.9pt))
  // 下方倒地敌人
  draw.circle(P(382, 654), radius: 7 * L, fill: white, stroke: (paint: ink, thickness: 0.9pt))
  draw.line(close: true, P(374, 662), P(396, 660), P(402, 694), P(376, 698), fill: white,
    stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(376, 698), P(360, 710), stroke: (paint: ink, thickness: 0.9pt))
  // 右侧高柱（密排竖线）
  draw.rect(P(424, 540), P(446, 636), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  vlines(426, 544, 444, 634, n: 5)
  draw.line(P(432, 550), P(432, 632), stroke: (paint: ink, thickness: 0.5pt))
  lab(365, 735, "达尔班德-伊·巴卢拉/ Hurin/Shikhan")
})
