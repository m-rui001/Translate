// =====================================================================
// 图 ch16_hedgehog —— 刺猬（照片）简化矢量插画：棕白棘刺、白脸、棕耳
// 原图：ch16_hedgehog.png（530 × 325 px，无文字）
// =====================================================================
#set page(width: 9cm, height: 325 / 530 * 9cm, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 9 / 530
#let P(x, y) = (x * u, -y * u)

// 配色
#let spine-cream = rgb("#f0e2c6")
#let spine-tan = rgb("#c8a878")
#let spine-brown = rgb("#6e5236")
#let body-cream = rgb("#efe6d6")
#let face-white = rgb("#f6f2ea")
#let face-pink = rgb("#e0c8b8")
#let ear-brown = rgb("#8a6a52")
#let ear-dark = rgb("#5a4536")
#let nose = rgb("#3a2e28")
#let eye = rgb("#1a1412")
#let foot-pink = rgb("#e0b0a0")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(530, 325), fill: white, stroke: none)

  // ============ 背部棘刺底（奶油色） ============
  draw.catmull(P(58, 282), P(60, 220), P(92, 140), P(150, 82), P(230, 48), P(320, 40), P(400, 66), P(448, 122), P(458, 196), P(440, 250), P(360, 286), P(220, 300), close: true, fill: spine-cream, stroke: none)

  // ============ 面部、耳、腹（白/粉） ============
  // 白色面部与胸腹
  draw.catmull(P(380, 150), P(430, 138), P(478, 146), P(512, 172), P(530, 206), P(520, 238), P(492, 252), P(456, 258), P(430, 276), P(390, 292), P(340, 296), P(330, 250), P(344, 196), close: true, fill: face-white, stroke: none)
  // 下部白腹毛
  draw.catmull(P(96, 272), P(150, 274), P(220, 290), P(300, 300), P(360, 300), P(330, 314), P(220, 314), P(130, 306), P(88, 292), close: true, fill: body-cream, stroke: none)

  // 脸（粉白、尖吻朝右）
  draw.catmull(P(392, 168), P(440, 148), P(486, 152), P(512, 174), P(527, 200), P(524, 224), P(506, 242), P(478, 250), P(446, 242), P(414, 232), P(392, 216), close: true, fill: face-pink, stroke: none)
  draw.catmull(P(440, 164), P(486, 160), P(512, 178), P(524, 202), P(518, 222), P(494, 232), P(458, 226), P(436, 206), close: true, fill: face-white, stroke: none)
  // 鼻（深色小圆）
  draw.circle(P(519, 208), radius: 8 * u, fill: nose, stroke: none)
  // 眼（黑亮）
  draw.circle(P(466, 178), radius: 8.5 * u, fill: eye, stroke: none)
  draw.circle(P(463, 175), radius: 2.6 * u, fill: rgb("#f0f0f0"), stroke: none)
  // 嘴线
  draw.catmull(P(512, 224), P(502, 234), P(488, 234), stroke: (paint: rgb("#8a6a5a"), thickness: 1.2pt))
  // 耳（棕，圆，半藏在刺中）
  draw.catmull(P(408, 132), P(408, 110), P(430, 102), P(452, 114), P(454, 140), P(432, 148), close: true, fill: ear-brown, stroke: none)
  draw.catmull(P(418, 130), P(418, 116), P(432, 110), P(444, 120), P(444, 136), P(430, 142), close: true, fill: ear-dark, stroke: none)

  // ============ 棘刺（大量短线，棕/棕褐/奶油相间） ============
  // 在背部椭圆区域内按行布置，方向由左下指向右上（沿身体轮廓）
  let spine(x, y, len, ang, col) = {
    let a = ang * 1deg
    let dx = len * calc.cos(a)
    let dy = len * calc.sin(a)
    draw.line(P(x, y), P(x - dx, y - dy), stroke: (paint: col, thickness: 2.2pt))
  }
  // 网格点（略随机化）
  for row in range(9) {
    for col in range(14) {
      let bx = 74 + col * 27 + calc.rem(row, 2) * 12 + calc.rem(col * 7 + row * 3, 5) - 2
      let by = 88 + row * 21 + calc.rem(col * 5, 7) - 3
      // 判断是否落在背部椭圆内（近似）
      let nx = (bx - 260) / 205
      let ny = (by - 168) / 118
      let inside = nx * nx + ny * ny < 1.0
      // 避开右侧脸部/左下腹
      let not-face = bx < 428 - (by - 120) * 0.35
      let not-belly = by < 276
      if inside and not-face and not-belly {
        let shade = calc.rem(col + row, 3)
        let colr = if shade == 0 { spine-brown } else if shade == 1 { spine-tan } else { spine-cream }
        // 刺的方向：靠近顶部向上，靠近两侧向外；整体略向右倾
        let ang = 62 + (bx - 250) * 0.10
        let l = 20 + calc.rem(col * 3 + row, 6)
        spine(bx, by, l, ang, colr)
      }
    }
  }
  // 额前/耳后短刺
  for i in range(12) {
    let bx = 350 + i * 7
    let by = 78 + calc.rem(i, 3) * 10
    spine(bx, by, 22, 50 + i * 2, if calc.rem(i, 2) == 0 { spine-brown } else { spine-tan })
  }

  // ============ 足（粉色小爪） ============
  draw.catmull(P(126, 298), P(152, 292), P(178, 302), P(176, 316), P(150, 320), P(126, 312), close: true, fill: foot-pink, stroke: none)
  for x in (138, 150, 162) {
    draw.line(P(x, 308), P(x, 320), stroke: (paint: rgb("#a86050"), thickness: 2.0pt))
  }
  draw.catmull(P(296, 304), P(330, 296), P(366, 304), P(374, 318), P(342, 326), P(302, 322), close: true, fill: foot-pink, stroke: none)
  for x in (316, 330, 344, 358) {
    draw.line(P(x, 312), P(x, 326), stroke: (paint: rgb("#a86050"), thickness: 2.0pt))
  }
  draw.catmull(P(376, 286), P(404, 280), P(428, 290), P(424, 302), P(396, 304), P(374, 298), close: true, fill: foot-pink, stroke: none)

  // 地面淡影
  draw.catmull(P(70, 316), P(200, 324), P(360, 324), P(470, 312), P(360, 330), P(170, 330), close: true, fill: rgb("#ececec"), stroke: none)
})
