// =====================================================================
// 图 11.90 —— 青铜/金属小件图版（别针、珠饰、坠饰、环形饰、垂带等）
// 原图：figures/fig_11.90.jpg（724×758）
// 说明：按原图版式逐件重绘：
//   上半：N.1–N.5 叶形首别针及珠饰（正视/侧视/剖面）、N.6 带孔圆盘、
//         N.7 细长别针、N.8/N.9 弯刃形长针、N.12 钟形坠与环、N.10/1–4 小环与
//         垫圈、N.11 两条长垂带（右缘）；附比例尺（0–5 cm / 0–3 cm 等）。
//   下半：N.16/1–N.16/8 各式串珠（左、右两列，每行五件/三件，
//         含正视、侧视、剖面与实心填点/空心线描），附比例尺。
//   实心件以深灰填点/斜排线示意，空心件以线描；文字位置与编号照原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 724
#let H = 758
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 5.4pt, lang: "zh", region: "cn")

#let ink = rgb("#161616")
#let hatchc = rgb("#2a2a2a")
#let lite = rgb("#bdbdbd")

// 竖向排线填充（实心件质感）：在矩形范围内画密排竖线
#let vhatch(x0, y0, x1, y1, step: 2.0, col: hatchc, th: 0.42pt) = {
  let n = int((x1 - x0) / step)
  for i in range(n + 1) {
    draw.line(P(x0 + i * step, y0), P(x0 + i * step, y1), stroke: (paint: col, thickness: th))
  }
}
// 斜向排线填充
#let dhatch(x0, y0, x1, y1, step: 2.2, col: hatchc, th: 0.42pt) = {
  let w = x1 - x0
  let h = y1 - y0
  let n = int((w + h) / step)
  for i in range(n + 1) {
    let t = i * step - h
    let ax = x0 + calc.max(t, 0)
    let ay = y0 + calc.max(-t, 0)
    let bx = x0 + calc.min(t + h, w)
    let by = y1 - calc.max(i * step - w, 0)
    if bx > ax {
      draw.line(P(ax, ay), P(bx, by), stroke: (paint: col, thickness: th))
    }
  }
}

// 横向桶形珠（正视/剖面）：两头收尖的六边形轮廓
#let barrel(cx, cy, w, h, filled: true, fillcol: hatchc) = {
  let pts = ((cx - w / 2, cy), (cx - w * 0.28, cy - h / 2), (cx + w * 0.28, cy - h / 2), (cx + w / 2, cy), (cx + w * 0.28, cy + h / 2), (cx - w * 0.28, cy + h / 2))
  draw.line(close: true, ..pts.map(p => P(p.at(0), p.at(1))),
    fill: if filled { fillcol } else { white }, stroke: (paint: ink, thickness: 0.7pt))
  if filled {
    // 再加亮色高光条，避免糊成黑块
    draw.line(P(cx - w * 0.24, cy - h * 0.22), P(cx + w * 0.2, cy - h * 0.22), stroke: (paint: lite, thickness: 0.5pt))
  } else {
    draw.line(P(cx - w * 0.26, cy), P(cx + w * 0.26, cy), stroke: (paint: ink, thickness: 0.45pt))
  }
}

// 双联桶形珠（正视）：中间收腰
#let double-barrel(cx, cy, w, h, filled: true) = {
  let pts = ((cx - w / 2, cy), (cx - w * 0.32, cy - h / 2), (cx - w * 0.08, cy - h * 0.34), (cx, cy - h * 0.16), (cx + w * 0.08, cy - h * 0.34), (cx + w * 0.32, cy - h / 2), (cx + w / 2, cy), (cx + w * 0.32, cy + h / 2), (cx + w * 0.08, cy + h * 0.34), (cx, cy + h * 0.16), (cx - w * 0.08, cy + h * 0.34), (cx - w * 0.32, cy + h / 2))
  draw.line(close: true, ..pts.map(p => P(p.at(0), p.at(1))),
    fill: if filled { hatchc } else { white }, stroke: (paint: ink, thickness: 0.7pt))
  if not filled {
    draw.line(P(cx - w * 0.16, cy - h * 0.3), P(cx - w * 0.16, cy + h * 0.3), stroke: (paint: ink, thickness: 0.45pt))
    draw.line(P(cx + w * 0.16, cy - h * 0.3), P(cx + w * 0.16, cy + h * 0.3), stroke: (paint: ink, thickness: 0.45pt))
  }
}

