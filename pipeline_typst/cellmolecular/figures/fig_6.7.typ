// =====================================================================
// 图 6.7 —— 己糖激酶的能量学（Hexokinase - Energetics）
// 原图：figures/fig_6.7.png（909×680）
// 比较 ATP 水解、G-6-P 水解与葡萄糖磷酸化三个反应，推导偶联反应的 ΔG0。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 909
#let H = 680
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, arr, txt, u) = (k.P, k.ln, k.arr, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.18pt, lang: "zh", region: "cn")

#let purple = rgb("#7a3fa0")
#let red = rgb("#e01010")
#let blue = rgb("#1a2ae0")
#let mag = rgb("#d81a9a")

// 可逆双线箭头
#let dbl(x0, x1, y) = {
  ln((x0, y - 12), (x1, y - 12), stroke: st(ink, 2.2pt),
     mark: (end: "stealth", scale: 0.55, fill: ink))
  ln((x1, y + 12), (x0, y + 12), stroke: st(ink, 2.2pt),
     mark: (end: "stealth", scale: 0.55, fill: ink))
}
// 洋红色斜线（表示消除的基团）
#let slash(x, y) = ln((x, y + 38), (x + 55, y - 32), stroke: st(mag, 4.5pt))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  draw.content(P(450, 42), anchor: "center", text(size: 11.12pt, weight: "bold")[
    #text(fill: purple)[己糖激酶]  -  #text(fill: red, style: "italic")[能量学]
  ])

  // 说明文字
  txt(450, 90, [糖酵解的第一步并不容易], size: 7.15pt, weight: "bold")
  draw.content(P(450, 125), anchor: "center", text(size: 7.15pt, weight: "bold")[
    reversible.  The energy barrier is crossed by
  ])
  draw.content(P(450, 160), anchor: "center", text(size: 7.15pt, weight: "bold")[
    coupling to #text(fill: red)[ATP] hydrolysis
  ])

  // 表头 ΔG0
  txt(750, 205, [ΔG#sub[0]], size: 9.53pt, weight: "bold")
  ln((700, 222), (810, 222), stroke: st(ink, 2pt))

  // ---------------- 反应 1：ATP + HOH ⇌ ADP + Pi ----------------
  txt(20, 272, [ATP+HOH], size: 8.73pt, weight: "bold", anchor: "west")
  dbl(195, 360, 272)
  txt(385, 272, [ADP + Pi], size: 8.73pt, weight: "bold", anchor: "west")
  slash(128, 232)
  slash(500, 232)
  txt(680, 272, [−7 kcal/mol], size: 9.13pt, weight: "bold", anchor: "west")
  draw.content(P(680, 302), anchor: "west", text(size: 7.54pt, weight: "bold")[
    an #text(fill: blue, style: "italic")[放能的] reaction
  ])

  // ---------------- 反应 2：G + Pi ⇌ G-6-P + HOH ----------------
  txt(75, 360, [G + Pi], size: 8.73pt, weight: "bold", anchor: "west")
  dbl(195, 360, 360)
  txt(385, 360, [G-6-P + HOH], size: 8.73pt, weight: "bold", anchor: "west")
  slash(150, 320)
  slash(560, 320)
  txt(680, 360, [+ 3 Kcal/mol], size: 9.13pt, weight: "bold", anchor: "west")
  draw.content(P(680, 390), anchor: "west", text(size: 7.54pt, weight: "bold")[
    an #text(fill: blue, style: "italic")[吸能的] reaction
  ])

  // 分隔线
  ln((0, 402), (905, 402), stroke: st(ink, 4pt))

  // ---------------- 反应 3：ATP + G ⇌ G-6-P + ADP ----------------
  txt(20, 442, [ATP + G], size: 8.73pt, weight: "bold", anchor: "west")
  dbl(195, 360, 442)
  txt(385, 442, [G-6-P + ADP], size: 8.73pt, weight: "bold", anchor: "west")
  txt(680, 442, [−4 kcal/mol], size: 9.13pt, weight: "bold", anchor: "west")
  draw.content(P(680, 472), anchor: "west", text(size: 7.54pt, weight: "bold")[
    an #text(fill: blue, style: "italic")[放能的] reaction
  ])

  // ---------------- 底物水平磷酸化（逆向） ----------------
  txt(105, 525, [What is ΔG#sub[0] for:], size: 10.32pt, weight: "bold", anchor: "west")
  txt(145, 600, [HOH + G-6-P], size: 8.73pt, weight: "bold", anchor: "west")
  dbl(400, 630, 600)
  txt(655, 600, [Pi + G], size: 8.73pt, weight: "bold", anchor: "west")
  txt(640, 655, [G-6-P磷酸酶], size: 8.73pt, weight: "bold", fill: purple)
})
