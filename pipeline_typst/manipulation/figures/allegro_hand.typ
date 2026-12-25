// =====================================================================
// 插图 allegro_hand —— Allegro 灵巧手与人手共持铅笔照片（简化矢量示意）
// 原图：figures/allegro_hand.png（512×345 px，白底）
// 语义：左侧黑色四指 Allegro 机械手（关节处白色小圆点），指间夹着一
//   支黄色木铅笔；右侧人手拇指与食指捏住铅笔另一端。简化矢量示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 512
#let H = 345
#let u = 12.0 / W
#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#17181a")
#let gray = rgb("#3a3c40")
#let skin = rgb("#e9b18a")
#let skin-d = rgb("#c58a60")
#let tan = rgb("#e2c04a")
#let tan-d = rgb("#a8872a")

#let poly(pts, fill: none, s: (paint: ink, thickness: 1.1pt)) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: s)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 机械手掌（黑色块） ----------
  draw.line(P(48, 170), P(75, 130), P(160, 130), P(188, 170), P(200, 290), P(170, 330), P(70, 330), P(45, 290), close: true, fill: ink, stroke: (paint: ink, thickness: 1.4pt))
  // 手掌高光
  draw.line(P(62, 250), P(95, 210), P(160, 220), P(180, 290), P(80, 310), close: true, fill: gray, stroke: none)

  // ---------- 四根手指（黑色指节，指尖圆点） ----------
  // 竖直手指 1（左后）
  poly(((52, 160), (55, 60), (82, 42), (98, 65), (100, 165)), fill: ink, s: (paint: ink, thickness: 1.1pt))
  draw.circle(P(72, 70), radius: 9 * u, fill: rgb("#d9dde0"), stroke: none)
  // 竖直手指 2（左前，较长）
  poly(((95, 165), (100, 55), (128, 35), (146, 60), (148, 170)), fill: ink, s: (paint: ink, thickness: 1.1pt))
  draw.circle(P(120, 62), radius: 9 * u, fill: rgb("#d9dde0"), stroke: none)
  // 斜向手指 3（伸直夹住铅笔）
  poly(((112, 158), (150, 118), (220, 146), (210, 168), (145, 150)), fill: ink, s: (paint: ink, thickness: 1.1pt))
  draw.circle(P(190, 156), radius: 9 * u, fill: rgb("#d9dde0"), stroke: none)
  // 下指 4 / 拇指（黑色）
  poly(((140, 240), (200, 188), (230, 210), (186, 270), (160, 262)), fill: ink, s: (paint: ink, thickness: 1.1pt))
  draw.circle(P(214, 198), radius: 9 * u, fill: rgb("#d9dde0"), stroke: none)
  // 各指关节白点
  for (jx, jy) in ((76, 130), (120, 130), (166, 140), (150, 210), (110, 265)) {
    draw.circle(P(jx, jy), radius: 5 * u, fill: rgb("#c9cdd0"), stroke: none)
  }
  // 掌底安装法兰盘
  draw.rect(P(105, 310), P(155, 342), fill: rgb("#101112"), stroke: none)

  // ---------- 黄色木铅笔 ----------
  // 笔杆（六棱柱简化为长条）
  poly(((105, 148), (300, 172), (300, 186), (105, 162)), fill: tan, s: (paint: tan-d, thickness: 1.1pt))
  // 笔尖（削出的木三角 + 铅芯）
  poly(((300, 172), (322, 181), (300, 186)), fill: rgb("#e8d3a0"), s: (paint: tan-d, thickness: 1.0pt))
  draw.circle(P(319, 181), radius: 2.6 * u, fill: rgb("#333333"), stroke: none)
  // 笔杆高光
  draw.line(P(108, 152), P(296, 174), stroke: (paint: rgb("#f0d574"), thickness: 3pt))

  // ---------- 人手（右侧拇指/食指捏住笔尖） ----------
  // 手背与小臂
  poly(((512, 190), (512, 290), (330, 250), (310, 205), (345, 170), (400, 160)), fill: skin, s: (paint: skin-d, thickness: 1.3pt))
  // 食指
  draw.line(P(300, 172), P(310, 132), P(352, 76), P(392, 62), P(402, 90), P(368, 118), P(348, 160), P(330, 178), close: true, fill: skin, stroke: (paint: skin-d, thickness: 1.3pt))
  // 拇指
  draw.line(P(300, 186), P(332, 180), P(372, 198), P(376, 230), P(340, 236), P(304, 204), close: true, fill: skin, stroke: (paint: skin-d, thickness: 1.3pt))
  // 指甲与关节线
  draw.arc(P(384, 78), start: 200deg, stop: 330deg, radius: 12 * u, stroke: (paint: rgb("#b07a56"), thickness: 1pt))
  draw.catmull(P(360, 130), P(390, 140), P(420, 135), stroke: (paint: skin-d, thickness: 1.2pt))
  draw.catmull(P(400, 200), P(440, 220), P(480, 220), stroke: (paint: skin-d, thickness: 1.2pt))
})
