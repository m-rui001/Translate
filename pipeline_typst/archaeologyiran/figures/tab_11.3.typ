// =====================================================================
// 表 11.3 —— 阿契美尼德时期伊朗主要语言及其文字对照表
// 原图：figures/tab_11.3.jpg（1890×1309）
// 说明：六列表格（Language / Language group / Writing system /
//       Writing media / Role and status / Exemplar），共五行语言：
//       Old Persian, Elamite, Babylonian dialect of Akkadian,
//       Aramaic, Egyptian。表头上下各一条细横线，表底一条粗横线。
//       右侧 Exemplar 列为五张实物照片，此处以矢量示意近似重绘：
//       波斯波利斯石板、波斯波利斯葡萄酒配给泥板、居鲁士圆柱、
//       象岛陶片、苏萨大流士雕像底座。
//       原表中各单元格首行顶格、续行缩进约 25px，此处逐行复现。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1890
#let H = 1309
#let u = 17.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 17.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.2pt, lang: "zh", region: "cn")

// 各列左边界（px）
#let c1 = 26
#let c2 = 267
#let c3 = 388
#let c4 = 760
#let c5 = 1130
#let c6 = 1682
// 续行缩进量
#let ind = 25

// 文字 helper：x, y 为像素坐标；默认左对齐、正体
#let t(x, y, s, anchor: "west", st: "normal", sz: 6.2pt) = {
  draw.content(P(x, y), text(size: sz, style: st)[#s], anchor: anchor)
}
// 续行（缩进版）
#let tc(x, y, s) = t(x + ind, y, s)

// 细横线
#let rule(y, th: 0.7pt) = {
  draw.line(P(24, y), P(1850, y), stroke: (paint: black, thickness: th))
}