// 竖向圆柱珠（侧视/剖面）：圆角矩形 + 竖向排线
#let cyl-v(cx, cy, w, h, filled: true) = {
  let pts = ((cx - w * 0.28, cy - h / 2), (cx + w * 0.28, cy - h / 2), (cx + w / 2, cy - h * 0.36), (cx + w / 2, cy + h * 0.36), (cx + w * 0.28, cy + h / 2), (cx - w * 0.28, cy + h / 2), (cx - w / 2, cy + h * 0.36), (cx - w / 2, cy - h * 0.36))
  draw.line(close: true, ..pts.map(p => P(p.at(0), p.at(1))),
    fill: if filled { rgb("#444") } else { white }, stroke: (paint: ink, thickness: 0.7pt))
  if filled {
    for i in range(4) {
      let xx = cx - w * 0.3 + i * w * 0.2
      draw.line(P(xx, cy - h * 0.42), P(xx, cy + h * 0.42), stroke: (paint: lite, thickness: 0.4pt))
    }
  } else {
    for i in range(3) {
      let xx = cx - w * 0.22 + i * w * 0.22
      draw.line(P(xx, cy - h * 0.4), P(xx, cy + h * 0.4), stroke: (paint: ink, thickness: 0.4pt))
    }
  }
}

// 圆环形珠（正视）：外圆 + 内圆 + 点刻
#let ring(cx, cy, r, inner: 0.45) = {
  draw.circle(P(cx, cy), radius: r * L, fill: hatchc, stroke: (paint: ink, thickness: 0.7pt))
  draw.circle(P(cx, cy), radius: r * inner * L, fill: white, stroke: (paint: ink, thickness: 0.6pt))
}

// 空心小圆环/垫圈
#let disk(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * L, fill: white, stroke: (paint: ink, thickness: 0.75pt))
  draw.circle(P(cx, cy), radius: r * 0.42 * L, fill: white, stroke: (paint: ink, thickness: 0.55pt))
}

// 叶形/刃形长针（竖向，可指定侧弯）；filled=true 用深灰实心 + 中脊线
#let blade(cx, cy, w, h, bow: 0, filled: true) = {
  let top = P(cx + bow * 0.2, cy - h / 2)
  let bot = P(cx, cy + h / 2)
  let l = P(cx - w / 2, cy - h * 0.12)
  let r = P(cx + w / 2, cy - h * 0.12)
  let pts = (top, r, P(cx + w * 0.28, cy + h * 0.24), bot, P(cx - w * 0.28, cy + h * 0.24), l)
  draw.line(close: true, ..pts, fill: if filled { hatchc } else { white }, stroke: (paint: ink, thickness: 0.7pt))
  if filled {
    draw.line(top, bot, stroke: (paint: lite, thickness: 0.55pt))
  } else {
    draw.line(top, bot, stroke: (paint: ink, thickness: 0.45pt))
  }
}
// 水平小针/杆（带圆头或中段）
#let pin-h(cx, cy, w) = {
  draw.line(P(cx - w / 2, cy), P(cx + w / 2, cy), stroke: (paint: ink, thickness: 0.7pt))
  draw.circle(P(cx - w / 2, cy), radius: 1.6 * L, fill: white, stroke: (paint: ink, thickness: 0.6pt))
}

