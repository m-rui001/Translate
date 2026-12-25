// 图 9.10：TET 羟化 5-甲基胞嘧啶（DNA）与 KDM 去甲基化组蛋白（α-KG 依赖的双加氧酶）
#set page(width: 13cm, height: (13 * 793 / 1400) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.0pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 1400
#let H = 793
#let u = 13 / W
#let L = 0.55
#let P(x, y) = (x * u / L, -y * u / L)
#let ink = rgb("#1a1a1a")
#let red = rgb("#d82020")
#let grey = rgb("#b8b8b8")
#let orange = rgb("#e87820")

// DNA 骨架波浪线
#let squiggle(x, y, w: 190) = {
  draw.bezier(P(x, y + 20), P(x + w, y + 20), P(x + w * 0.3, y - 12), P(x + w * 0.7, y + 52), stroke: 4pt + ink)
  draw.bezier(P(x, y + 20), P(x + w, y + 20), P(x + w * 0.35, y + 52), P(x + w * 0.72, y - 12), stroke: 4pt + ink)
}

// 核小体（灰球 + 黑缠绕 + 灰尾）
#let nuc(x, y, r: 62) = {
  for (a, b, c) in (((x - r * 0.65, y - r * 0.6), (x - r * 1.5, y - r * 0.9), (x - r * 0.95, y - r * 0.6)),
                    ((x - r * 0.5, y + r * 0.7), (x - r * 1.0, y + r * 1.5), (x - r * 0.72, y + r * 1.1)),
                    ((x + r * 0.5, y + r * 0.72), (x + r * 1.4, y + r * 1.15), (x + r * 0.95, y + r * 1.05))) {
    draw.bezier(P(..a), P(..b), P(x + 8, y), P(..c), stroke: (paint: grey, thickness: 4.4pt))
  }
  draw.circle(P(x, y), radius: r * u / L, fill: rgb("#d0d0d0"), stroke: 1.8pt + rgb("#888888"))
  draw.circle(P(x - 10, y - 6), radius: (r - 8) * u / L, fill: rgb("#e0e0e0"), stroke: none)
  draw.bezier(P(x - r * 0.55, y + r * 0.5), P(x + r * 0.1, y - r * 0.65), P(x - r * 0.75, y - r * 0.15), P(x + r * 0.3, y - r * 0.55), stroke: 4.6pt + ink)
  draw.bezier(P(x + r * 0.08, y + r * 0.62), P(x + r * 0.62, y - r * 0.45), P(x - r * 0.2, y + r * 0.72), P(x + r * 0.72, y + r * 0.1), stroke: 4.6pt + ink)
}

// 箭头
#let arr(x1, y1, x2, y2, lw: 6pt, sc: 2.0) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: lw), mark: (end: "stealth", scale: sc, fill: ink))
}
// 弯箭头
#let carr(p0, p3, p1, p2, lw: 5pt, sc: 1.8) = {
  draw.bezier(P(..p0), P(..p3), P(..p1), P(..p2), stroke: (paint: ink, thickness: lw), mark: (end: "stealth", scale: sc, fill: ink))
}

