// =====================================================================
// 图 10.7 —— 封闭腔内的角系数求和规则：物体 1 的辐射被 1、2、3、4 接收
// 原图：figures/fig10-07-zh.png（1221×688）
// 说明：1 = F1-1 + F1-2 + F1-3 + F1-4。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1221
#let H = 688
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.6pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 外部包围腔体（2、3、4） =================
  // 上边与右边、下边
  draw.line(P(360, 52), P(672, 52), stroke: st(ink, 2.4pt))
  draw.line(P(672, 52), P(672, 615), stroke: st(ink, 2.4pt))
  draw.line(P(360, 615), P(672, 615), stroke: st(ink, 2.4pt))
  // 左侧大弧（面 2）
  let arc = ()
  for i in range(0, 40) {
    let a = 90deg + i * 180deg / 39
    arc.push((360 + 264 * calc.cos(a), 334 + 264 * calc.sin(a)))
  }
  pl(arc, stroke: st(ink, 2.4pt))
  // 右端开口小段（与弧连接）
  pl(((672, 52), (672, 615)), stroke: st(ink, 2.4pt))

  // 表面编号
  txt(55, 425, [2], size: 11pt)
  txt(470, 660, [3], size: 11pt)
  txt(700, 390, [4], size: 11pt)

  // ================= 内部物体 1（带斜线的肾形截面） =================
  let body = ((355, 170), (290, 190), (235, 245), (190, 320), (168, 400), (190, 470),
    (260, 520), (345, 535), (430, 520), (490, 480), (520, 420), (510, 360), (470, 330),
    (430, 345), (400, 395), (370, 435), (330, 440), (295, 405), (280, 350), (300, 290),
    (345, 245), (375, 215))
  curve(body, stroke: st(ink, 2.4pt), close: true)
  // 内部斜线填充
  for i in range(0, 26) {
    let off = i * 15
    let pts = ()
    for j in range(0, 120) {
      let x = 150 + off * 0.5 + j * 6
      let y = 180 + off - j * 2.2
      // 简化：逐点判断是否在肾形内部（用包围盒与若干排除区近似）
      let inside = x > 170 and x < 520 and y > 170 and y < 535
      // 排除右上凹口
      if x > 330 and x < 470 and y < 330 { inside = false }
      if x > 290 and x < 360 and y > 430 { inside = false }
      if inside { pts.push((x, y)) }
    }
    if pts.len() >= 2 { pl(pts, stroke: st(ink, 0.6pt)) }
  }
  txt(255, 490, [1], size: 9pt)

  // ================= 角系数求和公式 =================
  txt(780, 530, [$1 = F_(1-1) + F_(1-2) + F_(1-3) + F_(1-4)$], size: 9pt)
})