// 比例尺（黑白相间分格 + 下方数字）
#let scalebar(x, y, cells, cellw: 9, h: 6, labels: ()) = {
  for i in range(cells) {
    draw.rect(P(x + i * cellw, y), P(x + (i + 1) * cellw, y + h),
      fill: if calc.even(i) { black } else { white }, stroke: (paint: ink, thickness: 0.55pt))
  }
  if labels.len() > 0 {
    for i in range(labels.len()) {
      draw.content(P(x + i * (cells - 1) * cellw / (labels.len() - 1), y + h + 6), text(size: 3.6pt)[#labels.at(i)], anchor: "center")
    }
  }
}

// 一粒珠子的组合（左列每行共用）：在 y 行上放若干常见形制
#let bead-row(y, kind: 0) = {
  // 第 1 件：实心桶形（横放）
  barrel(30, y, 26, 13 + kind * 2, filled: true)
  // 第 2 件：空心双联（竖放）
  cyl-v(64, y, 16, 22, filled: false)
  // 第 3 件：双联桶形（横放）
  double-barrel(98, y, 28, 12, filled: false)
  // 第 4 件：实心大桶形（横放）
  barrel(136, y, 30, 17, filled: true)
  // 第 5 件：空心桶形/侧视（横放）
  barrel(172, y, 24, 13, filled: false)
}
// 右列每行：两件
#let bead-row-r(y, kind: 0) = {
  barrel(392, y, 28, 14 + kind * 2, filled: true)
  barrel(434, y, 26, 12, filled: false)
  barrel(462, y, 22, 12, filled: true)
}

