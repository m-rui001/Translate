// =====================================================================
// 图 ch03_dogcat —— 犬（左，坐/站姿，朝右下）与猫（右，朝左）剪影
// 原图：ch03_dogcat.png（767 × 456 px）
// =====================================================================
#set page(width: 12cm, height: 456 / 767 * 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 767
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#790018")
#let dark = rgb("#790018")
#let pink = rgb("#d43756")
#let pink-deep = rgb("#a02941")
#let white = rgb("#ffffff")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(767, 456), fill: white, stroke: none)

  // ============ 左：狗（深色剪影，朝右下低头） ============
  // 躯干 + 头 + 四肢主轮廓
  draw.catmull(
    P(40, 320), P(66, 262), P(128, 205), P(240, 165), P(350, 150),
    P(402, 108), P(412, 62), P(436, 32), P(470, 26), P(500, 42),
    P(514, 70), P(538, 86), P(534, 104), P(512, 116), P(486, 126),
    P(470, 160), P(470, 220), P(456, 290), P(468, 360), P(486, 408),
    P(466, 432), P(430, 424), P(408, 378), P(402, 300), P(390, 340),
    P(350, 356), P(290, 348), P(238, 360), P(242, 420), P(214, 442),
    P(180, 432), P(176, 380), P(150, 340), P(112, 330), P(74, 350),
    close: true, fill: dark, stroke: none,
  )
  // 头部粉色内耳
  draw.catmull(P(410, 78), P(418, 52), P(436, 48), P(440, 72), P(424, 90), close: true, fill: pink, stroke: none)
  // 鼻口处粉色高光（舌/下唇）
  draw.catmull(P(500, 112), P(520, 110), P(530, 100), P(520, 92), P(504, 98), close: true, fill: pink-deep, stroke: none)
  // 颈部浅色项圈
  draw.catmull(P(432, 122), P(458, 130), P(470, 160), P(452, 172), P(430, 150), close: true, fill: pink, stroke: none)
  // 前胸/腹下粉色条纹
  draw.catmull(P(420, 248), P(444, 262), P(440, 330), P(424, 318), close: true, fill: pink, stroke: none)

  // ============ 右：猫（灰白剪影 + 粉色尾与耳，朝左） ============
  // 猫身体（坐/蹲姿朝左，尾巴翘向右上）
  draw.catmull(
    P(548, 300), P(560, 258), P(594, 238), P(640, 240), P(688, 262),
    P(716, 304), P(726, 360), P(720, 410), P(700, 436), P(648, 442),
    P(600, 438), P(572, 414), P(560, 378), P(546, 360), P(530, 340),
    P(524, 316), P(534, 300),
    close: true, fill: ink, stroke: none,
  )
  // 头顶两只尖耳（左侧朝前）
  draw.line(P(548, 262), P(554, 214), P(582, 250), close: true, fill: ink, stroke: none)
  draw.line(P(590, 246), P(612, 212), P(626, 254), close: true, fill: ink, stroke: none)
  // 粉色内耳
  draw.line(P(556, 254), P(560, 230), P(572, 250), close: true, fill: pink, stroke: none)
  draw.line(P(598, 244), P(610, 226), P(617, 250), close: true, fill: pink, stroke: none)
  // 猫尾巴（粉色，向右上弯卷）
  draw.catmull(P(706, 380), P(744, 372), P(756, 326), P(744, 278), P(726, 262), P(718, 286), P(728, 326), P(718, 356), P(694, 362), close: true, fill: pink, stroke: none)
  // 胸腹浅色带（白色）
  draw.catmull(P(556, 320), P(574, 312), P(590, 356), P(586, 410), P(566, 402), close: true, fill: rgb("#9a9a9a"), stroke: none)
  // 前爪粉色点
  draw.catmull(P(566, 412), P(590, 416), P(600, 436), P(572, 436), close: true, fill: pink, stroke: none)
})
