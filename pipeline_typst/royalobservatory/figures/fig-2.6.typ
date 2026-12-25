// ============================================================
// 图 2.6 John Lilley & Son 航海天文钟（木盒与表盘，照片矢量示意）
// 原图：figures/fig-2.6.jpg（1250×1522 px）
// 打开的木盒（盖面铜牌、蓝/红标签）+ 黄铜万向环 + 银白表盘（刻度、
// 罗马/阿拉伯数字、上下小表盘与品牌文字）。照片细节作示意性近似。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1250
#let PH = 1522
#let W = 11.0
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#let R(x0, y0, x1, y1, fill: none, stroke: none, r: 0) = draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: r * u)
#let T(x, y, body, size: 5pt, fill: rgb("#222222"), anchor: "center", weight: "regular", angle: 0deg) = {
  let c = text(size: size, fill: fill, weight: weight, body)
  if angle != 0deg { c = rotate(angle, reflow: true, c) }
  draw.content(P(x, y), anchor: anchor, c)
}
#let S(col, t) = (paint: col, thickness: t)
#let poly(pts, fill, stroke: none) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), fill: fill, stroke: stroke, close: true)

#let wood1 = rgb("#b56a2a")
#let wood2 = rgb("#8a4a1e")
#let wood3 = rgb("#a85a24")
#let brass = rgb("#c8a03c")
#let brass2 = rgb("#a87d22")
#let dialc = rgb("#dedbd2")
#let ink = rgb("#1e1e1e")

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ================= 盒盖（木质）=================
  // 盖的左侧厚度面
  poly(((148, 262), (305, 522), (305, 720), (148, 462)), wood2)
  // 盖的内侧面（打开后朝向观众）
  poly(((305, 522), (885, 295), (882, 470), (305, 712)), wood3)
  poly(((335, 540), (860, 320), (858, 452), (335, 682)), rgb("#9c5322"))
  // 盖的顶面
  poly(((148, 262), (722, 42), (885, 295), (305, 522)), wood1)
  // 木纹（沿长轴方向细线）
  for k in range(7) {
    let t = 0.12 + k * 0.12
    draw.line(P(148 + (722 - 148) * t, 262 + (42 - 262) * t),
      P(305 + (885 - 305) * t, 522 + (295 - 522) * t), stroke: S(rgb("#9c5a22"), 1.2pt))
  }
  // 铜包角
  poly(((148, 262), (205, 240), (250, 300), (190, 330)), brass)
  poly(((722, 42), (790, 60), (760, 120), (700, 95)), brass)
  poly(((885, 295), (845, 330), (800, 300), (840, 260)), brass)
  poly(((305, 522), (360, 505), (350, 555), (300, 570)), brass)
  // 盖面铜牌（圆）
  draw.circle(P(545, 315), radius: 58 * u, fill: brass, stroke: S(brass2, 2pt))
  draw.circle(P(545, 315), radius: 50 * u, fill: none, stroke: S(brass2, 1pt))
  T(545, 268, [JOHN LILLEY & SON Ltd.], size: 4.4pt, angle: -12deg)
  T(545, 300, [2105], size: 8pt, weight: "bold", angle: -12deg)
  T(545, 330, [MAKERS TO THE], size: 4.2pt, angle: -12deg)
  T(545, 350, [ADMIRALTY], size: 4.6pt, angle: -12deg)
  T(545, 370, [SHIELDS], size: 4.4pt, angle: -12deg)
  // 盖沿小铜扣
  draw.circle(P(486, 205), radius: 12 * u, fill: brass, stroke: S(brass2, 1.5pt))
  R(480, 200, 492, 210, fill: brass2, stroke: none)

  // ================= 盒盖内侧标签 =================
  // 蓝色标签
  draw.line(P(332, 645), P(462, 622), P(468, 652), P(338, 675), fill: rgb("#2f6fb5"), stroke: none, close: true)
  T(366, 648, [FIELD STUDIES COUNCIL], size: 3.2pt, fill: white, anchor: "west", angle: -10deg)
  T(398, 661, [04556], size: 5pt, fill: white, weight: "bold", angle: -10deg)
  // 红色标签
  draw.line(P(470, 610), P(590, 588), P(594, 614), P(474, 636), fill: rgb("#b52f2f"), stroke: none, close: true)
  T(530, 613, [607], size: 5.5pt, fill: white, weight: "bold", angle: -10deg)
  // 铜铰链横条
  draw.line(P(400, 728), P(720, 640), stroke: S(brass, 9pt))
  draw.line(P(400, 720), P(720, 632), stroke: S(brass2, 2pt))
  for k in range(5) {
    let xx = 440 + k * 62
    let yy = 716 - k * 17
    draw.circle(P(xx, yy), radius: 4.5 * u, fill: brass2, stroke: none)
  }

  // ================= 盒身 =================
  // 盒口上沿
  poly(((295, 748), (827, 612), (1130, 985), (575, 1235)), rgb("#b56a2a"))
  // 内部深色腔体
  poly(((330, 765), (790, 662), (1062, 965), (585, 1185)), rgb("#2a1d13"))
  // 腔体内壁（左侧浅木）
  poly(((585, 1185), (1062, 965), (1062, 1000), (585, 1220)), rgb("#6b3a18"))
  // 盒身左前面
  poly(((295, 748), (575, 1235), (560, 1512), (290, 1035)), wood2)
  // 盒身右前面
  poly(((575, 1235), (1130, 985), (1130, 1290), (560, 1512)), wood3)
  // 右前面木纹
  for k in range(5) {
    let t = 0.15 + k * 0.15
    draw.line(P(575 + (1130 - 575) * t, 1235 + (985 - 1235) * t),
      P(560 + (1130 - 560) * t, 1512 + (1290 - 1512) * t), stroke: S(rgb("#8a4a1e"), 1.2pt))
  }
  // 盒底边与铜包角
  for (a, b) in (((295, 748), (360, 790)), ((575, 1235), (640, 1270)), ((1130, 985), (1060, 1040)), ((560, 1512), (640, 1478))) {
    draw.circle(P((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2), radius: 16 * u, fill: brass, stroke: S(brass2, 1.5pt))
  }
  // 前面板铜件
  draw.line(P(640, 1255), P(810, 1182), P(820, 1220), P(650, 1295), fill: brass, stroke: S(brass2, 1.5pt), close: true)
  draw.circle(P(732, 1238), radius: 14 * u, fill: brass2, stroke: none)
  // 小拉环与白色细绳
  draw.line(P(860, 1285), P(866, 1360), stroke: S(rgb("#e8e6e0"), 3pt))
  draw.circle(P(870, 1370), radius: 14 * u, fill: none, stroke: S(rgb("#e8e6e0"), 3pt))
  draw.catmull(P(880, 1370), P(960, 1430), P(1030, 1350), P(1070, 1280), stroke: S(rgb("#e8e6e0"), 3pt))

  // ================= 万向架与天文钟 =================
  // 外万向铜环（椭圆近似）
  draw.circle(P(706, 1018), radius: (258 * u, 262 * u), fill: none, stroke: S(brass2, 7pt))
  draw.circle(P(706, 1018), radius: (248 * u, 252 * u), fill: none, stroke: S(brass, 3pt))
  // 钟壳
  draw.circle(P(706, 1018), radius: 225 * u, fill: rgb("#5a4318"), stroke: S(brass, 5pt))
  draw.circle(P(706, 1018), radius: 210 * u, fill: rgb("#8a6a24"), stroke: S(brass2, 2pt))
  // 表盘
  draw.circle(P(706, 1018), radius: 192 * u, fill: dialc, stroke: S(rgb("#b0a894"), 2pt))
  draw.circle(P(706, 1018), radius: 180 * u, fill: none, stroke: S(rgb("#b8b2a2"), 1pt))

  // 外圈分钟刻度（每 1° 小刻度，每 5° 长刻度）
  let cx = 706
  let cy = 1018
  for k in range(60) {
    let ang = k * 6deg
    let a = (ang - 90deg)
    let r1 = 180
    let r2 = if calc.rem(k, 5) == 0 { 162 } else { 171 }
    let s = calc.sin(a)
    let c = calc.cos(a)
    draw.line(P(cx + r1 * s, cy - r1 * c), P(cx + r2 * s, cy - r2 * c),
      stroke: S(if calc.rem(k, 5) == 0 { ink } else { rgb("#555555") }, if calc.rem(k, 5) == 0 { 1.6pt } else { 0.8pt }))
  }
  // 刻度环内圈
  draw.circle(P(cx, cy), radius: 160 * u, fill: none, stroke: S(ink, 1.2pt))
  // 阿拉伯分钟数字 5–60（沿圆周旋转）
  for k in range(12) {
    let n = (k + 1) * 5
    let ang = k * 30deg
    let s = calc.sin(ang - 90deg)
    let c = calc.cos(ang - 90deg)
    let rr = 146
    T(cx + rr * s, cy - rr * c, [#n], size: 5.2pt, angle: ang, weight: "bold")
  }
  // 下半小表盘（60/10/20… 与文字）
  let s2 = (706, 1086)
  draw.circle(P(s2.at(0), s2.at(1)), radius: 52 * u, fill: rgb("#e6e3da"), stroke: S(ink, 1.2pt))
  for k in range(12) {
    let ang = k * 30deg
    let s = calc.sin(ang - 90deg)
    let c = calc.cos(ang - 90deg)
    draw.line(P(s2.at(0) + 44 * s, s2.at(1) - 44 * c), P(s2.at(0) + 50 * s, s2.at(1) - 50 * c), stroke: S(ink, 1.2pt))
  }
  T(s2.at(0), s2.at(1) - 22, [2105], size: 3.8pt)
  T(s2.at(0), s2.at(1) + 2, [ADMIRALTY], size: 3pt)
  T(s2.at(0), s2.at(1) + 12, [COMPENDIUM], size: 2.8pt)
  // 上半小表盘（DAY / UP. 与 0–20）
  let s1 = (686, 860)
  draw.circle(P(s1.at(0), s1.at(1)), radius: 44 * u, fill: rgb("#e6e3da"), stroke: S(ink, 1.2pt))
  T(s1.at(0) - 52, s1.at(1) - 12, [DAY], size: 3.6pt)
  T(s1.at(0) + 46, s1.at(1) - 30, [UP.], size: 3.6pt)
  for k in range(4) {
    let ang = k * 60deg - 30deg
    let s = calc.sin(ang - 90deg)
    let c = calc.cos(ang - 90deg)
    T(s1.at(0) + 34 * s, s1.at(1) - 34 * c, [#(k * 4)], size: 3.2pt)
  }
  draw.line(P(s1.at(0), s1.at(1)), P(s1.at(0) + 26, s1.at(1) - 14), stroke: S(ink, 1.5pt))
  draw.circle(P(s1.at(0), s1.at(1)), radius: 4 * u, fill: ink, stroke: none)

  // 主表盘文字
  T(700, 948, [JOHN LILLEY & SON Ltd.], size: 5.2pt, weight: "bold")
  T(608, 984, [MAKERS TO THE], size: 3.4pt)
  T(604, 1004, [ADMIRALTY], size: 3.8pt)
  T(612, 1024, [& SHIELDS], size: 3.6pt)
  T(816, 1000, [11th March 1912], size: 3.8pt)
  // 左右小刻度弧（装饰）
  for (bx, by) in ((520, 1040), (888, 1082)) {
    draw.arc(P(bx, by), start: 30deg, stop: 150deg, radius: 28 * u, stroke: S(ink, 1.2pt))
  }
  T(530, 1062, [R], size: 3.6pt)
  T(530, 1074, [I], size: 3.6pt)

  // 指针（两枚：长针指向左上、短针指向右下，轴心在表盘中心）
  draw.line(P(cx, cy), P(566, 872), stroke: S(rgb("#2a2218"), 3pt))
  draw.circle(P(590, 892), radius: (9 * u, 9 * u), fill: rgb("#2a2218"), stroke: none)
  draw.line(P(cx, cy), P(800, 1108), stroke: S(rgb("#2a2218"), 4pt))
  draw.circle(P(cx, cy), radius: 9 * u, fill: brass2, stroke: S(ink, 1.5pt))

  // 万向架上方锁紧旋钮（右上）
  draw.line(P(790, 848), P(880, 800), stroke: S(brass, 12pt))
  draw.circle(P(878, 798), radius: 27 * u, fill: brass, stroke: S(brass2, 2pt))
  draw.circle(P(878, 798), radius: 18 * u, fill: brass2, stroke: none)
  // 右下小旋钮
  draw.circle(P(1018, 1085), radius: 24 * u, fill: brass, stroke: S(brass2, 2pt))
  draw.line(P(1018, 1085), P(990, 1120), stroke: S(brass, 8pt))
})
