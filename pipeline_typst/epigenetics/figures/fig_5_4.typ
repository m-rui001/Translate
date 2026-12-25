// 图 5.4：Igf2r 基因簇的非编码 RNA 模型（a）与绝缘子模型（b）
#set page(width: 13cm, height: (13 * 1304 / 1511) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1511
#let H = 1304
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let mat-c = rgb("#e89090")
#let pat-c = rgb("#4a5aa8")
#let grey-c = rgb("#b0b0b0")

// 染色体条带 + 基因盒
// boxes: (x1, x2, name, kind) kind: "gene" 淡色基因盒 / "ice" 灰色 ICE
#let locus(y, mat: true) = {
  let base = if mat { mat-c } else { pat-c }
  let boxc = if mat { rgb("#f5e6e6") } else { rgb("#e6e6f5") }
  draw.rect(P(225, y - 15), P(1392, y + 15), radius: 15 * u, fill: base, stroke: 1.8pt + rgb("#555555"))
  let boxes = (
    (268, 360, "Slc22a3", "gene"), (400, 556, "Slc22a2", "gene"), (610, 735, "Slc22a1", "gene"),
    (790, 900, "Igf2r", "gene"), (975, 1045, "ICE", "ice"), (1095, 1200, "Mas1", "gene"),
  )
  for (x1, x2, name, kind) in boxes {
    draw.rect(P(x1, y - 15), P(x2, y + 15), fill: if kind == "ice" { grey-c } else { boxc }, stroke: 1.4pt + rgb("#666666"))
    draw.content(P((x1 + x2) / 2, y), text(size: 8.6pt, style: "italic", name), anchor: "center")
  }
}

// 左端椭圆帽
#let cap(x, y, mat: true) = {
  draw.circle(P(x, y), radius: (13 * u, 17 * u), fill: if mat { mat-c } else { pat-c }, stroke: 1.8pt + rgb("#555555"))
}

// 灰色菱形标记
#let diamond(x, y, s: 22) = {
  let pts = ((x, y - s), (x + s, y), (x, y + s), (x - s, y))
  draw.line(..pts.map(p => P(..p)), close: true, fill: rgb("#b0b0b0"), stroke: 1.6pt + ink)
}

// 带斜线圆圈（沉默/阻断符号）
#let nosign(x, y, r: 15) = {
  draw.circle(P(x, y), radius: r * u, fill: white, stroke: 2.6pt + ink)
  draw.line(P(x - r * 0.72, y + r * 0.72), P(x + r * 0.72, y - r * 0.72), stroke: 2.6pt + ink)
}

// 正六边形（Me / CTCF）
#let hexa(x, y, r, col, label, tsize: 8pt) = {
  let pts = ()
  for i in range(6) {
    let a = (i * 60 + 90) * 1deg
    pts.push(P(x + r * calc.cos(a), y + r * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(..p)), close: true, fill: col, stroke: 1.8pt + rgb("#555555"))
  draw.content(P(x, y), text(size: tsize, label), anchor: "center")
}

// 粗灰弯箭头
#let gcurve(p0, p3, p1, p2, lw: 8pt) = {
  draw.bezier(P(..p0), P(..p3), P(..p1), P(..p2),
    stroke: (paint: rgb("#a8a8a8"), thickness: lw), mark: (end: "stealth", scale: 2.2, fill: rgb("#a8a8a8")))
}

// 黑色弯箭头
#let bcurve(p0, p3, p1, p2, lw: 2.4pt, sc: 1.2) = {
  draw.bezier(P(..p0), P(..p3), P(..p1), P(..p2),
    stroke: (paint: ink, thickness: lw), mark: (end: "stealth", scale: sc, fill: ink))
}

