// =====================================================================
// 图 1.32 —— (a) 成骨/造血相关骨骼（肩胛骨、骨盆髂骨、股骨头）；
//             (b) 股骨横断面照片的矢量示意（红骨髓 / 黄骨髓）
// 原图：1.32.jpg（936×408）
// 说明：(b) 为实物标本照片的矢量示意近似（保留红/黄骨髓与皮质骨比例关系）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 408
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.6pt, lang: "zh")

#let bone = rgb("#e8dcc8")
#let bone-d = rgb("#8a7a5e")
#let bone-sh = rgb("#cfc0a0")

// 骨骼段（圆角矩形带描边）
#let bone-seg(cx, cy, w, h, ang, fill: bone) = {
  let a = ang / 1rad
  let rp(x, y) = (cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a))
  let pts = ((-w / 2, -h / 2), (w / 2, -h / 2), (w / 2, h / 2), (-w / 2, h / 2)).map(p => rp(p.at(0), p.at(1)))
  pl(pts, fill: fill, stroke: st(bone-d, 1.3pt), close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 左侧骨骼示意 =================
  // --- 左上小图：胸廓 + 肩胛骨 + 肱骨（正面观）---
  // 脊柱左侧肋骨（数条弯弧）
  for i in range(7) {
    let y = 12 + i * 13
    curve(((14, y), (34, y + 6), (58, y + 8), (76, y + 2)), stroke: st(bone-d, 3.2pt))
    curve(((14, y), (34, y + 6), (58, y + 8), (76, y + 2)), stroke: st(bone, 1.8pt))
  }
  // 脊柱中轴（小方块）
  for i in range(8) {
    bone-seg(8, 14 + i * 13, 12, 12, 0deg)
  }
  // 锁骨（横向弯骨）
  curve(((20, 10), (56, 4), (96, 6), (120, 12)), stroke: st(bone-d, 7pt))
  curve(((20, 10), (56, 4), (96, 6), (120, 12)), stroke: st(bone, 5pt))
  // 肩胛骨（三角形扁骨）
  curve(((94, 14), (128, 10), (152, 16), (150, 52), (138, 86), (128, 100), (118, 74), (102, 48), (92, 30)),
        fill: bone, stroke: st(bone-d, 1.4pt), close: true)
  // 肩胛冈
  curve(((96, 26), (120, 28), (148, 24)), stroke: st(bone-d, 2.2pt))
  // 肱骨头与骨干
  circle(156, 16, 12, fill: bone, stroke: st(bone-d, 1.4pt))
  bone-seg(162, 66, 20, 96, -3deg)
  // 肩胛骨标注
  txt(42, 122, [肩胛骨], size: 8.8pt)
  draw.line(P(88, 112), P(128, 82), stroke: st(ink, 1.2pt))

  // --- 右侧大图：半骨盆 + 股骨（前面观）---
  // 骨盆（髂骨 + 坐骨/耻骨环）
  let pelvis = ((248, 44), (270, 26), (304, 22), (334, 34), (356, 62), (362, 96), (350, 132),
                (334, 166), (322, 190), (300, 206), (278, 196), (268, 172), (276, 146),
                (262, 124), (256, 96), (258, 70))
  curve(pelvis, fill: bone, stroke: st(bone-d, 1.5pt), close: true)
  // 髋臼与闭孔（深色椭圆孔）
  let hole = range(24).map(i => {
    let t = i / 24 * 2 * calc.pi
    (292 + 15 * calc.cos(t), 152 + 20 * calc.sin(t))
  })
  curve(hole, fill: white, stroke: st(bone-d, 1.4pt), close: true)
  circle(300, 114, 19, fill: bone, stroke: st(bone-d, 1.5pt))
  // 股骨头（球）与股骨颈
  circle(314, 100, 17, fill: bone, stroke: st(bone-d, 1.5pt))
  bone-seg(330, 96, 26, 20, -18deg)
  // 股骨大转子与骨干
  circle(348, 78, 11, fill: bone, stroke: st(bone-d, 1.4pt))
  bone-seg(322, 214, 22, 160, 2deg)
  // 股骨远端髁
  curve(((296, 292), (308, 282), (334, 282), (344, 294), (338, 310), (316, 314), (298, 308)),
        fill: bone, stroke: st(bone-d, 1.5pt), close: true)
  // 标注
  txt(392, 42, [髂骨], size: 8.8pt)
  draw.line(P(386, 44), P(346, 74), stroke: st(ink, 1.2pt))
  txt(392, 100, [股骨头], size: 8.8pt)
  draw.line(P(386, 104), P(332, 100), stroke: st(ink, 1.2pt))
  txt(300, 346, [(a)], size: 9.2pt)

  // ================= (b) 股骨横断面（示意）=================
  // 手术巾背景（青绿色）
  rect(460, 28, 932, 384, fill: rgb("#4a9a98"), stroke: none)
  // 阴影与骨外轮廓（红褐色圆环）
  circle(706, 212, 154, fill: rgb("#b84a4a"), stroke: st(rgb("#8a2a2a"), 2pt))
  circle(706, 212, 146, fill: rgb("#d87676"), stroke: none)
  // 皮质骨环（浅粉白）
  circle(706, 212, 130, fill: rgb("#f0b0b0"), stroke: st(rgb("#c86a6a"), 1.6pt))
  circle(706, 212, 118, fill: rgb("#d85858"), stroke: none)
  // 红骨髓（海绵状红点纹理）
  circle(706, 212, 114, fill: rgb("#c84a4a"), stroke: none)
  for i in range(240) {
    let a = i * 2.39996
    let rr = 108 * calc.sqrt(calc.rem(i * 0.618, 1.0))
    let x = 706 + rr * calc.cos(a) * 0.96
    let y = 212 + rr * calc.sin(a) * 0.92
    let r = 2.6 + 2.2 * calc.rem(i * 0.37, 1.0)
    circle(x, y, r, fill: if calc.rem(i, 3) == 0 { rgb("#f0a090") } else { rgb("#a83a3a") }, stroke: none)
  }
  // 黄骨髓（中央偏下淡黄区）
  let yellow = range(28).map(i => {
    let t = i / 28 * 2 * calc.pi
    let r = 1 + 0.08 * calc.sin(3 * t)
    (700 + 46 * r * calc.cos(t), 216 + 38 * r * calc.sin(t))
  })
  curve(yellow, fill: rgb("#e8c060"), stroke: st(rgb("#c89830"), 1.4pt), close: true)
  for i in range(22) {
    let a = i * 2.4
    circle(700 + 30 * calc.cos(a) * calc.rem(i * 0.7, 1.0), 216 + 24 * calc.sin(a) * calc.rem(i * 0.5, 1.0), 4,
           fill: rgb("#f4d890"), stroke: none)
  }

  // 右侧括号与标注（红骨髓 / 黄骨髓）
  draw.line(P(744, 126), P(772, 126), P(772, 196), P(744, 196), stroke: st(ink, 1.6pt))
  draw.line(P(772, 160), P(784, 160), stroke: st(ink, 1.6pt))
  draw.line(P(744, 198), P(772, 198), P(772, 292), P(744, 292), stroke: st(ink, 1.6pt))
  draw.line(P(772, 244), P(784, 244), stroke: st(ink, 1.6pt))
  txt(790, 132, [红骨髓], size: 8.8pt, anchor: "west")
  txt(790, 222, [黄骨髓], size: 8.8pt, anchor: "west")

  // 比例尺（1 cm）
  draw.line(P(786, 356), P(846, 356), stroke: st(ink, 2pt))
  draw.line(P(786, 350), P(786, 362), stroke: st(ink, 2pt))
  draw.line(P(846, 350), P(846, 362), stroke: st(ink, 2pt))
  txt(816, 376, [1 cm], size: 8.6pt)
  txt(706, 398, [(b)], size: 9.2pt)
})
