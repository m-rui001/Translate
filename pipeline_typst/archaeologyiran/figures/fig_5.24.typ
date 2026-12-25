// =====================================================================
// 图 5.24 —— 阿里科什（Ali Kosh）遗址随时间的动物利用
// 原图：figures/fig_5.24.jpg（872×382）
// 说明：表格状“风筝图”：7 个遗址层位（Bayat → Bus Mordeh）为行，
//       14 类动物为列；灰色纺锤形条带宽度表示该层位动物总数的比例，
//       条带内配黑色动物剪影。顶部箭头标注 DOMESTIC（家养）与
//       AQUATIC RESOURCES（水生资源）两类；右上角为 0–50% 比例尺。
//       剪影为简化矢量形状，位置与条带宽度按原图目测近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 872
#let H = 382
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.6pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#c9c9c9")
#let grid = rgb("#9a9a9a")

// 行 / 列边界（像素坐标）
#let row-y = (44, 94, 141, 189, 237, 284, 332, 377)
#let col-x = (3, 56, 147, 210, 290, 370, 430, 500, 540, 570, 620, 665, 715, 765, 815, 868)
#let col-c = (101, 178, 250, 330, 400, 465, 520, 555, 595, 642, 690, 740, 790, 841)

// 椭圆多边形（用于动物躯干，可缩放）
#let ell(cx, cy, rx, ry, fill: ink, n: 18, white-eye: false) = {
  let pts = ()
  for i in range(n) {
    let a = 2 * calc.pi * i / n
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}

// 粗线肢体
#let limb(x0, y0, x1, y1, w: 2.2pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: ink, thickness: w, cap: "round"))
}

