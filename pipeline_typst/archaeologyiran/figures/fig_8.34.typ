// =====================================================================
// 图 8.34 —— 普什提库（Pushi-i Kuh）Kalleh Nisar 地点 I 区年代学图表
// 原图：figures/fig_8.34.jpg（524×757）
// 说明：纵轴为年代（公元前 3200–1700 年，刻度每 100 年）；
//       左栏列美索不达米亚各期（Uruk、Jemdet Nasr、Early Dynastic I–III、
//       Akkad、Gutti、Ur III、Isin-Larsa、Old Babylonian）；
//       中栏为东扎格罗斯的 Early Bronze Age I–IV 及 Middle Bronze Age；
//       右侧按年代放置陶器线图（带纹、三角、网格、黑带等）与两处方格
//       纹样块；右上为图题。实线为各期界线（左轴处有折角符号）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 524
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let ln = (paint: ink, thickness: 0.6pt)
#let thin = (paint: ink, thickness: 0.4pt)
#let dash = (paint: ink, thickness: 0.45pt, dash: (3pt, 2.5pt))

// 年代→y（3200 顶部 8，1700 底部 742，线性）
#let yYr(yr) = 8 + (3200 - yr) * (734 / 1500)

// 画面等级文字
#let yr(x, y, s) = draw.content(P(x, y), text(size: 6.5pt)[#s], anchor: "east")
#let period(x, y, s, sz: 5.8pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
#let vtext(x, y, s, sz: 6pt) = draw.content(P(x, y), text(size: sz, rotate(-90deg, reflow: true)[#s]), anchor: "center")

