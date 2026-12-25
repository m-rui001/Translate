// 图 9.5：SAM 依赖的甲基转移酶（DNMT 甲基化胞嘧啶；HMT 甲基化组蛋白）
#set page(width: 13cm, height: (13 * 1360 / 1401) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 1401
#let H = 1360
#let u = 13 / W
#let L = 0.42
#let P(x, y) = (x * u / L, -y * u / L)
#let ink = rgb("#1a1a1a")
#let red = rgb("#d82020")

// SAM / SAH 的 SMILES
#let smi-sam = "C[S+](CC[C@H](N)C(=O)[O-])C[C@H]1O[C@@H](n2cnc3c(N)ncnc32)[C@H](O)[C@@H]1O"
#let smi-sah = "C(CC[C@H](N)C(=O)[O-])S[C@H]1O[C@@H](n2cnc3c(N)ncnc32)[C@H](O)[C@@H]1O"

// 核小体（灰色大圆 + 黑色 DNA 缠绕 + 灰色尾）
#let nucbig(x, y, r: 82) = {
  // 灰色尾线
  for (a, b, c) in (((x - 55, y - 55), (x - 130, y - 82), (x - 82, y - 55)),
                    ((x - 45, y + 60), (x - 86, y + 128), (x - 62, y + 92)),
                    ((x + 45, y + 58), (x + 110, y + 100), (x + 80, y + 92))) {
    draw.bezier(P(..a), P(..b), P(x + 10, y), P(..c), stroke: (paint: rgb("#9a9a9a"), thickness: 4.4pt))
  }
  draw.circle(P(x, y), radius: r * u / L, fill: rgb("#d0d0d0"), stroke: 2pt + rgb("#888888"))
  draw.circle(P(x - 12, y - 8), radius: (r - 10) * u / L, fill: rgb("#e0e0e0"), stroke: none)
  // 黑色 DNA 缠绕
  draw.bezier(P(x - 58, y + 40), P(x + 12, y - 66), P(x - 80, y - 14), P(x + 30, y - 60), stroke: 5.5pt + ink)
  draw.bezier(P(x + 10, y + 64), P(x + 58, y - 42), P(x - 16, y + 76), P(x + 68, y + 8), stroke: 5.5pt + ink)
  draw.bezier(P(x - 54, y + 12), P(x + 36, y - 44), P(x - 46, y - 28), P(x + 42, y + 30), stroke: 5.5pt + ink)
}

// 粗黑反应箭头
#let react(x1, x2, y) = {
  draw.line(P(x1, y), P(x2, y), stroke: (paint: ink, thickness: 6.5pt), mark: (end: "stealth", scale: 2.2, fill: ink))
}

// 辅因子弧箭头
#let cofarc(x1, x2, y) = {
  draw.bezier(P(x1, y - 52), P(x2, y - 52), P(x1 + 55, y + 8), P(x2 - 65, y + 8),
    stroke: (paint: ink, thickness: 5.5pt), mark: (end: "stealth", scale: 2.0, fill: ink))
}

// DNA 骨架波浪线
#let squiggle(x, y, w: 230) = {
  draw.bezier(P(x, y + 30), P(x + w, y + 30), P(x + w * 0.3, y - 18), P(x + w * 0.7, y + 78), stroke: 5pt + ink)
  draw.bezier(P(x, y + 30), P(x + w, y + 30), P(x + w * 0.35, y + 78), P(x + w * 0.72, y - 18), stroke: 5pt + ink)
}

#context canvas(length: L * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部：SAM 与 SAH =================
  smiles-cetz(smi-sam, origin: P(330, 185), color: false, font-size: 6pt, bond-stroke: 0.9pt)
  smiles-cetz(smi-sah, origin: P(1100, 185), color: false, font-size: 6pt, bond-stroke: 0.9pt)
  // 甲基 CH3 红色标注
  draw.content(P(268, 95), text(size: 8pt, fill: red)[CH#sub[3]], anchor: "center")
  // 名称
  draw.content(P(330, 385), text(size: 10.5pt)[S-腺苷甲硫氨酸（#text(fill: red)[SAM]）], anchor: "center")
  draw.content(P(1100, 385), text(size: 10.5pt, "S-腺苷同型半胱氨酸（SAH）"), anchor: "center")

  // ================= 中部：胞嘧啶 → 5-甲基胞嘧啶 =================
  smiles-cetz("Nc1ccn({})c(=O)n1", origin: P(320, 640), color: false, font-size: 8pt, bond-stroke: 1.2pt, rotation: -60deg)
  squiggle(190, 790, w: 250)
  draw.content(P(320, 900), text(size: 10.5pt, "胞嘧啶"), anchor: "center")

  react(545, 845, 760)
  cofarc(590, 795, 760)
  draw.content(P(600, 652), text(size: 10.5pt, fill: red, weight: "bold", "SAM"), anchor: "center")
  draw.content(P(795, 652), text(size: 10.5pt, weight: "bold", "SAH"), anchor: "center")
  draw.circle(P(690, 808), radius: (132 * u / L, 45 * u / L), fill: rgb("#e03020"), stroke: 1.4pt + rgb("#8a1a10"))
  draw.content(P(690, 808), text(size: 12pt, fill: white, "DNMT"), anchor: "center")

  smiles-cetz("Cc1cn({})c(=O)nc1N", origin: P(1115, 640), color: false, font-size: 8pt, bond-stroke: 1.2pt, rotation: -60deg)
  squiggle(985, 790, w: 250)
  draw.content(P(1115, 900), text(size: 10.5pt)[5-#text(fill: red)[甲基]胞嘧啶], anchor: "center")
  // 红色 H3C 标注（5 位甲基）
  draw.content(P(940, 650), text(size: 10pt, fill: red)[H#sub[3]C], anchor: "center")

  // ================= 底部：组蛋白赖氨酸甲基化（HMT） =================
  nucbig(320, 1190)
  nucbig(1130, 1190)
  // 甲基化标记（红球 Me）
  draw.circle(P(1020, 1080), radius: 34 * u / L, fill: red, stroke: 1.4pt + rgb("#7a1a12"))
  draw.content(P(1020, 1080), text(size: 9pt, fill: white, "Me"), anchor: "center")
  react(545, 845, 1190)
  cofarc(590, 795, 1190)
  draw.content(P(600, 1082), text(size: 10.5pt, fill: red, weight: "bold", "SAM"), anchor: "center")
  draw.content(P(795, 1082), text(size: 10.5pt, weight: "bold", "SAH"), anchor: "center")
  draw.circle(P(700, 1238), radius: (135 * u / L, 47 * u / L), fill: rgb("#e87820"), stroke: 1.4pt + rgb("#8a4a10"))
  draw.content(P(700, 1238), text(size: 12pt, "HMT"), anchor: "center")
})