// 钟形坠（上窄下阔、底缘略弧），用密集采样点勾出平滑轮廓
#let bell(cx, y0, y1, w, filled: true, fillcol: hatchc, th: 0.8pt) = {
  let pts = ()
  for i in range(7) {
    let t = i / 6
    pts.push(P(cx - w * (0.16 + 0.34 * t * t), y0 + (y1 - y0 - 7) * t))
  }
  pts.push(P(cx - w * 0.42, y1 - 3))
  pts.push(P(cx - w * 0.18, y1))
  pts.push(P(cx + w * 0.18, y1))
  pts.push(P(cx + w * 0.42, y1 - 3))
  for i in range(7) {
    let t = 1 - i / 6
    pts.push(P(cx + w * (0.16 + 0.34 * t * t), y0 + (y1 - y0 - 7) * t))
  }
  draw.line(close: true, ..pts, fill: if filled { fillcol } else { white }, stroke: (paint: ink, thickness: th))
  if filled {
    for i in range(3) {
      draw.line(P(cx - w * 0.18 + i * w * 0.18, y0 + 10), P(cx - w * 0.26 + i * w * 0.26, y1 - 12), stroke: (paint: lite, thickness: 0.5pt))
    }
  } else {
    draw.line(P(cx, y0 + 6), P(cx, y1 - 10), stroke: (paint: ink, thickness: 0.55pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 上半部：别针与各类饰件 =====================
  // —— N.1 组（左上，x 8–132, y 15–102）：三种叶形首别针 + 小配件 ——
  blade(20, 56, 15, 78, filled: true)           // 实心叶形针
  blade(58, 56, 16, 90, filled: false)          // 空心叶形针
  blade(90, 55, 14, 66, filled: false)          // 空心窄叶针
  draw.line(P(98, 42), P(108, 48), P(99, 54), close: true, fill: white, stroke: (paint: ink, thickness: 0.6pt)) // 小三角
  draw.line(P(115, 72), P(123, 78), P(115, 84), P(109, 78), close: true, fill: white, stroke: (paint: ink, thickness: 0.6pt)) // 小菱形
  draw.content(P(70, 104), [N.1], anchor: "center", size: 6.0pt)

  // —— N.2 组（x 150–232, y 60–148）——
  blade(164, 104, 15, 70, filled: true)
  blade(194, 102, 14, 62, filled: false)
  ring(218, 92, 8)
  draw.content(P(192, 150), [N.2], anchor: "center", size: 6.0pt)

  // —— N.3 组（x 8–104, y 132–188）——
  barrel(26, 152, 26, 16, filled: true)
  cyl-v(52, 154, 16, 28, filled: false)
  cyl-v(66, 158, 12, 22, filled: false)
  barrel(88, 152, 26, 14, filled: false)
  draw.content(P(28, 173), [N.3], anchor: "center", size: 6.0pt)

  // —— N.4 组（x 150–230, y 138–188）——
  barrel(168, 162, 28, 17, filled: true)
  cyl-v(194, 164, 16, 28, filled: false)
  ring(217, 158, 8)
  draw.content(P(175, 178), [N.4], anchor: "center", size: 6.0pt)

  // —— N.5 组（x 70–146, y 184–228）——
  barrel(84, 205, 26, 16, filled: true)
  cyl-v(110, 205, 14, 24, filled: false)
  ring(137, 203, 8)
  draw.content(P(90, 214), [N.5], anchor: "center", size: 6.0pt)

  // —— N.6 带孔圆盘（x 150–232, y 192–260）——
  // 侧视：扁平条 + 小孔
  draw.rect(P(150, 212), P(174, 222), fill: hatchc, stroke: (paint: ink, thickness: 0.7pt))
  for i in range(4) {
    draw.circle(P(155 + i * 5, 217), radius: 1.2 * L, fill: white, stroke: none)
  }
  // 剖面：两端薄片
  draw.line(P(112, 236), P(128, 232), P(142, 236), P(128, 240), close: true, fill: lite, stroke: (paint: ink, thickness: 0.6pt))
  // 正视圆盘：外圈 + 中央孔 + 一圈小孔
  draw.circle(P(196, 224), radius: 33 * L, fill: rgb("#e8e8e8"), stroke: (paint: ink, thickness: 0.9pt))
  draw.circle(P(196, 224), radius: 24 * L, fill: white, stroke: (paint: ink, thickness: 0.6pt))
  draw.circle(P(196, 224), radius: 6 * L, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  for i in range(12) {
    let a = i * 30deg
    draw.circle(P(196 + 28 * calc.cos(a), 224 + 28 * calc.sin(a)), radius: 3.0 * L, fill: white, stroke: (paint: ink, thickness: 0.55pt))
  }
  draw.content(P(178, 263), [N.6], anchor: "center", size: 6.0pt)

  // —— N.7 细长别针（x 436–522, y 14–110）——
  blade(448, 56, 15, 74, filled: true)
  blade(478, 60, 14, 82, filled: true)
  blade(496, 62, 12, 66, filled: false)
  blade(512, 62, 12, 70, filled: false)
  draw.content(P(472, 110), [N.7], anchor: "center", size: 6.0pt)

  // 小圆环与水平细针（N.8 上方）
  ring(325, 130, 8)
  draw.line(P(332, 130), P(360, 130), stroke: (paint: ink, thickness: 0.5pt, dash: "dashed"))

  // —— N.8 弯刃形长针（x 285–455, y 102–262）——
  blade(356, 180, 20, 140, bow: -2, filled: true)
  blade(386, 182, 18, 140, bow: -2, filled: true)
  blade(408, 184, 16, 132, bow: -1, filled: false)
  blade(438, 184, 18, 132, bow: -1, filled: false)
  pin-h(296, 222, 30)
  pin-h(326, 224, 26)
  draw.content(P(365, 270), [N.8], anchor: "center", size: 6.0pt)

  // —— N.9 弯刃形长针（x 520–682, y 100–265）——
  blade(552, 180, 20, 138, bow: -3, filled: true)
  blade(562, 190, 18, 126, bow: -3, filled: true)
  blade(600, 184, 18, 132, bow: -1, filled: false)
  blade(662, 184, 18, 132, bow: -1, filled: false)
  pin-h(530, 222, 28)
  pin-h(620, 224, 26)
  ring(475, 174, 7)
  draw.content(P(572, 270), [N.9], anchor: "center", size: 6.0pt)

  // —— N.12 钟形坠与环（x 4–262, y 280–390）——
  // 左一：深色钟形坠（顶有小环）
  draw.circle(P(26, 310), radius: 5 * L, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  bell(26, 314, 388, 34, filled: true)
  // 左二：浅色钟形坠（略大，顶有小环，衣纹排线）
  draw.circle(P(88, 302), radius: 5 * L, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  bell(88, 306, 390, 38, filled: false)
  for i in range(4) {
    draw.line(P(74 + i * 8, 318), P(72 + i * 8, 378), stroke: (paint: ink, thickness: 0.45pt))
  }
  // 中：细长环状轮廓（窄长坠）
  draw.line(close: true, ..((128, 310), (139, 302), (150, 312), (148, 372), (138, 390), (128, 378)).map(p => P(p.at(0), p.at(1))), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(132, 320), P(136, 372), stroke: (paint: ink, thickness: 0.5pt))
  // 右：带环扣的钟形坠（N.12 主件：圆环 + 短钟形坠）
  draw.circle(P(222, 342), radius: 15 * L, fill: rgb("#cfcfcf"), stroke: (paint: ink, thickness: 0.8pt))
  for i in range(6) {
    let a = i * 60deg
    draw.circle(P(222 + 10 * calc.cos(a), 342 + 10 * calc.sin(a)), radius: 1.5 * L, fill: white, stroke: (paint: ink, thickness: 0.45pt))
  }
  draw.circle(P(222, 342), radius: 6 * L, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  bell(222, 358, 390, 30, filled: true)
  // 小钉/扣件
  draw.line(P(264, 350), P(264, 372), stroke: (paint: ink, thickness: 0.7pt))
  draw.circle(P(264, 348), radius: 3 * L, fill: white, stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(232, 398), [N.12], anchor: "center", size: 6.0pt)

  // —— N.10 小环、垫圈与小珠组 ——
  // N.10/1（x 290–340, y 262–328）
  disk(296, 272, 7)
  disk(316, 294, 8)
  disk(334, 312, 8)
  draw.content(P(304, 330), [N.10/1], anchor: "center", size: 5.8pt)
  // N.10/2（x 520–605, y 262–328）
  disk(528, 272, 7)
  disk(548, 284, 8)
  disk(566, 302, 8)
  disk(600, 278, 6)
  draw.content(P(566, 328), [N.10/2], anchor: "center", size: 5.8pt)
  // N.10/3（x 296–350, y 342–378）
  disk(304, 352, 7)
  disk(334, 366, 8)
  barrel(318, 372, 20, 10, filled: false)
  draw.content(P(322, 380), [N.10/3], anchor: "center", size: 5.8pt)
  // N.10/4（x 545–620, y 336–380）
  disk(556, 344, 7)
  disk(576, 364, 8)
  barrel(600, 366, 20, 10, filled: false)
  draw.content(P(566, 386), [N.10/4], anchor: "center", size: 5.8pt)

  // 比例尺：左上 N.6 下方（0–5 cm）
  scalebar(22, 268, 6, cellw: 8, h: 6, labels: ("0", "1", "2", "3", "4", "5 cm"))
  // 中部比例尺（0–3 cm）
  scalebar(446, 364, 6, cellw: 8, h: 6, labels: ("0", "1", "2", "3 cm"))
  // 小比例尺（N.10/3 下方）
  scalebar(296, 396, 5, cellw: 6, h: 4, labels: ("0", "1", "2 cm"))

  // ===================== 下半部：串珠 N.16 =====================
  // 左列四行
  bead-row(452, kind: 0)
  bead-row(510, kind: 1)
  bead-row(584, kind: 2)
  bead-row(682, kind: 3)
  // 右列四行
  bead-row-r(452, kind: 0)
  bead-row-r(512, kind: 1)
  bead-row-r(586, kind: 2)
  bead-row-r(684, kind: 3)

  // 编号（左列）
  draw.content(P(108, 466), [N.16/1], anchor: "center", size: 6.0pt)
  draw.content(P(108, 534), [N.16/3], anchor: "center", size: 6.0pt)
  draw.content(P(116, 612), [N.16/4], anchor: "center", size: 6.0pt)
  draw.content(P(116, 694), [N.16/7], anchor: "center", size: 6.0pt)
  // 编号（右列）
  draw.content(P(392, 475), [N.16/2], anchor: "center", size: 6.0pt)
  draw.content(P(392, 535), [N.16/4], anchor: "center", size: 6.0pt)
  draw.content(P(392, 609), [N.16/5], anchor: "center", size: 6.0pt)
  draw.content(P(392, 707), [N.16/8], anchor: "center", size: 6.0pt)

  // 底部比例尺
  scalebar(196, 722, 6, cellw: 8, h: 6, labels: ("0", "1", "2", "3 cm"))
  scalebar(590, 726, 6, cellw: 8, h: 6, labels: ("0", "1", "2", "3 cm"))

  // ===================== N.11：右侧两条长垂带 =====================
  // 左带：波浪形，上端卷曲，中段有菱形/环状节，下端收尖
  let strap = ((500, 432), (516, 422), (534, 422), (546, 432), (542, 448), (536, 470), (530, 500), (524, 520), (518, 540), (512, 562), (506, 584), (500, 606), (496, 628), (492, 650), (488, 676), (486, 700), (490, 720), (498, 736), (508, 740), (512, 732), (506, 712), (504, 690), (508, 662), (514, 640), (522, 616), (530, 592), (538, 568), (544, 544), (548, 516), (552, 490), (554, 462), (552, 444), (544, 434))
  draw.line(close: true, ..strap.map(p => P(p.at(0), p.at(1))), fill: rgb("#d0d0d0"), stroke: (paint: ink, thickness: 0.85pt))
  // 节状环饰（沿带身的菱形/圆环节）
  for (cx, cy, r) in ((530, 470, 9), (522, 520, 10), (512, 570, 10), (504, 620, 9), (496, 668, 8), (490, 706, 7)) {
    draw.circle(P(cx, cy), radius: r * L, fill: white, stroke: (paint: ink, thickness: 0.7pt))
    draw.circle(P(cx, cy), radius: r * 0.45 * L, fill: rgb("#b0b0b0"), stroke: (paint: ink, thickness: 0.55pt))
  }
  // 带身点刻与边线
  for i in range(10) {
    draw.circle(P(532 - i * 4.4, 448 + i * 26), radius: 1.1 * L, fill: ink, stroke: none)
  }
  // 右带：近直、略弯，上端圆钝，下端小环
  let strap2 = ((640, 430), (652, 424), (664, 428), (670, 446), (672, 480), (672, 520), (670, 560), (668, 600), (666, 640), (664, 676), (660, 706), (654, 724), (646, 730), (638, 720), (634, 696), (634, 660), (634, 620), (634, 580), (634, 540), (634, 500), (634, 464), (634, 444))
  draw.line(close: true, ..strap2.map(p => P(p.at(0), p.at(1))), fill: rgb("#d4d4d4"), stroke: (paint: ink, thickness: 0.85pt))
  // 右带上的箍节与点刻
  for (yy) in (470, 506, 560, 610, 650, 690) {
    draw.line(P(635, yy), P(672, yy + 2), stroke: (paint: ink, thickness: 0.7pt))
  }
  for i in range(12) {
    draw.circle(P(650, 442 + i * 23), radius: 1.0 * L, fill: ink, stroke: none)
  }
  // 垂带下端环与右侧小圆环
  draw.circle(P(664, 510), radius: 7 * L, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  draw.circle(P(696, 502), radius: 7 * L, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  draw.circle(P(696, 712), radius: 9 * L, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  draw.content(P(514, 738), [N.11], anchor: "center", size: 6.0pt)
})