#context canvas(length: L * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：α-酮戊二酸（结构简式） =================
  draw.content(P(145, 100), text(size: 7.5pt, "α-酮戊二酸"), anchor: "center")
  draw.content(P(55, 190), text(size: 7.0pt, "OOC"), anchor: "center")
  draw.line(P(100, 195), P(160, 222), stroke: 3pt + ink)
  draw.content(P(188, 235), text(size: 7.0pt, "C"), anchor: "center")
  // C=O 双键
  draw.line(P(205, 222), P(245, 205), stroke: 3pt + ink)
  draw.line(P(212, 230), P(252, 213), stroke: 3pt + ink)
  draw.content(P(268, 198), text(size: 7.0pt, "O"), anchor: "center")
  draw.line(P(188, 250), P(188, 330), stroke: 3pt + ink)
  for (y, s) in ((378, "CH"), (515, "CH")) {
    draw.content(P(190, y), text(size: 7.0pt, s), anchor: "center")
    draw.content(P(214, y + 14), text(size: 4.5pt, "2"), anchor: "center")
  }
  draw.line(P(188, 395), P(188, 480), stroke: 3pt + ink)
  draw.line(P(188, 530), P(188, 620), stroke: 3pt + ink)
  draw.content(P(200, 650), text(size: 7.0pt, "COO"), anchor: "center")
  draw.content(P(238, 642), text(size: 5.5pt, "−"), anchor: "center")

  // ================= 上中：5-甲基胞嘧啶 =================
  smiles-cetz("Cc1cn({})c(=O)nc1N", origin: P(535, 160), color: false, font-size: 2.0pt, bond-stroke: 0.8pt, rotation: -60deg)
  draw.content(P(415, 106), text(size: 6.0pt, fill: red)[H#sub[3]C], anchor: "center")
  squiggle(450, 270, w: 190)
  draw.content(P(545, 350), text(size: 7.0pt)[5-#text(fill: red)[甲基]胞嘧啶], anchor: "center")

  // TET 反应
  arr(680, 175, 1025, 175, lw: 7pt, sc: 2.2)
  carr((748, 120), (920, 68), (770, 60), (860, 60), lw: 5pt, sc: 1.8)
  draw.content(P(840, 138), text(size: 7.0pt, "Fe2+"), anchor: "center")
  draw.content(P(700, 55), text(size: 7.5pt)[αKG + O#sub[2]], anchor: "center")
  draw.content(P(930, 32), text(size: 7.5pt, weight: "bold", "琥珀酸"), anchor: "center")
  draw.content(P(975, 80), text(size: 7.5pt, weight: "bold")[#sym.plus CO#sub[2]], anchor: "center")
  draw.circle(P(840, 240), radius: (98 * u / L, 38 * u / L), fill: rgb("#e03020"), stroke: 1.2pt + rgb("#8a1a10"))
  draw.content(P(840, 240), text(size: 7.0pt, fill: white, "TET"), anchor: "center")

  // ================= 右上：5-羟甲基胞嘧啶 =================
  smiles-cetz("OCc1cn({})c(=O)nc1N", origin: P(1210, 160), color: false, font-size: 2.0pt, bond-stroke: 0.8pt, rotation: -60deg)
  draw.content(P(1160, 78), text(size: 6.5pt, "CH"), anchor: "center")
  draw.content(P(1184, 89), text(size: 4.0pt, "2"), anchor: "center")
  draw.content(P(1200, 78), text(size: 6.5pt, "OH"), anchor: "center")
  squiggle(1125, 270, w: 190)
  draw.content(P(1180, 350), text(size: 7.0pt, "5-羟甲基胞嘧啶"), anchor: "center")

  // ================= 下半：组蛋白去甲基化（KDM） =================
  // 左：甲基化核小体 + Me 红球
  nuc(575, 610, r: 62)
  draw.circle(P(463, 532), radius: 16 * u / L, fill: rgb("#e03020"), stroke: 1.2pt + rgb("#8a1a10"))
  draw.content(P(463, 532), text(size: 5.5pt, fill: white, "Me"), anchor: "center")
  draw.bezier(P(460, 558), P(560, 590), P(440, 585), P(515, 590), stroke: (paint: grey, thickness: 7pt))
  // 箭头 + KDM
  arr(725, 642, 960, 642, lw: 7pt, sc: 2.2)
  carr((770, 588), (940, 536), (790, 510), (890, 510), lw: 5pt, sc: 1.8)
  draw.content(P(720, 525), text(size: 7.5pt)[αKG + O#sub[2]], anchor: "center")
  draw.content(P(835, 602), text(size: 7.0pt, "Fe2+"), anchor: "center")
  draw.content(P(980, 488), text(size: 7.5pt, weight: "bold", "琥珀酸"), anchor: "center")
  draw.content(P(995, 556), text(size: 7.5pt, weight: "bold")[#sym.plus CO#sub[2]], anchor: "center")
  draw.circle(P(840, 695), radius: (98 * u / L, 38 * u / L), fill: orange, stroke: 1.2pt + rgb("#a04a10"))
  draw.content(P(840, 695), text(size: 7.5pt, "KDM"), anchor: "center")

  // 右：去甲基化核小体（CH2OH 修饰）
  nuc(1210, 610, r: 62)
  draw.content(P(1142, 500), text(size: 7.0pt)[CH#sub[2]OH], anchor: "center")
  draw.bezier(P(1120, 518), P(1200, 560), P(1100, 555), P(1170, 568), stroke: (paint: grey, thickness: 7pt))
})
