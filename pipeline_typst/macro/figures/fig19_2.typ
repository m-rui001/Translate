// =====================================================================
// 图 19.2 —— 货币增长 ṁ 与通胀 π 的动态：上图为 (m, ṁ) 相图，下图为 π 的时间路径
// 原图：pipeline_typst/macro/figures/fig19_2.png（1334×1043 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 1043 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(210, 25, 25)
#let green = rgb(20, 150, 50)
#let brown = rgb(150, 90, 20)

#context canvas({
  draw.rect(P(0, 0), P(1334, 1043), fill: white, stroke: none)

  // ================= 上：ṁ–m 相图 =================
  draw.line(P(461, 702), P(461, 30), stroke: 0.7pt)
  draw.line(P(455, 42), P(461, 28), P(467, 42), close: true, fill: black, stroke: none)
  draw.line(P(461, 414), P(930, 414), stroke: 0.7pt)
  draw.line(P(918, 409), P(931, 414), P(918, 419), close: true, fill: black, stroke: none)
  draw.content(P(443, 35), text(size: 12pt)[#text(style: "italic")[ṁ]], anchor: "center")
  draw.content(P(936, 444), text(size: 12pt, style: "italic")[m], anchor: "center")

  // 两条倾斜线
  draw.line(P(572, 490), P(630, 414), P(720, 270), stroke: 1pt + red)
  draw.line(P(690, 490), P(748, 414), P(818, 270), stroke: 1pt + brown)

  // 点 A、B
  draw.circle(P(630, 414), radius: 3.4 * u, fill: black, stroke: none)
  draw.circle(P(748, 414), radius: 3.4 * u, fill: black, stroke: none)
  draw.content(P(626, 395), text(size: 12pt, style: "italic")[B], anchor: "center")
  draw.content(P(748, 440), text(size: 12pt, style: "italic")[A], anchor: "center")

  // 向左的四个小箭头
  for x in (720, 700, 680, 660) {
    draw.line(P(x + 6, 414), P(x, 414), stroke: 1pt + black)
    draw.line(P(x, 410), P(x - 8, 416), P(x, 422), close: true, fill: black, stroke: none)
  }
  // 向下的短箭头
  draw.line(P(707, 392), P(707, 408), stroke: 0.8pt)
  draw.line(P(702, 402), P(707, 410), P(712, 402), close: true, fill: black, stroke: none)
  // A → B 的上方弧线
  draw.hobby(P(706, 408), P(712, 393), P(724, 387), P(738, 393), P(748, 406), stroke: 0.8pt)

  // ================= 下：π–t 路径 =================
  draw.line(P(461, 940), P(461, 495), stroke: 0.7pt)
  draw.line(P(455, 507), P(461, 493), P(467, 507), close: true, fill: black, stroke: none)
  draw.line(P(461, 870), P(930, 870), stroke: 0.7pt)
  draw.line(P(918, 865), P(931, 870), P(918, 875), close: true, fill: black, stroke: none)
  draw.content(P(443, 500), text(size: 12pt, style: "italic")[π], anchor: "center")
  draw.content(P(940, 878), text(size: 12pt, style: "italic")[t], anchor: "center")

  // 绿色 π 路径：π_A 平台 → 上跳 → S 形升至 π_B → 平台
  draw.line(P(461, 812), P(577, 812), stroke: 1pt + green)
  draw.line(P(577, 812), P(577, 770), stroke: 1pt + green)
  draw.line(P(577, 770), P(588, 770), stroke: 1pt + green)
  draw.hobby(P(588, 770), P(598, 768), P(608, 748), P(618, 724), P(630, 700), stroke: 1pt + green)
  draw.line(P(630, 700), P(875, 700), stroke: 1pt + green)

  // 水平虚线与标注
  draw.line(P(461, 700), P(630, 700), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.content(P(447, 700), text(size: 12pt)[#text(style: "italic")[π]#sub[#text(style: "italic")[B]]], anchor: "east")
  draw.content(P(447, 812), text(size: 12pt)[#text(style: "italic")[π]#sub[#text(style: "italic")[A]]], anchor: "east")
})
