// ============================================================
// 图 39-2：DDA 体素遍历与光线-格子求交示意（849×295 像素）
// 从左到右：2D 网格步进、切片、3D 体素阶梯、倾斜体与网格求交；
// 黑箭头表示遍历方向，绿色表示实际光线路径。
// ============================================================
#set page(width: 849pt, height: 295pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 9pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fighelpers.typ": *
#let green = rgb(45, 220, 60)
#let arrow-h(x1, y1, x2, y2, col: black, thick: 2.2pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: thick + col, mark: (end: "stealth", scale: 0.7, fill: col))
}

// 斜投影立方体：前面 (x,y,w,h)，向右上深度 d
#let cube(x, y, w, h, d, fill: rgb(225, 225, 225), stroke: 0.8pt + rgb(100, 100, 100)) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: fill, stroke: stroke)
  draw.line(..(P(x, y), P(x + d, y - d), P(x + w + d, y - d), P(x + w, y)), close: true, fill: fill, stroke: stroke)
  draw.line(..(P(x + w, y), P(x + w + d, y - d), P(x + w + d, y + h - d), P(x + w, y + h)), close: true, fill: fill.lighten(8%), stroke: stroke)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 295), fill: white, stroke: none)

  // ---------- 左 1：2D 网格（8 列 × 7 行）----------
  let gx = 60
  let gy = 100
  let cw = 17
  let ch = 17
  // 灰度背景：越靠左上越暗，第二行整体偏暗
  for r in range(7) {
    for c in range(8) {
      // 左侧三列偏暗，第二行（r=1）整体加深，右侧为白
      let v = 246.0
      if c < 3 { v -= 38.0 * (3 - c) / 3.0 }
      if r == 1 and c < 5 { v -= 58.0 }
      if r == 2 and c < 3 { v -= 26.0 }
      if r == 0 and c < 3 { v -= 16.0 }
      if r == 3 and c < 2 { v -= 14.0 }
      let g = calc.max(70, calc.min(250, v))
      draw.rect(P(gx + c * cw, gy + r * ch), P(gx + (c + 1) * cw, gy + (r + 1) * ch),
        fill: rgb(int(g), int(g), int(g)), stroke: 0.6pt + rgb(130, 130, 130))
    }
  }
  // 绿色 DDA 步进路径
  draw.line(..(P(78, 133), P(84, 126), P(92, 121), P(102, 121), P(110, 125)),
    stroke: 3pt + green, mark: (end: "stealth", scale: 0.6, fill: green))
  draw.line(..(P(120, 127), P(130, 127)), stroke: 3pt + green, mark: (end: "stealth", scale: 0.6, fill: green))
  // 上方横向箭头、左侧纵向箭头
  arrow-h(38, 91, 195, 91)
  arrow-h(52, 112, 52, 198)

  // ---------- 两个窄切片 ----------
  for (sx, n) in ((204, 4), (225, 4)) {
    for r in range(n) {
      let v = 190 - 25 * r
      draw.rect(P(sx, 98 + r * 30), P(sx + 19, 98 + (r + 1) * 30),
        fill: rgb(v, v, v), stroke: 0.6pt + rgb(120, 120, 120))
    }
  }
  draw.line(..(P(214, 104), P(215, 128), P(210, 150), P(214, 160)),
    stroke: 2.6pt + green, mark: (end: "stealth", scale: 0.55, fill: green))
  draw.line(..(P(234, 150), P(230, 132), P(236, 112)),
    stroke: 2.6pt + green, mark: (end: "stealth", scale: 0.55, fill: green))

  // ---------- 上中：小阶梯体素 ----------
  cube(258, 88, 26, 38, 14)
  cube(280, 74, 26, 52, 14)
  cube(302, 58, 26, 68, 14)
  cube(324, 42, 26, 84, 14)
  cube(250, 110, 26, 16, 12, fill: rgb(90, 90, 90), stroke: 0.8pt + rgb(60, 60, 60))
  draw.line(..(P(252, 106), P(244, 88), P(266, 72)), stroke: 2.6pt + green, mark: (end: "stealth", scale: 0.55, fill: green))

  // ---------- 中间：3D 体素阶梯 ----------
  // 后排高列
  for (x, y, w, h) in ((300, 118, 30, 62), (330, 105, 30, 75), (360, 92, 30, 88),
    (390, 92, 30, 88), (420, 115, 30, 65), (450, 138, 30, 42)) {
    cube(x, y, w, h, 18)
  }
  // 前排矮列（阴影块）
  for (x, y, w, h, dark) in ((318, 160, 30, 36, false), (348, 150, 30, 46, true),
    (378, 150, 30, 46, false), (408, 170, 30, 26, true), (438, 180, 30, 16, true),
    (468, 186, 30, 12, false)) {
    let fill = if dark { rgb(120, 120, 120) } else { rgb(225, 225, 225) }
    cube(x, y, w, h, 18, fill: fill, stroke: 0.8pt + if dark { rgb(60, 60, 60) } else { rgb(100, 100, 100) })
  }
  // 台阶上的绿色光线（向右下再折返）
  draw.line(..(P(360, 150), P(425, 172), P(448, 180)), stroke: 3pt + green)
  draw.line(..(P(448, 180), P(478, 168)), stroke: 3pt + green, mark: (end: "stealth", scale: 0.65, fill: green))
  // 黑色方向箭头
  arrow-h(260, 186, 330, 210)
  arrow-h(500, 208, 558, 196)
  draw.line(..(P(480, 205), P(540, 222)), stroke: 2.2pt + black)

  // ---------- 右中：倾斜长方体与底面 ----------
  let A = (472, 70)
  let B = (530, 48)
  let C = (575, 88)
  let D = (515, 105)
  let A2 = (505, 185)
  let B2 = (560, 198)
  let C2 = (615, 192)
  let D2 = (550, 175)
  // 四个侧面（半透明灰）
  let face = rgb(200, 200, 200).transparentize(45%)
  draw.line(..(P(A.at(0), A.at(1)), P(B.at(0), B.at(1)), P(B2.at(0), B2.at(1)), P(A2.at(0), A2.at(1))), close: true, fill: face, stroke: 0.8pt + rgb(80, 80, 80))
  draw.line(..(P(B.at(0), B.at(1)), P(C.at(0), C.at(1)), P(C2.at(0), C2.at(1)), P(B2.at(0), B2.at(1))), close: true, fill: face, stroke: 0.8pt + rgb(80, 80, 80))
  draw.line(..(P(C.at(0), C.at(1)), P(D.at(0), D.at(1)), P(D2.at(0), D2.at(1)), P(C2.at(0), C2.at(1))), close: true, fill: face, stroke: 0.8pt + rgb(80, 80, 80))
  draw.line(..(P(D.at(0), D.at(1)), P(A.at(0), A.at(1)), P(A2.at(0), A2.at(1)), P(D2.at(0), D2.at(1))), close: true, fill: face, stroke: 0.8pt + rgb(80, 80, 80))
  // 顶面轮廓
  draw.line(..(P(A.at(0), A.at(1)), P(B.at(0), B.at(1)), P(C.at(0), C.at(1)), P(D.at(0), D.at(1))), close: true, fill: white.transparentize(55%), stroke: 0.8pt + rgb(80, 80, 80))
  // 深色底面
  draw.line(..(P(A2.at(0), A2.at(1)), P(B2.at(0), B2.at(1)), P(C2.at(0), C2.at(1)), P(D2.at(0), D2.at(1))), close: true, fill: rgb(80, 80, 80), stroke: 0.8pt + rgb(40, 40, 40))
  // 绿色光线（横向粗箭头 + 向下虚线）
  draw.line(..(P(520, 122), P(576, 158)), stroke: 4pt + green, mark: (end: "stealth", scale: 0.7, fill: green))
  draw.line(..(P(556, 168), P(560, 215)), stroke: 3pt + green, dash: (8pt, 5pt))
  // 黑色方向箭头
  draw.line(..(P(452, 186), P(486, 194)), stroke: 2.2pt + black, mark: (end: "stealth", scale: 0.7, fill: black))
  draw.line(..(P(512, 212), P(648, 200)), stroke: 2.2pt + black, mark: (end: "stealth", scale: 0.7, fill: black))

  // ---------- 右：彩色网格与白格 ----------
  let x0 = 660
  let y0 = 106
  let cw2 = 16
  let ch2 = 21
  for r in range(4) {
    for c in range(8) {
      let fill = if r < 2 { rgb(72, 110, 170) } else { rgb(172, 122, 98) }
      draw.rect(P(x0 + c * cw2, y0 + r * ch2), P(x0 + (c + 1) * cw2, y0 + (r + 1) * ch2),
        fill: fill, stroke: 0.5pt + rgb(40, 50, 60))
    }
  }
  // 白色高亮格与绿色向上箭头
  draw.rect(P(x0 + 4 * cw2, y0 + 2 * ch2), P(x0 + 5 * cw2, y0 + 3 * ch2), fill: white, stroke: none)
  draw.line(..(P(x0 + 4.5 * cw2, y0 + 2.9 * ch2), P(x0 + 4.5 * cw2, y0 + 2.1 * ch2)),
    stroke: 2.6pt + green, mark: (end: "stealth", scale: 0.6, fill: green))
  arrow-h(665, 90, 790, 90)
  arrow-h(650, 110, 650, 190)

  // 底部绿色分隔线
  draw.line(P(14, 260), P(836, 260), stroke: 5pt + rgb(0, 71, 49))
})
