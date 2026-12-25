// =====================================================================
// 图 ch04_cattle_sites —— 牛注射部位：禁止注射区、皮下（SC）、肌内（IM）
// 原图：ch04_cattle_sites.png（582 × 510 px）
// =====================================================================
#set page(width: 11cm, height: 510 / 582 * 11cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 11 / 582
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#1a1a1a")
#let label-col = rgb("#1a1a1a")
#let tri-light = rgb("#d9d9d9")
#let tri-mid = rgb("#bdbdbd")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(582, 510), fill: white, stroke: none)

  // ============ 牛的线描轮廓（朝右） ============
  // 尾巴
  draw.catmull(P(62, 160), P(48, 230), P(40, 300), P(46, 345), P(56, 340), P(58, 270), P(76, 205), stroke: (paint: ink, thickness: 1.8pt))
  // 躯干（背、颈、头、腹、后臀）
  draw.catmull(
    P(64, 160), P(110, 148), P(200, 149), P(300, 149), P(370, 149),
    P(402, 140), P(424, 122), P(452, 112), P(480, 116), P(506, 128),
    P(528, 140), P(530, 154), P(516, 166), P(488, 170), P(458, 172),
    P(440, 190), P(430, 214), P(418, 244), P(410, 265),
    P(360, 275), P(300, 312), P(240, 320), P(180, 306),
    P(150, 292), P(120, 292), P(90, 298), P(64, 270), P(56, 210),
    close: true, fill: white, stroke: (paint: ink, thickness: 1.8pt),
  )
  // 牛耳
  draw.catmull(P(424, 122), P(408, 100), P(438, 104), P(446, 116), close: true, fill: white, stroke: (paint: ink, thickness: 1.6pt))
  // 眼睛与鼻
  draw.circle(P(480, 136), radius: 3.2 * u, fill: ink, stroke: none)
  draw.catmull(P(520, 144), P(528, 148), P(522, 158), stroke: (paint: ink, thickness: 1.4pt))
  // 角
  draw.catmull(P(450, 112), P(458, 94), P(470, 88), stroke: (paint: ink, thickness: 1.6pt))

  // 四条腿（线描，前两后两）
  // 后腿（左）
  draw.catmull(P(84, 296), P(72, 350), P(76, 410), P(86, 448), P(116, 456), P(148, 458), P(152, 442), P(124, 432), P(116, 360), P(120, 298), close: true, fill: white, stroke: (paint: ink, thickness: 1.8pt))
  // 后腿（右）
  draw.catmull(P(128, 294), P(126, 350), P(136, 412), P(142, 446), P(172, 456), P(188, 442), P(166, 426), P(166, 350), P(172, 302), close: true, fill: white, stroke: (paint: ink, thickness: 1.8pt))
  // 前腿（左）
  draw.catmull(P(360, 272), P(372, 320), P(384, 386), P(396, 440), P(420, 456), P(446, 442), P(424, 420), P(414, 360), P(404, 300), P(404, 262), close: true, fill: white, stroke: (paint: ink, thickness: 1.8pt))
  // 前腿（右）
  draw.catmull(P(406, 260), P(414, 320), P(424, 386), P(436, 436), P(462, 454), P(482, 440), P(458, 418), P(446, 356), P(440, 300), P(440, 240), close: true, fill: white, stroke: (paint: ink, thickness: 1.8pt))
  // 蹄
  for (x, y) in ((120, 448), (160, 448), (406, 444), (450, 442)) {
    draw.line(P(x - 10, y - 2), P(x + 20, y - 2), P(x + 22, y + 12), P(x - 4, y + 12), close: true, fill: white, stroke: (paint: ink, thickness: 1.4pt))
  }

  // ============ 禁止注射区（两个圆圈斜杠） ============
  // 后上圆圈
  draw.circle(P(128, 186), radius: 27 * u, fill: white, stroke: (paint: ink, thickness: 3.4pt))
  draw.line(P(109, 205), P(147, 167), stroke: (paint: ink, thickness: 3.4pt))
  // 后下圆圈
  draw.circle(P(80, 238), radius: 27 * u, fill: white, stroke: (paint: ink, thickness: 3.4pt))
  draw.line(P(61, 257), P(99, 219), stroke: (paint: ink, thickness: 3.4pt))
  // “不要注射”标签与两条引线
  draw.content(P(112, 100), anchor: "center", text(size: 9.5pt, fill: label-col)[不要注射])
  draw.line(P(98, 114), P(122, 160), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(100, 114), P(78, 180), P(62, 212), stroke: (paint: ink, thickness: 0.9pt))

  // ============ 肩部两个嵌套三角（皮下 / 肌内） ============
  // 外层浅灰（皮下 SC）
  draw.line(P(400, 138), P(343, 190), P(430, 258), close: true, fill: tri-light, stroke: (paint: rgb("#777777"), thickness: 1.4pt))
  // 内层中灰（肌内 IM）
  draw.line(P(398, 162), P(368, 198), P(408, 232), close: true, fill: tri-mid, stroke: (paint: rgb("#777777"), thickness: 1.4pt))
  // 标签与引线
  draw.content(P(370, 34), anchor: "center", text(size: 9.5pt, fill: label-col)[皮下（SC）])
  draw.line(P(354, 48), P(398, 134), stroke: (paint: ink, thickness: 0.9pt))
  draw.content(P(458, 64), anchor: "center", text(size: 9.5pt, fill: label-col)[肌内（IM）])
  draw.line(P(432, 80), P(398, 160), stroke: (paint: ink, thickness: 0.9pt))
})
