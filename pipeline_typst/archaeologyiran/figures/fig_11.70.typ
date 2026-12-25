// =====================================================================
// 图 11.70 —— 苏萨（Susa），新埃兰 I 期陶器与玻璃器皿图版
// 原图：figures/fig_11.70.jpg（508×757）
// 说明：图版分上、中、下三段：上段与中段左右为陶器剖面/器形线图，中间
//       为两幅苏萨遗址平面图（上：Apadana–Ville Royale 探沟平剖面；
//       中：苏萨土丘总平面，Apadana / Acropole / Ville Royale 及各探沟
//       Sondages、Chantiers）；下段为小件遗物（圆盘、鸟形器、贝饰、
//       珠饰、彩陶/玻璃碗等）。保留主要地名、探沟名、比例尺与图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 508
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.4pt, lang: "zh", region: "cn")

#let ink = rgb("#151515")
#let grayf = rgb("#b5b5b5")
#let gray2 = rgb("#8c8c8c")

// ---------- 通用陶器剖面：左轮廓细线 + 右壁粗黑 + 中心线 ----------
#let vessel(cx, ytop, rw, bw, h, style: "罐", base: true) = {
  let yb = ytop + h
  // 左轮廓
  let L = (
    (cx - rw / 2, ytop), (cx - rw / 2, ytop + h * 0.10),
    (cx - bw / 2, ytop + h * 0.34), (cx - bw / 2, ytop + h * 0.62),
    (cx - bw * 0.42, ytop + h * 0.88), (cx - bw * 0.34, yb),
  )
  draw.line(..L.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 0.5pt))
  // 右轮廓（粗黑）
  let R = (
    (cx + rw / 2, ytop), (cx + rw / 2, ytop + h * 0.10),
    (cx + bw / 2, ytop + h * 0.34), (cx + bw / 2, ytop + h * 0.62),
    (cx + bw * 0.42, ytop + h * 0.88), (cx + bw * 0.34, yb),
  )
  draw.line(..R.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 2.6pt))
  // 口沿
  draw.line(P(cx - rw / 2, ytop), P(cx + rw / 2, ytop), stroke: (paint: ink, thickness: 1.0pt))
  // 底
  if base {
    draw.line(P(cx - bw * 0.34, yb), P(cx + bw * 0.34, yb), stroke: (paint: ink, thickness: 0.8pt))
  }
  // 中心线
  draw.line(P(cx, ytop), P(cx, yb), stroke: (paint: rgb("#666666"), thickness: 0.35pt))
}

// 短斜线填充矩形（45° 斜线，求与矩形边交点）
#let hatch-rect(x0, y0, x1, y1, step: 5) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: grayf, stroke: (paint: ink, thickness: 0.5pt))
  let c = x0 + y0
  while c < x1 + y1 {
    // 线 x + y = c 与矩形 [x0,x1]×[y0,y1] 的交点
    let xa = calc.max(x0, c - y1)
    let xb = calc.min(x1, c - y0)
    if xb > xa {
      draw.line(P(xa, c - xa), P(xb, c - xb), stroke: (paint: ink, thickness: 0.35pt))
    }
    c += step
  }
}

