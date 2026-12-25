// =====================================================================
// 图 6.8 —— 己糖激酶反应的“酶学”意义（不可逆与变构调节）
// 原图：figures/fig_6.8.png（1204×731）
// 要点：生物学上不可逆；G-6-P 无法外流；G-6-P 变构抑制己糖激酶；
// 细胞保留所需、分享多余。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1204
#let H = 731
#let k = kit(W, H, wcm: 14.0)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.32pt, lang: "zh", region: "cn")

#let green = rgb("#2a9a2a")
#let blue = rgb("#1a2ae0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  draw.content(P(595, 48), anchor: "center", text(size: 8.68pt, weight: "bold", style: "italic")[
    Hexokinase - #text(fill: green)[酶学：]
  ])

  // 第一条：生物学不可逆
  draw.content(P(65, 158), anchor: "west", text(size: 7.81pt, weight: "bold")[
    •#text(style: "italic")[生物学上不可逆：]   enzyme can’t
  ])
  txt(65, 220, [容易催化逆反应。], size: 7.81pt, weight: "bold", anchor: "west")

  // 价值一：G-6-P 留在细胞内
  txt(290, 372, [对生物体有价值吗？], size: 8.39pt, weight: "bold", fill: blue)
  txt(575, 312, [一旦进入细胞，G就无法离开；], size: 7.81pt, weight: "bold", anchor: "west")
  txt(575, 375, [葡萄糖转运蛋白不会], size: 7.81pt, weight: "bold", anchor: "west")
  txt(575, 435, [识别G-6-P], size: 7.81pt, weight: "bold", anchor: "west")

  // 第二条：变构抑制
  draw.content(P(115, 520), anchor: "west", text(size: 7.81pt, weight: "bold")[
    •#text(style: "italic")[变构调节] by G-6-P (inhibition)
  ])

  // 价值二：保留所需、分享多余
  txt(290, 638, [对生物体有价值吗？], size: 8.39pt, weight: "bold", fill: blue)
  txt(575, 620, [细胞保留它们所需要的物质，], size: 7.81pt, weight: "bold", anchor: "west")
  txt(575, 678, [分享它们不具备的], size: 7.81pt, weight: "bold", anchor: "west")
})
