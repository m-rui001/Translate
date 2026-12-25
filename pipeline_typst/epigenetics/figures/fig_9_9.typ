// 图 9.9：LSD1 以 FAD 为辅因子催化组蛋白 H3K4 去甲基化（胺氧化机制）
// 说明：FAD 结构用 typed-smiles 绘制；赖氨酸侧链与 H3 尾以示意图画出。
#set page(width: 13cm, height: (13 * 484 / 1401) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 1401
#let H = 484
#let u = 13 / W
#let L = 0.19
#let P(x, y) = (x * u / L, -y * u / L)
#let ink = rgb("#1a1a1a")
#let red = rgb("#d82020")
#let blue = rgb("#6aa0d0")
#let grey = rgb("#a8a8a8")
#let orange = rgb("#e87820")

// 蓝色 H3 尾（粗弧）+ H3 灰色圆
#let h3(cx, cy) = {
  draw.bezier(P(cx - 95, cy - 70), P(cx + 20, cy - 10), P(cx - 60, cy - 15), P(cx - 10, cy - 20), stroke: (paint: blue, thickness: 10pt))
  draw.circle(P(cx + 45, cy + 5), radius: 42 * u / L, fill: rgb("#d8d8d8"), stroke: 1.6pt + rgb("#888888"))
  draw.content(P(cx + 45, cy + 5), text(size: 12pt, "H3"), anchor: "center")
}

// 赖氨酸侧链骨架（从胺 N 到 K4 的锯齿链）
#let chain(xn, yn, xk, yk) = {
  // 四段锯齿
  let dx = (xk - xn) / 4
  let pts = ((xn, yn + 14), (xn + dx * 1.0, yn + 34), (xn + dx * 0.15, yn + 64),
             (xn + dx * 1.05, yn + 92), (xn + dx * 0.1, yn + 122), (xn + dx * 0.95, yn + 150))
  draw.line(..pts.map(p => P(..p)), stroke: 2.4pt + ink)
}

