// =====================================================================
// 图 7.4 —— 肿瘤细胞克隆形成实验（clonogenic assay）流程图
// 原图：fig_7.4.png（1247×758 px）
// 纯 CeTZ 手绘：8 个编号步骤（取材、单细胞悬液、铺板、照射、
// 培养 1–3 周、结晶紫染色、镜检计数、存活分数曲线）及对应器械图标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1247
#let H = 758
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 5.8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 编号圆圈
#let num(cx, cy, n) = {
  draw.circle(P(cx, cy), radius: 17 * u, fill: white, stroke: (paint: black, thickness: 1.8pt))
  T(cx, cy, str(n), size: 6.96pt)
}

// 空心粗箭头
#let harrow(x1, x2, y) = {
  draw.rect(P(x1, y - 6), P(x2 - 18, y + 6), fill: white, stroke: (paint: black, thickness: 1.8pt))
  draw.line(P(x2 - 18, y - 13), P(x2, y), P(x2 - 18, y + 13), close: true, fill: white, stroke: (paint: black, thickness: 1.8pt))
}

// 六孔板
#let plate(cx, cy, w, h) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: rgb("#dcecf8"), stroke: rgb("#7aa8c8"), radius: 8pt)
  for r in range(2) {
    for c in range(3) {
      let x = cx - w / 2 + 24 + c * (w - 48) / 3 + (w - 48) / 6
      let y = cy - h / 2 + 24 + r * (h - 48) / 2 + (h - 48) / 4
      draw.circle(P(x, y), radius: 22 * u, fill: rgb("#8fc8e8").transparentize(30%), stroke: rgb("#5a9ac0"))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 1 取材患者 =================
  num(66, 30, 1)
  T(160, 28, [采集患者肿瘤], size: 6.96pt)
  T(160, 50, [标本], size: 6.96pt)
  // 患者（病号服人物）
  draw.circle(P(176, 132), radius: 30 * u, fill: rgb("#bfe0f2"), stroke: rgb("#8ab8d0"))
  let gown = (P(136, 176), P(212, 176), P(224, 302), P(196, 306), P(190, 370), P(148, 370), P(140, 300), P(112, 300))
  draw.line(..gown, close: true, fill: rgb("#b46aa8"), stroke: rgb("#8a4a8a"))
  // 输液架
  draw.line(P(278, 92), P(278, 336), stroke: (paint: rgb("#8ab8d0"), thickness: 6pt))
  draw.line(P(256, 92), P(300, 92), stroke: (paint: rgb("#8ab8d0"), thickness: 5pt))
  draw.rect(P(264, 108), P(292, 158), fill: rgb("#cfe8f6"), stroke: rgb("#8ab8d0"), radius: 4pt)
  draw.line(P(278, 158), P(278, 200), P(230, 210), stroke: (paint: rgb("#8ab8d0"), thickness: 2.4pt))

  // ================= 2 单细胞悬液 =================
  num(366, 112, 2)
  T(366, 160, [制备单细胞], size: 6.96pt)
  T(366, 182, [悬液], size: 6.96pt)
  harrow(274, 406, 222)

  // ================= 3 铺板 =================
  num(494, 52, 3)
  T(500, 86, [将细胞接种], size: 6.96pt)
  T(500, 108, [至培养板孔], size: 6.96pt)
  plate(548, 208, 206, 122)
  // 移液枪
  draw.line(P(632, 78), P(590, 188), stroke: (paint: rgb("#3a4a8a"), thickness: 14pt, cap: "round"))
  draw.line(P(632, 78), P(620, 112), stroke: (paint: rgb("#8a9ad0"), thickness: 10pt))
  draw.line(P(590, 188), P(582, 214), stroke: (paint: rgb("#cfe0f0"), thickness: 3pt))

  // ================= 4 照射 =================
  num(704, 124, 4)
  T(704, 158, [给予细胞], size: 6.96pt)
  T(704, 180, [相应剂量的], size: 6.67pt)
  T(704, 202, [照射], size: 6.67pt)
  harrow(672, 790, 222)
  T(1010, 28, [直线加速器], size: 6.96pt)
  // 加速器机架（紫色）
  draw.circle(P(1074, 190), radius: 110 * u, fill: rgb("#c9a0c9"), stroke: (paint: rgb("#8a5aa8"), thickness: 2pt))
  draw.circle(P(1074, 190), radius: 66 * u, fill: rgb("#e0c4e0"), stroke: rgb("#8a5aa8"))
  draw.circle(P(1074, 190), radius: 26 * u, fill: rgb("#8a5aa8"), stroke: none)
  draw.rect(P(930, 78), P(1110, 132), fill: rgb("#d8b4d8"), stroke: rgb("#8a5aa8"), radius: 10pt)
  draw.rect(P(966, 84), P(1010, 160), fill: rgb("#8a5aa8"), stroke: none, radius: 4pt)
  // 治疗床与培养板
  draw.rect(P(760, 268), P(1010, 306), fill: rgb("#a86aa8"), stroke: rgb("#7a3a7a"), radius: 4pt)
  draw.rect(P(760, 306), P(940, 348), fill: rgb("#8a4a8a"), stroke: rgb("#5a2a5a"))
  plate(960, 226, 86, 54)

  // ================= 5 等待 =================
  num(66, 504, 5)
  T(66, 542, [等待 1–3 周], size: 6.96pt)
  T(66, 566, [获得结果], size: 6.96pt)
  harrow(12, 112, 610)

  // ================= 6 结晶紫染色 =================
  num(168, 454, 6)
  T(168, 492, [结晶紫染色], size: 6.96pt)
  T(168, 514, [（0.5% w/v）], size: 6.96pt)
  // 培养皿（圆 + 紫色克隆点）
  draw.circle(P(266, 572), radius: 92 * u, fill: white, stroke: (paint: rgb("#8a4a8a"), thickness: 3pt))
  for (dx, dy, r) in ((-46, -34, 5), (-18, -50, 4), (18, -38, 6), (48, -22, 5), (-56, 4, 4), (-26, 10, 7), (6, 2, 5), (42, 16, 8), (-36, 46, 6), (-6, 34, 4), (28, 46, 7), (58, 46, 5), (-4, 62, 3), (30, -18, 4)) {
    draw.circle(P(266 + dx, 572 + dy), radius: r * u, fill: rgb("#4a2a6a"), stroke: none)
  }

  // ================= 7 镜检计数 =================
  num(440, 414, 7)
  T(512, 414, [体视显微镜下], size: 6.96pt)
  T(512, 440, [用计数笔人工], size: 6.96pt)
  T(512, 466, [计数克隆], size: 6.96pt)
  // 显微镜
  draw.rect(P(448, 530), P(516, 604), fill: rgb("#c9a0c9"), stroke: rgb("#7a3a7a"), radius: 4pt)
  draw.line(P(482, 530), P(482, 470), stroke: (paint: rgb("#8a4a8a"), thickness: 12pt))
  draw.line(P(482, 530), P(482, 604), stroke: (paint: rgb("#7a3a7a"), thickness: 22pt))
  draw.rect(P(444, 604), P(540, 630), fill: rgb("#b48ab4"), stroke: rgb("#7a3a7a"), radius: 4pt)
  draw.rect(P(400, 630), P(560, 660), fill: rgb("#c9a0c9"), stroke: rgb("#7a3a7a"))
  // 物镜
  draw.line(P(482, 470), P(466, 426), stroke: (paint: rgb("#8a4a8a"), thickness: 12pt))
  draw.line(P(482, 470), P(502, 430), stroke: (paint: rgb("#8a4a8a"), thickness: 10pt))
  // 培养板（倾斜）
  draw.rect(P(470, 656), P(596, 722), fill: rgb("#dcecf8"), stroke: rgb("#7aa8c8"), radius: 10pt)
  for r in range(2) {
    for c in range(3) {
      draw.circle(P(506 + c * 28, 678 + r * 24), radius: 10 * u, fill: rgb("#bfe0f2"), stroke: rgb("#7aa8c8"))
    }
  }
  // 计数笔
  draw.line(P(600, 710), P(660, 588), stroke: (paint: rgb("#2a4a8a"), thickness: 15pt, cap: "round"))
  draw.line(P(600, 710), P(590, 726), stroke: (paint: rgb("#8ab0d8"), thickness: 5pt))
  T(636, 646, [克隆], size: 5.1pt, fill: white)

  // ================= 8 存活曲线 =================
  num(780, 504, 8)
  T(780, 538, [计算存活分数], size: 6.38pt)
  T(780, 560, [（SF），并绘制], size: 6.38pt)
  T(780, 582, [剂量-存活], size: 6.38pt)
  T(780, 604, [曲线], size: 6.38pt)
  harrow(728, 852, 612)
  // 坐标图
  let gx0 = 960
  let gy0 = 654
  let gx1 = 1170
  let gy1 = 540
  draw.line(P(gx0, gy0), P(gx0, gy1), stroke: (paint: black, thickness: 2pt))
  draw.line(P(gx0, gy0), P(gx1, gy0), stroke: (paint: black, thickness: 2pt))
  for (lab, yy) in (("1", 546), ("0.1", 598), ("0.01", 648)) {
    draw.line(P(gx0 - 6, yy), P(gx0, yy), stroke: 1pt)
    T(gx0 - 12, yy, lab, size: 5.8pt, anchor: "east")
  }
  for (lab, xx) in (("0", 960), ("2", 1024), ("4", 1088)) {
    draw.line(P(xx, gy0), P(xx, gy0 + 6), stroke: 1pt)
    T(xx, gy0 + 20, lab, size: 5.8pt)
  }
  draw.content(P(886, 600), text(size: 6.09pt, rotate(-90deg, reflow: true)[存活分数（%）]), anchor: "center")
  T(1064, 690, [辐射剂量（Gy）], size: 6.09pt)
  // 两条曲线：#1 深紫，#2 浅蓝
  draw.line(P(962, 544), P(998, 570), P(1024, 598), P(1050, 626), P(1076, 648), stroke: (paint: rgb("#4a2a6a"), thickness: 2.4pt))
  draw.circle(P(1024, 598), radius: 4 * u, fill: rgb("#4a2a6a"), stroke: none)
  draw.line(P(962, 546), P(1012, 556), P(1050, 584), P(1088, 630), stroke: (paint: rgb("#8ab0d8"), thickness: 2.4pt))
  draw.circle(P(1024, 562), radius: 4 * u, fill: rgb("#8ab0d8"), stroke: none)
  // 图例
  draw.circle(P(1130, 514), radius: 6 * u, fill: rgb("#4a2a6a"), stroke: none)
  T(1144, 514, [细胞系 #1], size: 6.09pt, anchor: "west")
  draw.circle(P(1130, 536), radius: 6 * u, fill: rgb("#8ab0d8"), stroke: none)
  T(1144, 536, [细胞系 #2], size: 6.09pt, anchor: "west")
})