// 器形（碗/罐/杯）半剖线图：左半绘纹样，右半粗黑剖面
#let bowl(cx, top, halfw, h, kind: 0) = {
  // 外形：口沿、弧壁、底
  let pts = ((cx - halfw, top), (cx - halfw * 0.86, top + h * 0.42), (cx - halfw * 0.5, top + h * 0.86),
    (cx, top + h), (cx + halfw * 0.5, top + h * 0.86), (cx + halfw * 0.86, top + h * 0.42),
    (cx + halfw, top))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: ln)
  // 右壁粗黑
  draw.line(P(cx + halfw, top), P(cx + halfw * 0.86, top + h * 0.42), P(cx + halfw * 0.5, top + h * 0.86),
    P(cx, top + h), stroke: (paint: ink, thickness: 2.6pt))
  // 纹样（左半）
  if kind == 1 {
    // 斜条纹带
    for k in range(4) { draw.line(P(cx - halfw * 0.8 + k * 4, top + 6 + k * 4), P(cx - 2, top + 6 + k * 4), stroke: (paint: ink, thickness: 1.2pt)) }
  } else if kind == 2 {
    // 三角/锯齿
    for k in range(3) { draw.line(P(cx - halfw * 0.78 + k * 9, top + 16), P(cx - halfw * 0.6 + k * 9, top + 6), P(cx - halfw * 0.42 + k * 9, top + 16), stroke: (paint: ink, thickness: 1.2pt)) }
  } else if kind == 3 {
    // 网格
    for k in range(4) {
      draw.line(P(cx - halfw * 0.7 + k * 6, top + 6), P(cx - halfw * 0.2 + k * 4, top + 24), stroke: thin)
      draw.line(P(cx - halfw * 0.4 + k * 5, top + 6), P(cx - halfw * 0.8 + k * 5, top + 24), stroke: thin)
    }
  } else if kind == 4 {
    // 黑粗带
    draw.rect(P(cx - halfw * 0.86, top + 10), P(cx, top + 20), fill: ink, stroke: none)
  } else if kind == 5 {
    // 点列
    for k in range(4) { draw.circle(P(cx - halfw * 0.7 + k * 7, top + 12), radius: 1.8 * u, fill: ink, stroke: none) }
  }
}
// 小罐（带颈）
#let jar(cx, top, halfw, h, pattern: 0) = {
  // 颈
  draw.line(P(cx - halfw * 0.45, top), P(cx - halfw * 0.6, top + h * 0.18), P(cx - halfw, top + h * 0.45),
    P(cx - halfw * 0.8, top + h * 0.82), P(cx, top + h), stroke: ln)
  draw.line(P(cx + halfw * 0.45, top), P(cx + halfw * 0.6, top + h * 0.18), P(cx + halfw, top + h * 0.45),
    P(cx + halfw * 0.8, top + h * 0.82), P(cx, top + h), stroke: (paint: ink, thickness: 2.2pt))
  // 口沿
  draw.line(P(cx - halfw * 0.45, top), P(cx + halfw * 0.45, top), stroke: (paint: ink, thickness: 2pt))
  if pattern == 1 {
    // 菱形带
    for k in range(3) {
      let x = cx - halfw * 0.7 + k * (halfw * 0.46)
      draw.line(P(x, top + h * 0.36), P(x + halfw * 0.22, top + h * 0.26), P(x + halfw * 0.46, top + h * 0.36),
        P(x + halfw * 0.22, top + h * 0.46), close: true, stroke: (paint: ink, thickness: 1pt))
    }
    draw.line(P(cx - halfw * 0.76, top + h * 0.5), P(cx, top + h * 0.5), stroke: (paint: ink, thickness: 1.4pt))
  } else if pattern == 2 {
    // 横向黑带 + 竖划
    draw.rect(P(cx - halfw * 0.8, top + h * 0.28), P(cx, top + h * 0.38), fill: ink, stroke: none)
    for k in range(4) { draw.line(P(cx - halfw * 0.7 + k * 6, top + h * 0.44), P(cx - halfw * 0.7 + k * 6, top + h * 0.62), stroke: thin) }
  }
}
// 方格纹样块（两处）
#let tiles(x, y, w, h, kind: 1) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: white, stroke: thin)
  let nx = int(w / 8)
  let ny = int(h / 6)
  for i in range(nx) { for j in range(ny) {
    let cx = x + (i + 0.5) * w / nx
    let cy = y + (j + 0.5) * h / ny
    if kind == 1 {
      draw.line(P(cx - 3, cy), P(cx + 3, cy), stroke: thin)
      draw.line(P(cx, cy - 2.5), P(cx, cy + 2.5), stroke: thin)
    } else {
      draw.line(P(cx - 3, cy - 2), P(cx + 3, cy + 2), stroke: thin)
      draw.line(P(cx + 3, cy - 2), P(cx - 3, cy + 2), stroke: thin)
    }
  } }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 图题 =================
  draw.content(P(350, 14), text(size: 9pt)[Pushi-i Kuh 年代序列: 区 I - Kalleh Nisar], anchor: "center")

  // ================= 左栏：年代轴与美索不达米亚分期 =================
  // 左栏标题（竖排）
  vtext(14, 330, "南美索不达米亚", sz: 7pt)
  // 年代刻度（每 100 年）
  for kk in range(16) {
    let y = 3200 - kk * 100
    let yp = yYr(y)
    draw.content(P(48, yp), text(size: 5.8pt)[#y], anchor: "east")
    draw.line(P(50, yp), P(56, yp), stroke: thin)
  }
  // 分期界线（左栏 x 56–110 内的横线 + 折角符号）
  let bounds = (3200, 2900, 2600, 2300, 2000, 1900)
  for b in bounds {
    let yp = yYr(b)
    draw.line(P(56, yp), P(110, yp), stroke: ln)
    // 折角（断线符号）
    draw.line(P(58, yp), P(64, yp - 7), P(70, yp + 6), P(76, yp - 3), P(82, yp), stroke: ln)
  }
  // 左栏分期文字（竖直排列，位于 x 84）
  let meso = (
    (3200, 2920, "乌鲁克"), (2920, 2610, "杰姆代特·奈斯尔"), (2610, 2310, "早王朝 I"),
    (2310, 2300, ""), (2900, 2600, ""),
  )
  // 以原图排布：Uruk（3200–2900）、Jemdet Nasr（2900–2800）、Early Dynastic I（2900–2800?）
  // 直接按原图位置标注各期名称
  let plabels = (
    (58, "乌鲁克", 3050), (78, "Jemdet", 2900), (78, "Nasr", 2835),
    (96, "早王朝 I", 2790), (96, "早王朝 II", 2680),
    (96, "早王朝 III", 2430), (86, "Akkad", 2270), (86, "Gutti", 2150),
    (86, "乌尔第三王朝", 2070), (86, "伊辛—拉尔萨", 1970), (86, "旧", 1830), (86, "巴比伦.", 1775),
  )
  for (x, s, yr) in plabels {
    // 美索不达米亚左栏文字（位于 x 84 左右）
    draw.content(P(84, yYr(yr)), text(size: 5.4pt)[#s], anchor: "center")
  }
  // 东扎格罗斯分期（x 126 处竖排）
  let eba = (
    (2850, "早期青铜时代 I"), (2650, "早期青铜时代 II"),
    (2400, "早期青铜时代 III"), (2190, "早期青铜时代 IV"),
    (1860, "中期青铜时代"),
  )
  for (yr, s) in eba {
    vtext(132, yYr(yr), s, sz: 5.2pt)
  }

  // ================= 右侧：陶器与纹样按年代放置 =================
  // 主要横向年代界线（贯穿右侧）
  for b in (3200, 2900, 2600, 2300, 2000, 1900) {
    let yp = yYr(b)
    draw.line(P(148, yp), P(516, yp), stroke: (paint: ink, thickness: 0.7pt))
  }

  // 竖向虚线（各器物的标准位/参考线）
  for x in (186, 254, 322, 390, 458, 510) {
    draw.line(P(x, yYr(2960)), P(x, yYr(1760)), stroke: dash)
  }

  // --- 约 2850–2800 年代组（碗、杯、罐等） ---
  // 斜条纹小杯
  bowl(206, yYr(2870), 16, 26, kind: 1)
  // 交叉网格小碗
  bowl(270, yYr(2870), 18, 28, kind: 3)
  // 宽碗（黑带 + 三角）
  bowl(336, yYr(2870), 25, 38, kind: 4)
  for k in range(4) { draw.line(P(316 + k * 9, yYr(2830)), P(320 + k * 9, yYr(2806)), stroke: thin) }
  // 大深碗（黑口沿 + 菱格/点带，位于 2820）
  bowl(398, yYr(2860), 30, 62, kind: 2)
  draw.line(P(370, yYr(2800)), P(398, yYr(2800)), stroke: (paint: ink, thickness: 3pt))
  // 白色小罐（带流/提梁）
  jar(454, yYr(2840), 22, 44, pattern: 1)
  draw.line(P(432, yYr(2840)), P(456, yYr(2810)), P(476, yYr(2840)), stroke: ln)
  // 黑碗（2810）
  bowl(292, yYr(2770), 16, 26, kind: 4)
  // 带耳小罐（2760）
  jar(362, yYr(2760), 20, 34, pattern: 2)
  // "猫形"小件（2760，示意图）
  draw.line(P(378, yYr(2710)), P(398, yYr(2720)), P(416, yYr(2704)), P(412, yYr(2732)), P(386, yYr(2736)), close: true, stroke: ln)
  // 大罐（有颈/双耳，位于 2740）
  jar(456, yYr(2770), 28, 56, pattern: 1)
  draw.line(P(430, yYr(2720)), P(450, yYr(2660)), P(478, yYr(2720)), stroke: ln)
  // 大肚罐（花/菱格纹，2700）
  jar(486, yYr(2730), 30, 64, pattern: 2)

  // --- 约 2250–2200 年代组（两个方圆格纹样） ---
  tiles(368, yYr(2250), 54, 26, kind: 1)
  tiles(430, yYr(2250), 42, 26, kind: 2)

  // --- 约 2150–2050 年代组（两件白陶罐） ---
  // 左：带黑口沿的方圆形罐
  bowl(212, yYr(2170), 20, 60, kind: 0)
  draw.line(P(194, yYr(2130)), P(212, yYr(2110)), P(232, yYr(2130)), stroke: ln)
  // 右：白陶双耳罐
  jar(266, yYr(2180), 22, 62, pattern: 0)
  draw.line(P(246, yYr(2140)), P(266, yYr(2100)), P(286, yYr(2140)), stroke: ln)

  // --- 约 1950 年代组（4 件白陶罐/碗） ---
  jar(346, yYr(1960), 18, 44, pattern: 0)
  jar(396, yYr(1960), 20, 46, pattern: 0)
  bowl(446, yYr(1960), 22, 40, kind: 0)
  // 宽浅碗（黑粗口沿）
  bowl(494, yYr(1970), 26, 30, kind: 4)

  // --- 约 1850–1750 年代组（小杯、小罐与纹样） ---
  // 小杯（左）
  bowl(150, yYr(1880), 11, 26, kind: 0)
  bowl(150, yYr(1840), 11, 24, kind: 0)
  bowl(150, yYr(1800), 11, 26, kind: 0)
  // 小方格纹样块（中）
  tiles(262, yYr(1840), 42, 24, kind: 1)
  tiles(320, yYr(1840), 36, 24, kind: 2)
  tiles(396, yYr(1840), 30, 24, kind: 1)
  // 右侧小圆/环（1750）
  draw.circle(P(472, yYr(1770)), radius: 6 * u, fill: white, stroke: ln)
  draw.line(P(479, yYr(1770)), P(492, yYr(1770)), stroke: ln)
  bowl(486, yYr(1810), 14, 20, kind: 0)
})
