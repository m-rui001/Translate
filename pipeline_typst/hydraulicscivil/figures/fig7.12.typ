// =====================================================================
// 图 7.12 —— 斜闸门几何关系（30° 倾角、重心 CG、铰点 joint、x₁、x₂、W/2）
// 原图：figures/fig7.12.png（568×411）
// 左：闸门与重心/铰点位置；右：闸门受力分解与倾角关系。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 568
#let H = 411
#let k = kit(W, H, wcm: 10.5)
#let (P, arr, txt, u) = (k.P, k.arr, k.txt, k.u)

#set page(width: 10.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let dashl = (5pt, 4pt)

// 角度弧（屏幕坐标，逆时针为正）
#let arc(cx, cy, r, a0, a1) = {
  let pts = ()
  for i in range(17) {
    let a = (a0 + (a1 - a0) * i / 16) * calc.pi / 180
    pts.push(P(cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  draw.line(..pts, stroke: st(ink, 1.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左图：斜闸门 =================
  // 闸门矩形（倾斜）
  draw.line(P(60, 310), P(230, 22), P(300, 62), P(130, 350), close: true,
    stroke: st(ink, 2.6pt))
  // 对角线（细）
  draw.line(P(60, 310), P(300, 62), stroke: st(ink, 1.0pt))
  draw.line(P(230, 22), P(130, 350), stroke: st(ink, 1.0pt))
  // 竖直基准虚线
  draw.line(P(133, 25), P(133, 330), stroke: st(ink, 2.0pt, dash: dashl))
  // 30° 角弧与文字
  arc(133, 45, 62, -90, -120)
  txt(85, 78, [30°], size: 25pt)
  // 重心 CG
  txt(243, 148, [CG], size: 25pt)
  // CG 指向右边界的细线
  draw.line(P(262, 150), P(300, 197), stroke: st(ink, 1.4pt))
  // CG 竖直向下箭头（重力）
  draw.line(P(300, 130), P(300, 340), stroke: st(ink, 3.0pt),
    mark: (end: "triangle", scale: 1.4, fill: ink))
  // 从右边界点向下的虚线
  draw.line(P(300, 197), P(360, 345), stroke: st(ink, 1.6pt, dash: (2pt, 3pt)))
  draw.line(P(300, 345), P(360, 345), stroke: st(ink, 1.6pt, dash: (2pt, 3pt)))

  // joint 标注及指向底部铰点
  txt(58, 352, [铰点], size: 25pt)
  draw.line(P(120, 355), P(152, 360), stroke: st(ink, 2.4pt),
    mark: (end: "triangle", scale: 1.1, fill: ink))

  // 底部尺寸 x1、x2
  draw.line(P(130, 365), P(300, 365), stroke: st(ink, 2.0pt))
  draw.line(P(122, 373), P(138, 357), stroke: st(ink, 2.4pt))
  draw.line(P(292, 373), P(308, 357), stroke: st(ink, 2.4pt))
  txt(178, 390, [$x#sub[1]$], size: 24pt)
  draw.line(P(300, 365), P(360, 365), stroke: st(ink, 2.0pt))
  draw.line(P(352, 373), P(368, 357), stroke: st(ink, 2.4pt))
  txt(315, 390, [$x#sub[2]$], size: 24pt)

  // ================= 右图：闸门受力 =================
  // 斜闸门（粗线）
  draw.line(P(625, 112), P(880, 192), stroke: st(ink, 2.8pt))
  // 顶端短横线
  draw.line(P(625, 112), P(700, 72), stroke: st(ink, 2.8pt))
  // 水平虚线基准
  draw.line(P(560, 205), P(890, 205), stroke: st(ink, 2.0pt, dash: (2pt, 4pt)))
  // 竖直向下箭头（重力）
  draw.line(P(750, 135), P(750, 262), stroke: st(ink, 3.0pt),
    mark: (end: "triangle", scale: 1.4, fill: ink))
  // 角度弧 30°
  arc(750, 205, 48, 0, 30)
  txt(738, 212, [30°], size: 22pt)
  // 法向尺寸 W/2（斜向双箭头）
  draw.line(P(758, 122), P(842, 166), stroke: st(ink, 2.2pt))
  draw.line(P(752, 114), P(770, 130), stroke: st(ink, 2.4pt))
  draw.line(P(832, 158), P(850, 176), stroke: st(ink, 2.4pt))
  txt(812, 122, [$W/2$], size: 22pt, angle: -30deg)
  // 底部 X2 尺寸
  draw.line(P(750, 245), P(860, 245), stroke: st(ink, 2.2pt))
  draw.line(P(742, 253), P(758, 237), stroke: st(ink, 2.4pt))
  draw.line(P(852, 253), P(868, 237), stroke: st(ink, 2.4pt))
  txt(805, 268, [$X#sub[2]$], size: 22pt)
})
