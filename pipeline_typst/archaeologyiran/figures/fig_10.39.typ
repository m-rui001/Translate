// =====================================================================
// 图 10.39 —— 巴比伦与苏萨-埃兰印章（Siegel）印模摹本
// 原图：figures/fig_10.39.jpg（697×757）
// 说明：分为两节：I.1 Babylonische Siegel（Siegel 1–5，古巴比伦时期印章）；
//       I.2 Susoelamische Siegel（Siegel 6–11，苏萨-埃兰印章）；
//       各印章以两条水平线表示印面滚动展开的宽度，下方注 "Siegel n"；
//       中部有 0–4 cm 比例尺。画面内容含人物、坐像、祭坛/台座、动物、
//       楔形文字栏与格纹块等；此处以简化线条人物与楔形符号块示意重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 697
#let H = 757
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let soft = rgb("#777777")

// ---------- 印章条带（上下两条水平线） ----------
#let strip(x0, x1, y0, y1, th: 0.9pt) = {
  draw.line(P(x0, y0), P(x1, y0), stroke: (paint: ink, thickness: th))
  draw.line(P(x0, y1), P(x1, y1), stroke: (paint: ink, thickness: th))
}
// 名称
#let cap(x, y, s, sz: 9pt, style: "normal", weight: "regular") = {
  draw.content(P(x, y), text(size: sz, style: style, weight: weight)[#s], anchor: "center")
}
// ---------- 楔形文字小符号（单个） ----------
#let cune(kx, ky, h) = {
  let st = (paint: ink, thickness: 0.55pt)
  draw.line(P(kx - h * 0.35, ky), P(kx + h * 0.35, ky), stroke: st)
  if calc.even(int(ky)) {
    draw.line(P(kx, ky - h * 0.3), P(kx, ky + h * 0.3), stroke: st)
  } else {
    draw.line(P(kx - h * 0.2, ky - h * 0.25), P(kx + h * 0.2, ky + h * 0.25), stroke: st)
  }
  draw.line(P(kx - h * 0.25, ky + h * 0.22), P(kx + h * 0.1, ky + h * 0.22), stroke: st)
}
// 楔形文字栏（矩形内按行/列排布符号）
#let cblock(x0, y0, x1, y1, cols: 3, rows: 9, seed: 1, frame: false) = {
  if frame {
    draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: (paint: ink, thickness: 0.8pt))
  }
  for r in range(rows) {
    let yy = y0 + (r + 0.5) * (y1 - y0) / rows
    for c in range(cols) {
      let xx = x0 + (c + 0.5) * (x1 - x0) / cols
      if calc.rem(r * 3 + c * 5 + seed, 7) != 0 {
        cune(xx, yy, (x1 - x0) / cols * 0.7)
      }
    }
  }
}
// 小符号横带（如 Siegel 6 上下缘的刻符带）
#let cband(x0, x1, y, h: 12, n: 40) = {
  for i in range(n) {
    let xx = x0 + (i + 0.5) * (x1 - x0) / n
    cune(xx, y + (if calc.even(i) { -1.5 } else { 1.5 }), h * 0.8)
  }
}
// 格纹块（编织/篱笆纹）
#let lattice(x0, y0, x1, y1, nx: 6, ny: 6) = {
  for i in range(nx + 1) {
    let xx = x0 + i * (x1 - x0) / nx
    draw.line(P(xx, y0), P(xx, y1), stroke: (paint: ink, thickness: 0.6pt))
  }
  for j in range(ny + 1) {
    let yy = y0 + j * (y1 - y0) / ny
    draw.line(P(x0, yy), P(x1, yy), stroke: (paint: ink, thickness: 0.6pt))
  }
}
// ---------- 站立人物 ----------
#let stand(cx, base, h, raised: false, mace: false) = {
  let r = h * 0.075
  draw.circle(P(cx, base - h + r), radius: r * L, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 身躯（长袍）
  draw.line(close: true, P(cx - h * 0.10, base - h + 2 * r), P(cx + h * 0.10, base - h + 2 * r),
    P(cx + h * 0.13, base - h * 0.45), P(cx + h * 0.16, base), P(cx - h * 0.16, base),
    P(cx - h * 0.13, base - h * 0.45), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 手臂
  draw.line(P(cx - h * 0.10, base - h + 0.22 * h), P(cx - h * 0.22, base - h * 0.55), stroke: (paint: ink, thickness: 0.8pt))
  if raised {
    draw.line(P(cx + h * 0.10, base - h + 0.22 * h), P(cx + h * 0.24, base - h * 0.78), stroke: (paint: ink, thickness: 0.8pt))
  } else {
    draw.line(P(cx + h * 0.10, base - h + 0.22 * h), P(cx + h * 0.22, base - h * 0.50), stroke: (paint: ink, thickness: 0.8pt))
  }
  if mace {
    draw.line(P(cx + h * 0.24, base - h * 0.78), P(cx + h * 0.30, base - h), stroke: (paint: ink, thickness: 0.9pt))
    draw.circle(P(cx + h * 0.30, base - h), radius: r * 0.9 * L, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  }
  // 腰带
  draw.line(P(cx - h * 0.12, base - h * 0.50), P(cx + h * 0.12, base - h * 0.50), stroke: (paint: ink, thickness: 0.7pt))
}
// ---------- 坐姿人物（侧坐于方凳，面向 flip 方向） ----------
#let sit(cx, base, h, flip: false, fancy: false) = {
  let dir = if flip { -1 } else { 1 }
  let r = h * 0.085
  // 头
  draw.circle(P(cx, base - h + r), radius: r * L, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 上身
  draw.line(close: true, P(cx - h * 0.12, base - h * 0.45), P(cx - h * 0.12, base - h + 2 * r),
    P(cx + h * 0.12, base - h + 2 * r), P(cx + h * 0.14, base - h * 0.45),
    fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 盘腿长袍
  draw.line(close: true, P(cx - h * 0.16, base - h * 0.45), P(cx + h * 0.16, base - h * 0.45),
    P(cx + h * 0.36 * 1, base - h * 0.06), P(cx + h * 0.24, base), P(cx - h * 0.18, base),
    fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 手臂前伸
  draw.line(P(cx + dir * h * 0.10, base - h * 0.70), P(cx + dir * h * 0.34, base - h * 0.55), stroke: (paint: ink, thickness: 0.8pt))
  if fancy {
    // 格纹裙（Siegel 11）
    for i in range(6) {
      draw.line(P(cx - h * 0.16 + i * h * 0.068, base - h * 0.45), P(cx - h * 0.06 + i * h * 0.068, base), stroke: (paint: ink, thickness: 0.5pt))
    }
    for j in range(5) {
      draw.line(P(cx - h * 0.17, base - h * 0.37 + j * h * 0.075), P(cx + h * 0.26, base - h * 0.37 + j * h * 0.075), stroke: (paint: ink, thickness: 0.5pt))
    }
  }
}
// ---------- 动物（羚羊/牛，简化侧影） ----------
#let animal(cx, base, w, hgt) = {
  // 躯干
  draw.line(close: true, P(cx - w * 0.4, base - hgt * 0.62), P(cx + w * 0.3, base - hgt * 0.58),
    P(cx + w * 0.36, base - hgt * 0.42), P(cx + w * 0.2, base - hgt * 0.30),
    P(cx - w * 0.32, base - hgt * 0.34), P(cx - w * 0.42, base - hgt * 0.48),
    fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 头与角
  draw.line(P(cx + w * 0.36, base - hgt * 0.58), P(cx + w * 0.5, base - hgt * 0.78), stroke: (paint: ink, thickness: 0.8pt))
  draw.circle(P(cx + w * 0.52, base - hgt * 0.82), radius: hgt * 0.08 * L, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(cx + w * 0.52, base - hgt * 0.88), P(cx + w * 0.62, base - hgt), stroke: (paint: ink, thickness: 0.8pt))
  // 腿
  for lx in (-0.3, -0.14, 0.1, 0.26) {
    draw.line(P(cx + w * lx, base - hgt * 0.32), P(cx + w * lx, base), stroke: (paint: ink, thickness: 0.8pt))
  }
  // 尾
  draw.line(P(cx - w * 0.42, base - hgt * 0.55), P(cx - w * 0.54, base - hgt * 0.42), stroke: (paint: ink, thickness: 0.8pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== I.1 Babylonische Siegel ====================
  cap(606, 16, "I.1 Babylonische Siegel", sz: 9.0pt, weight: "bold")

  // ---- Siegel 1：摔跤者与羚羊 ----
  strip(15, 300, 32, 128)
  // 弯腰搏斗的人（简化：低头弯腰、举臂、双腿叉立）
  draw.circle(P(88, 66), radius: 8 * L, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(90, 74), P(104, 96), P(96, 120), stroke: (paint: ink, thickness: 0.9pt))   // 躯干
  draw.line(P(92, 78), P(70, 60), P(60, 72), stroke: (paint: ink, thickness: 0.8pt))     // 上举臂
  draw.line(P(104, 96), P(122, 84), stroke: (paint: ink, thickness: 0.8pt))               // 前伸臂
  draw.line(P(96, 120), P(78, 124), stroke: (paint: ink, thickness: 0.9pt))               // 左腿
  draw.line(P(96, 120), P(108, 124), stroke: (paint: ink, thickness: 0.9pt))              // 右腿
  draw.line(P(92, 90), P(102, 104), stroke: (paint: ink, thickness: 0.7pt))               // 腰带
  // 前方羚羊
  animal(142, 124, 42, 40)
  cap(145, 160, "Siegel 1")

  // ---- Siegel 2：楔形文字栏 + 四立姿人物 ----
  strip(240, 490, 28, 150)
  // 左侧楔形文字栏（三列）
  draw.rect(P(250, 32), P(330, 148), fill: none, stroke: (paint: ink, thickness: 0.8pt))
  cblock(254, 36, 286, 144, cols: 1, rows: 7, seed: 2)
  cblock(290, 36, 312, 144, cols: 1, rows: 7, seed: 4)
  cblock(314, 36, 328, 144, cols: 1, rows: 7, seed: 6)
  // 四名立姿人物（右）
  stand(352, 146, 104, raised: true)
  stand(392, 146, 100)
  stand(430, 146, 104, mace: true)
  stand(462, 146, 100, raised: true)
  cap(362, 176, "Siegel 2")

  // ---- Siegel 3：宴饮场景 ----
  strip(520, 690, 45, 100)
  // 左坐者 + 桌 + 右坐者 + 侍者
  sit(545, 98, 68, fancy: false)
  draw.rect(P(560, 72), P(590, 98), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(562, 84), P(588, 84), stroke: (paint: ink, thickness: 0.6pt))
  draw.rect(P(562, 62), P(578, 72), fill: white, stroke: (paint: ink, thickness: 0.7pt))
  sit(626, 98, 68, flip: true)
  stand(662, 99, 66, raised: true)
  draw.line(P(596, 98), P(612, 98), stroke: (paint: ink, thickness: 0.8pt))
  cap(618, 160, "Siegel 3")

  // ---- Siegel 4：戴眼镜状冠饰的人像 + 楔形栏 ----
  strip(10, 200, 190, 268)
  stand(78, 264, 96, raised: true)
  // 面部"眼镜"状环（简化）
  draw.circle(P(70, 208), radius: 7 * L, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.circle(P(86, 208), radius: 7 * L, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(77, 208), P(79, 208), stroke: (paint: ink, thickness: 0.8pt))
  // 右侧两列楔形文字
  cblock(118, 196, 142, 266, cols: 1, rows: 6, seed: 5)
  cblock(144, 196, 168, 266, cols: 1, rows: 6, seed: 7)
  cap(95, 300, "Siegel 4")

  // ---- Siegel 5：符号、头像与楔形格纹 ----
  strip(250, 490, 180, 262)
  // 上左符号组
  cblock(262, 188, 300, 236, cols: 2, rows: 3, seed: 8)
  // 右上头像
  draw.circle(P(424, 204), radius: 9 * L, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(418, 196), P(416, 184), P(424, 180), P(432, 184), P(430, 196), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(424, 214), P(424, 234), stroke: (paint: ink, thickness: 0.8pt))
  // 下部楔形字横列 + 格纹块
  lattice(316, 226, 358, 256, nx: 6, ny: 5)
  draw.rect(P(366, 216), P(396, 258), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  for i in range(4) {
    draw.line(P(368, 226 + i * 8), P(394, 226 + i * 8), stroke: (paint: ink, thickness: 0.6pt))
  }
  cband(398, 488, 240, h: 16, n: 11)
  cblock(360, 222, 398, 258, cols: 1, rows: 4, seed: 9)
  cap(362, 300, "Siegel 5")

  // ---- 比例尺 0–4 cm ----
  let scx = 512
  let scd = 38
  let scy = 228
  draw.line(P(scx, scy), P(scx + 4 * scd, scy), stroke: (paint: ink, thickness: 0.8pt))
  for i in range(5) {
    draw.line(P(scx + i * scd, scy - 6), P(scx + i * scd, scy), stroke: (paint: ink, thickness: 0.8pt))
    let lb = if i == 4 { "4 cm" } else { str(i) }
    cap(scx + i * scd, scy - 16, lb, sz: 7.6pt)
  }

  // ==================== I.2 Susoelamische Siegel ====================
  cap(600, 340, "I.2 Susoelamische Siegel", sz: 9.0pt, weight: "bold")

  // ---- Siegel 6：两立像 + 祭台 + 楔形格块 + 上下刻符带 ----
  cband(28, 332, 360, h: 15, n: 46)
  cband(28, 332, 598, h: 15, n: 46)
  strip(25, 330, 390, 586)
  // 左侧楔形文字格块
  draw.rect(P(45, 400), P(128, 558), fill: none, stroke: (paint: ink, thickness: 0.8pt))
  cblock(48, 404, 86, 554, cols: 1, rows: 7, seed: 11)
  cblock(88, 404, 125, 554, cols: 1, rows: 7, seed: 13)
  for j in range(1, 6) {
    draw.line(P(46, 404 + j * 25), P(127, 404 + j * 25), stroke: (paint: ink, thickness: 0.5pt))
  }
  // 左下格纹块
  lattice(38, 558, 128, 584, nx: 9, ny: 3)
  // 中间立像（持物，长袍）
  stand(178, 582, 172, raised: true, mace: true)
  // 右侧柱形祭台/台座（上有小像）
  draw.rect(P(222, 430), P(262, 580), fill: white, stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(222, 450), P(262, 450), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(242, 460), P(242, 580), stroke: (paint: ink, thickness: 0.7pt))
  for i in range(4) {
    draw.line(P(224, 490 + i * 22), P(260, 490 + i * 22), stroke: (paint: ink, thickness: 0.5pt))
  }
  // 台上小像/器皿
  draw.circle(P(238, 414), radius: 6 * L, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(238, 420), P(238, 430), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(230, 426), P(246, 426), stroke: (paint: ink, thickness: 0.8pt))
  // 台下波浪/云纹
  for i in range(5) {
    draw.line(P(214, 520 + i * 12), P(224, 512 + i * 12), P(234, 520 + i * 12), P(244, 512 + i * 12), stroke: (paint: ink, thickness: 0.6pt))
  }
  // 右侧台下的格块与卷草
  lattice(268, 500, 320, 560, nx: 5, ny: 5)
  for i in range(4) {
    draw.line(P(270, 470 + i * 8), P(300, 466 + i * 8), P(320, 470 + i * 8), stroke: (paint: ink, thickness: 0.6pt))
  }
  cap(145, 632, "Siegel 6")

  // ---- Siegel 7：楔形格块、容器、坐像 ----
  strip(262, 490, 438, 528)
  cblock(272, 444, 318, 524, cols: 2, rows: 4, seed: 15)
  lattice(320, 452, 366, 500, nx: 5, ny: 4)
  // 容器（杯/罐）
  draw.line(close: true, P(370, 458), P(392, 458), P(386, 500), P(376, 500), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(370, 458), P(366, 466), stroke: (paint: ink, thickness: 0.7pt))
  // 容器上的小立像
  draw.circle(P(381, 446), radius: 4 * L, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(381, 450), P(381, 458), stroke: (paint: ink, thickness: 0.7pt))
  // 右侧坐像
  sit(448, 520, 84, flip: true)
  cblock(398, 470, 420, 526, cols: 1, rows: 4, seed: 17)
  cband(400, 470, 510, h: 14, n: 5)
  cap(366, 582, "Siegel 7")

  // ---- Siegel 8：立神、台座与神庙立面 ----
  strip(525, 690, 405, 515)
  // 上方小符号
  cblock(538, 370, 580, 400, cols: 3, rows: 2, seed: 19)
  // 立神（举双手）
  stand(552, 512, 92, raised: true)
  draw.line(P(536, 446), P(524, 426), stroke: (paint: ink, thickness: 0.8pt))
  // 祭台/桌
  draw.rect(P(596, 462), P(636, 512), fill: white, stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(590, 462), P(642, 462), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(598, 482), P(634, 482), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(598, 498), P(634, 498), stroke: (paint: ink, thickness: 0.6pt))
  // 右侧神庙/建筑（阶梯立面 + 门 + 小旗）
  draw.rect(P(648, 452), P(684, 512), fill: white, stroke: (paint: ink, thickness: 0.9pt))
  for i in range(3) {
    draw.line(P(650 + i * 4, 470 + i * 14), P(682 - i * 4, 470 + i * 14), stroke: (paint: ink, thickness: 0.6pt))
  }
  draw.rect(P(658, 488), P(676, 512), fill: white, stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(666, 452), P(666, 432), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(close: true, P(666, 432), P(680, 436), P(666, 442), stroke: (paint: ink, thickness: 0.7pt))
  // 左小器物
  draw.rect(P(530, 472), P(544, 512), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  cap(610, 568, "Siegel 8")

  // ---- Siegel 9：坐像群、树、格纹柱与楔形块 ----
  strip(5, 200, 598, 698)
  sit(34, 694, 76)
  // 小树/枝叶
  draw.line(P(62, 694), P(62, 640), stroke: (paint: ink, thickness: 0.8pt))
  for i in range(4) {
    draw.line(P(62, 646 + i * 10), P(52, 638 + i * 10), stroke: (paint: ink, thickness: 0.7pt))
    draw.line(P(62, 646 + i * 10), P(72, 638 + i * 10), stroke: (paint: ink, thickness: 0.7pt))
  }
  // 格纹柱
  lattice(88, 608, 118, 690, nx: 3, ny: 6)
  // 楔形文字块
  cblock(126, 616, 192, 696, cols: 2, rows: 5, seed: 21)
  cap(100, 724, "Siegel 9")

  // ---- Siegel 10：人群 + 建筑 + 楔形高栏 ----
  strip(205, 445, 588, 688)
  // 左立像
  stand(222, 684, 82, raised: true)
  // 建筑/台座
  draw.rect(P(244, 622), P(300, 684), fill: white, stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(244, 640), P(300, 640), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(256, 640), P(256, 684), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(272, 640), P(272, 684), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(288, 640), P(288, 684), stroke: (paint: ink, thickness: 0.6pt))
  draw.rect(P(262, 652), P(282, 684), fill: none, stroke: (paint: ink, thickness: 0.7pt))
  // 中右楔形高栏（三栏）
  cblock(308, 592, 340, 684, cols: 1, rows: 6, seed: 23)
  cblock(346, 592, 378, 684, cols: 1, rows: 6, seed: 25)
  cblock(386, 592, 418, 684, cols: 1, rows: 6, seed: 27)
  draw.line(P(340, 590), P(340, 686), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(378, 590), P(378, 686), stroke: (paint: ink, thickness: 0.8pt))
  // 上方斜线与小符号
  draw.line(P(250, 600), P(300, 590), stroke: (paint: ink, thickness: 0.7pt))
  cblock(232, 560, 250, 592, cols: 1, rows: 2, seed: 29)
  cap(322, 748, "Siegel 10")

  // ---- Siegel 11：两对坐相向人物 + 楔形栏 ----
  strip(452, 695, 575, 738)
  sit(486, 726, 128, fancy: true)
  sit(546, 736, 118, flip: true, fancy: true)
  // 两人中间交错的工具/线
  draw.line(P(512, 640), P(530, 700), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(520, 632), P(536, 700), stroke: (paint: ink, thickness: 0.8pt))
  // 右侧楔形文字栏（三栏）
  cblock(584, 580, 618, 734, cols: 1, rows: 7, seed: 31)
  cblock(628, 580, 658, 734, cols: 1, rows: 7, seed: 33)
  cblock(664, 580, 692, 734, cols: 1, rows: 7, seed: 35)
  draw.line(P(618, 576), P(618, 738), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(658, 576), P(658, 738), stroke: (paint: ink, thickness: 0.9pt))
  for j in range(1, 6) {
    draw.line(P(582, 580 + j * 25), P(694, 580 + j * 25), stroke: (paint: ink, thickness: 0.5pt))
  }
  cap(588, 753, "Siegel 11")
})
