// =====================================================================
// 图 9.9 —— 阿昔洛韦(acyclovir)抗疱疹病毒机制：
//   阿昔洛韦结构类似鸟苷(guanosine)；进入细胞后经病毒胸苷激酶磷酸化为
//   单磷酸阿昔洛韦，再经宿主酶磷酸化为三磷酸阿昔洛韦；后者与 GTP 竞争
//   病毒 DNA 聚合酶，掺入正在延伸的病毒 DNA 链并终止链延伸。
// 原图：9.9.jpg（936×1079）；分子骨架式用 typed-smiles 生成
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 1079
#let wcm = 13.4
#let u = wcm / W
// 分子绘制单位：1 单位 = L 厘米
#let L = 0.34
#let P(x, y) = (x * u / L, -y * u / L)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.6pt, lang: "zh")

#let curve(pts, stroke: none, fill: none, close: false) = draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
#let circle(x, y, r, fill: none, stroke: none) = draw.circle(P(x, y), radius: r * u / L, fill: fill, stroke: stroke)

#let cellc = rgb("#cfe4ee")
#let celld = rgb("#8a6a9a")
#let notebg = rgb("#fbecc8")
#let arrowb = rgb("#8a6040")
#let mag = rgb("#d040a0")
#let pinkv = rgb("#d87aa8")
#let pinkd = rgb("#9a4a78")
#let capb = rgb("#a8c8e8")

#let mol(smiles, x, y, fs: 9.5pt) = smiles-cetz(smiles, origin: P(x, y), color: false, font: "Arial",
  font-size: fs, bond-stroke: 1.15pt)

// 粗体糖苷配基简化核心（稠合 6+5 环，代表鸟嘌呤/阿昔洛韦碱基）
#let fused(cx, cy, s: 1) = {
  // 6 元环（左）
  let hx = ()
  for i in range(7) {
    let a = 150deg + i * 60deg
    hx.push((cx + 22 * s * calc.cos(a), cy + 22 * s * calc.sin(a)))
  }
  draw.line(..hx.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 5pt * s), close: true)
  // 5 元环（右侧，与 6 元环共用边）
  let px = ()
  for (dx, dy) in ((17.8, -13.2), (36, -10), (40, 6), (26, 16), (15, 12)) {
    px.push((cx + dx * s, cy + dy * s))
  }
  draw.line(..px.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 5pt * s), close: true)
}

// 棕色粗箭头
#let barrow(a, b, scale: 2.2) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(arrowb, 6pt),
            mark: (end: "triangle", fill: arrowb, scale: scale))
}

// 病毒颗粒（带包膜刺突 + 内部衣壳）
#let virion(cx, cy, r: 38, s: 1) = {
  // 包膜刺突（小球，沿圆周）
  for i in range(24) {
    let a = i * 15deg
    let sx = cx + (r + 4) * calc.cos(a)
    let sy = cy + (r + 4) * calc.sin(a)
    draw.line(P(cx + r * 0.94 * calc.cos(a), cy + r * 0.94 * calc.sin(a)), P(sx, sy), stroke: st(pinkd, 2.6pt))
    draw.circle(P(sx, sy), radius: 3.4 * u / L, fill: pinkv, stroke: st(pinkd, 1pt))
  }
  // 包膜（粉红环）
  draw.circle(P(cx, cy), radius: r * u / L, fill: rgb("#f4c8dc"), stroke: st(pinkd, 2pt))
  draw.circle(P(cx, cy), radius: r * 0.76 * u / L, fill: rgb("#e8a8c8"), stroke: none)
  // 衣壳（淡蓝多边形）
  let hex = ()
  for i in range(6) {
    let a = 30deg + i * 60deg
    hex.push((cx + r * 0.56 * calc.cos(a), cy + r * 0.56 * calc.sin(a)))
  }
  draw.line(..hex.map(p => P(p.at(0), p.at(1))), fill: capb, stroke: st(rgb("#5a8ab0"), 2pt), close: true)
  // 内部核酸弯曲线（蓝色）
  for i in range(4) {
    curve(((cx - 10 + i * 6, cy - 12 + i * 4), (cx - 2 + i * 5, cy - 4 + i * 3), (cx - 10 + i * 5, cy + 6 + i * 2),
           (cx + 2 + i * 4, cy + 14 - i * 2)), stroke: st(rgb("#2a4a8a"), 2pt))
  }
}

