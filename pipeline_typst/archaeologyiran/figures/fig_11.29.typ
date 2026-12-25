// =====================================================================
// 图 11.29 —— 齐维耶（Ziviyeh）：象牙与骨牌（Amelirad 与 Razmpoush 2019：图 1-4；
//             Nokandeh 2017：图 52）
// 原图：figures/fig_11.29.jpg（1136×880）
// 说明：图版由多件象牙/骨牌的照片（土黄色块，表面浅刻纹）与线描图组成：
//   上左：长条狩猎/战役牌（战车、弓手、牵马者）；
//   上右：双马战车牌（两组对向马车与弓手）；
//   中左：狮噬牛/猎狮牌与货车；中中：战车、人物与枣椰树；
//   下左：黑底三角牌（密集战役/围城场景）；下中：狮身鹰首像/棕榈纹残片；
//   下右：翼人首兽（格里芬）与祭坛残片、立人像与高碑残片。
//   各照片下或旁附黑白相间比例尺；署名 "SH. AMELIRAD"。
//   照片与线描均为简化矢量示意（布局、母题与比例尺一致）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1136
#let H = 880
#let u = 19.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 19.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let ink = rgb("#1b1b1b")
#let tan = rgb("#d2b98c")
#let tan2 = rgb("#bfa476")
#let tand = rgb("#9a8054")
#let dark = rgb("#2a2a2a")

// 折线
#let pl(pts, th: 0.7pt, col: ink, close: false, fill: none) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(close: close, ..arr, stroke: (paint: col, thickness: th), fill: fill)
}
// 填充多边形
#let poly(pts, fill, col: none, th: 0.7pt) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if col == none { draw.line(close: true, ..arr, fill: fill, stroke: none) }
  else { draw.line(close: true, ..arr, fill: fill, stroke: (paint: col, thickness: th)) }
}
// 椭圆
#let ell(x, y, rx, ry, th: 0.7pt, fill: white, col: ink) = {
  draw.circle(P(x, y), radius: (rx * L, ry * L), fill: fill, stroke: (paint: col, thickness: th))
}
// 照片块：土黄底 + 阴影斑 + 浅刻纹
#let photo(x0, y0, x1, y1, n: 30, cut: none) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: tan, stroke: (paint: tand, thickness: 0.6pt))
  // 明暗斑块（不规则浅色/深色）
  for i in range(6) {
    let xx = x0 + calc.rem(i * 37 + 11, int(x1 - x0 - 30)) + 5
    let yy = y0 + calc.rem(i * 23 + 7, int(y1 - y0 - 10)) + 3
    let ww = 20 + calc.rem(i * 11, 40)
    draw.circle(P(xx + ww / 2, yy + 6), radius: (ww * L, 6 * L), fill: tan2, stroke: none)
  }
  for i in range(n) {
    let xx = x0 + 6 + calc.rem(i * 29 + 3, int(x1 - x0 - 16))
    let yy = y0 + 5 + calc.rem(i * 17 + 5, int(y1 - y0 - 10))
    let len = 8 + calc.rem(i * 5, 14)
    pl(((xx, yy), (xx + len, yy + 3), (xx + len * 0.6, yy + 8)), th: 0.5pt, col: tand)
  }
  if cut != none {
    // 缺口/残角（白色三角）
    for c in cut { poly(c, white) }
  }
}
// 比例尺（黑白相间）
#let scalebar(x, y, w: 60, n: 6, h: 9) = {
  for i in range(n) {
    draw.rect(P(x + i * w / n, y), P(x + (i + 1) * w / n, y + h), fill: (if calc.rem(i, 2) == 0 { ink } else { white }), stroke: (paint: ink, thickness: 0.5pt))
  }
}
// 小比例尺（2 块：黑-白）
#let sb2(x, y, w: 30) = {
  draw.rect(P(x, y), P(x + w / 2, y + 7), fill: ink, stroke: (paint: ink, thickness: 0.5pt))
  draw.rect(P(x + w / 2, y), P(x + w, y + 7), fill: white, stroke: (paint: ink, thickness: 0.5pt))
}