// 折线启动子箭头（向右）
#let prom(x, y0, ytop, x2) = {
  draw.line(P(x, y0), P(x, ytop), P(x2, ytop), stroke: (paint: ink, thickness: 2.2pt), mark: (end: "stealth", scale: 1.0, fill: ink))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 面板 a =================
  draw.content(P(140, 42), text(size: 13pt, weight: "bold", "a"), anchor: "west")
  draw.content(P(255, 42), text(size: 12pt, weight: "bold")[#emph[Igf2r] 簇的非编码 RNA 模型], anchor: "west")

  // --- Mat 行 ---
  draw.content(P(165, 196), text(size: 9.5pt, "母源"), anchor: "center")
  locus(196, mat: true)
  cap(230, 196, mat: true)
  // 启动子箭头
  draw.line(P(420, 160), P(420, 135), P(365, 135), stroke: (paint: ink, thickness: 2.2pt), mark: (end: "stealth", scale: 1.0, fill: ink))
  prom(430, 160, 132, 500)
  // 菱形
  diamond(740, 138)
  diamond(1245, 136)
  // Me 六边形 + 甲基化印记
  hexa(1005, 120, 27, rgb("#e08888"), "Me", tsize: 8pt)
  draw.line(P(1005, 147), P(1005, 180), stroke: 2.4pt + ink)
  // ICE 上的斜线圆圈
  nosign(1012, 222)
  bcurve((955, 148), (1000, 205), (935, 190), (975, 200))
  // Pol II
  draw.circle(P(1130, 108), radius: (68 * u, 42 * u), fill: rgb("#1e7a2a"), stroke: 1.6pt + ink)
  draw.content(P(1130, 108), text(size: 10pt, fill: white, "Pol II"), anchor: "center")
  draw.line(P(1062, 108), P(1040, 108), stroke: (paint: ink, thickness: 2.4pt), mark: (end: "stealth", scale: 1.0, fill: ink))
  draw.content(P(566, 260), text(size: 9.2pt)[母源 CH#sub[3] 甲基化印记沉默 ICE；mRNA 表达。], anchor: "west")

  // --- Pat 行 ---
  draw.content(P(165, 462), text(size: 9.5pt, "父源"), anchor: "center")
  locus(462, mat: false)
  cap(230, 462, mat: false)
  nosign(390, 432)
  nosign(462, 432)
  diamond(740, 415)
  diamond(1245, 415)
  nosign(1048, 445)
  // Air NC 转录
  draw.line(P(998, 478), P(998, 525), P(1190, 525), stroke: (paint: ink, thickness: 2.2pt), mark: (end: "stealth", scale: 1.0, fill: ink))
  draw.content(P(1085, 548), text(size: 8.6pt, "Air NC"), anchor: "center")
  // Pol II + 弯箭头
  draw.circle(P(1230, 335), radius: (68 * u, 45 * u), fill: rgb("#1e7a2a"), stroke: 1.6pt + ink)
  draw.content(P(1230, 335), text(size: 10pt, fill: white, "Pol II"), anchor: "center")
  bcurve((1105, 405), (1165, 310), (1080, 340), (1120, 300), lw: 3pt, sc: 1.5)
  // 长灰弧箭头（Air 沉默）
  gcurve((1000, 558), (495, 502), (800, 640), (610, 585))
  draw.content(P(250, 385), text(size: 9.2pt)[*Air* lncRNA 顺式沉默三个基因], anchor: "west")

  // ================= 面板 b =================
  draw.content(P(140, 706), text(size: 13pt, weight: "bold", "b"), anchor: "west")
  draw.content(P(255, 706), text(size: 12pt, weight: "bold")[#emph[Igf2] 簇的绝缘子模型], anchor: "west")

  // --- Mat 行 ---
  let locus2(y, mat: true) = {
    let base = if mat { mat-c } else { pat-c }
    let boxc = if mat { rgb("#f5e6e6") } else { rgb("#e6e6f5") }
    draw.rect(P(225, y - 16), P(1392, y + 16), radius: 16 * u, fill: base, stroke: 1.8pt + rgb("#555555"))
    for (x1, x2, name, kind) in ((335, 440, "Ins2", "gene"), (510, 610, "Igf2", "gene"), (965, 1045, "ICE", "ice"), (1100, 1228, "H19-NC", "gene")) {
      draw.rect(P(x1, y - 16), P(x2, y + 16), fill: if kind == "ice" { grey-c } else { boxc }, stroke: 1.4pt + rgb("#666666"))
      draw.content(P((x1 + x2) / 2, y), text(size: 8.6pt, style: "italic", name), anchor: "center")
    }
    // 增强子 E
    draw.circle(P(1380, y), radius: 16 * u, fill: rgb("#d8d8d8"), stroke: 1.8pt + ink)
    draw.content(P(1380, y), text(size: 8.6pt, "E"), anchor: "center")
  }
  draw.content(P(165, 865), text(size: 9.5pt, "母源"), anchor: "center")
  locus2(865, mat: true)
  cap(230, 865, mat: true)
  nosign(355, 820)
  nosign(555, 820)
  // ICE 虚线框覆盖
  draw.rect(P(965, 849), P(1045, 881), fill: rgb("#e0e0e0"), stroke: (paint: ink, thickness: 2pt, dash: "dashed"))
  draw.content(P(1005, 865), text(size: 8.6pt, style: "italic", "ICE"), anchor: "center")
  // CTCF 双六边形
  hexa(1005, 733, 42, rgb("#c8d850"), "CTCF", tsize: 9pt)
  hexa(1005, 793, 42, rgb("#c8d850"), "CTCF", tsize: 9pt)
  // 启动子箭头
  prom(1125, 846, 795, 1185)
  // 灰弧箭头（增强子 → 启动子）
  gcurve((1370, 795), (1135, 758), (1280, 730), (1180, 745))
  draw.content(P(330, 940), text(size: 9.2pt)[绝缘子阻断 mRNA 激活；增强子激活 ncRNA。], anchor: "west")

  // --- Pat 行 ---
  draw.content(P(165, 1157), text(size: 9.5pt, "父源"), anchor: "center")
  locus2(1157, mat: false)
  cap(230, 1157, mat: false)
  prom(345, 1134, 1095, 415)
  prom(535, 1134, 1095, 605)
  draw.rect(P(965, 1141), P(1045, 1173), fill: rgb("#e0e0e0"), stroke: (paint: ink, thickness: 2pt, dash: "dashed"))
  draw.content(P(1005, 1157), text(size: 8.6pt, style: "italic", "ICE"), anchor: "center")
  hexa(1008, 1093, 26, rgb("#e08888"), "Me", tsize: 8pt)
  draw.line(P(1008, 1119), P(1008, 1141), stroke: 2.4pt + ink)
  bcurve((1025, 1100), (1092, 1130), (1050, 1100), (1075, 1120))
  nosign(1110, 1135)
  // 长灰弧箭头（增强子 → Ins2 启动子）
  gcurve((1370, 1098), (655, 1085), (1120, 1020), (850, 1020))
  draw.content(P(350, 1268), text(size: 9.2pt)[父源 CH#sub[3] 甲基化印记沉默 ICE 和 ncRNA；增强子激活 mRNA。], anchor: "west")
})
