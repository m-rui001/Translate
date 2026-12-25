// =====================================================================
// 图 2.1  真核生物系统发生树（+ 寄生/自由生活类群）
// 原图 1671 x 812 px；坐标沿用原图像素（左上原点，y 向下）。
// 结构：彩色类群底框 + 黑色拓扑折线 + 竖排（自下而上阅读）名称。
// =====================================================================
#set page(width: 20cm, height: 9.718cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1671
#let H = 812
#let u = 20cm / W
#let px = u   // 原图 1 像素对应的长度
#let P(x, y) = (x * u, -(y * u))

// 横/竖线段（像素坐标）
#let L(x1, y1, x2, y2, w: 3 * px, dash: none, col: black) = draw.line(
  P(x1, y1), P(x2, y2), stroke: (paint: col, thickness: w, dash: dash))
// 彩色类群框
#let box(x1, y1, x2, y2, fill) = draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: none)
// 实心折线路径（树线）
#let seg(points, w: 3 * px, col: black) = draw.line(
  ..points.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: w), join: "miter")
// 竖排文字：自下而上阅读；ybot 为文字底端（像素）
#let TV(x, ybot, body, size: 12pt, bold: false) = {
  let w = measure(text(size: size, weight: if bold { "bold" } else { "regular" }, body)).width
  let wpx = w / u
  draw.content(P(x, ybot - wpx / 2), text(
    size: size, weight: if bold { "bold" } else { "regular" },
    rotate(-90deg, reflow: true, body)), anchor: "center")
}