// 泥板上的楔形文字笔画：在给定矩形内画若干行短划
#let cunei(x0, y0, x1, y1, rows: 5, cols: 9, col: black, th: 0.5pt, seed: 1) = {
  for r in range(rows) {
    let yy = y0 + (r + 0.5) * (y1 - y0) / rows
    for c in range(cols) {
      let xx = x0 + (c + 0.35) * (x1 - x0) / cols
      // 用小三角形/短横模拟楔形符号
      let len = (x1 - x0) / cols * 0.55
      let k = calc.rem(r * 7 + c * 3 + seed, 4)
      if k == 0 {
        draw.line(P(xx, yy), P(xx + len, yy), stroke: (paint: col, thickness: th))
        draw.line(P(xx, yy - 2), P(xx, yy + 2), stroke: (paint: col, thickness: th))
      } else if k == 1 {
        draw.line(P(xx, yy), P(xx + len * 0.8, yy), stroke: (paint: col, thickness: th))
      } else if k == 2 {
        draw.line(P(xx, yy - 2), P(xx + len * 0.7, yy + 2), stroke: (paint: col, thickness: th))
        draw.line(P(xx, yy + 2), P(xx + len * 0.7, yy - 2), stroke: (paint: col, thickness: th))
      } else {
        draw.line(P(xx, yy - 2), P(xx, yy + 2), stroke: (paint: col, thickness: th))
        draw.line(P(xx, yy), P(xx + len, yy), stroke: (paint: col, thickness: th))
      }
    }
  }
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 表格横线 ----------------
  rule(49, th: 0.8pt)   // 表头下横线
  rule(1208, th: 1.1pt) // 表底线

  // ---------------- 表头（斜体） ----------------
  t(26, 27, "Language", st: "italic")
  t(194, 27, "Language group", st: "italic")
  t(392, 27, "Writing system", st: "italic")
  t(765, 27, "Writing media", st: "italic")
  t(1130, 27, "Role and status", st: "italic")
  t(1555, 27, "Exemplar", st: "italic")

  // ================= 第一行：Old Persian =================
  t(c1, 77, "Old Persian")
  t(c2, 79, "Iranian, Indo-", anchor: "center")
  t(c2, 109, "European", anchor: "center")
  t(c3, 80, "Cuneiform; adapted script")
  tc(c3, 108, "devised specifically for royal")
  tc(c3, 135, "inscriptions; mixture of")
  tc(c3, 163, "consonantal and syllabic signs")
  t(c4, 80, "Royal inscriptions on stone,")
  tc(c4, 108, "glazed bricks, cylinder seals;")
  tc(c4, 135, "rare copies on clay tablets of")
  tc(c4, 163, "royal inscriptions on stone")
  t(c5, 79, "Used exclusively by Achaemenid")
  tc(c5, 108, "kings “for the great king’s display")
  tc(c5, 135, "of his presence and power” (Stolper")
  tc(c5, 163, "2005: 19–20)")

  // ================= 第二行：Elamite =================
  t(c1, 241, "Elamite")
  t(c2, 243, "No agreed", anchor: "center")
  t(c2, 268, "known", anchor: "center")
  t(c2, 297, "relatives,", anchor: "center")
  t(c2, 326, "ancient or", anchor: "center")
  t(c2, 352, "modern", anchor: "center")
  t(c3, 243, "Cuneiform; adapted script;")
  tc(c3, 270, "ancient language of Elam")
  t(c4, 243, "Clay tablets; occasional royal")
  tc(c4, 270, "inscriptions on stone, glazed")
  tc(c4, 295, "bricks")
  t(c5, 243, "Administration; royal inscriptions;")
  tc(c5, 270, "“language of practical literacy in")
  tc(c5, 298, "Iran” (Stolper 2005: 20)")

  // ================= 第三行：Babylonian dialect of Akkadian =================
  t(c1, 515, "Babylonian")
  t(c1 + ind, 543, "dialect of")
  t(c1 + ind, 570, "Akkadian")
  t(c2, 515, "Semitic", anchor: "center")
  t(c3, 517, "Cuneiform; Akkadian script")
  t(c4, 515, "Clay tablets and cylinders; royal")
  tc(c4, 547, "inscriptions on stone")
  t(c5, 517, "“Language of learning that was ancient,")
  tc(c5, 545, "manifold and still productive…it")
  tc(c5, 570, "connoted domination over the world")
  tc(c5, 600, "beyond Iran” (Stolper 2005: 21)")

  // ================= 第四行：Aramaic =================
  t(c1, 726, "Aramaic")
  t(c2, 726, "Northwest", anchor: "center")
  t(c2, 754, "Semitic", anchor: "center")
  t(c3, 728, "Alphabetic/consonantal script")
  tc(c3, 753, "with 22 characters")
  t(c4, 728, "Inked on parchment, papyri,")
  tc(c4, 756, "ostraca, occasionally on clay")
  tc(c4, 784, "tablets; on portable objects such")
  tc(c4, 811, "as seals, weights and coins; very")
  tc(c4, 839, "rare copies on papyrus of royal")
  tc(c4, 868, "inscriptions on stone (Bisotun)")
  t(c5, 728, [Imperial #emph[lingua franca]; used for legal])
  tc(c5, 756, "and administrative matters; “under")
  tc(c5, 784, "the Achaemenids its use spread to")
  tc(c5, 811, "the remotest corners of the empire,")
  tc(c5, 839, "from Egypt and Anatolia to Central")
  tc(c5, 867, "Asia” (Stolper 2005: 21)")

  // ================= 第五行：Egyptian =================
  t(c1, 941, "Egyptian")
  t(c2, 940, "Semitic", anchor: "center")
  t(c3, 942, "Hieroglyphic")
  t(c4, 942, "Royal inscriptions on stone stelae,")
  tc(c4, 970, "stone statues (of Darius from")
  tc(c4, 998, "Susa), stone vessels")
  t(c5, 942, "Used rarely, always on stone objects")
  tc(c5, 970, "with high royal status")

  // ================= 右侧 Exemplar 照片（矢量示意） =================

  // ---- 1. Stone panel, Persepolis ----
  // 浅色石灰岩板，左半带楔形铭文，右侧为光滑石面与接缝
  let p1x0 = 1554
  let p1y0 = 69
  let p1x1 = 1812
  let p1y1 = 185
  draw.line(close: true, 
    P(1554, 80), P(1640, 69), P(1750, 72), P(1812, 80),
    P(1812, 178), P(1758, 185), P(1600, 183), P(1554, 176),
    fill: rgb("#d2c8b2"), stroke: (paint: rgb("#8a8272"), thickness: 0.5pt)
  )
  // 右侧光滑石面（较亮）
  draw.line(close: true, P(1742, 73), P(1812, 80), P(1812, 178), P(1752, 184),
    fill: rgb("#cfc9b9"), stroke: (paint: rgb("#8f8878"), thickness: 0.4pt))
  // 铭文区域：多行楔形符号
  cunei(1568, 92, 1738, 172, rows: 7, cols: 8, col: rgb("#3a3328"), th: 0.5pt, seed: 3)
  // 石板阴影与底部阴影
  draw.line(P(1560, 176), P(1738, 178), stroke: (paint: rgb("#9a9280"), thickness: 0.9pt))
  t(c6, 216, "Stone panel, Persepolis", anchor: "center")

  // ---- 2. Wine ration text, Persepolis ----
  // 深绿底上的浅褐色泥板，板面密排楔形文字
  draw.rect(P(1553, 230), P(1800, 427), fill: rgb("#173b3b"), stroke: none)
  // 泥板轮廓（不规则圆角）
  draw.line(close: true, 
    P(1578, 252), P(1620, 238), P(1700, 236), P(1762, 242),
    P(1790, 256), P(1796, 300), P(1788, 360), P(1770, 400),
    P(1720, 414), P(1650, 418), P(1600, 408), P(1575, 380),
    P(1566, 330), P(1568, 285),
    fill: rgb("#c8a36c"), stroke: (paint: rgb("#8a6a3e"), thickness: 0.7pt)
  )
  // 板面阴影（上缘略暗）
  draw.line(close: true, P(1578, 252), P(1700, 236), P(1762, 242), P(1660, 252),
    fill: rgb("#b38f58"), stroke: none)
  // 楔形文字：约 10 行
  cunei(1582, 262, 1784, 404, rows: 10, cols: 11, col: rgb("#2f3a2a"), th: 0.6pt, seed: 5)
  t(c6, 449, "Wine ration text,", anchor: "center")
  t(c6, 477, "Persepolis", anchor: "center")

  // ---- 3. Cyrus Cylinder, Babylon ----
  // 深色底上的桶形陶土圆柱，表面密布铭文，中央有裂缝残缺
  draw.rect(P(1553, 505), P(1803, 639), fill: rgb("#14242e"), stroke: none)
  // 圆柱主体
  draw.line(close: true, 
    P(1568, 522), P(1600, 512), P(1740, 512), P(1778, 524),
    P(1792, 570), P(1786, 610), P(1768, 628), P(1700, 633),
    P(1600, 630), P(1572, 616), P(1562, 570),
    fill: rgb("#bda070"), stroke: (paint: rgb("#7d6238"), thickness: 0.8pt)
  )
  // 中央裂缝/残缺（深色楔形缺口）
  draw.line(close: true, P(1712, 540), P(1730, 548), P(1722, 575), P(1740, 600),
    P(1712, 612), P(1700, 585), P(1708, 560),
    fill: rgb("#4a3a24"), stroke: none)
  // 表面细密铭文线
  cunei(1572, 525, 1788, 620, rows: 14, cols: 20, col: rgb("#5a4426"), th: 0.35pt, seed: 8)
  t(c6, 671, "Cyrus Cylinder, Babylon", anchor: "center")

  // ---- 4. Ostracon, Elephantine ----
  // 深色底上的不规则陶片，绿色墨书阿拉米文行
  draw.rect(P(1553, 716), P(1801, 856), fill: rgb("#173c39"), stroke: none)
  draw.line(close: true, 
    P(1582, 752), P(1640, 734), P(1700, 728), P(1760, 738),
    P(1788, 752), P(1780, 790), P(1790, 820), P(1760, 840),
    P(1700, 844), P(1640, 836), P(1600, 820), P(1576, 790),
    fill: rgb("#b49b72"), stroke: (paint: rgb("#7d6844"), thickness: 0.7pt)
  )
  // 墨书行：四行起笔字 + 横排字点
  for r in range(6) {
    let yy = 758 + r * 12.5
    for c in range(13) {
      let xx = 1600 + c * 13.5 + (calc.rem(r * 5, 3)) * 2
      if xx < 1770 {
        draw.line(P(xx, yy), P(xx + 7, yy), stroke: (paint: rgb("#3f5c44"), thickness: 0.8pt))
        if calc.even(r + c) {
          draw.line(P(xx + 2, yy - 3), P(xx + 2, yy + 3), stroke: (paint: rgb("#3f5c44"), thickness: 0.6pt))
        }
      }
    }
  }
  t(c6, 907, "Ostracon, Elephantine", anchor: "center")

  // ---- 5. Base of statue of Darius, Susa ----
  // 灰褐色石座正面浮雕：中央带翼立像，两侧人物与铭文带
  draw.rect(P(1559, 930), P(1791, 1114), fill: rgb("#6f6a5d"), stroke: none)
  // 上下边框带与中央面板
  draw.rect(P(1567, 942), P(1783, 1102), fill: rgb("#8c8777"), stroke: (paint: rgb("#4b473d"), thickness: 0.8pt))
  draw.line(P(1567, 962), P(1783, 962), stroke: (paint: rgb("#4b473d"), thickness: 0.6pt))
  draw.line(P(1567, 1085), P(1783, 1085), stroke: (paint: rgb("#4b473d"), thickness: 0.6pt))
  // 中央站立人物（简化轮廓）
  let fx = 1672
  draw.circle(P(fx, 990), radius: 8 * u, fill: rgb("#5c574c"), stroke: none)          // 头
  draw.line(close: true, P(fx - 9, 1000), P(fx + 9, 1000), P(fx + 12, 1050), P(fx - 12, 1050),
    fill: rgb("#5c574c"), stroke: none)                                             // 身躯
  draw.line(close: true, P(fx - 12, 1050), P(fx - 3, 1050), P(fx - 6, 1078), P(fx - 13, 1078),
    fill: rgb("#5c574c"), stroke: none)                                             // 左腿
  draw.line(close: true, P(fx + 3, 1050), P(fx + 12, 1050), P(fx + 13, 1078), P(fx + 6, 1078),
    fill: rgb("#5c574c"), stroke: none)                                             // 右腿
  // 双翼（向两侧伸展的羽毛线）
  for i in range(5) {
    let yy = 1000 + i * 7
    draw.line(P(fx - 30, yy), P(fx - 10, yy - 2), stroke: (paint: rgb("#5c574c"), thickness: 0.9pt))
    draw.line(P(fx + 10, yy - 2), P(fx + 30, yy), stroke: (paint: rgb("#5c574c"), thickness: 0.9pt))
  }
  // 两侧小人物柱与铭文
  for sx in (1596, 1748) {
    draw.line(P(sx, 985), P(sx, 1075), stroke: (paint: rgb("#5c574c"), thickness: 1.6pt))
    draw.circle(P(sx, 980), radius: 4.5 * u, fill: rgb("#5c574c"), stroke: none)
  }
  // 下部铭文带（三行细密横划）
  for r in range(3) {
    let yy = 1090 + r * 4
    for c in range(30) {
      let xx = 1575 + c * 6.5
      draw.line(P(xx, yy), P(xx + 4, yy), stroke: (paint: rgb("#43403a"), thickness: 0.45pt))
    }
  }
  t(c6, 1150, "Base of statue of Darius,", anchor: "center")
  t(c6, 1178, "Susa", anchor: "center")
})