#context canvas(length: L * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部：阿昔洛韦与鸟苷结构 =================
  mol("Nc1nc2n(COCCO)cnc2c(=O)[nH]1", 286, 122, fs: 10pt)
  draw.content(P(300, 238), text(size: 10pt, [阿昔洛韦]))
  mol("Nc1nc2n(C3OC(CO)C(O)C3O)cnc2c(=O)[nH]1", 640, 118, fs: 10pt)
  draw.content(P(620, 244), text(size: 10pt, [鸟苷]))

  // ================= 细胞（浅蓝大椭圆）=================
  let cellpts = ()
  for i in range(44) {
    let a = i / 44 * 360deg
    cellpts.push((468 + 458 * calc.cos(a), 690 + 342 * calc.sin(a)))
  }
  curve(cellpts, fill: cellc, stroke: st(celld, 2.2pt), close: true)
  draw.content(P(468, 352), text(size: 12pt, weight: "bold", [细胞]))

  // ================= 病毒（细胞外，进入细胞）=================
  virion(70, 352, r: 38)
  draw.content(P(72, 412), text(size: 11.5pt, weight: "bold", [病毒]))
  // 棕色箭头：病毒 → 进入细胞的小病毒
  barrow((118, 392), (162, 428), scale: 1.9)
  virion(190, 438, r: 21)

  // ================= 胞内：阿昔洛韦 → 单磷酸 → 三磷酸 =================
  // 阿昔洛韦（胞内）
  mol("Nc1nc2n(COCCO)cnc2c(=O)[nH]1", 368, 464, fs: 10pt)
  // 病毒酶箭头
  barrow((340, 542), (356, 596), scale: 1.8)
  draw.content(P(430, 574), text(size: 9pt, [病毒酶]))

  // 单磷酸阿昔洛韦（简化）：稠合环 + P—O 链
  fused(340, 620, s: 1.0)
  draw.line(P(280, 648), P(318, 648), stroke: st(ink, 3pt))
  draw.content(P(264, 650), text(size: 10pt, [P—O]))
  // 侧链 O-CH2-CH2-OH
  curve(((340, 640), (348, 656), (364, 652), (376, 640)), stroke: st(ink, 3pt))
  draw.content(P(446, 682), text(size: 9.2pt, [阿昔洛韦单磷酸]))

  // 人源酶箭头（单磷酸 → 三磷酸）
  barrow((368, 704), (324, 768), scale: 2.0)
  draw.content(P(388, 748), text(size: 9pt, [人]))
  draw.content(P(388, 766), text(size: 9pt, [酶]))

  // 三磷酸阿昔洛韦（简化）：稠合环 + P—P—P—O 链
  fused(288, 840, s: 1.05)
  draw.line(P(196, 874), P(254, 874), stroke: st(ink, 3.2pt))
  draw.content(P(162, 876), text(size: 10.4pt, [P—P—P—O]))
  curve(((284, 868), (292, 884), (308, 880), (320, 868)), stroke: st(ink, 3pt))
  draw.content(P(298, 920), text(size: 9.2pt, [阿昔洛韦三磷酸]))

  // 三磷酸鸟苷（底部）
  mol("Nc1nc2n(C3OC(COP(=O)(O)OP(=O)(O)OP(=O)(O)O)C(O)C3O)cnc2c(=O)[nH]1", 722, 850, fs: 9.8pt)
  draw.content(P(568, 950), text(size: 8.4pt, [三磷酸鸟苷]))

  // ================= 病毒 DNA 复制示意 =================
  draw.content(P(650, 560), text(size: 9.4pt, [病毒 DNA 复制]))
  // 模板链（上方）
  draw.line(P(578, 572), P(720, 572), stroke: st(rgb("#b0a0c0"), 1.6pt))
  let bars1 = (rgb("#d84040"), rgb("#e8c040"), rgb("#9060c0"), rgb("#409060"), rgb("#d84040"),
               rgb("#e8c040"), rgb("#e8c040"), rgb("#d84040"))
  for (i, col) in bars1.enumerate() {
    let bx = 590 + i * 16
    draw.line(P(bx, 578), P(bx, 598), stroke: st(col, 5pt))
  }
  draw.content(P(648, 612), text(size: 9.4pt, [A T G C A T T]))
  draw.content(P(612, 640), text(size: 9.4pt, [T A C]))
  let bars2 = (rgb("#d84040"), rgb("#b8c840"), rgb("#9060c0"))
  for (i, col) in bars2.enumerate() {
    let bx = 590 + i * 16
    draw.line(P(bx, 648), P(bx, 668), stroke: st(col, 5pt))
  }
  draw.line(P(578, 674), P(700, 674), stroke: st(rgb("#b0a0c0"), 1.6pt))

  // 掺入的终止链（右侧：三磷酸阿昔洛韦类似物 + 粗体糖苷配基）
  // 糖苷配基在右、链在左
  fused(838, 602, s: 1.15)
  draw.line(P(730, 642), P(800, 642), stroke: st(ink, 3.2pt))
  draw.content(P(700, 644), text(size: 10pt, [P—O]))
  curve(((834, 634), (842, 650), (858, 646), (870, 634)), stroke: st(ink, 3pt))

  // 三磷酸阿昔洛韦 → DNA 末端（棕色长箭头）
  barrow((416, 800), (566, 712), scale: 2.4)
  draw.content(P(582, 700), anchor: "west", text(size: 9pt, [延伸]))
  draw.content(P(582, 720), anchor: "west", text(size: 9pt, [DNA 末端]))

  // ================= 黄色说明框 ①②③ =================
  // ①
  draw.rect(P(40, 508), P(248, 628), fill: notebg, stroke: none)
  draw.circle(P(66, 534), radius: 13 * u / L, fill: white, stroke: st(ink, 1.6pt))
  draw.content(P(66, 534), text(size: 9.4pt, weight: "bold", [1]))
  draw.content(P(90, 530), anchor: "west", text(size: 8.8pt, [病毒酶添加]))
  draw.content(P(90, 556), anchor: "west", text(size: 8.8pt, [一个磷酸基团]))
  draw.content(P(90, 582), anchor: "west", text(size: 8.8pt, [生成阿昔洛韦。]))
  // ②
  draw.rect(P(30, 650), P(310, 770), fill: notebg, stroke: none)
  draw.circle(P(56, 676), radius: 13 * u / L, fill: white, stroke: st(ink, 1.6pt))
  draw.content(P(56, 676), text(size: 9.4pt, weight: "bold", [2]))
  draw.content(P(86, 672), anchor: "west", text(size: 8.8pt, [人类酶添加]))
  draw.content(P(86, 694), anchor: "west", text(size: 8.8pt, [另外两个磷酸]))
  draw.content(P(86, 716), anchor: "west", text(size: 8.8pt, [基团，生成]))
  draw.content(P(86, 738), anchor: "west", text(size: 8.8pt, [阿昔洛韦三磷酸。]))
  // ③
  draw.rect(P(500, 384), P(800, 542), fill: notebg, stroke: none)
  draw.circle(P(526, 410), radius: 13 * u / L, fill: white, stroke: st(ink, 1.6pt))
  draw.content(P(526, 410), text(size: 9.4pt, weight: "bold", [3]))
  for (i, ln) in ([病毒 DNA 复制期间，], [阿昔洛韦被加到新], [生链而非 GTP 上。],
                  [这阻止了 DNA 分], [子的进一步延伸，], [并终止病毒复制。]).enumerate() {
    draw.content(P(548, 402 + i * 22), anchor: "west", text(size: 8.8pt, ln))
  }
})