#context canvas({
  // 白色满幅底板
  draw.rect((0pt, 0pt), (20cm, -9.718cm), fill: white, stroke: none)

  // ---------------- 1. 类群彩色底框 ----------------
  box(2, 5, 241, 435, rgb("#c25140"))       // SAR（含 TSAR + Telonemia）
  box(13, 24, 159, 361, rgb("#f5ebb8"))      // SAR 内部：TSAR 核心（Stramenopila/Alveolata/Rhizaria）
  box(267, 5, 418, 468, rgb("#bdb0a7"))      // Haptista
  box(443, 5, 610, 358, rgb("#e2c8ef"))      // Cryptista
  box(624, 5, 801, 358, rgb("#96dfd4"))      // Archaeplastida
  box(929, 5, 1159, 465, rgb("#8d8d8d"))     // Amorphea
  box(1001, 36, 1144, 389, rgb("#d6d6d6"))   // Amorphea 内部：Obazoa
  box(1203, 5, 1358, 465, rgb("#d8f1f5"))    // CRuMs
  // 'Excavates'：虚线边框、白底
  draw.rect(P(1390, 5), P(1534, 304), fill: none, stroke: (paint: rgb("#a2a6b8"), thickness: 3.2 * px, dash: "dashed"))
  box(1615, 5, 1668, 360, rgb("#e9e993"))    // Hemimastigophora

  // ---------------- 2. 系统发生树拓扑（黑色） ----------------
  let bw = 3.4 * px
  // --- SAR / TSAR 支系 ---
  L(63, 295, 63, 340, w: bw)            // Stramenopila
  L(98, 295, 98, 340, w: bw)            // Alveolata
  L(63, 340, 98, 340, w: bw)            // 二者汇合
  L(80, 340, 80, 370, w: bw)            // 汇合后主干
  L(139, 295, 139, 370, w: bw)          // Rhizaria
  L(80, 370, 139, 370, w: bw)
  L(114, 370, 114, 462, w: bw)          // TSAR 主干
  L(207, 295, 207, 462, w: bw)          // Telonemia
  L(114, 462, 207, 462, w: bw)
  L(161, 462, 161, 555, w: bw)          // 合并到 SAR 主干（下方接 y=555 横线）
  // --- Haptista ---
  L(323, 295, 323, 462, w: bw)          // Haptophyta
  L(382, 295, 382, 462, w: bw)          // Centrohelida
  L(323, 462, 382, 462, w: bw)
  L(352, 462, 352, 555, w: bw)
  // --- Cryptista ---
  L(504, 295, 504, 340, w: bw)          // Cryptophyta
  L(543, 295, 543, 340, w: bw)          // Katablepharida
  L(504, 340, 543, 340, w: bw)
  L(524, 340, 524, 370, w: bw)
  L(583, 295, 583, 370, w: bw)          // Palpitomonas
  L(524, 370, 583, 370, w: bw)
  L(553, 370, 553, 462, w: bw)
  // --- Archaeplastida ---
  L(677, 295, 677, 370, w: bw)          // Glaucophyta
  L(715, 295, 715, 370, w: bw)          // Chloroplastida
  L(752, 295, 752, 370, w: bw)          // Rhodophyta
  L(677, 370, 752, 370, w: bw)
  L(714, 370, 714, 462, w: bw, dash: (3.6 * px, 3.6 * px))     // 虚线：位置未定
  // Cryptista 与 Archaeplastida 在 y=462 汇合，主干为虚线（位置未定）
  L(553, 462, 714, 462, w: bw)
  L(633, 462, 633, 555, w: bw, dash: (3.6 * px, 3.6 * px))
  // --- Ancoracysta / Picozoa ---
  L(836, 295, 836, 555, w: bw)
  L(884, 295, 884, 555, w: bw)
  // --- 第一层横线：SAR–Haptista–Cryptista–Archaeplastida–Ancoracysta–Picozoa ---
  L(161, 555, 884, 555, w: bw)
  // --- Amorphea / Obazoa ---
  L(987, 295, 987, 462, w: bw)          // Amoebozoa
  L(1052, 295, 1052, 399, w: bw)        // Opisthokonta
  L(1088, 295, 1088, 462, w: bw)        // Breviates（同时向下延伸为主干）
  L(1120, 295, 1120, 399, w: bw)        // Apusomonada
  L(1052, 399, 1120, 399, w: bw)
  L(987, 462, 1088, 462, w: bw)
  L(1034, 462, 1034, 555, w: bw)
  // --- CRuMs ---
  L(1257, 295, 1257, 462, w: bw)        // Mantamonas
  L(1298, 295, 1298, 399, w: bw)        // Rigifilida
  L(1333, 295, 1333, 399, w: bw)        // Diphylleida
  L(1298, 399, 1333, 399, w: bw)
  L(1316, 399, 1316, 462, w: bw)
  L(1257, 462, 1316, 462, w: bw)
  L(1287, 462, 1287, 555, w: bw)
  // --- 第二层横线：Amorphea–CRuMs ---
  L(1034, 555, 1287, 555, w: bw)
  // --- 虚线连接到更深层横线 ---
  L(515, 555, 515, 643, w: bw, dash: (3.6 * px, 3.6 * px))
  L(1191, 555, 1191, 643, w: bw, dash: (3.6 * px, 3.6 * px))
  // --- 第三层横线（粗线）与 'Excavates'、Ancyromonadida、Hemimastigophora ---
  L(515, 643, 1645, 643, w: 5 * px)
  L(1458, 295, 1458, 643, w: bw)        // Malawimonadida
  L(1488, 295, 1488, 643, w: bw)        // Metamonada
  L(1521, 295, 1521, 643, w: bw)        // Discoba
  L(1591, 295, 1591, 643, w: bw)        // Ancyromonadida
  L(1643, 295, 1643, 643, w: bw)        // Hemimastigophora
  // --- 根部 ---
  L(1088, 643, 1088, 812, w: 5 * px)

  // ---------------- 3. 类群名称（竖排，自下而上） ----------------
  let yb = 290
  // SAR 及内部
  TV(36, 300, [SAR], bold: true)
  TV(63, yb, [Stramenopila])
  TV(98, yb, [Alveolata])
  TV(139, yb, [Rhizaria])
  TV(186, 300, [TSAR], bold: true)
  TV(208, yb, [Telonemia])
  // Haptista
  TV(292, 300, [Haptista], bold: true)
  TV(323, yb, [Haptophyta])
  TV(352, yb, [+Rappemonads])
  TV(382, yb, [Centrohelida])
  // Cryptista
  TV(463, 300, [Cryptista], bold: true)
  TV(504, yb, [Cryptophyta])
  TV(543, yb, [Katablepharida])
  TV(583, yb, [Palpitomonas])
  // Archaeplastida
  TV(641, 300, [Archaeplastida], bold: true)
  TV(677, yb, [Glaucophyta])
  TV(708, yb, [Chloroplastida])
  TV(747, yb, [Rhodophyta])
  TV(782, yb, [+Rhodelphis])
  // 独立支系
  TV(836, yb, [Ancoracysta])
  TV(884, yb, [Picozoa])
  // Amorphea / Obazoa
  TV(955, 300, [Amorphea], bold: true)
  TV(987, yb, [Amoebozoa])
  TV(1016, 300, [Obazoa], bold: true)
  TV(1052, yb, [Opisthokonta])
  TV(1088, yb, [Breviates])
  TV(1120, yb, [Apusomonada])
  // CRuMs
  TV(1213, 300, [CRuMs], bold: true)
  TV(1257, yb, [Mantamonas])
  TV(1298, yb, [Rigifilida])
  TV(1333, yb, [Diphylleida])
  // 'Excavates' 虚线框内
  TV(1432, 290, [‘Excavates’], bold: true)
  TV(1458, yb, [Malawimonadida])
  TV(1488, yb, [Metamonada])
  TV(1521, yb, [Discoba])
  // 右侧独立支系
  TV(1591, yb, [Ancyromonadida])
  TV(1643, yb, [Hemimastigophora])
})
