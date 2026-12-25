// 图 9.3：Sirtuins 介导的去乙酰化与 PARP 介导的 ADP-核糖基化（以 NAD+ 为底物）
// 化学结构用 typed-smiles 绘制；反应示意与文字按原图。
#set page(width: 13cm, height: (13 * 1040 / 1400) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 1400
#let H = 1040
#let u = 13 / W
#let L = 0.23
#let P(x, y) = (x * u / L, -y * u / L)
#let ink = rgb("#1a1a1a")
#let blue = rgb("#7a9ac8")
#let green = rgb("#a8c888")
#let orange = rgb("#e87820")
#let lav = rgb("#c8b8d8")

#let smi-nad = "NC(=O)c1ccc[n+]([C@@H]2O[C@H](CO[P@@](=O)([O-])OP(=O)([O-])OC[C@H]3O[C@@H](n4cnc5c(N)ncnc54)[C@H](O)[C@@H]3O)[C@@H](O)[C@H]2O)c1"
#let smi-nic = "NC(=O)c1cccnc1"
#let smi-oac = "CC(=O)O[C@H]1[C@H](O)[C@@H](n2cnc3c(N)ncnc32)O[C@H]1COP(=O)([O-])OP(=O)([O-])OC[C@H]1O[C@@H](O)[C@H](O)[C@@H](O)[C@@H]1O"
#let smi-adpr = "O[C@H]1[C@H](O)[C@@H](n2cnc3c(N)ncnc32)O[C@H]1COP(=O)([O-])OP(=O)([O-])OC[C@H]1O[C@@H](O)[C@H](O)[C@@H](O)[C@@H]1O"

// 底物椭圆
#let sub(cx, cy, col, ac: false) = {
  draw.circle(P(cx, cy), radius: (118 * u / L, 42 * u / L), fill: col, stroke: none)
  draw.content(P(cx, cy), text(size: 11pt, "底物"), anchor: "center")
  if ac {
    draw.circle(P(cx - 42, cy - 68), radius: 24 * u / L, fill: rgb("#4a90d0"), stroke: 1pt + rgb("#2a5a9a"))
    draw.content(P(cx - 42, cy - 68), text(size: 9pt, fill: white, "Ac"), anchor: "center")
  }
}

// 酶椭圆
#let enzyme(cx, cy, col, label, tcol: ink, tsize: 13pt) = {
  draw.circle(P(cx, cy), radius: (98 * u / L, 37 * u / L), fill: col, stroke: 1.4pt + rgb("#555555"))
  draw.content(P(cx, cy), text(size: tsize, fill: tcol, label), anchor: "center")
}

// 抑制 T 条
#let tbar(x1, x2, y) = {
  draw.line(P(x1, y), P(x2, y), stroke: 4pt + orange)
  draw.line(P(x1, y - 20), P(x1, y + 20), stroke: 4pt + orange)
}

// 粗黑反应箭头
#let react(y) = {
  draw.line(P(345, y), P(890, y), stroke: (paint: ink, thickness: 5.5pt), mark: (end: "stealth", scale: 2.0, fill: ink))
}

// 弧形辅因子转化箭头
#let cofarc(y0) = {
  draw.bezier(P(495, y0 + 40), P(682, y0 + 30), P(530, y0 - 30), P(640, y0 - 30),
    stroke: (paint: ink, thickness: 4.4pt), mark: (end: "stealth", scale: 1.8, fill: ink))
}

#context canvas(length: L * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上半：去乙酰化（Sirtuins） =================
  draw.content(P(600, 60), text(size: 14pt, "去乙酰化"), anchor: "center")
  enzyme(600, 130, orange, "Sirtuins")
  tbar(715, 935, 135)
  draw.content(P(155, 60), text(size: 15pt, "NAD"), anchor: "center")
  draw.content(P(196, 49), text(size: 9pt, "+"), anchor: "center")
  react(205)
  cofarc(205)
  sub(430, 322, blue, ac: true)
  sub(720, 322, blue)
  // 产物：烟酰胺 + O-乙酰-ADP-核糖
  smiles-cetz(smi-nic, origin: P(980, 155), color: false, font-size: 6.5pt, bond-stroke: 1pt)
  draw.content(P(970, 245), text(size: 12.5pt, "烟酰胺"), anchor: "center")
  smiles-cetz(smi-oac, origin: P(1240, 225), color: false, font-size: 5pt, bond-stroke: 0.8pt)
  draw.content(P(1220, 360), text(size: 10.5pt, "O-乙酰-ADP-核糖"), anchor: "center")

  // 底物左侧 NAD+ 结构
  smiles-cetz(smi-nad, origin: P(140, 345), color: false, font-size: 5pt, bond-stroke: 0.8pt)

  // ================= 下半：ADP-核糖基化（PARP） =================
  draw.content(P(600, 420), text(size: 14pt, "ADP-核糖基化"), anchor: "center")
  enzyme(600, 495, lav, "PARP", tsize: 15pt)
  tbar(715, 935, 500)
  react(545)
  cofarc(545)
  sub(430, 652, green)
  sub(720, 652, green)
  smiles-cetz(smi-nic, origin: P(980, 495), color: false, font-size: 6.5pt, bond-stroke: 1pt)
  draw.content(P(1025, 585), text(size: 12.5pt, "烟酰胺"), anchor: "center")
  // 底部：ADP-核糖基化底物（ADP-ribose 结构）
  smiles-cetz(smi-adpr, origin: P(650, 845), color: false, font-size: 5.5pt, bond-stroke: 0.85pt)
})