// 马（朝右）：cx, cy 腹部中心，s 尺度
#let horse(cx, cy, s: 1, face: 1) = {
  ell(cx, cy, 34 * s, 14 * s, th: 0.8pt)
  // 颈与头
  pl(((cx + face * 26 * s, cy - 6 * s), (cx + face * 48 * s, cy - 38 * s), (cx + face * 62 * s, cy - 34 * s), (cx + face * 66 * s, cy - 24 * s), (cx + face * 50 * s, cy - 22 * s), (cx + face * 38 * s, cy - 4 * s)), th: 0.8pt, close: true, fill: white)
  // 鬃毛
  for i in range(4) { draw.line(P(cx + face * (28 + i * 5) * s, cy - 8 * s - i * 6 * s), P(cx + face * (22 + i * 5) * s, cy - 16 * s - i * 6 * s), stroke: (paint: ink, thickness: 0.7pt)) }
  // 腿
  for i in range(4) {
    let lx = cx + (-24 + i * 16) * s
    draw.line(P(lx, cy + 10 * s), P(lx + (if i < 2 { face * -5 } else { face * 4 }) * s, cy + 48 * s), stroke: (paint: ink, thickness: 1.2pt))
  }
  // 尾
  pl(((cx - face * 32 * s, cy - 4 * s), (cx - face * 48 * s, cy + 6 * s), (cx - face * 44 * s, cy + 28 * s)), th: 0.9pt)
}
// 人物（士兵/弓手）：x, by 脚底，h 身高，hat: 尖帽/圆盔，arm: bow/fwd/up/spear
#let fig(x, by, h: 100, hat: "点", arm: "fwd", shield: false) = {
  let hy = by - h
  // 衣甲（梯形躯干）
  pl(((x - 10, hy + 18), (x + 10, hy + 18), (x + 14, hy + 60), (x - 14, hy + 60)), th: 0.8pt, close: true, fill: white)
  // 鳞甲横纹
  for i in range(5) { draw.line(P(x - 12 + i, hy + 30 + i * 6), P(x + 12 - i, hy + 30 + i * 6), stroke: (paint: ink, thickness: 0.5pt)) }
  // 腿
  draw.line(P(x - 6, hy + 60), P(x - 7, by), stroke: (paint: ink, thickness: 1.3pt))
  draw.line(P(x + 6, hy + 60), P(x + 7, by), stroke: (paint: ink, thickness: 1.3pt))
  // 头
  ell(x, hy + 9, 7, 8)
  if hat == "点" {
    pl(((x - 8, hy + 5), (x, hy - 10), (x + 8, hy + 5)), th: 0.8pt, close: true, fill: white)
  } else {
    pl(((x - 9, hy + 5), (x, hy - 4), (x + 9, hy + 5), (x + 7, hy + 8), (x - 7, hy + 8)), th: 0.8pt, close: true, fill: white)
  }
  // 须
  pl(((x + 2, hy + 10), (x + 8, hy + 12), (x + 8, hy + 18), (x + 2, hy + 20)), th: 0.5pt, close: true, fill: ink)
  // 手臂
  if arm == "弓" {
    draw.line(P(x + 8, hy + 26), P(x + 28, hy + 22), stroke: (paint: ink, thickness: 1.1pt))
    pl(((x + 28, hy + 2), (x + 40, hy + 22), (x + 28, hy + 44)), th: 1.1pt)
  } else if arm == "矛" {
    draw.line(P(x + 10, hy + 24), P(x + 16, by), stroke: (paint: ink, thickness: 1.1pt))
    pl(((x + 10, hy - 18), (x + 16, by - 4)), th: 0.9pt)
  } else if arm == "up" {
    draw.line(P(x + 8, hy + 24), P(x + 22, hy + 4), stroke: (paint: ink, thickness: 1.1pt))
  } else {
    draw.line(P(x + 8, hy + 26), P(x + 24, hy + 34), stroke: (paint: ink, thickness: 1.1pt))
  }
  if shield {
    ell(x + 14, hy + 40, 9, 14, th: 0.8pt)
  }
}
// 车轮
#let wheel(cx, cy, r: 24) = {
  draw.circle(P(cx, cy), radius: r * L, stroke: (paint: ink, thickness: 1.3pt))
  draw.circle(P(cx, cy), radius: (r - 4) * L, stroke: (paint: ink, thickness: 0.6pt))
  for i in range(8) {
    let a = 2 * calc.pi * i / 8
    draw.line(P(cx, cy), P(cx + (r - 4) * calc.cos(a), cy + (r - 4) * calc.sin(a)), stroke: (paint: ink, thickness: 0.6pt))
  }
}
// 战车（双人）
#let chariot(cx, cy, s: 1) = {
  pl(((cx - 24 * s, cy - 34 * s), (cx + 20 * s, cy - 34 * s), (cx + 20 * s, cy + 4 * s), (cx - 24 * s, cy + 4 * s)), th: 0.8pt, close: true, fill: white)
  // 车厢栏板纹
  for i in range(5) { draw.line(P(cx - 20 * s + i * 9 * s, cy - 32 * s), P(cx - 20 * s + i * 9 * s, cy + 2 * s), stroke: (paint: ink, thickness: 0.5pt)) }
  wheel(cx + 4 * s, cy + 14 * s, r: 22 * s)
}
// 狮
#let lion(cx, cy, s: 1, face: 1) = {
  ell(cx, cy, 30 * s, 16 * s, th: 0.8pt)
  // 头与鬃
  ell(cx + face * 30 * s, cy - 6 * s, 12 * s, 12 * s, th: 0.8pt)
  for i in range(8) {
    let a = 2 * calc.pi * i / 8
    draw.line(P(cx + face * 30 * s, cy - 6 * s), P(cx + face * 30 * s + 17 * s * calc.cos(a), cy - 6 * s + 17 * s * calc.sin(a)), stroke: (paint: ink, thickness: 0.7pt))
  }
  // 张口
  pl(((cx + face * 42 * s, cy - 4 * s), (cx + face * 50 * s, cy), (cx + face * 40 * s, cy + 4 * s)), th: 0.7pt, close: true, fill: white)
  // 腿
  for i in range(4) {
    let lx = cx + (-22 + i * 14) * s
    draw.line(P(lx, cy + 10 * s), P(lx + face * 4 * s, cy + 40 * s), stroke: (paint: ink, thickness: 1.2pt))
  }
  // 尾
  draw.line(P(cx - face * 30 * s, cy - 2 * s), P(cx - face * 44 * s, cy - 22 * s), stroke: (paint: ink, thickness: 1.1pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 上左：长条狩猎/战役牌 ====================
  photo(8, 22, 722, 130, n: 34, cut: (((40, 22), (110, 22), (80, 120), (30, 130)),))
  // 线描：队伍（自左向右）
  fig(20, 262, h: 92, hat: "点", arm: "矛")
  fig(48, 264, h: 92, hat: "点", arm: "up", shield: true)
  fig(76, 262, h: 90, hat: "round", arm: "fwd", shield: true)
  // 牵马者
  fig(118, 262, h: 84, hat: "round", arm: "fwd")
  // 两匹马（朝右）
  horse(230, 220, s: 1.35)
  horse(370, 214, s: 1.35)
  // 缰绳
  draw.line(P(120, 200), P(300, 196), stroke: (paint: ink, thickness: 0.7pt))
  // 战车与两名乘员
  chariot(300, 232, s: 1.6)
  fig(292, 196, h: 82, hat: "点", arm: "弓")
  fig(336, 196, h: 82, hat: "点", arm: "up")
  // 右侧马
  horse(500, 206, s: 1.3)
  // 最右：交战群像（弓手与持盾者）
  fig(560, 262, h: 96, hat: "点", arm: "弓")
  fig(596, 262, h: 96, hat: "round", arm: "up", shield: true)
  fig(640, 256, h: 98, hat: "round", arm: "fwd", shield: true)
  fig(676, 250, h: 100, hat: "点", arm: "矛")
  // 比例尺 + 署名
  scalebar(196, 304, w: 332, n: 12)
  draw.content(P(640, 310), text(size: 6pt, weight: "bold")[SH. AMELIRAD], anchor: "center")

  // ==================== 上右：双马战车牌 ====================
  photo(802, 22, 1130, 86, n: 16)
  photo(802, 92, 1130, 158, n: 16)
  // 线描：两组对向战车（简化：两匹马 + 车 + 弓手）
  horse(880, 212, s: 1.25, face: 1)
  horse(986, 210, s: 1.25, face: 1)
  chariot(912, 220, s: 1.4)
  fig(906, 186, h: 78, hat: "点", arm: "弓")
  // 右侧另一组
  horse(1030, 226, s: 1.2, face: -1)
  horse(1096, 224, s: 1.2, face: -1)
  fig(1044, 196, h: 76, hat: "点", arm: "弓")
  // 地面线条
  for i in range(8) {
    draw.line(P(840 + i * 32, 266), P(860 + i * 32, 276), stroke: (paint: ink, thickness: 0.8pt))
  }
  sb2(940, 312, w: 60)

  // ==================== 中左：狮噬牛/猎狮牌 + 货车 ====================
  photo(6, 366, 350, 426, n: 18, cut: (((200, 366), (290, 366), (260, 420), (210, 426)),))
  // 线描：左侧车轮（货车）+ 拉车牛 + 狮
  wheel(24, 496, r: 22)
  // 货车
  pl(((54, 470), (110, 466), (112, 486), (56, 488)), th: 0.8pt, close: true)
  pl(((60, 486), (94, 482), (94, 498), (60, 502)), th: 0.8pt, close: true)
  // 牛（拉车）
  ell(120, 480, 26, 14, th: 0.8pt)
  pl(((140, 470), (162, 452), (172, 458), (162, 478), (146, 486)), th: 0.8pt, close: true, fill: white)
  draw.line(P(162, 454), P(170, 438), stroke: (paint: ink, thickness: 1.1pt))
  draw.line(P(158, 456), P(150, 440), stroke: (paint: ink, thickness: 1.1pt))
  for i in range(4) { draw.line(P(100 + i * 13, 490), P(102 + i * 13, 522), stroke: (paint: ink, thickness: 1.2pt)) }
  // 狮（扑咬）
  lion(226, 478, s: 1.05, face: -1)
  // 右端人物（持矛）
  fig(300, 512, h: 78, hat: "round", arm: "矛")
  sb2(136, 528, w: 60)

  // ==================== 中中：战车、人物与枣椰树 ====================
  photo(412, 366, 760, 432, n: 20, cut: (((700, 366), (760, 366), (760, 410), (730, 432)),))
  // 线描：左侧战车（双马）
  horse(450, 480, s: 1.1, face: 1)
  horse(510, 478, s: 1.1, face: 1)
  chariot(470, 488, s: 1.2)
  fig(490, 456, h: 66, hat: "点", arm: "弓")
  // 中部人物（两名）
  fig(580, 512, h: 80, hat: "round", arm: "up")
  fig(620, 512, h: 80, hat: "点", arm: "fwd")
  // 右侧枣椰树
  draw.line(P(706, 512), P(710, 450), stroke: (paint: ink, thickness: 1.6pt))
  for i in range(7) {
    let a = -calc.pi * (0.15 + i * 0.12)
    draw.line(P(710, 450), P(710 + 36 * calc.cos(a), 450 + 30 * calc.sin(a)), stroke: (paint: ink, thickness: 1.0pt))
    for j in range(4) {
      draw.line(P(710 + 36 * calc.cos(a) * (0.3 + j * 0.18), 450 + 30 * calc.sin(a) * (0.3 + j * 0.18)), P(710 + 36 * calc.cos(a) * (0.4 + j * 0.18) + 5, 450 + 30 * calc.sin(a) * (0.3 + j * 0.18) + 6), stroke: (paint: ink, thickness: 0.7pt))
    }
  }
  // 最右人物（持弓）
  fig(742, 512, h: 80, hat: "点", arm: "弓")
  sb2(556, 524, w: 60)
  sb2(626, 524, w: 40)

  // ==================== 下左：黑底三角牌（战役场景） ====================
  draw.rect(P(4, 594), P(432, 878), fill: dark, stroke: none)
  // 三角牌（浅土色，斜置，上缘斜切）
  poly(((66, 678), (380, 668), (396, 714), (394, 792), (80, 794), (56, 756)), tan)
  // 边缘残损（右侧小缺口）
  poly(((380, 668), (392, 700), (382, 706), (370, 680)), tan2)
  // 刻纹：密集的对角斜线（鳞纹）+ 斜向长矛群
  for i in range(26) {
    draw.line(P(80 + i * 11, 690 + calc.rem(i, 3) * 6), P(84 + i * 11, 784), stroke: (paint: tand, thickness: 0.5pt))
  }
  for i in range(10) {
    draw.line(P(96 + i * 28, 720), P(130 + i * 28, 700), stroke: (paint: ink, thickness: 1.6pt))
    pl(((96 + i * 28, 720), (102 + i * 28, 712), (108 + i * 28, 722)), th: 0.9pt, close: true, fill: ink)
  }
  // 斜向战车/车轮与人物（简化）
  wheel(160, 748, r: 28)
  wheel(250, 740, r: 28)
  pl(((120, 700), (250, 690), (262, 724), (136, 738)), th: 0.9pt, close: true)
  fig(300, 778, h: 72, hat: "点", arm: "矛")
  fig(340, 778, h: 72, hat: "round", arm: "弓")
  // 马
  horse(214, 712, s: 1.0, face: 1)
  // 底部白色比例尺（黑底上）
  draw.rect(P(186, 792), P(266, 800), fill: white, stroke: none)
  draw.rect(P(206, 792), P(226, 800), fill: dark, stroke: none)
  draw.rect(P(246, 792), P(266, 800), fill: dark, stroke: none)

  // ==================== 下中：狮身鹰首/棕榈纹残片 ====================
  photo(470, 620, 620, 712, n: 10, cut: (((470, 640), (492, 620), (500, 660), (480, 680)),))
  // 线描（下方）：两身相对的有翼兽 + 棕榈纹
  let winged(x, base, face: 1, s: 1) = {
    // 躯干
    ell(x, base - 34 * s, 22 * s, 13 * s, th: 0.8pt)
    // 头（鹰首）
    ell(x + face * 24 * s, base - 46 * s, 9 * s, 8 * s, th: 0.8pt)
    pl(((x + face * 30 * s, base - 44 * s), (x + face * 42 * s, base - 40 * s), (x + face * 32 * s, base - 36 * s)), th: 0.7pt, close: true, fill: white)
    // 翅（展开，带羽纹）
    pl(((x - face * 4 * s, base - 44 * s), (x - face * 10 * s, base - 82 * s), (x - face * 44 * s, base - 70 * s), (x - face * 30 * s, base - 44 * s)), th: 0.8pt, close: true, fill: white)
    for i in range(5) {
      draw.line(P(x - face * 8 * s - face * i * 7 * s, base - 46 * s - i * 4 * s), P(x - face * 10 * s - face * i * 7 * s, base - 78 * s + i * 2 * s), stroke: (paint: ink, thickness: 0.6pt))
    }
    // 腿
    draw.line(P(x - face * 10 * s, base - 26 * s), P(x - face * 12 * s, base), stroke: (paint: ink, thickness: 1.2pt))
    draw.line(P(x + face * 10 * s, base - 26 * s), P(x + face * 12 * s, base), stroke: (paint: ink, thickness: 1.2pt))
    // 蝎尾
    pl(((x - face * 22 * s, base - 34 * s), (x - face * 34 * s, base - 54 * s), (x - face * 26 * s, base - 64 * s)), th: 0.8pt)
  }
  winged(506, 800, face: 1, s: 1.1)
  winged(596, 800, face: -1, s: 1.1)
  // 中央棕榈纹/树
  draw.line(P(550, 800), P(552, 742), stroke: (paint: ink, thickness: 1.4pt))
  for i in range(5) {
    let a = -calc.pi * (0.2 + i * 0.15)
    draw.line(P(552, 744), P(552 + 22 * calc.cos(a), 744 + 20 * calc.sin(a)), stroke: (paint: ink, thickness: 0.9pt))
  }
  sb2(520, 822, w: 44)

  // ==================== 下右：翼人首兽（格里芬）与残片 ====================
  photo(694, 556, 810, 656, n: 12)
  // 线描：两身相对格里芬（人首 + 翼 + 长尾）
  let griffin(x, base, face: 1, s: 1) = {
    // 人首
    ell(x + face * 22 * s, base - 84 * s, 9 * s, 10 * s, th: 0.8pt)
    // 冠/头饰
    pl(((x + face * 14 * s, base - 92 * s), (x + face * 22 * s, base - 106 * s), (x + face * 30 * s, base - 92 * s)), th: 0.8pt, close: true, fill: white)
    // 躯干（鳞纹）
    pl(((x + face * 6 * s, base - 70 * s), (x + face * 20 * s, base - 64 * s), (x + face * 16 * s, base - 34 * s), (x - face * 4 * s, base - 30 * s), (x - face * 10 * s, base - 50 * s)), th: 0.8pt, close: true, fill: white)
    for i in range(3) { for j in range(3) { draw.line(P(x - face * 4 * s + i * 6 * s * face, base - 62 * s + j * 8 * s), P(x + face * 2 * s + i * 6 * s * face, base - 58 * s + j * 8 * s), stroke: (paint: ink, thickness: 0.5pt)) } }
    // 翅（上下两片羽）
    pl(((x - face * 2 * s, base - 66 * s), (x - face * 46 * s, base - 96 * s), (x - face * 50 * s, base - 66 * s), (x - face * 8 * s, base - 46 * s)), th: 0.8pt, close: true, fill: white)
    for i in range(5) {
      draw.line(P(x - face * 6 * s - face * i * 8 * s, base - 62 * s - i * 2 * s), P(x - face * 14 * s - face * i * 8 * s, base - 38 * s - i * 4 * s), stroke: (paint: ink, thickness: 0.6pt))
    }
    // 前肢（举）
    draw.line(P(x + face * 12 * s, base - 50 * s), P(x + face * 28 * s, base - 58 * s), stroke: (paint: ink, thickness: 1.2pt))
    // 腿（鸟足）
    draw.line(P(x - face * 4 * s, base - 32 * s), P(x - face * 6 * s, base - 4 * s), stroke: (paint: ink, thickness: 1.2pt))
    draw.line(P(x + face * 8 * s, base - 32 * s), P(x + face * 8 * s, base - 4 * s), stroke: (paint: ink, thickness: 0.9pt))
  }
  griffin(742, 800, face: 1, s: 1.1)
  griffin(812, 800, face: -1, s: 1.1)
  // 中央小祭坛/棕榈
  pl(((772, 796), (782, 770), (792, 796)), th: 0.8pt, close: true, fill: white)
  sb2(724, 822, w: 56)

  // ==================== 最右：立人像与高碑残片 ====================
  // 立人/神像线描（左，竖直）
  draw.line(P(898, 360), P(898, 580), stroke: (paint: ink, thickness: 0.8pt))
  // 上部：塔庙/阶梯纹
  for i in range(5) {
    draw.rect(P(904 + i * 5, 372), P(928, 380 + i * 6), stroke: (paint: ink, thickness: 0.7pt))
    draw.line(P(904 + i * 5, 380 + i * 6), P(940 - i * 4, 380 + i * 6), stroke: (paint: ink, thickness: 0.7pt))
  }
  // 三角齿纹带
  for i in range(5) { pl(((906 + i * 8, 432), (910 + i * 8, 424), (914 + i * 8, 432)), th: 0.7pt, close: true, fill: white) }
  // 菱形/水波纹带
  for i in range(4) { pl(((904 + i * 10, 444), (909 + i * 10, 440), (914 + i * 10, 444), (909 + i * 10, 448)), th: 0.7pt, close: true) }
  // 人物（侧身，戴帽，举物）
  ell(924, 478, 9, 11, th: 0.8pt)
  pl(((914, 490), (934, 490), (938, 540), (912, 540)), th: 0.8pt, close: true, fill: white)
  draw.line(P(936, 494), P(950, 478), stroke: (paint: ink, thickness: 1.1pt))
  draw.line(P(916, 540), P(914, 580), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(932, 540), P(934, 580), stroke: (paint: ink, thickness: 1.2pt))
  // 照片（高碑，带圆孔与浮雕）
  photo(990, 356, 1052, 580, n: 22)
  // 圆孔
  draw.circle(P(1034, 458), radius: 5 * L, fill: dark, stroke: none)
  // 碑面浮雕（坐像/立像轮廓）
  pl(((1000, 500), (1024, 490), (1040, 500), (1044, 550), (1010, 560)), th: 0.7pt, col: tand)
  pl(((1002, 400), (1040, 396), (1044, 430), (1006, 436)), th: 0.7pt, col: tand)
  sb2(978, 590, w: 60)

  // 右下：祭坛/纹饰带残片（线描 + 照片）
  // 线描：波纹带 + 三角齿 + 弯角/翼形
  for i in range(8) { pl(((900 + i * 8, 690), (904 + i * 8, 682), (908 + i * 8, 690)), th: 0.7pt, close: true, fill: white) }
  for i in range(4) { pl(((902 + i * 14, 704), (909 + i * 14, 696), (916 + i * 14, 704), (909 + i * 14, 712)), th: 0.7pt, close: true) }
  pl(((902, 724), (950, 720), (958, 736), (940, 752), (910, 760), (900, 744), (906, 736)), th: 0.8pt, close: true, fill: white)
  // 照片（右下残片）
  photo(1024, 682, 1082, 800, n: 12, cut: (((1040, 790), (1082, 790), (1082, 806), (1036, 806)),))
  draw.circle(P(1052, 694), radius: 4 * L, fill: dark, stroke: none)
  pl(((1030, 716), (1070, 712), (1068, 760), (1032, 762)), th: 0.7pt, col: tand)
  sb2(960, 814, w: 56)
})
