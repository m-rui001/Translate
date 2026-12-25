// =====================================================================
// 图 ch14_cage —— 良好鸟笼的特征：圆顶鸟笼、栖木、食盆、垫纸与 6 条要点
// 原图：ch14_cage.png（1000 × 1000 px）
// =====================================================================
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 1000
#let P(x, y) = (x * u, -y * u)

// 配色
#let maroon = rgb("#8a0b2c")
#let maroon-dark = rgb("#6e0822")
#let label-col = rgb("#7a0f22")
#let yellow = rgb("#f5c518")
#let arrow-y = rgb("#f2c63a")
#let grey-person = rgb("#9a9a9a")
#let grey-floor = rgb("#e9e9e9")
#let perch-brown = rgb("#9a6a3a")
#let feather-y = rgb("#f5c518")
#let feather-o = rgb("#f59a1a")

// 黄色箭头折线
#let yarrow(pts) = draw.line(..pts.map(p => P(..p)), mark: (end: ">", fill: arrow-y, scale: 2.4), stroke: (paint: arrow-y, thickness: 2.4pt))
// 多行标注
#let lab(x, y, lines, anchor: "west", size: 9.4pt) = {
  let c = [#lines.at(0)]
  for l in lines.slice(1) { c = [#c#linebreak()#l] }
  draw.content(P(x, y), anchor: anchor, text(size: size, weight: "bold", fill: label-col)[#c])
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1000, 1000), fill: white, stroke: none)

  // ============ 标题 ============
  draw.content(P(508, 86), anchor: "center", text(size: 15pt, weight: "bold", fill: label-col)[良好鸟笼的特征])

  // ============ 左侧灰色人物剪影（坐在书桌前） ============
  // 椅背与椅腿
  draw.line(P(122, 440), P(90, 640), stroke: (paint: grey-person, thickness: 4.0pt))
  draw.catmull(P(150, 450), P(210, 470), P(215, 500), P(160, 500), close: true, fill: grey-person, stroke: none)
  draw.line(P(158, 500), P(158, 640), stroke: (paint: grey-person, thickness: 4.0pt))
  draw.line(P(185, 500), P(208, 640), stroke: (paint: grey-person, thickness: 4.0pt))
  // 躯干
  draw.catmull(P(140, 340), P(176, 305), P(205, 340), P(235, 400), P(250, 455), P(210, 470), P(150, 460), P(126, 410), close: true, fill: grey-person, stroke: none)
  // 头
  draw.circle(P(166, 296), radius: 27 * u, fill: grey-person, stroke: none)
  draw.catmull(P(140, 288), P(148, 262), P(182, 258), P(196, 280), P(176, 272), P(152, 288), close: true, fill: grey-person, stroke: none)
  // 手臂伸向桌面
  draw.line(P(210, 390), P(270, 400), P(300, 390), stroke: (paint: grey-person, thickness: 17pt))
  // 腿
  draw.line(P(188, 452), P(260, 470), P(292, 560), stroke: (paint: grey-person, thickness: 22pt))
  draw.line(P(232, 470), P(304, 500), P(330, 600), stroke: (paint: grey-person, thickness: 20pt))
  // 书桌
  draw.line(P(88, 408), P(362, 412), stroke: (paint: grey-person, thickness: 4.0pt))
  draw.line(P(90, 410), P(90, 650), stroke: (paint: grey-person, thickness: 4.0pt))
  draw.line(P(360, 412), P(360, 650), stroke: (paint: grey-person, thickness: 4.0pt))
  // 桌面上的笔记本电脑（打开的斜面）
  draw.line(P(278, 344), P(320, 344), P(330, 398), P(288, 398), close: true, fill: grey-person, stroke: none)
  // 桌上小物
  draw.rect(P(334, 386), P(352, 404), fill: grey-person, stroke: none)

  // ============ 地面椭圆阴影 ============
  draw.circle(P(525, 710), radius: 255 * u, fill: grey-floor, stroke: none)

  // ============ 鸟笼（酒红金属丝圆顶笼） ============
  // 底部椭圆（笼底）
  draw.line(P(362, 700), P(372, 724), P(496, 738), P(622, 724), P(632, 700), stroke: (paint: maroon, thickness: 6.5pt))
  draw.line(P(365, 690), P(496, 708), P(628, 690), stroke: (paint: maroon, thickness: 5.0pt))
  // 半圆底环（底部开口内部）
  draw.catmull(P(398, 690), P(430, 668), P(496, 660), P(562, 668), P(594, 690), stroke: (paint: maroon, thickness: 4.0pt))
  // 主竖杆：圆顶轮廓（左、右）+ 中间弧形竖杆
  draw.catmull(P(363, 690), P(360, 590), P(362, 490), P(388, 398), P(440, 330), P(496, 300), stroke: (paint: maroon, thickness: 9.0pt))
  draw.catmull(P(629, 690), P(632, 590), P(630, 490), P(604, 398), P(552, 330), P(496, 300), stroke: (paint: maroon, thickness: 9.0pt))
  // 内部竖杆（按圆顶曲线分布）
  for dx in (-96, -72, -48, -24, 0, 24, 48, 72, 96) {
    let xb = 496 + dx
    let f = 1 - (dx / 133) * (dx / 133)
    let ytop = 470 - 170 * calc.sqrt(calc.max(f, 0.001))
    draw.catmull(
      P(xb - dx * 0.16, ytop + 30), P(xb, ytop), P(xb + dx * 0.05, ytop + 90), P(xb + dx * 0.02, 600), P(xb, 700),
      stroke: (paint: maroon, thickness: 5.2pt),
    )
  }
  // 中部水平环
  draw.catmull(P(363, 502), P(496, 492), P(629, 502), stroke: (paint: maroon, thickness: 5.0pt))

  // 食盆（左侧，黄色）
  draw.catmull(P(382, 508), P(418, 508), P(420, 560), P(408, 576), P(392, 576), P(380, 560), close: true, fill: yellow, stroke: none)
  draw.catmull(P(382, 508), P(400, 500), P(418, 508), P(410, 520), P(390, 520), close: true, fill: rgb("#f7d76a"), stroke: none)

  // 栖木（棕色横杆）
  draw.rect(P(455, 500), P(648, 516), radius: 7 * u, fill: perch-brown, stroke: none)
  draw.rect(P(455, 500), P(648, 505), radius: 2 * u, fill: rgb("#b5834e"), stroke: none)

  // 黄色小鸟（栖于栖木）
  // 尾羽
  draw.catmull(P(585, 480), P(614, 512), P(602, 518), P(574, 492), close: true, fill: feather-o, stroke: none)
  // 身体
  draw.catmull(P(548, 446), P(566, 440), P(584, 456), P(590, 486), P(576, 508), P(556, 506), P(536, 484), P(536, 462), close: true, fill: feather-y, stroke: none)
  // 头
  draw.circle(P(548, 444), radius: 16 * u, fill: feather-y, stroke: none)
  // 眼
  draw.circle(P(542, 440), radius: 4.2 * u, fill: rgb("#1a1a1a"), stroke: none)
  // 喙
  draw.line(P(532, 442), P(516, 448), P(532, 454), close: true, fill: rgb("#e07a20"), stroke: none)
  // 翅（橙）
  draw.catmull(P(560, 462), P(582, 470), P(592, 492), P(578, 494), P(562, 480), close: true, fill: feather-o, stroke: none)
  // 腿
  draw.line(P(552, 506), P(552, 500), stroke: (paint: rgb("#c06020"), thickness: 2.0pt))
  draw.line(P(564, 508), P(564, 500), stroke: (paint: rgb("#c06020"), thickness: 2.0pt))

  // ============ 标注与黄色箭头 ============
  lab(230, 188, ("避开直射阳光和", "穿堂风,但靠近主人"))
  yarrow(((280, 252), (155, 280), (155, 520), (222, 552)))

  lab(636, 188, ("足够大,让鸟", "自由活动"))
  yarrow(((632, 212), (756, 212), (756, 350), (642, 350)))

  lab(710, 398, ("栖木大小与", "鸟脚相配"))
  yarrow(((834, 480), (834, 500), (654, 500)))

  lab(696, 628, ("栅栏间距足够窄,", "防止鸟头卡住"))
  yarrow(((808, 622), (808, 590), (640, 590)))

  lab(76, 694, ("食盆便于取放、", "清洁和添加"))
  yarrow(((200, 684), (200, 555), (378, 555)))

  lab(400, 848, ("笼底铺垫报纸",))
  yarrow(((492, 842), (492, 744)))
})
