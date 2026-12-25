// =====================================================================
// 图 3.1  微孢子虫（Microsporidia）主要类群系统发生树
// 原图 810 x 868 px；坐标沿用原图像素（左上原点，y 向下）。
// 上方为彩色类群色块（竖排名称），下方为黑色拓扑折线。
// =====================================================================
#set page(width: 14cm, height: 15.002cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 810
#let H = 868
#let u = 14cm / W
#let P(x, y) = (x * u, -(y * u))
#let px = u

// 线段
#let L(x1, y1, x2, y2, w: 4.5 * px) = draw.line(P(x1, y1), P(x2, y2), stroke: w + rgb("#1c1c1c"))
// 色块
#let B(x1, x2, fill) = draw.rect(P(x1, 2), P(x2, 500), fill: fill, stroke: none)

// 竖排文字（自下而上阅读；ybot 为文字底端）
#let TV(x, ybot, body, size: 12pt, bold: true, italic: false) = {
  let w = measure(text(size: size, weight: if bold { "bold" } else { "regular" }, style: if italic { "italic" } else { "normal" }, body)).width
  draw.content(P(x, ybot - (w / u) / 2), text(
    size: size, weight: if bold { "bold" } else { "regular" }, style: if italic { "italic" } else { "normal" },
    rotate(-90deg, reflow: true, body)), anchor: "center")
}

#context canvas({
  draw.rect((0pt, 0pt), (14cm, -15.002cm), fill: white, stroke: none)

  // ---------------- 1. 类群色块 ----------------
  B(2, 131, rgb("#b9dad6"))      // Glugeida / ‘Glugeida+’
  B(154, 281, rgb("#9aa0a6"))    // Entrocytozoonida / Nosematida
  B(296, 425, rgb("#a8b468"))    // Amblyosporida / Caudosporida?
  B(458, 512, rgb("#6f9ab8"))    // Ovavesiculida
  B(536, 586, rgb("#c8b294"))    // Neopereziida
  B(610, 659, rgb("#e0b8d0"))    // Metchnikovella
  B(681, 748, rgb("#b08a7a"))    // Early diverging microsporidians
  B(758, 808, rgb("#a8a8a8"))    // Rozella (outgroup)

  // ---------------- 2. 系统发生树拓扑 ----------------
  // Glugeida + ‘Glugeida+’
  L(28, 500, 28, 598)
  L(104, 500, 104, 598)
  L(28, 598, 104, 598)
  L(66, 598, 66, 634)
  // Entrocytozoonida + Nosematida
  L(180, 500, 180, 598)
  L(256, 500, 256, 598)
  L(180, 598, 256, 598)
  L(218, 598, 218, 634)
  // 两支汇合
  L(66, 634, 218, 634)
  L(141, 634, 141, 672)
  // Amblyosporida + Caudosporida?
  L(332, 500, 332, 598)
  L(408, 500, 408, 598)
  L(332, 598, 408, 598)
  L(370, 598, 370, 672)
  // 与左侧合并
  L(141, 672, 370, 672)
  L(257, 672, 257, 712)
  // Ovavesiculida 加入
  L(484, 500, 484, 712)
  L(257, 712, 484, 712)
  L(370, 712, 370, 748)
  // Neopereziida 加入
  L(558, 500, 558, 748)
  L(370, 748, 558, 748)
  L(464, 748, 464, 788)
  // Metchnikovella 加入
  L(634, 500, 634, 788)
  L(464, 788, 634, 788)
  L(550, 788, 550, 824)
  // Early diverging microsporidians 加入
  L(711, 500, 711, 824)
  L(550, 824, 711, 824)
  L(634, 824, 634, 864)
  // Rozella（外群）加入
  L(783, 500, 783, 864)
  L(634, 864, 783, 864)

  // ---------------- 3. 类群名称（竖排） ----------------
  let yb = 462
  TV(26, yb, [Glugeida])
  TV(94, yb, [‘Glugeida+’])
  TV(184, yb, [Entrocytozoonida])
  TV(253, yb, [Nosematida])
  TV(334, yb, [Amblyosporida])
  TV(404, yb, [Caudosporida?])
  TV(482, yb, [Ovavesiculida])
  TV(559, yb, [Neopereziida])
  TV(633, yb, [Metchnikovella])
  // 早分化微孢子虫：主名 + 括号内示例（两列竖排）
  TV(706, yb, [早期分化微孢子虫])
  TV(733, 428, [（如 Paramicrosporidium / Mitosporidium）], size: 8.5pt, bold: false, italic: true)
  TV(783, yb, [Rozella（外群）])
})