// 简化动物剪影：kind 决定形态，s 为缩放
#let animal(cx, cy, kind, s: 1.0) = {
  if kind == "绵羊" {
    // 绵羊/山羊：躯干 + 头 + 卷角 + 四肢
    ell(cx, cy, 18 * s, 9 * s)
    ell(cx + 15 * s, cy - 10 * s, 5.5 * s, 6.5 * s)
    ell(cx + 20 * s, cy - 8 * s, 3.5 * s, 2.6 * s)
    // 卷角
    draw.line(P(cx + 13 * s, cy - 16 * s), P(cx + 9 * s, cy - 20 * s), P(cx + 4 * s, cy - 18 * s), P(cx + 3 * s, cy - 12 * s), stroke: (paint: ink, thickness: 2.4pt * s, cap: "round"))
    // 腿
    for dx in (-12, -6, 7, 12) {
      limb(cx + dx * s, cy + 6 * s, cx + (dx + 1) * s, cy + 17 * s, w: 2.4pt * s)
    }
    // 尾
    limb(cx - 18 * s, cy, cx - 21 * s, cy + 7 * s, w: 2.0pt * s)
  } else if kind == "牛" {
    ell(cx, cy, 23 * s, 10.5 * s)
    ell(cx + 20 * s, cy - 6 * s, 6.5 * s, 7.5 * s)
    ell(cx + 25 * s, cy - 3 * s, 4 * s, 3.2 * s)
    // 牛角
    draw.line(P(cx + 18 * s, cy - 12 * s), P(cx + 17 * s, cy - 19 * s), P(cx + 12 * s, cy - 21 * s), stroke: (paint: ink, thickness: 2.2pt * s, cap: "round"))
    draw.line(P(cx + 23 * s, cy - 12 * s), P(cx + 26 * s, cy - 18 * s), P(cx + 31 * s, cy - 19 * s), stroke: (paint: ink, thickness: 2.2pt * s, cap: "round"))
    for dx in (-16, -9, 9, 16) {
      limb(cx + dx * s, cy + 7 * s, cx + dx * s, cy + 20 * s, w: 3.0pt * s)
    }
    limb(cx - 23 * s, cy - 1 * s, cx - 26 * s, cy + 14 * s, w: 2.0pt * s)
  } else if kind == "狗" {
    ell(cx, cy, 14 * s, 6 * s)
    ell(cx + 14 * s, cy - 5 * s, 5.5 * s, 5 * s)
    ell(cx + 19 * s, cy - 3 * s, 3.5 * s, 2.6 * s)
    // 耳
    draw.line(P(cx + 11 * s, cy - 9 * s), P(cx + 12 * s, cy - 14 * s), P(cx + 15 * s, cy - 9 * s), close: true, fill: ink, stroke: none)
    // 上翘尾
    draw.line(P(cx - 14 * s, cy - 2 * s), P(cx - 21 * s, cy - 8 * s), P(cx - 22 * s, cy - 14 * s), stroke: (paint: ink, thickness: 2.4pt * s, cap: "round"))
    for dx in (-10, -5, 6, 12) {
      limb(cx + dx * s, cy + 4 * s, cx + (dx + 1) * s, cy + 14 * s, w: 2.2pt * s)
    }
  } else if kind == "瞪羚" {
    ell(cx, cy, 15 * s, 7 * s)
    // 细颈与头
    draw.line(P(cx + 12 * s, cy - 3 * s), P(cx + 17 * s, cy - 12 * s), stroke: (paint: ink, thickness: 4.0pt * s, cap: "round"))
    ell(cx + 19 * s, cy - 15 * s, 4.5 * s, 3.6 * s)
    ell(cx + 24 * s, cy - 14 * s, 3 * s, 2.2 * s)
    // 长角（两枝向后上方）
    draw.line(P(cx + 17 * s, cy - 18 * s), P(cx + 10 * s, cy - 28 * s), stroke: (paint: ink, thickness: 1.5pt * s, cap: "round"))
    draw.line(P(cx + 19 * s, cy - 18 * s), P(cx + 13 * s, cy - 29 * s), stroke: (paint: ink, thickness: 1.5pt * s, cap: "round"))
    // 细长腿
    for dx in (-10, -5, 7, 12) {
      limb(cx + dx * s, cy + 5 * s, cx + (dx + 1) * s, cy + 21 * s, w: 1.6pt * s)
    }
    limb(cx - 15 * s, cy - 1 * s, cx - 18 * s, cy + 8 * s, w: 1.8pt * s)
  } else if kind == "野驴" {
    ell(cx, cy, 19 * s, 7.5 * s)
    // 颈
    draw.line(P(cx + 14 * s, cy - 3 * s), P(cx + 18 * s, cy - 12 * s), stroke: (paint: ink, thickness: 5.5pt * s, cap: "round"))
    ell(cx + 21 * s, cy - 15 * s, 5.5 * s, 4.2 * s)
    // 耳
    draw.line(P(cx + 19 * s, cy - 19 * s), P(cx + 18 * s, cy - 24 * s), P(cx + 21 * s, cy - 19 * s), close: true, fill: ink, stroke: none)
    draw.line(P(cx + 23 * s, cy - 19 * s), P(cx + 25 * s, cy - 24 * s), P(cx + 26 * s, cy - 18 * s), close: true, fill: ink, stroke: none)
    // 鬃毛
    draw.line(P(cx + 12 * s, cy - 7 * s), P(cx + 16 * s, cy - 13 * s), stroke: (paint: ink, thickness: 2.4pt * s))
    for dx in (-14, -8, 9, 15) {
      limb(cx + dx * s, cy + 5 * s, cx + (dx + 1) * s, cy + 19 * s, w: 2.2pt * s)
    }
    // 尾
    draw.line(P(cx - 19 * s, cy - 2 * s), P(cx - 23 * s, cy + 8 * s), stroke: (paint: ink, thickness: 2.4pt * s, cap: "round"))
  } else if kind == "wildox" {
    ell(cx, cy, 21 * s, 11 * s)
    ell(cx + 19 * s, cy - 3 * s, 7 * s, 7 * s)
    ell(cx + 25 * s, cy + 1 * s, 4.5 * s, 3.4 * s)
    // 粗大弯角
    draw.line(P(cx + 16 * s, cy - 8 * s), P(cx + 12 * s, cy - 15 * s), P(cx + 4 * s, cy - 16 * s), stroke: (paint: ink, thickness: 3.0pt * s, cap: "round"))
    draw.line(P(cx + 22 * s, cy - 9 * s), P(cx + 27 * s, cy - 16 * s), P(cx + 33 * s, cy - 15 * s), stroke: (paint: ink, thickness: 3.0pt * s, cap: "round"))
    for dx in (-15, -8, 8, 15) {
      limb(cx + dx * s, cy + 7 * s, cx + dx * s, cy + 21 * s, w: 3.6pt * s)
    }
    limb(cx - 21 * s, cy - 1 * s, cx - 24 * s, cy + 12 * s, w: 2.4pt * s)
  } else if kind == "猪" {
    ell(cx, cy, 17 * s, 9.5 * s)
    ell(cx + 16 * s, cy - 1 * s, 7.5 * s, 6.5 * s)
    ell(cx + 23 * s, cy + 1 * s, 4 * s, 3.4 * s)
    // 耳
    draw.line(P(cx + 12 * s, cy - 6 * s), P(cx + 13 * s, cy - 12 * s), P(cx + 17 * s, cy - 7 * s), close: true, fill: ink, stroke: none)
    // 短腿
    for dx in (-12, -5, 7, 14) {
      limb(cx + dx * s, cy + 6 * s, cx + dx * s, cy + 14 * s, w: 3.0pt * s)
    }
    limb(cx - 17 * s, cy - 3 * s, cx - 20 * s, cy + 2 * s, w: 2.0pt * s)
  } else if kind == "狐" {
    ell(cx, cy, 11 * s, 5 * s)
    ell(cx + 12 * s, cy - 5 * s, 5 * s, 4.4 * s)
    ell(cx + 18 * s, cy - 4 * s, 3.6 * s, 2.4 * s)
    // 尖耳
    draw.line(P(cx + 9 * s, cy - 7 * s), P(cx + 9 * s, cy - 14 * s), P(cx + 13 * s, cy - 8 * s), close: true, fill: ink, stroke: none)
    draw.line(P(cx + 13 * s, cy - 8 * s), P(cx + 15 * s, cy - 14 * s), P(cx + 16 * s, cy - 6 * s), close: true, fill: ink, stroke: none)
    // 蓬松尾
    ell(cx - 13 * s, cy + 1 * s, 7 * s, 3.6 * s)
    for dx in (-7, -3, 4, 8) {
      limb(cx + dx * s, cy + 4 * s, cx + (dx + 1) * s, cy + 13 * s, w: 2.0pt * s)
    }
  } else if kind == "crane" {
    // 鹤：身体 + 长颈 + 长喙 + 长腿
    ell(cx, cy, 9 * s, 5.5 * s)
    draw.line(P(cx + 4 * s, cy - 3 * s), P(cx + 9 * s, cy - 12 * s), P(cx + 12 * s, cy - 20 * s), stroke: (paint: ink, thickness: 3.0pt * s, cap: "round"))
    ell(cx + 13 * s, cy - 22 * s, 3.2 * s, 2.8 * s)
    // 长喙
    draw.line(P(cx + 15 * s, cy - 23 * s), P(cx + 27 * s, cy - 21 * s), stroke: (paint: ink, thickness: 1.8pt * s, cap: "round"))
    // 腿
    limb(cx - 2 * s, cy + 4 * s, cx - 3 * s, cy + 22 * s, w: 1.6pt * s)
    limb(cx + 3 * s, cy + 4 * s, cx + 5 * s, cy + 22 * s, w: 1.6pt * s)
    limb(cx - 3 * s, cy + 22 * s, cx + 3 * s, cy + 23 * s, w: 1.3pt * s)
    limb(cx + 5 * s, cy + 22 * s, cx + 11 * s, cy + 23 * s, w: 1.3pt * s)
  } else if kind == "鸟" {
    ell(cx, cy, 8 * s, 4.6 * s)
    ell(cx + 7 * s, cy - 5 * s, 3.4 * s, 3.2 * s)
    draw.line(P(cx + 9 * s, cy - 5 * s), P(cx + 14 * s, cy - 4 * s), stroke: (paint: ink, thickness: 1.6pt * s, cap: "round"))
    limb(cx - 1 * s, cy + 4 * s, cx - 2 * s, cy + 13 * s, w: 1.5pt * s)
    limb(cx + 3 * s, cy + 4 * s, cx + 4 * s, cy + 13 * s, w: 1.5pt * s)
    // 尾
    draw.line(P(cx - 8 * s, cy), P(cx - 14 * s, cy - 3 * s), stroke: (paint: ink, thickness: 2.0pt * s, cap: "round"))
  } else if kind == "龟" {
    ell(cx, cy, 12 * s, 8 * s)
    // 壳纹
    draw.line(P(cx - 6 * s, cy - 4 * s), P(cx + 6 * s, cy - 4 * s), stroke: (paint: white, thickness: 0.8pt))
    draw.line(P(cx - 7 * s, cy), P(cx + 7 * s, cy), stroke: (paint: white, thickness: 0.8pt))
    draw.line(P(cx - 5 * s, cy + 4 * s), P(cx + 5 * s, cy + 4 * s), stroke: (paint: white, thickness: 0.8pt))
    // 头
    ell(cx + 14 * s, cy, 4.2 * s, 3 * s)
    // 四肢
    ell(cx - 10 * s, cy - 8 * s, 3.6 * s, 2.2 * s)
    ell(cx - 10 * s, cy + 8 * s, 3.6 * s, 2.2 * s)
    ell(cx + 7 * s, cy - 8 * s, 3.6 * s, 2.2 * s)
    ell(cx + 7 * s, cy + 8 * s, 3.6 * s, 2.2 * s)
    // 尾
    draw.line(P(cx - 12 * s, cy), P(cx - 17 * s, cy + 1 * s), stroke: (paint: ink, thickness: 2.0pt * s, cap: "round"))
  } else if kind == "鱼" {
    ell(cx, cy, 13 * s, 5.2 * s)
    // 尾鳍
    draw.line(P(cx - 12 * s, cy), P(cx - 22 * s, cy - 6 * s), P(cx - 19 * s, cy), P(cx - 22 * s, cy + 6 * s), close: true, fill: ink, stroke: none)
    // 背鳍
    draw.line(P(cx - 3 * s, cy - 5 * s), P(cx + 1 * s, cy - 11 * s), P(cx + 5 * s, cy - 5 * s), close: true, fill: ink, stroke: none)
    // 眼
    draw.circle(P(cx + 8 * s, cy - 1.5 * s), radius: 1.3 * s * u, fill: white, stroke: none)
  } else if kind == "蟹" {
    ell(cx, cy, 8 * s, 5 * s)
    // 螯（两侧圆钳）
    ell(cx - 10 * s, cy - 4 * s, 3.6 * s, 2.8 * s)
    ell(cx + 10 * s, cy - 4 * s, 3.6 * s, 2.8 * s)
    draw.line(P(cx - 12 * s, cy - 6 * s), P(cx - 16 * s, cy - 10 * s), stroke: (paint: ink, thickness: 2.2pt * s, cap: "round"))
    draw.line(P(cx + 12 * s, cy - 6 * s), P(cx + 16 * s, cy - 10 * s), stroke: (paint: ink, thickness: 2.2pt * s, cap: "round"))
    // 步足
    for k in range(3) {
      limb(cx - 7 * s + k * 2 * s, cy + 4 * s, cx - 12 * s + k * 3 * s, cy + 11 * s, w: 1.5pt * s)
      limb(cx + 7 * s - k * 2 * s, cy + 4 * s, cx + 12 * s - k * 3 * s, cy + 11 * s, w: 1.5pt * s)
    }
    // 眼
    draw.circle(P(cx - 2 * s, cy - 5 * s), radius: 1.1 * s * u, fill: ink, stroke: none)
    draw.circle(P(cx + 2 * s, cy - 5 * s), radius: 1.1 * s * u, fill: ink, stroke: none)
  } else if kind == "蚌" {
    // 双壳贝：上下两片壳体
    ell(cx, cy - 2 * s, 11 * s, 4 * s)
    ell(cx, cy + 2.5 * s, 11 * s, 4 * s)
    // 壳内白线
    draw.line(P(cx - 8 * s, cy - 2 * s), P(cx + 8 * s, cy - 2 * s), stroke: (paint: white, thickness: 0.7pt))
    draw.line(P(cx - 8 * s, cy + 2.5 * s), P(cx + 8 * s, cy + 2.5 * s), stroke: (paint: white, thickness: 0.7pt))
  }
}

