// =====================================================================
// 图 11.86 —— 纳贾法巴德发现的萨尔贡二世石碑：左为线描图，右为实物照片
// 原图：figures/fig_11.86.jpg（382×382）
// 说明：左：石碑线描图（圆顶残石，内刻站立国王：高冠与飘带、长须、
//       右手举杯、左手斜持权杖、长袍束带、迈步双足；左上角另刻星月/器物，
//       石面满布点刻阴影）；右：同一石碑的照片（灰色石面、浅浮雕，底部灰色
//       版权条：Photo by: Baloot Noghrei Inst. (Nima Fakoorzadeh)）。
//       照片与石面以灰阶/矢量线稿示意近似重绘，构图与文字照原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 382
#let H = 382
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 5.6pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let stone = rgb("#8c8c8c")
#let stone-d = rgb("#5c5c5c")
#let stone-l = rgb("#cfcfcf")

// 点在多边形内（射线法）：用于石面点刻/照片颗粒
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

#let poly(pts, fill: none, stroke: none, th: 0.7pt) = {
  let q = pts.map(p => P(p.at(0), p.at(1)))
  draw.line(close: true, ..q, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
}

// 国王浮雕线描：局部坐标以 (ox,oy) 为左上基准，s 缩放。
// 造型对应原图：面朝左、高冠+垂带、长须、举杯、斜杖、束带长袍、迈步双足。
#let king(ox, oy, s, col, th: 0.9pt, fill-robe: none) = {
  let thk = th
  let pt(x, y) = P(ox + x * s, oy + y * s)
  let ln(..pts, th: thk, fill: none, close: false) = {
    let q = ()
    for i in range(0, pts.len(), step: 2) {
      q.push(pt(pts.at(i), pts.at(i + 1)))
    }
    draw.line(close: close, ..q, fill: fill, stroke: (paint: col, thickness: th))
  }
  // —— 高冠（尖顶帽，带斜纹与冠带）——
  ln(60, 70, 84, 22, 104, 12, 122, 24, 132, 62, 128, 78, 66, 80, close: true, fill: fill-robe, th: thk)
  ln(70, 78, 88, 26, th: thk * 0.65)
  ln(84, 78, 98, 22, th: thk * 0.65)
  ln(100, 78, 110, 24, th: thk * 0.65)
  ln(114, 78, 122, 34, th: thk * 0.65)
  ln(64, 80, 130, 78, th: thk * 1.3) // 冠带
  // 冠后垂带（两条长飘带）
  ln(118, 30, 142, 60, 136, 110, 124, 132, th: thk * 0.8)
  ln(128, 40, 152, 74, 146, 122, 134, 142, th: thk * 0.7)
  // —— 面部侧影（朝左）——
  ln(66, 82, 58, 88, 56, 96, 62, 100, 58, 108, 64, 113, 62, 122, 72, 128, th: thk)
  ln(64, 92, 74, 90, th: thk * 0.8) // 眉
  draw.circle(pt(68, 96), radius: 1.4 * L * s, fill: col, stroke: none)
  ln(82, 88, 90, 96, 88, 110, th: thk * 0.8) // 耳/发
  // —— 长须（外轮廓 + 卷曲纹）——
  ln(70, 124, 66, 146, 70, 168, 82, 182, 100, 186, 116, 180, 126, 164, 128, 142, 120, 122, 106, 116, 94, 122, 84, 118, close: true, fill: fill-robe, th: thk)
  for i in range(4) {
    ln(74 + i * 6, 130, 76 + i * 6, 150, 84 + i * 6, 170, th: thk * 0.55)
  }
  for i in range(3) {
    ln(90 + i * 7, 132, 92 + i * 7, 154, 100 + i * 6, 176, th: thk * 0.55)
  }
  // —— 右臂上举，手握小杯 ——
  ln(56, 126, 40, 150, 30, 150, 32, 130, 42, 112, 52, 106, th: thk)
  ln(52, 106, 44, 98, 36, 100, 36, 110, 44, 116, th: thk)
  // 小杯（杯口 + 杯身 + 圈足）
  ln(24, 78, 42, 76, 44, 88, 38, 98, 28, 96, close: true, fill: fill-robe, th: thk * 0.9)
  ln(28, 98, 26, 104, 40, 104, 38, 98, th: thk * 0.8)
  // —— 躯干与长袍 ——
  ln(60, 120, 44, 134, 34, 148, 30, 200, 34, 260, 42, 300, 56, 312, 84, 316, 112, 312, 128, 300, 136, 250, 136, 190, 130, 142, 116, 126, th: thk)
  // 左臂（屈肘，手在腰前握杖）
  ln(120, 130, 122, 160, 112, 188, 92, 200, 78, 196, 78, 184, 92, 180, 100, 164, 106, 144, th: thk)
  // 权杖（自肩后斜穿至袍下摆；顶端圆头）
  ln(142, 126, 78, 300, th: thk * 1.7)
  draw.circle(pt(144, 120), radius: 5.0 * L * s, fill: fill-robe, stroke: (paint: col, thickness: thk))
  // 腰带（双线）与斜披带
  ln(38, 196, 134, 190, th: thk * 1.2)
  ln(38, 204, 134, 198, th: thk * 0.8)
  ln(128, 136, 46, 262, th: thk * 0.9)
  ln(136, 140, 54, 264, th: thk * 0.9)
  // 袍面竖褶与斜褶
  for i in range(4) {
    ln(48 + i * 7, 214, 44 + i * 7, 290, th: thk * 0.5)
  }
  for i in range(4) {
    ln(64 + i * 8, 216, 78 + i * 8, 286, th: thk * 0.45)
  }
  // 袍下摆（流苏穗边）
  for i in range(11) {
    ln(44 + i * 7.2, 304, 47.5 + i * 7.2, 316, 51 + i * 7.2, 304, th: thk * 0.6)
  }
  // —— 迈步双足（一前一后，前足朝左）——
  ln(48, 314, 42, 326, 24, 334, 14, 334, 14, 326, 26, 322, 36, 314, close: true, fill: fill-robe, th: thk)
  ln(94, 314, 96, 326, 90, 338, 74, 340, 74, 332, 84, 326, 84, 314, close: true, fill: fill-robe, th: thk)
  // 前足下方的地面阴影短线
  ln(12, 338, 80, 342, th: thk * 0.7)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：石碑线描图 =================
  // 石碑外轮廓（圆顶、残破边缘，几乎占满左半幅）
  let outline = ((18, 62), (24, 30), (48, 12), (88, 8), (124, 12), (150, 36), (158, 78), (158, 140), (154, 220), (150, 286), (142, 310), (120, 330), (88, 338), (56, 330), (40, 312), (30, 280), (24, 220), (20, 140))
  poly(outline, fill: rgb("#f7f7f7"), stroke: ink, th: 1.0pt)
  // 石面点刻阴影（稀疏灰点）
  speckle(outline, 420, 5, rgb("#9a9a9a"), r: 0.5)
  // 左上角刻纹：星月符号 + 两件器物
  draw.circle(P(36, 30), radius: 7 * L, stroke: (paint: ink, thickness: 0.8pt))
  draw.circle(P(36, 30), radius: 3.2 * L, stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(26, 24), P(30, 36), P(36, 42), P(46, 40), P(50, 30), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(58, 24), P(58, 42), P(64, 48), P(70, 42), P(70, 24), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(32, 62), P(54, 60), P(56, 72), P(46, 78), P(36, 74), close: true, stroke: (paint: ink, thickness: 0.8pt))
  // 残石边缘的小缺口
  for (x, y) in ((22, 100), (22, 190), (28, 262), (44, 316), (78, 334), (118, 330), (146, 300), (154, 200), (156, 100), (148, 44)) {
    draw.circle(P(x, y), radius: 1.8 * L, fill: rgb("#dcdcdc"), stroke: (paint: ink, thickness: 0.45pt))
  }
  // 国王线描（坐标基准：使冠顶 y≈12、足底 y≈340）
  king(0, 0, 1.0, ink, th: 0.85pt)

  // ================= 右：实物照片 =================
  // 照片背景（浅灰渐变）
  let g = gradient.linear(rgb("#e4e4e4"), rgb("#bdbdbd"), angle: 85deg)
  draw.rect(P(198, 0), P(382, 348), fill: g, stroke: none)
  // 石碑外形（圆顶厚石板，几乎占满右半幅）
  let stele = ((218, 62), (226, 34), (250, 16), (288, 10), (326, 14), (352, 34), (364, 72), (366, 150), (362, 240), (354, 300), (340, 324), (304, 338), (262, 336), (234, 324), (220, 296), (214, 230), (214, 120))
  poly(stele, fill: rgb("#8a8a8a"), stroke: rgb("#4a4a4a"), th: 0.9pt)
  speckle(stele, 900, 17, rgb("#6c6c6c"), r: 0.55)
  speckle(stele, 480, 29, rgb("#b4b4b4"), r: 0.5)
  // 受光/阴影（左侧高光，右侧与底部暗边）
  draw.line(P(224, 50), P(216, 280), stroke: (paint: rgb("#c8c8c8"), thickness: 1.8pt))
  draw.line(P(356, 42), P(358, 296), stroke: (paint: rgb("#565656"), thickness: 2.4pt))
  draw.line(P(248, 16), P(322, 18), stroke: (paint: rgb("#d2d2d2"), thickness: 1.3pt))
  draw.line(P(234, 326), P(304, 338), P(342, 322), stroke: (paint: rgb("#3f3f3f"), thickness: 2.6pt))
  // 浅浮雕国王（较亮的灰白线条）
  king(212, 8, 0.95, rgb("#dedede"), th: 1.15pt)

  // 底部版权条与来源小字
  draw.rect(P(198, 352), P(382, 382), fill: rgb("#8f8f8f"), stroke: none)
  draw.content(P(206, 368), text(size: 4.4pt, fill: rgb("#f2f2f2"))[照片：Baloot Noghrei 研究所（Nima Fakoorzadeh）摄], anchor: "west")
})
