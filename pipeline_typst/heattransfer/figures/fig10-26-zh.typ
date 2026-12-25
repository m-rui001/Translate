// =====================================================================
// 图 10.26 —— 地球大气层的能量平衡（太阳辐射的去向）
// 原图：figures/fig10-26-zh.png（1527×1340）
// 说明：到达大气层外的太阳辐射：30% 反射回太空、23% 被大气吸收、
//       47% 到达地表；地表再通过净辐射、蒸发与显热向大气传递热量。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1527
#let H = 1340
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.6pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 右上：地球/大气圆与三分扇区 =================
  let cx = 1190.0
  let cy = 475.0
  let R = 390.0
  // 外圆（左半部分被引线打断处稍留缺口）
  draw.arc(P(cx, cy), start: 80deg, stop: 360deg, radius: R * u, stroke: st(ink, 4.0pt))
  // 水平分界线与斜线（分扇区）
  draw.line(P(cx, cy - R), P(cx, 200), stroke: st(ink, 4.0pt))
  draw.line(P(cx + 60, cy - 20), P(1190 + 300, 700), stroke: st(ink, 4.0pt))
  draw.line(P(cx - 40, cy + 30), P(1100, 950), stroke: st(ink, 4.0pt))

  // 扇区内文字
  txt(1190, 330, [30% 被反射回太空], size: 8.2pt)
  txt(1090, 470, [47% 以直接和漫射辐射], size: 8.2pt)
  txt(1090, 520, [到达地球], size: 8.2pt)
  txt(1230, 750, [23% 被大气吸收], size: 9.4pt)

  // ================= 入射太阳辐射（左上弧线箭头） =================
  // 大弧线从左侧指向圆顶部
  curve(((820, 330), (860, 180), (1000, 70), (1180, 50)), stroke: st(ink, 3.4pt))
  arr((1160, 55), (1210, 65), t: 3.4pt, scale: 1.0)
  // 顶部向下竖线（进入圆）
  draw.line(P(1210, 30), P(1210, 200), stroke: st(ink, 3.6pt))

  // 指向 47% 的箭头与文字
  arr((1050, 790), (1130, 730), t: 2.6pt, scale: 0.8)
  txt(360, 805, [47% 到达地表], size: 16pt)

  // 圆下方说明
  txt(1040, 950, [从太阳到达大气层外的辐射], size: 13pt)

  // ================= 左下：地表与大气的热量交换 =================
  // 大弧线（地表）
  curve(((40, 960), (150, 1050), (160, 1200), (220, 1300), (350, 1330), (460, 1300), (520, 1230)),
    stroke: st(ink, 3.8pt))
  // 地表竖直短柱
  draw.line(P(335, 1200), P(335, 1325), stroke: st(ink, 3.4pt))
  // 标注
  txt(95, 1180, [地表净辐射], size: 8.4pt)
  txt(400, 1110, [蒸发], size: 11pt)
  txt(30, 760, [向大气的显热传递], size: 8.4pt)
})