// 灰色纺锤形条带：pts 为 (y, x左, x右)
#let kite(pts, fill: gray) = {
  let out = ()
  for p in pts { out.push(P(p.at(1), p.at(0))) }
  for i in range(pts.len()).rev() {
    let p = pts.at(i)
    out.push(P(p.at(2), p.at(0)))
  }
  draw.line(..out, close: true, fill: fill, stroke: (paint: rgb("#8a8a8a"), thickness: 0.5pt))
}

// 双向箭头括号（顶部）
#let bracket(x0, x1, y, label) = {
  draw.line(P(x0, y), P(x1, y), stroke: (paint: ink, thickness: 0.6pt))
  // 左箭头
  draw.line(P(x0, y), P(x0 + 8, y - 3.5), P(x0 + 8, y + 3.5), close: true, fill: ink, stroke: none)
  // 右箭头
  draw.line(P(x1, y), P(x1 - 8, y - 3.5), P(x1 - 8, y + 3.5), close: true, fill: ink, stroke: none)
  draw.content(P((x0 + x1) / 2, y - 9), text(size: 6.4pt)[#label], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 灰色纺锤形条带 ----------
  // Caprines（绵羊/山羊）
  kite(((44, 104, 152), (70, 96, 162), (94, 88, 168), (120, 82, 172), (141, 78, 172), (165, 74, 170), (189, 74, 168), (213, 78, 140), (237, 80, 128), (260, 70, 140), (284, 60, 160), (310, 56, 164), (332, 56, 160), (355, 60, 155), (377, 64, 148)))
  // 家养化虚线（Caprines 条带内）
  let dashpts = ((108, 44), (107, 80), (104, 110), (100, 140), (104, 175), (110, 210), (122, 250), (128, 290), (133, 330), (138, 377))
  draw.line(..dashpts.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 0.6pt, dash: (2.4pt, 2pt)))
  // Cattle
  kite(((44, 174, 186), (94, 172, 190), (141, 170, 196), (189, 164, 204), (220, 164, 206), (237, 170, 200), (250, 180, 188)))
  // Canis
  kite(((44, 228, 238), (94, 226, 240), (141, 224, 246), (160, 226, 252), (175, 236, 250), (189, 240, 246)))
  // Canis 上部虚延长线
  draw.line(P(230, 44), P(230, 94), stroke: (paint: ink, thickness: 0.5pt, dash: (2pt, 2pt)))
  draw.line(P(236, 44), P(236, 94), stroke: (paint: ink, thickness: 0.5pt, dash: (2pt, 2pt)))
  // Gazelle
  kite(((44, 322, 344), (94, 324, 350), (141, 320, 354), (189, 312, 358), (237, 306, 360), (284, 308, 362), (332, 310, 360), (377, 314, 352)))
  // Onager
  kite(((44, 394, 408), (94, 394, 410), (141, 396, 412), (189, 392, 414), (237, 384, 420), (284, 372, 430), (332, 380, 424), (377, 390, 412)))
  // Wild ox
  kite(((44, 458, 468), (94, 458, 470), (141, 458, 472), (189, 456, 476), (237, 450, 482), (284, 444, 488), (332, 450, 482), (377, 458, 472)))
  // Pig
  kite(((141, 512, 522), (165, 510, 530), (189, 508, 534), (213, 510, 534), (237, 516, 528), (250, 520, 524)))
  // Fox
  kite(((44, 548, 560), (60, 546, 564), (76, 548, 562), (94, 552, 560)))
  // Other small mammals
  kite(((141, 588, 598), (189, 586, 602), (237, 584, 606), (284, 588, 602), (332, 590, 600), (377, 592, 598)))
  // Birds
  kite(((44, 636, 646), (80, 632, 650), (110, 624, 658), (141, 624, 660), (165, 622, 660), (189, 626, 656), (213, 630, 652), (237, 634, 648), (284, 636, 646), (332, 638, 644)))
  // Turtle（细条带，间断）
  draw.line(P(686, 44), P(686, 120), stroke: (paint: grid, thickness: 0.5pt))
  draw.line(P(692, 44), P(692, 120), stroke: (paint: grid, thickness: 0.5pt))
  kite(((141, 682, 690), (189, 680, 692), (237, 684, 690), (284, 684, 690)))
  kite(((300, 686, 692), (332, 684, 692), (377, 686, 690)))
  // Fish
  kite(((189, 736, 742), (213, 732, 748), (237, 726, 756), (260, 724, 758), (284, 728, 754), (310, 732, 748), (332, 734, 744), (377, 736, 742)))
  // Crab
  kite(((237, 784, 790), (260, 780, 798), (284, 778, 800), (310, 780, 798), (332, 784, 792)))
  // Mussel
  kite(((213, 834, 840), (237, 830, 846), (260, 826, 850), (284, 830, 846), (310, 834, 842), (332, 836, 840), (377, 836, 842)))
  // Fox 上部细条带（Bayat）
  kite(((44, 552, 556), (60, 550, 558), (76, 552, 556)), fill: rgb("#dedede"))

  // ---------- 表格网格 ----------
  for y in row-y {
    draw.line(P(3, y), P(868, y), stroke: (paint: grid, thickness: 0.5pt))
  }
  for x in col-x {
    draw.line(P(x, 44), P(x, 377), stroke: (paint: grid, thickness: 0.45pt))
  }
  // 外框（左、右、顶）
  draw.line(P(3, 44), P(3, 377), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(868, 44), P(868, 377), stroke: (paint: ink, thickness: 0.8pt))
  // 部分竖向网格用虚线（Canis、Pig 等列）
  for x in (290, 430, 570) {
    draw.line(P(x, 120), P(x, 220), stroke: (paint: grid, thickness: 0.4pt, dash: (2pt, 2pt)))
  }

  // ---------- 动物剪影 ----------
  animal(556, 58, "狐", s: 0.9)
  animal(128, 116, "绵羊", s: 0.92)
  animal(178, 160, "牛", s: 0.86)
  animal(646, 160, "crane", s: 0.92)
  animal(646, 208, "鸟", s: 0.9)
  animal(240, 200, "狗", s: 0.9)
  animal(524, 198, "猪", s: 0.9)
  animal(332, 252, "瞪羚", s: 0.9)
  animal(400, 246, "野驴", s: 0.88)
  animal(742, 250, "鱼", s: 0.95)
  animal(842, 250, "蚌", s: 0.85)
  animal(688, 290, "龟", s: 0.9)
  animal(792, 296, "蟹", s: 0.9)
  animal(466, 296, "wildox", s: 0.88)
  animal(120, 346, "绵羊", s: 0.98)

  // ---------- 行标签（遗址层位） ----------
  let sites = (
    ("Bayat", 69),
    ("Mehmeh", 118),
    ("Khazineh", 165),
    ("Sabz", 213),
    ("Mohammad|Jaffar", 252),
    ("Ali|Kosh", 300),
    ("Bus|Mordeh", 346),
  )
  for (name, yy) in sites {
    if name.contains("|") {
      let parts = name.split("|")
      draw.content(P(10, yy - 5), text(size: 6.6pt)[#parts.at(0)], anchor: "west")
      draw.content(P(10, yy + 6), text(size: 6.6pt)[#parts.at(1)], anchor: "west")
    } else {
      draw.content(P(10, yy), text(size: 6.6pt)[#name], anchor: "west")
    }
  }

  // ---------- 列标签（动物类别） ----------
  let taxa = (
    (101, "山羊类"), (178, "牛"), (250, "犬属"), (330, "瞪羚"),
    (400, "野驴"), (465, "野牛"), (520, "猪"), (555, "狐"),
    (595, "其他|小|哺乳动物"), (642, "鸟"), (690, "龟"),
    (740, "鱼"), (790, "蟹"), (841, "蚌"),
  )
  for (xx, name) in taxa {
    if name.contains("|") {
      let parts = name.split("|")
      for (i, p) in parts.enumerate() {
        draw.content(P(xx, 14 + i * 9), text(size: 5.2pt)[#p], anchor: "center")
      }
    } else {
      draw.content(P(xx, 34), text(size: 6.2pt)[#name], anchor: "center")
    }
  }

  // ---------- 顶部分类箭头 ----------
  bracket(56, 210, 12, "生活")
  bracket(665, 868, 12, "AQUATIC RESOURCES")

  // ---------- 右上角比例尺 ----------
  draw.content(P(760, 58), text(size: 5.6pt)[0], anchor: "center")
  draw.line(P(760, 62), P(842, 62), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(760, 59), P(760, 65), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(842, 59), P(842, 65), stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(842, 58), text(size: 5.6pt)[50%], anchor: "center")
  draw.content(P(801, 72), text(size: 5.4pt)[比例 的 总计], anchor: "center")
  draw.content(P(801, 81), text(size: 5.4pt)[animals shown], anchor: "center")
})