// 灰色不规则土丘块（斜线/点状）
#let mound(cx, cy, rx, ry, seed: 1, fill: grayf) = {
  let pts = ()
  for i in range(14) {
    let a = 2 * calc.pi * i / 14
    let k = 0.88 + 0.12 * calc.sin(i * 1.7 + seed) + 0.06 * calc.cos(i * 2.9 + seed * 2)
    pts.push(P(cx + rx * k * calc.cos(a), cy + ry * k * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: (paint: ink, thickness: 0.5pt))
}

// 比例尺条（黑白相间，可选标签）
#let sbar(x, y, w, seg, labels: ()) = {
  let n = int(w / seg)
  for i in range(n) {
    draw.rect(P(x + i * seg, y), P(x + (i + 1) * seg, y + 3), fill: if calc.rem(i, 2) == 0 { ink } else { white }, stroke: (paint: ink, thickness: 0.35pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =================================================================
  // 上段
  // =================================================================
  // ---------- 左上：陶器组 ----------
  // 小杯（斜线）
  vessel(44, 14, 44, 30, 26, base: true)
  // 杯（口沿宽）
  vessel(118, 20, 44, 30, 40)
  // 圆柱形杯
  vessel(40, 66, 40, 38, 58)
  // 双耳小罐
  vessel(118, 68, 36, 44, 44)
  // 细长瓶
  vessel(362, 28, 50, 46, 36, base: true)
  // 右侧大罐（两个）
  vessel(450, 50, 34, 64, 78)
  vessel(452, 120, 40, 44, 44)
  // 比例尺 10 cm
  sbar(88, 12, 24, 4)
  draw.content(P(116, 8), text(size: 4.2pt)[10 cm], anchor: "west")
  sbar(388, 12, 22, 4)
  draw.content(P(414, 8), text(size: 4.2pt)[10 cm], anchor: "west")

  // ---------- 上中：Apadana–Ville Royale 探沟平剖面图 ----------
  draw.rect(P(152, 12), P(322, 176), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 等高线（一组弯曲弧线）
  for i in range(9) {
    let pts = ()
    for j in range(14) {
      let t = j / 13
      let xx = 160 + t * 150
      let yy = 42 + i * 9 + 14 * calc.sin(t * 1.4 + i * 0.35) - 12 * t
      pts.push(P(xx, yy))
    }
    draw.line(..pts, stroke: (paint: rgb("#777777"), thickness: 0.35pt))
  }
  // 沟槽壁（左侧折线）
  draw.line(P(163, 20), P(163, 62), P(175, 62), P(175, 86), P(163, 86), P(163, 110), P(175, 110), P(175, 132), P(163, 132), P(163, 168), stroke: (paint: ink, thickness: 0.6pt))
  // 上部灰色长条（Apadana–Ville Royale）
  hatch-rect(226, 92, 250, 102, step: 4)
  // 下部灰色长条（Ville Royale–Apadana）
  hatch-rect(214, 144, 282, 155, step: 4)
  // 点列（钻探点）
  for i in range(7) {
    for j in range(3) {
      draw.circle(P(176 + i * 7, 100 + j * 7), radius: 0.7 * u, fill: ink, stroke: none)
    }
  }
  // 标注
  draw.content(P(224, 84), text(size: 4.8pt)[阿帕达纳宫 - 王室城], anchor: "center")
  draw.content(P(228, 137), text(size: 4.8pt)[王室城 - 阿帕达纳宫], anchor: "center")
  draw.content(P(210, 142), text(size: 4.2pt)[70.5244], anchor: "center")
  // 顶部比例尺 0–2 m
  sbar(232, 20, 24, 6)
  draw.content(P(230, 17), text(size: 3.8pt)[0], anchor: "center")
  draw.content(P(260, 17), text(size: 3.8pt)[2m], anchor: "west")
  // 竖排字母
  for (i, l) in ("M", "N", "J", "O", "P").enumerate() {
    draw.content(P(282, 106 - i * 9), text(size: 3.8pt)[#l], anchor: "center")
  }
  for (i, l) in ("F", "E", "G", "H", "J", "K", "L", "M").enumerate() {
    draw.content(P(296, 162 - i * 8), text(size: 3.6pt)[#l], anchor: "center")
  }
  // 底部编号 20–33
  for i in range(14) {
    draw.content(P(172 + i * 10.4, 168), text(size: 3.6pt)[#(20 + i)], anchor: "center")
  }

  // =================================================================
  // 中段：三大面板
  // =================================================================
  // ---------- 左面板：陶器 ----------
  draw.line(P(10, 196), P(10, 520), P(120, 520), P(120, 196), stroke: (paint: ink, thickness: 0.7pt))
  // 4 个大型敞口器
  vessel(56, 220, 74, 44, 34)
  vessel(54, 256, 84, 50, 40)
  vessel(52, 296, 92, 56, 44)
  // 斜纹方杯
  draw.rect(P(24, 356), P(68, 400), fill: white, stroke: (paint: ink, thickness: 0.5pt))
  hatch-rect(26, 358, 66, 398, step: 4)
  draw.line(P(64, 356), P(64, 400), stroke: (paint: ink, thickness: 2.6pt))
  // 大罐
  vessel(56, 406, 56, 72, 58)
  vessel(52, 466, 62, 88, 52)

  // ---------- 中央：苏萨土丘总平面图 ----------
  draw.rect(P(130, 196), P(370, 520), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 河流（左侧）
  draw.line(P(133, 202), P(148, 230), P(146, 260), P(136, 286), P(134, 320), stroke: (paint: rgb("#666666"), thickness: 0.6pt))
  draw.line(P(140, 202), P(154, 232), P(152, 262), P(143, 288), stroke: (paint: rgb("#666666"), thickness: 0.4pt))
  // 土丘范围（整体轮廓，顺时针）
  let tell = (
    (185, 206), (230, 202), (268, 216), (296, 240), (318, 268), (336, 300),
    (342, 340), (334, 382), (318, 420), (300, 452), (278, 476), (250, 490),
    (222, 486), (198, 464), (184, 430), (172, 392), (160, 352), (154, 310),
    (160, 268), (170, 232),
  )
  draw.line(..tell.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#f5f4f0"), stroke: (paint: ink, thickness: 0.8pt))
  // Apadana 台地
  let apad = ((182, 214), (240, 212), (258, 244), (246, 278), (212, 290), (184, 276), (174, 244))
  draw.line(..apad.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: rgb("#777777"), thickness: 0.5pt))
  draw.content(P(205, 248), text(size: 6.2pt)[阿帕达纳宫], anchor: "center")
  // 宫殿区（小方块）
  draw.rect(P(182, 252), P(200, 264), fill: grayf, stroke: (paint: ink, thickness: 0.4pt))
  draw.content(P(166, 264), text(size: 3.4pt)[发掘区 I & II], anchor: "center")
  draw.content(P(166, 270), text(size: 3.4pt)[的 宫殿], anchor: "center")
  draw.content(P(196, 246), text(size: 3.2pt)[探沟], anchor: "center")
  draw.content(P(196, 252), text(size: 3.2pt)[profonds], anchor: "center")
  // Acropole（左侧大卵形，灰色）
  mound(182, 340, 34, 40, seed: 3, fill: gray2)
  draw.content(P(180, 332), text(size: 6.2pt)[卫城], anchor: "center")
  draw.circle(P(178, 356), radius: 4 * u, fill: white, stroke: (paint: ink, thickness: 0.6pt))
  // Ville Royale（中央大片）
  draw.content(P(244, 344), text(size: 7.4pt)[城   王室], anchor: "center")
  // Ville Royale 内小探沟灰块
  draw.rect(P(214, 322), P(224, 334), fill: gray2, stroke: (paint: ink, thickness: 0.4pt))
  draw.content(P(238, 324), text(size: 3.4pt)[探沟 3], anchor: "center")
  // 下部 Chantier Ville Royale II 与灰色探沟块
  mound(224, 404, 22, 18, seed: 7, fill: gray2)
  draw.content(P(190, 394), text(size: 4.4pt)[发掘区 II], anchor: "center")
  draw.content(P(250, 400), text(size: 4.6pt)[发掘区], anchor: "center")
  draw.content(P(250, 408), text(size: 4.6pt)[城], anchor: "center")
  draw.content(P(250, 416), text(size: 4.6pt)[王室 II], anchor: "center")
  mound(238, 436, 24, 12, seed: 11, fill: gray2)
  mound(244, 466, 26, 14, seed: 13, fill: gray2)
  // 右侧与上部灰色长条（宫殿探沟）
  hatch-rect(236, 278, 268, 292, step: 4)
  draw.content(P(286, 232), text(size: 4.6pt)[发掘区], anchor: "center")
  draw.content(P(286, 240), text(size: 4.6pt)[A & B], anchor: "center")
  hatch-rect(282, 292, 316, 304, step: 4)
  draw.content(P(308, 282), text(size: 4.2pt)[发掘区], anchor: "center")
  draw.content(P(308, 288), text(size: 4.2pt)[A], anchor: "center")
  // 右上小灰块（Village perse achéménide）
  draw.rect(P(308, 232), P(324, 244), fill: gray2, stroke: (paint: ink, thickness: 0.4pt))
  draw.content(P(326, 232), text(size: 3.6pt)[村庄], anchor: "center")
  draw.content(P(326, 238), text(size: 3.6pt)[perse], anchor: "center")
  draw.content(P(326, 244), text(size: 3.6pt)[阿契美尼德], anchor: "center")
  // Sondages 1–4 与 1er 标签
  draw.content(P(146, 306), text(size: 3.6pt)[探沟], anchor: "center")
  draw.content(P(146, 312), text(size: 3.6pt)[1], anchor: "center")
  draw.content(P(156, 430), text(size: 3.6pt)[探沟 1], anchor: "center")
  draw.content(P(176, 444), text(size: 3.6pt)[探沟 2], anchor: "center")
  draw.content(P(200, 466), text(size: 3.6pt)[探沟 1er], anchor: "center")
  draw.content(P(292, 420), text(size: 3.6pt)[探沟 4], anchor: "center")
  draw.line(P(288, 414), P(296, 406), stroke: (paint: ink, thickness: 0.4pt))
  // 70.5244 点
  draw.circle(P(238, 392), radius: 2.2 * u, fill: ink, stroke: none)
  draw.content(P(228, 380), text(size: 3.6pt)[70.5244], anchor: "center")
  // 指北针（圆形十字）
  draw.circle(P(330, 452), radius: 9 * u, fill: none, stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(330, 438), P(330, 466), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(316, 452), P(344, 452), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(330, 436), P(327, 442), P(333, 442), close: true, fill: ink, stroke: none)
  // 比例尺 0–300 m
  sbar(296, 480, 24, 6)
  draw.content(P(296, 476), text(size: 3.4pt)[0], anchor: "center")
  draw.content(P(308, 476), text(size: 3.4pt)[100], anchor: "center")
  draw.content(P(320, 476), text(size: 3.4pt)[200], anchor: "center")
  draw.content(P(334, 476), text(size: 3.4pt)[300 m], anchor: "west")
  draw.content(P(286, 500), text(size: 5.0pt)[MISS], anchor: "center")
  draw.content(P(286, 508), text(size: 5.0pt)[探沟 王室城], anchor: "center")
  // 图例（左下）
  let legs = (
    (rgb("#e2e2e2"), "J. 德摩根发掘"),
    (grayf, "R. 德梅克内姆发掘"),
    (gray2, "罗曼·吉尔什曼发掘"),
    (ink, "P. 德米罗什吉发掘"),
  )
  for (i, l) in legs.enumerate() {
    draw.rect(P(140, 452 + i * 12), P(156, 460 + i * 12), fill: l.at(0), stroke: (paint: ink, thickness: 0.35pt))
    draw.content(P(160, 456 + i * 12), text(size: 3.4pt)[#l.at(1)], anchor: "west")
  }

  // ---------- 右面板：大口罐与瓶 ----------
  draw.line(P(380, 196), P(380, 520), P(504, 520), P(504, 196), stroke: (paint: ink, thickness: 0.7pt))
  // 两只小杯
  vessel(406, 222, 50, 46, 34)
  vessel(458, 222, 50, 46, 34)
  // 叠置的敞口盆/盘（多个）
  for (i, y0) in (270, 290, 310, 330, 350, 372).enumerate() {
    let w = 60 + 4 * calc.rem(i, 3)
    draw.line(P(440 - w / 2, y0), P(440 + w / 2, y0), stroke: (paint: ink, thickness: 2.4pt))
    draw.line(P(440 - w / 2, y0), P(440 - w / 2 + 4, y0 + 14), P(440 - w / 2 + 14, y0 + 20), P(440 + w * 0.1, y0 + 20), stroke: (paint: ink, thickness: 0.6pt))
    draw.line(P(440 + w / 2, y0), P(440 + w / 2 - 4, y0 + 14), P(440 + w / 2 - 14, y0 + 20), stroke: (paint: ink, thickness: 2.4pt))
    draw.line(P(440, y0), P(440, y0 + 20), stroke: (paint: rgb("#888888"), thickness: 0.35pt))
  }
  // 大瓶
  vessel(420, 432, 34, 62, 76)
  vessel(482, 400, 26, 46, 64)
  // 右侧小口瓶/壶
  vessel(486, 320, 20, 36, 54)

  // =================================================================
  // 下段：小件遗物
  // =================================================================
  // 长针/小饰件（顶部横线）
  draw.line(P(126, 536), P(176, 536), stroke: (paint: ink, thickness: 0.9pt))
  draw.circle(P(178, 532), radius: 2.6 * u, fill: grayf, stroke: (paint: ink, thickness: 0.4pt))
  // 一排珠饰/环（右侧）
  for (i, bx) in (232, 240, 248, 258, 266, 276, 286, 296, 304).enumerate() {
    if calc.rem(i, 2) == 0 {
      draw.circle(P(bx, 536), radius: 3.4 * u, fill: grayf, stroke: (paint: ink, thickness: 0.4pt))
    } else {
      draw.circle(P(bx, 536), radius: 2.6 * u, fill: white, stroke: (paint: ink, thickness: 0.6pt))
    }
  }
  // 圆盘与剖面（左）
  mound(38, 576, 18, 16, seed: 21, fill: grayf)
  draw.line(P(20, 600), P(56, 600), P(52, 612), P(24, 612), close: true, fill: grayf, stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(28, 606), P(48, 606), stroke: (paint: ink, thickness: 0.4pt))
  // 鸟形器（两件）
  draw.line(P(78, 590), P(84, 566), P(94, 558), P(104, 564), P(106, 580), P(100, 590), P(108, 608), P(84, 608), close: true, fill: grayf, stroke: (paint: ink, thickness: 0.6pt))
  draw.circle(P(96, 574), radius: 3 * u, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(120, 590), P(124, 566), P(136, 558), P(146, 568), P(144, 590), P(150, 608), P(126, 608), close: true, fill: grayf, stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(132, 564), P(130, 588), stroke: (paint: ink, thickness: 0.4pt))
  // 半圆器与两个黑色方孔（中）
  draw.line(P(186, 594), P(186, 574), P(196, 562), P(214, 560), P(226, 572), P(226, 594), close: true, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  draw.circle(P(206, 580), radius: 6 * u, fill: white, stroke: (paint: ink, thickness: 0.6pt))
  draw.rect(P(192, 600), P(204, 612), fill: ink, stroke: none)
  draw.rect(P(210, 600), P(222, 612), fill: ink, stroke: none)
  // 贝壳/花形器（右）
  mound(258, 572, 20, 16, seed: 23, fill: rgb("#d8d8d8"))
  for k in range(7) {
    draw.line(P(258, 572), P(258 + 16 * calc.cos(k * 0.9), 572 + 13 * calc.sin(k * 0.9)), stroke: (paint: ink, thickness: 0.5pt))
  }
  // 柱础/构件残块（最右列）
  draw.line(P(300, 548), P(312, 530), P(328, 526), P(340, 540), P(342, 560), P(328, 574), P(310, 570), close: true, fill: grayf, stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(308, 548), P(322, 544), P(334, 556), P(328, 566), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(310, 590), P(340, 588), P(344, 610), P(322, 620), P(308, 606), close: true, fill: gray2, stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(314, 598), P(336, 600), stroke: (paint: ink, thickness: 0.5pt))
  draw.rect(P(306, 632), P(336, 648), fill: gray2, stroke: (paint: ink, thickness: 0.6pt))

  // 比例尺 0 1 2 3 cm
  sbar(110, 612, 40, 10)
  draw.content(P(108, 606), text(size: 4.0pt)[0], anchor: "center")
  draw.content(P(120, 606), text(size: 4.0pt)[1], anchor: "center")
  draw.content(P(130, 606), text(size: 4.0pt)[2], anchor: "center")
  draw.content(P(142, 606), text(size: 4.0pt)[3 cm], anchor: "center")

  // ---------- 最下排：玻璃/彩陶小件与碗 ----------
  // 小立柱/纹饰残片（左下）
  draw.line(P(16, 652), P(54, 652), P(54, 698), P(20, 698), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  for k in range(6) {
    draw.line(P(20 + k * 6, 656), P(20 + k * 6, 680), stroke: (paint: ink, thickness: 0.5pt))
  }
  draw.line(P(16, 684), P(54, 684), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(18, 698), P(24, 720), P(52, 724), P(54, 700), close: true, fill: grayf, stroke: (paint: ink, thickness: 0.5pt))
  // 莲瓣纹圆盘
  draw.circle(P(100, 706), radius: 20 * u, fill: grayf, stroke: (paint: ink, thickness: 0.6pt))
  for k in range(12) {
    let a = 2 * calc.pi * k / 12
    draw.line(P(100, 706), P(100 + 18 * calc.cos(a), 706 + 18 * calc.sin(a)), stroke: (paint: ink, thickness: 0.45pt))
  }
  draw.circle(P(100, 706), radius: 7 * u, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  // 扇形贝片
  draw.line(P(158, 690), P(170, 674), P(186, 672), P(192, 684), P(184, 696), P(166, 700), close: true, fill: grayf, stroke: (paint: ink, thickness: 0.5pt))
  for k in range(5) {
    draw.line(P(166, 690), P(172 + k * 4, 676), stroke: (paint: ink, thickness: 0.35pt))
  }
  draw.rect(P(196, 676), P(204, 700), fill: gray2, stroke: (paint: ink, thickness: 0.4pt))
  // 小壶（带方框）
  draw.rect(P(212, 676), P(232, 698), fill: white, stroke: (paint: ink, thickness: 0.6pt))
  draw.circle(P(222, 686), radius: 6 * u, fill: grayf, stroke: (paint: ink, thickness: 0.5pt))
  draw.circle(P(222, 686), radius: 2.4 * u, fill: white, stroke: (paint: ink, thickness: 0.4pt))
  // 比例尺 5 cm
  sbar(238, 678, 20, 4)
  draw.content(P(264, 678), text(size: 4.0pt)[5 cm], anchor: "west")
  // 彩陶碗（右侧 4 件）
  for (i, bx) in (320, 400, 470).enumerate() {
    draw.line(P(bx - 22, 678), P(bx + 22, 678), stroke: (paint: ink, thickness: 1.2pt))
    draw.line(P(bx - 22, 678), P(bx - 18, 694), P(bx - 6, 702), P(bx + 6, 702), P(bx + 18, 694), P(bx + 22, 678), close: true, fill: grayf, stroke: (paint: ink, thickness: 0.6pt))
    draw.line(P(bx + 4, 678), P(bx + 4, 702), stroke: (paint: ink, thickness: 3.0pt))
  }
  // 小杯（底部）
  vessel(236, 706, 22, 18, 22)
  // 扇形贝片（第二片）
  draw.line(P(160, 720), P(176, 704), P(192, 708), P(190, 724), P(170, 730), close: true, fill: grayf, stroke: (paint: ink, thickness: 0.5pt))
  // 细长铜/骨器
  draw.line(P(206, 722), P(248, 726), stroke: (paint: ink, thickness: 1.2pt))
  draw.circle(P(252, 726), radius: 2.4 * u, fill: ink, stroke: none)
})
