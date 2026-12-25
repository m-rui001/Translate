// =====================================================================
// 图 2.88 —— 病原体侵入门户（portals of entry）：女性与男性人体示意
// 原图：2.88.png（720×596）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 760
#let H = 596
#let k = kit(W, H, wcm: 13.8)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 13.8cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt, lang: "zh")

#let skin = rgb("#f0d0b8")
#let skin-d = rgb("#c8a088")
#let skin-l = rgb("#fae4d4")
#let hair = rgb("#6e5638")
#let hair-d = rgb("#4a3a24")
#let red = rgb("#d84030")

// 女性身体（面朝左，中心 x）
#let female(cx: 200) = {
  // 头发（棕，带马尾）
  curve(((cx - 26, 26), (cx - 8, 8), (cx + 24, 10), (cx + 34, 40), (cx + 44, 72), (cx + 34, 88), (cx + 22, 66), (cx + 18, 40), (cx - 4, 26)),
        fill: hair, stroke: st(hair-d, 1.4pt), close: true)
  // 头
  circle(cx - 16, 50, 24, fill: skin, stroke: st(skin-d, 1.4pt))
  // 侧脸轮廓（鼻）
  curve(((cx - 38, 46), (cx - 44, 52), (cx - 39, 58)), stroke: st(skin-d, 1.4pt))
  // 颈与躯干
  pl(((cx - 20, 74), (cx - 26, 90), (cx - 48, 102), (cx - 52, 150), (cx - 42, 190), (cx - 34, 236),
      (cx - 2, 236), (cx + 6, 190), (cx + 16, 150), (cx + 12, 102), (cx - 10, 90), (cx - 8, 74)),
     fill: skin, stroke: st(skin-d, 1.4pt), close: true)
  // 胸部
  circle(cx - 30, 130, 16, fill: skin-l, stroke: st(skin-d, 1.2pt))
  circle(cx - 2, 134, 16, fill: skin-l, stroke: st(skin-d, 1.2pt))
  // 左臂（观者左，伸向外下）
  draw.line(P(cx - 48, 108), P(cx - 84, 158), P(cx - 118, 196), stroke: (paint: skin, thickness: 15 * k.u * 1cm, cap: "round", join: "round"))
  // 左手
  pl(((cx - 118, 196), (cx - 134, 208), (cx - 142, 226), (cx - 134, 232), (cx - 124, 222), (cx - 114, 212)),
     fill: skin, stroke: st(skin-d, 1.2pt), close: true)
  // 右臂（叉腰）
  draw.line(P(cx + 12, 108), P(cx + 40, 152), P(cx + 30, 192), stroke: (paint: skin, thickness: 15 * k.u * 1cm, cap: "round", join: "round"))
  // 双腿
  draw.line(P(cx - 22, 236), P(cx - 26, 340), P(cx - 26, 440), P(cx - 24, 548), stroke: (paint: skin, thickness: 26 * k.u * 1cm, cap: "round", join: "round"))
  draw.line(P(cx + 2, 236), P(cx + 4, 340), P(cx + 6, 440), P(cx + 6, 548), stroke: (paint: skin, thickness: 26 * k.u * 1cm, cap: "round", join: "round"))
  // 双脚
  pl(((cx - 36, 556), (cx - 46, 574), (cx - 20, 580), (cx - 10, 566)), fill: skin, stroke: st(skin-d, 1.2pt), close: true)
  pl(((cx - 4, 556), (cx - 8, 574), (cx + 16, 578), (cx + 22, 564)), fill: skin, stroke: st(skin-d, 1.2pt), close: true)
}
// 男性身体（面朝左）
#let male(cx: 520) = {
  // 头发
  curve(((cx - 26, 26), (cx - 10, 8), (cx + 20, 8), (cx + 32, 30), (cx + 26, 50), (cx + 6, 32), (cx - 16, 30)),
        fill: hair, stroke: st(hair-d, 1.4pt), close: true)
  // 头
  circle(cx - 10, 46, 24, fill: skin, stroke: st(skin-d, 1.4pt))
  curve(((cx - 32, 42), (cx - 38, 48), (cx - 33, 54)), stroke: st(skin-d, 1.4pt))
  // 颈与躯干（更宽）
  pl(((cx - 16, 70), (cx - 20, 86), (cx - 54, 100), (cx - 58, 160), (cx - 46, 206), (cx - 38, 258),
      (cx + 4, 258), (cx + 10, 206), (cx + 22, 160), (cx + 18, 100), (cx - 4, 86), (cx - 4, 70)),
     fill: skin, stroke: st(skin-d, 1.4pt), close: true)
  // 胸部肌肉线
  draw.line(P(cx - 44, 140), P(cx - 12, 146), P(cx + 14, 138), stroke: st(skin-d, 1pt))
  draw.line(P(cx - 6, 120), P(cx - 6, 168), stroke: st(skin-d, 1pt))
  // 左臂（持物/外伸）
  draw.line(P(cx - 52, 106), P(cx - 88, 154), P(cx - 112, 186), stroke: (paint: skin, thickness: 16 * k.u * 1cm, cap: "round", join: "round"))
  pl(((cx - 112, 186), (cx - 130, 198), (cx - 138, 214), (cx - 128, 220), (cx - 116, 206), (cx - 106, 198)),
     fill: skin, stroke: st(skin-d, 1.2pt), close: true)
  // 右臂（叉腰）
  draw.line(P(cx + 20, 108), P(cx + 48, 152), P(cx + 38, 196), stroke: (paint: skin, thickness: 16 * k.u * 1cm, cap: "round", join: "round"))
  // 双腿
  draw.line(P(cx - 24, 258), P(cx - 30, 360), P(cx - 26, 460), P(cx - 22, 552), stroke: (paint: skin, thickness: 28 * k.u * 1cm, cap: "round", join: "round"))
  draw.line(P(cx + 4, 258), P(cx + 6, 360), P(cx + 8, 460), P(cx + 10, 552), stroke: (paint: skin, thickness: 28 * k.u * 1cm, cap: "round", join: "round"))
  // 双脚
  pl(((cx - 36, 560), (cx - 46, 578), (cx - 16, 584), (cx - 6, 570)), fill: skin, stroke: st(skin-d, 1.2pt), close: true)
  pl(((cx - 2, 560), (cx - 6, 578), (cx + 20, 582), (cx + 26, 568)), fill: skin, stroke: st(skin-d, 1.2pt), close: true)
}
// 虚线矩形
#let dbox(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), P(x0, y0),
  stroke: st(ink, 1.8pt, dash: "dashed"), close: true)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  female(cx: 200)
  male(cx: 520)

  // ---- 侵入门户标记 ----
  let portal(x, y, col: red) = circle(x, y, 4.2, fill: col, stroke: st(rgb("#8a2018"), 0.8pt))
  let leader(ax, ay, bx, by, col: ink, th: 0.9pt) = draw.line(P(ax, ay), P(bx, by), stroke: st(col, th))

  // 骨盆/会阴区域：细虚线框 + 侵入点
  draw.rect(P(158, 238), P(218, 282), stroke: st(luma(130), 1.1pt, dash: "dashed"), fill: none)
  draw.rect(P(494, 258), P(540, 296), stroke: st(luma(130), 1.1pt, dash: "dashed"), fill: none)

  // 女性：眼、鼻、口、耳
  txt(8, 24, [眼（结膜）], size: 8.4pt, anchor: "west")
  leader(102, 30, 171, 44)
  portal(171, 44)
  txt(8, 60, [鼻], size: 8.4pt, anchor: "west")
  leader(32, 61, 157, 52)
  portal(157, 52)
  txt(8, 96, [口], size: 8.4pt, anchor: "west")
  leader(32, 95, 165, 64)
  portal(165, 64)
  txt(258, 34, [耳], size: 8.4pt, anchor: "west")
  leader(254, 40, 220, 49)
  portal(220, 49)

  // 女性：胎盘、尿道、阴道、肛门
  txt(8, 190, [胎盘], size: 8.4pt, anchor: "west")
  txt(8, 207, [（胎儿）], size: 8.4pt, anchor: "west")
  leader(64, 204, 178, 206)
  portal(178, 206, col: rgb("#d87090"))
  txt(8, 274, [尿道], size: 8.4pt, anchor: "west")
  leader(58, 278, 181, 252)
  portal(181, 252)
  txt(8, 318, [阴道], size: 8.4pt, anchor: "west")
  leader(58, 318, 190, 266)
  portal(190, 266)
  txt(270, 258, [肛门], size: 8.4pt, anchor: "west")
  leader(267, 260, 205, 252)
  portal(205, 252)

  // 男性：破损皮肤、针头、昆虫叮咬
  txt(300, 162, [破损皮肤], size: 8.4pt, anchor: "west")
  leader(382, 172, 430, 184)
  portal(430, 184)

  // 注射器针头刺入上臂
  draw.line(P(598, 143), P(622, 127), stroke: st(rgb("#c8d0d8"), 5.5pt))
  draw.line(P(624, 125), P(638, 116), stroke: st(rgb("#8a8a8a"), 2.2pt))
  pl(((583, 152), (588, 146), (600, 155), (595, 161)), fill: rgb("#d84030"), stroke: st(rgb("#8a2018"), 1pt), close: true)
  draw.line(P(578, 155), P(590, 147), stroke: st(rgb("#8a8a8a"), 1.6pt))
  portal(575, 156)
  txt(676, 132, [针头], size: 8.4pt, anchor: "west")
  leader(672, 137, 612, 143)

  txt(660, 392, [昆虫叮咬], size: 8.4pt, anchor: "west")
  leader(654, 398, 532, 382)
  portal(530, 380)

  // 男性：尿道、肛门
  txt(465, 300, [尿道], size: 8.4pt, anchor: "east")
  leader(468, 302, 507, 275)
  portal(507, 275)
  txt(465, 344, [肛门], size: 8.4pt, anchor: "east")
  leader(468, 344, 521, 284)
  portal(521, 284)
})
