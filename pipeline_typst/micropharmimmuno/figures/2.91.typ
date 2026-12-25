// 图 2.91 —— 病原体排出门户（中文重绘）
// 左：女性人体；右：男性人体；红点标出各类排出门户，两侧为中文标注
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1120
#let H = 700
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#263845")
#let slate = rgb("#6f8494")
#let skin = rgb("#f2d6c3")
#let skin-d = rgb("#b98d75")
#let skin-sh = rgb("#e5c3ad")
#let hair = rgb("#4a4038")
#let red = rgb("#d94a3a")
#let red-d = rgb("#9a2e22")
#let red-l = rgb("#ffd9d2")

#let smooth(pts, close: false, fill: none, stroke: none) = {
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), close: close, fill: fill, stroke: stroke)
}
#let leader(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: slate.transparentize(10%), thickness: 0.9pt))
}
#let mark(x, y) = {
  draw.circle(P(x, y), radius: 4.6 * u, fill: red, stroke: (paint: red-d, thickness: 1pt))
  draw.circle(P(x, y), radius: 1.7 * u, fill: red-l, stroke: none)
}
#let label-l(x, y, term, detail) = {
  draw.content(P(x, y - 8), anchor: "east", text(size: 9.8pt, weight: "bold", fill: ink)[#term])
  draw.content(P(x, y + 11), anchor: "east", text(size: 8.4pt, fill: slate)[#detail])
}
#let label-r(x, y, term, detail) = {
  draw.content(P(x, y - 8), anchor: "west", text(size: 9.8pt, weight: "bold", fill: ink)[#term])
  draw.content(P(x, y + 11), anchor: "west", text(size: 8.4pt, fill: slate)[#detail])
}

// 手臂 / 腿部：先描边再覆盖肤色
#let limb(pts, t: 11pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: skin-d, thickness: t + 2.4pt, cap: "round", join: "round"))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: skin, thickness: t, cap: "round", join: "round"))
}

#let female(cx) = {
  // 后发
  smooth(((cx - 38, 96), (cx - 43, 128), (cx - 40, 162), (cx - 24, 170), (cx + 24, 170), (cx + 40, 162),
          (cx + 43, 128), (cx + 38, 96), (cx + 27, 80), (cx, 74), (cx - 27, 80)),
    close: true, fill: hair, stroke: none)
  // 颈部
  draw.rect(P(cx - 11, 150), P(cx + 11, 182), fill: skin, stroke: (paint: skin-d, thickness: 1.4pt))
  // 手臂
  limb(((cx - 44, 196), (cx - 54, 300), (cx - 56, 392)), t: 10pt)
  limb(((cx + 44, 196), (cx + 54, 300), (cx + 56, 392)), t: 10pt)
  draw.circle(P(cx - 56, 400), radius: 8.5 * u, fill: skin, stroke: (paint: skin-d, thickness: 1.2pt))
  draw.circle(P(cx + 56, 400), radius: 8.5 * u, fill: skin, stroke: (paint: skin-d, thickness: 1.2pt))
  // 双腿
  limb(((cx - 18, 392), (cx - 21, 505), (cx - 20, 618)), t: 16pt)
  limb(((cx + 18, 392), (cx + 21, 505), (cx + 20, 618)), t: 16pt)
  // 足
  smooth(((cx - 29, 624), (cx - 40, 634), (cx - 22, 640), (cx - 8, 630)), close: true, fill: skin, stroke: (paint: skin-d, thickness: 1.2pt))
  smooth(((cx + 29, 624), (cx + 40, 634), (cx + 22, 640), (cx + 8, 630)), close: true, fill: skin, stroke: (paint: skin-d, thickness: 1.2pt))
  // 躯干
  smooth(((cx - 28, 174), (cx - 46, 190), (cx - 50, 226), (cx - 44, 268), (cx - 38, 306), (cx - 42, 344),
          (cx - 47, 372), (cx - 35, 398), (cx + 35, 398), (cx + 47, 372), (cx + 42, 344), (cx + 38, 306),
          (cx + 44, 268), (cx + 50, 226), (cx + 46, 190), (cx + 28, 174)),
    close: true, fill: skin, stroke: (paint: skin-d, thickness: 1.6pt))
  // 乳腺轮廓
  smooth(((cx - 38, 222), (cx - 43, 242), (cx - 35, 260), (cx - 22, 263), (cx - 10, 250)), stroke: (paint: skin-d.transparentize(20%), thickness: 1.2pt))
  smooth(((cx + 38, 222), (cx + 43, 242), (cx + 35, 260), (cx + 22, 263), (cx + 10, 250)), stroke: (paint: skin-d.transparentize(20%), thickness: 1.2pt))
  // 头与刘海
  draw.circle(P(cx, 124), radius: 32 * u, fill: skin, stroke: (paint: skin-d, thickness: 1.6pt))
  smooth(((cx - 33, 116), (cx - 28, 94), (cx - 10, 84), (cx + 12, 85), (cx + 29, 98), (cx + 33, 118),
          (cx + 22, 104), (cx + 6, 98), (cx - 12, 100), (cx - 26, 108)), close: true, fill: hair, stroke: none)
}

#let male(cx) = {
  // 颈部
  draw.rect(P(cx - 13, 148), P(cx + 13, 184), fill: skin, stroke: (paint: skin-d, thickness: 1.4pt))
  // 手臂
  limb(((cx - 52, 192), (cx - 62, 300), (cx - 64, 396)), t: 11.5pt)
  limb(((cx + 52, 192), (cx + 62, 300), (cx + 64, 396)), t: 11.5pt)
  draw.circle(P(cx - 64, 404), radius: 9 * u, fill: skin, stroke: (paint: skin-d, thickness: 1.2pt))
  draw.circle(P(cx + 64, 404), radius: 9 * u, fill: skin, stroke: (paint: skin-d, thickness: 1.2pt))
  // 双腿
  limb(((cx - 21, 392), (cx - 24, 505), (cx - 23, 618)), t: 18pt)
  limb(((cx + 21, 392), (cx + 24, 505), (cx + 23, 618)), t: 18pt)
  // 足
  smooth(((cx - 33, 624), (cx - 45, 634), (cx - 26, 640), (cx - 11, 630)), close: true, fill: skin, stroke: (paint: skin-d, thickness: 1.2pt))
  smooth(((cx + 33, 624), (cx + 45, 634), (cx + 26, 640), (cx + 11, 630)), close: true, fill: skin, stroke: (paint: skin-d, thickness: 1.2pt))
  // 躯干
  smooth(((cx - 32, 174), (cx - 56, 188), (cx - 60, 226), (cx - 52, 272), (cx - 46, 312), (cx - 44, 362),
          (cx - 38, 392), (cx + 38, 392), (cx + 44, 362), (cx + 46, 312), (cx + 52, 272), (cx + 60, 226),
          (cx + 56, 188), (cx + 32, 174)),
    close: true, fill: skin, stroke: (paint: skin-d, thickness: 1.6pt))
  // 胸部与腹部简线
  smooth(((cx - 44, 226), (cx - 26, 236), (cx - 8, 230)), stroke: (paint: skin-d.transparentize(20%), thickness: 1.2pt))
  smooth(((cx + 44, 226), (cx + 26, 236), (cx + 8, 230)), stroke: (paint: skin-d.transparentize(20%), thickness: 1.2pt))
  draw.line(P(cx, 238), P(cx, 300), stroke: (paint: skin-d.transparentize(35%), thickness: 1pt))
  // 头与短发
  draw.circle(P(cx, 120), radius: 33 * u, fill: skin, stroke: (paint: skin-d, thickness: 1.6pt))
  smooth(((cx - 34, 112), (cx - 31, 88), (cx - 12, 78), (cx + 12, 78), (cx + 31, 88), (cx + 34, 112),
          (cx + 20, 98), (cx, 94), (cx - 20, 98)), close: true, fill: hair, stroke: none)
}

// 注射器小图标 + 针头接触点
#let syringe(x, y) = {
  // 针头指向左侧手臂
  draw.line(P(x, y), P(x + 34, y), stroke: (paint: rgb("#7c8b95"), thickness: 2pt))
  draw.line(P(x - 1, y), P(x, y), stroke: (paint: red, thickness: 3pt))
  draw.rect(P(x + 34, y - 8), P(x + 78, y + 8), radius: 0.05, fill: rgb("#e8f1f7"), stroke: (paint: rgb("#6f8a9e"), thickness: 1.6pt))
  draw.rect(P(x + 78, y - 10), P(x + 86, y + 10), radius: 0.04, fill: rgb("#9db8c9"), stroke: (paint: rgb("#5f7b8f"), thickness: 1.2pt))
  draw.line(P(x + 86, y), P(x + 100, y), stroke: (paint: rgb("#6f8a9e"), thickness: 2.2pt))
  draw.line(P(x + 100, y - 9), P(x + 100, y + 9), stroke: (paint: rgb("#6f8a9e"), thickness: 2.4pt))
  // 针筒内淡蓝药液
  draw.rect(P(x + 44, y - 5), P(x + 70, y + 5), radius: 0.03, fill: rgb("#cfe4f1"), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 中央分隔线
  draw.line(P(545, 28), P(545, 676), stroke: (paint: rgb("#e3ebf0"), thickness: 1.2pt))

  female(315)
  male(735)

  // ================= 女性排出门户红点 =================
  mark(300, 121)   // 眼
  mark(295, 244)   // 乳腺
  mark(315, 330)   // 胎盘
  mark(315, 380)   // 尿道
  mark(315, 396)   // 阴道
  mark(262, 462)   // 皮肤（前臂）

  // ================= 男性排出门户红点 =================
  mark(741, 130)   // 鼻
  mark(741, 145)   // 口
  mark(766, 121)   // 耳
  mark(799, 290)   // 注射针头刺入点
  mark(807, 342)   // 破损皮肤
  mark(735, 380)   // 尿道
  mark(753, 412)   // 肛门
  mark(759, 505)   // 昆虫叮咬

  // 注射器
  syringe(804, 290)

  // ================= 左侧标注 =================
  label-l(205, 110, [眼], [（泪液）])
  leader(211, 118, 296, 122)
  label-l(205, 240, [乳腺], [（乳汁、分泌物）])
  leader(211, 244, 290, 245)
  label-l(205, 330, [胎盘], [（传给胎儿）])
  leader(211, 332, 311, 331)
  label-l(205, 382, [尿道], [（尿液）])
  leader(211, 382, 311, 381)
  label-l(205, 440, [阴道], [（分泌物、血液）])
  leader(211, 435, 311, 399)
  label-l(205, 525, [皮肤], [（皮屑）])
  leader(211, 518, 262, 464)

  // ================= 右侧标注 =================
  label-r(915, 92, [鼻], [（分泌物）])
  leader(912, 98, 746, 129)
  label-r(915, 145, [口], [（唾液、痰）])
  leader(912, 148, 746, 146)
  label-r(915, 198, [耳], [（耳垢）])
  leader(912, 193, 769, 123)
  label-r(915, 262, [注射针头], [（血液）])
  leader(912, 266, 854, 289)
  label-r(915, 330, [破损皮肤], [（血液）])
  leader(912, 330, 812, 341)
  label-r(915, 392, [尿道], [（尿液、精液、分泌物）])
  leader(912, 389, 739, 381)
  label-r(915, 462, [肛门], [（粪便）])
  leader(912, 458, 757, 414)
  label-r(915, 525, [昆虫叮咬], [（节肢动物叮咬）])
  leader(912, 522, 763, 507)
})
