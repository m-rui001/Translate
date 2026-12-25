// =====================================================================
// 插图 RHR_Reflex_s —— RightHand Robotics Reflex 夹爪与人手共持细棒照片
// 原图：figures/RHR_Reflex_s.png（865×677 px，白底产品照）
// 语义：左侧黑色多指夹爪（白色圆指尖、蓝色装饰线、REFLEX 标识）夹持
//   一根浅黄色细木棒；右侧人手拇指与食指捏住木棒另一端。简化矢量示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 865
#let H = 677
#let u = 13.0 / W
#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#1a1a1c")
#let gray = rgb("#3a3a3e")
#let skin = rgb("#e9b790")
#let skin-d = rgb("#c98f68")
#let tan = rgb("#d8b06a")
#let tan-d = rgb("#a17b3c")
#let bluec = rgb("#5a7fd0")

#let poly(pts, fill: none, s: (paint: ink, thickness: 1.2pt)) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: s)
#let ln(a, b, s: (paint: ink, thickness: 1.2pt)) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s)
#let txt(x, y, body, size: 8pt, fill: ink, angle: 0deg, weight: "regular") = {
  let c = text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body)
  if angle != 0deg { c = rotate(angle, origin: center, reflow: true, c) }
  draw.content(P(x, y), anchor: "center", c)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 夹爪立柱底座 ----------
  draw.rect(P(196, 545), P(340, 677), fill: rgb("#242426"), stroke: (paint: ink, thickness: 1.2pt))
  draw.rect(P(210, 545), P(250, 677), fill: rgb("#3a3a3e"), stroke: none)
  draw.rect(P(120, 500), P(420, 570), fill: rgb("#141416"), stroke: none)

  // ---------- 夹爪手掌（黑色圆角块） ----------
  draw.line(P(128, 330), P(330, 310), P(400, 380), P(398, 520), P(330, 552), P(150, 545), P(120, 480), close: true, fill: ink, stroke: (paint: rgb("#000000"), thickness: 1.4pt))
  // 手掌高光块
  draw.line(P(150, 470), P(230, 450), P(300, 470), P(310, 530), P(180, 530), close: true, fill: gray, stroke: none)
  txt(228, 500, [REFLEX], size: 8pt, fill: white, weight: "bold")

  // ---------- 上方两根手指（黑色指节 + 白色圆指尖） ----------
  // 左指
  poly(((135, 240), (165, 100), (222, 100), (230, 250), (205, 340), (150, 335)), fill: ink, s: (paint: ink, thickness: 1.2pt))
  draw.circle(P(188, 132), radius: 27 * u, fill: white, stroke: (paint: rgb("#9aa0a6"), thickness: 1.4pt))
  draw.circle(P(178, 122), radius: 11 * u, fill: rgb("#eceff1"), stroke: none)
  // 右指
  poly(((240, 250), (250, 110), (305, 108), (315, 245), (300, 340), (255, 340)), fill: ink, s: (paint: ink, thickness: 1.2pt))
  draw.circle(P(288, 135), radius: 28 * u, fill: white, stroke: (paint: rgb("#9aa0a6"), thickness: 1.4pt))
  draw.circle(P(278, 125), radius: 11 * u, fill: rgb("#eceff1"), stroke: none)
  // 指尖下方蓝色装饰条与关节细节
  ln((160, 250), (215, 245), s: (paint: bluec, thickness: 3pt))
  ln((262, 250), (308, 245), s: (paint: bluec, thickness: 3pt))
  for yy in (290, 315) {
    ln((148, yy), (225, yy), s: (paint: rgb("#55555a"), thickness: 2pt))
    ln((255, yy), (310, yy), s: (paint: rgb("#55555a"), thickness: 2pt))
  }
  // 白色小标记点
  draw.circle(P(172, 270), radius: 4 * u, fill: white, stroke: none)
  draw.circle(P(302, 268), radius: 4 * u, fill: white, stroke: none)

  // ---------- 下方对握指（拇指机构） ----------
  poly(((300, 300), (388, 310), (395, 420), (360, 460), (315, 450), (295, 390)), fill: ink, s: (paint: ink, thickness: 1.2pt))
  ln((320, 340), (370, 345), s: (paint: bluec, thickness: 3pt))
  // 白色圆指尖（右下方）
  draw.circle(P(306, 352), radius: 25 * u, fill: white, stroke: (paint: rgb("#9aa0a6"), thickness: 1.4pt))
  draw.circle(P(298, 344), radius: 10 * u, fill: rgb("#eceff1"), stroke: none)

  // ---------- 浅黄色细木棒 ----------
  poly(((396, 300), (625, 302), (627, 322), (398, 324)), fill: tan, s: (paint: tan-d, thickness: 1.4pt))
  draw.line(P(404, 306), P(620, 308), stroke: (paint: rgb("#edcf94"), thickness: 3pt))
  // 木棒左端被爪指夹住处的暗影
  draw.circle(P(402, 312), radius: 9 * u, fill: tan-d, stroke: none)

  // ---------- 人手（拇指 + 食指捏持木棒右端） ----------
  // 腕与小臂
  poly(((860, 390), (860, 520), (720, 520), (668, 470), (705, 410)), fill: skin, s: (paint: skin-d, thickness: 1.4pt))
  // 手背与手掌
  poly(((690, 300), (760, 290), (800, 360), (760, 450), (690, 470), (650, 410), (655, 340)), fill: skin, s: (paint: skin-d, thickness: 1.4pt))
  // 食指（伸向木棒右端上方）
  draw.line(P(640, 262), P(690, 245), P(720, 270), P(690, 315), P(650, 320), close: true, fill: skin, stroke: (paint: skin-d, thickness: 1.4pt))
  // 拇指（下方捏住木棒）
  draw.line(P(640, 360), P(700, 345), P(720, 390), P(690, 430), P(640, 420), close: true, fill: skin, stroke: (paint: skin-d, thickness: 1.4pt))
  // 指尖
  draw.circle(P(642, 300), radius: 16 * u, fill: skin, stroke: (paint: skin-d, thickness: 1.2pt))
  draw.circle(P(638, 398), radius: 17 * u, fill: skin, stroke: (paint: skin-d, thickness: 1.2pt))
  // 指节与手背阴影纹理
  draw.catmull(P(676, 340), P(710, 355), P(735, 340), P(750, 315), stroke: (paint: skin-d, thickness: 1.4pt))
  draw.catmull(P(700, 400), P(740, 390), P(768, 360), stroke: (paint: skin-d, thickness: 1.4pt))
  draw.catmull(P(745, 440), P(780, 430), P(828, 470), stroke: (paint: skin-d, thickness: 1.4pt))
  // 指甲小弧线
  draw.arc(P(650, 296), start: 20deg, stop: 160deg, radius: 9 * u, stroke: (paint: rgb("#b67c58"), thickness: 1pt))
})
