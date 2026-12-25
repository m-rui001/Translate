// =====================================================================
// 图 6.22 —— 丙酮酸脱氢酶反应：第一次释放 CO2
// 原图：figures/fig_6.22.png（1317×341）
// pyr + CoA-SH + NAD+ ⇌ NADH + H+ + CO2 + Ac-S-CoA，ΔG0 = -8 Kcal/mole。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1317
#let H = 341
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ellipse, ln, arr, poly, txt, u) = (k.P, k.rect, k.ellipse, k.ln, k.arr, k.poly, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.6pt, lang: "zh", region: "cn")

#let purple = rgb("#7a3fa0")
#let green = rgb("#4a7a1a")
#let red = rgb("#e01010")
#let serif = ("Times New Roman", "Noto Serif SC")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let T(x, y, body, size: 8.47pt, fill: ink, anchor: "center") = {
    draw.content(P(x, y), anchor: anchor, text(font: serif, size: size, fill: fill, weight: "bold", body))
  }
  let Tn(x, y, body, size: 7.81pt, fill: ink) = {
    draw.content(P(x, y), anchor: "center", text(font: serif, size: size, fill: fill, weight: "regular", body))
  }

  // 顶部碳数标注与酶名
  Tn(45, 45, [3C], size: 7.81pt, fill: purple)
  T(445, 45, [丙酮酸脱氢酶], size: 8.47pt, fill: green)
  Tn(930, 45, [1C], size: 7.81pt, fill: purple)
  Tn(1190, 45, [2C], size: 7.81pt, fill: purple)

  // 主反应式
  T(20, 170, [pyr + CoA-SH + NAD#super[+]], size: 8.79pt, anchor: "west")
  // 可逆双箭头（上右、下左）
  ln((500, 150), (640, 150), stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.6, fill: ink))
  ln((640, 178), (500, 178), stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.6, fill: ink))
  T(680, 170, [NADH + H#super[+] + CO#sub[2] + Ac-S-CoA], size: 8.79pt, anchor: "west")

  // ΔG0
  T(560, 255, [ΔG#sub[0] = -8 Kcal/mole], size: 8.14pt, fill: red, anchor: "center")

  // 红圈强调 CO2
  ellipse(1000, 222, 68, 42, fill: none, stroke: st(red, 3.2pt))
  // 红箭头与红框文字
  ln((1000, 265), (1015, 285), stroke: st(red, 2.8pt))
  poly(((1000, 265), (1005, 285), (1012, 285)), stroke: st(red, 2.8pt),
       mark: (end: "stealth", scale: 0.65, fill: red))
  rect(620, 288, 1310, 338, fill: white, stroke: st(red, 2.6pt))
  T(635, 315, [First of the CO#sub[2] molecules resulting], size: 7.49pt, anchor: "west")
  T(635, 344 - 5, [来自葡萄糖呼吸！], size: 7.49pt, anchor: "west")
})