#context canvas(length: L * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：FAD 结构 =================
  draw.content(P(30, 32), text(size: 12.5pt, "黄素腺嘌呤二核苷酸（FAD）"), anchor: "west")
  smiles-cetz("CC1=CC2=C(C=C1C)N(C3=NC(=O)NC(=O)C3=N2)C[C@H](O)[C@H](O)[C@H](O)CO[P@@](=O)(O)OP(=O)(O)OC[C@H]1O[C@@H](n2cnc3c(N)ncnc32)[C@H](O)[C@@H]1O",
    origin: P(205, 240), color: false, font-size: 4.2pt, bond-stroke: 0.65pt)

  // ================= 状态 1：二甲基赖氨酸 =================
  h3(530, 360)
  chain(455, 112, 465, 290)
  // 胺基：H3C–N(CH3)–
  draw.content(P(418, 108), text(size: 9pt, fill: red)[H#sub[3]C], anchor: "center")
  draw.line(P(444, 108), P(458, 108), stroke: 1.8pt + ink)
  draw.content(P(466, 106), text(size: 9.5pt, "N"), anchor: "center")
  draw.circle(P(462, 100), radius: 2.5 * u / L, fill: ink, stroke: none)
  draw.circle(P(458, 96), radius: 2.5 * u / L, fill: ink, stroke: none)
  draw.line(P(476, 108), P(496, 108), stroke: 1.8pt + ink)
  draw.content(P(522, 108), text(size: 9pt, fill: red)[CH#sub[3]], anchor: "center")
  draw.content(P(462, 282), text(size: 8pt, "K4"), anchor: "center")

  // 状态 1 → 状态 2 的 FAD/FADH2 循环
  draw.content(P(615, 265), text(size: 12.5pt, weight: "bold", "FAD"), anchor: "center")
  draw.content(P(750, 265), text(size: 12.5pt, weight: "bold")[FADH#sub[2]], anchor: "center")
  // 上方循环弧（FADH2 → FAD）
  draw.bezier(P(795, 232), P(660, 232), P(730, 190), P(690, 190),
    stroke: (paint: ink, thickness: 3pt), mark: (end: "stealth", scale: 1.2, fill: ink))
  // 下方循环弧（FAD → FADH2）
  draw.bezier(P(660, 298), P(795, 298), P(695, 340), P(750, 340),
    stroke: (paint: ink, thickness: 3pt), mark: (end: "stealth", scale: 1.2, fill: ink))
  // O2 → H2O2 箭头
  draw.line(P(782, 198), P(642, 198), stroke: (paint: ink, thickness: 2.6pt), mark: (end: "stealth", scale: 1.0, fill: ink))
  draw.content(P(805, 170), text(size: 10.5pt)[O#sub[2]], anchor: "center")
  draw.content(P(655, 170), text(size: 10.5pt)[H#sub[2]O#sub[2]], anchor: "center")

  // 状态 2：亚胺（H3C–N=CH2）
  h3(930, 360)
  chain(845, 105, 855, 290)
  draw.content(P(808, 108), text(size: 9pt, fill: red)[H#sub[3]C], anchor: "center")
  draw.line(P(834, 108), P(850, 104), stroke: 1.8pt + ink)
  draw.content(P(860, 98), text(size: 9.5pt, "N"), anchor: "center")
  draw.line(P(870, 100), P(886, 106), stroke: 3.4pt + ink)
  draw.line(P(864, 90), P(880, 96), stroke: 2.2pt + ink)
  draw.content(P(910, 104), text(size: 9pt, fill: red)[CH#sub[2]], anchor: "center")
  draw.content(P(852, 282), text(size: 8pt, "K4"), anchor: "center")

  // 状态 1 → 2 主箭头 + LSD1
  draw.line(P(650, 342), P(830, 342), stroke: (paint: ink, thickness: 8pt), mark: (end: "stealth", scale: 2.2, fill: ink))
  draw.circle(P(742, 405), radius: (86 * u / L, 36 * u / L), fill: orange, stroke: 1.2pt + rgb("#a04a10"))
  draw.content(P(742, 405), text(size: 14pt, "LSD1"), anchor: "center")

  // ================= 状态 2 → 状态 3：水解去甲基 =================
  draw.line(P(1025, 342), P(1168, 342), stroke: (paint: ink, thickness: 8pt), mark: (end: "stealth", scale: 2.2, fill: ink))
  draw.circle(P(1110, 405), radius: (86 * u / L, 36 * u / L), fill: orange, stroke: 1.2pt + rgb("#a04a10"))
  draw.content(P(1110, 405), text(size: 14pt, "LSD1"), anchor: "center")
  // H2O → HCHO
  draw.content(P(1000, 260), text(size: 10.5pt)[H#sub[2]O], anchor: "center")
  draw.line(P(1035, 292), P(1075, 292), stroke: 2.6pt + ink)
  draw.content(P(1130, 260), text(size: 10.5pt)[H#sub[2]C=O], anchor: "center")

  // 状态 3：单甲基赖氨酸（H3C–NH–）
  h3(1285, 360)
  chain(1210, 105, 1220, 290)
  draw.content(P(1185, 108), text(size: 9pt, fill: red)[H#sub[3]C], anchor: "center")
  draw.line(P(1207, 108), P(1222, 106), stroke: 1.8pt + ink)
  draw.content(P(1234, 100), text(size: 9.5pt, "N"), anchor: "center")
  draw.circle(P(1228, 92), radius: 2.5 * u / L, fill: ink, stroke: none)
  draw.circle(P(1224, 88), radius: 2.5 * u / L, fill: ink, stroke: none)
  draw.line(P(1244, 104), P(1262, 108), stroke: 1.8pt + ink)
  draw.content(P(1270, 108), text(size: 9.5pt, "H"), anchor: "center")
  draw.content(P(1226, 282), text(size: 8pt, "K4"), anchor: "center")
})
