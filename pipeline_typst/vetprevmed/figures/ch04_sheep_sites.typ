// =====================================================================
// 图 ch04_sheep_sites —— 羊注射部位：颈部、肋骨上方、腋下
// 原图：ch04_sheep_sites.png（534 × 517 px）
// =====================================================================
#set page(width: 11cm, height: 517 / 534 * 11cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 11 / 534
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#1a1a1a")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(534, 517), fill: white, stroke: none)

  // ============ 羊的线描轮廓（朝左） ============
  // 躯干 + 颈 + 头
  draw.catmull(
    P(112, 90), P(150, 66), P(210, 90), P(280, 96), P(360, 86),
    P(438, 96), P(486, 132), P(506, 190), P(506, 260), P(490, 320),
    P(462, 330), P(396, 324), P(330, 316), P(258, 304), P(190, 306),
    P(140, 320), P(104, 310), P(94, 252), P(100, 200), P(104, 156),
    P(80, 138), P(38, 136), P(24, 118), P(30, 90), P(56, 72), P(90, 70),
    close: true, fill: white, stroke: (paint: ink, thickness: 2.0pt),
  )
  // 头顶耳朵（左上方小突起）
  draw.catmull(P(84, 74), P(88, 46), P(108, 58), P(126, 68), P(112, 86), close: true, fill: white, stroke: (paint: ink, thickness: 1.8pt))
  // 眼睛
  draw.circle(P(64, 92), radius: 3.2 * u, fill: ink, stroke: none)
  // 鼻口
  draw.catmull(P(28, 112), P(38, 108), P(42, 118), P(32, 122), stroke: (paint: ink, thickness: 1.4pt))

  // 四条腿（前两条 + 后两条）
  // 前腿（左）
  draw.catmull(P(132, 318), P(136, 360), P(124, 408), P(112, 436), P(88, 442), P(84, 428), P(104, 414), P(112, 374), P(114, 330), close: true, fill: white, stroke: (paint: ink, thickness: 2.0pt))
  // 前腿（右）
  draw.catmull(P(186, 308), P(190, 360), P(176, 412), P(156, 450), P(128, 470), P(116, 454), P(140, 434), P(152, 392), P(160, 344), P(164, 306), close: true, fill: white, stroke: (paint: ink, thickness: 2.0pt))
  // 后腿（左）
  draw.catmull(P(384, 326), P(392, 364), P(376, 402), P(354, 420), P(338, 410), P(352, 390), P(362, 356), P(358, 330), close: true, fill: white, stroke: (paint: ink, thickness: 2.0pt))
  // 后腿（右）
  draw.catmull(P(456, 330), P(476, 366), P(476, 418), P(464, 456), P(440, 472), P(424, 458), P(444, 440), P(448, 398), P(436, 358), P(424, 330), close: true, fill: white, stroke: (paint: ink, thickness: 2.0pt))

  // ============ 标签与引线 ============
  // 颈部
  draw.content(P(232, 34), anchor: "center", text(size: 10pt, fill: ink)[颈部])
  draw.line(P(216, 52), P(172, 88), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(152, 66), P(176, 100), stroke: (paint: ink, thickness: 1.1pt))
  // 肋骨上方
  draw.content(P(436, 50), anchor: "center", text(size: 10pt, fill: ink)[肋骨上方])
  draw.line(P(424, 68), P(360, 194), stroke: (paint: ink, thickness: 1.2pt))
  // 腋下
  draw.content(P(326, 486), anchor: "center", text(size: 10pt, fill: ink)[腋下])
  draw.line(P(308, 468), P(305, 262), stroke: (paint: ink, thickness: 1.2pt))
})
