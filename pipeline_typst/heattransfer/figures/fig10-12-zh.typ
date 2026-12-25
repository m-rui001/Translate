// =====================================================================
// 图 10.12 —— 锥台形屏蔽罩与底部加热器（顶部开口，Ts = 100°C，Th = 1200°C）
// 原图：figures/fig10-12-zh.png（1117×795）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1117
#let H = 795
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.6pt, lang: "zh", region: "cn")

// 椭圆（完整）
#let ell(cx, cy, rx, ry) = {
  let pts = ()
  for i in range(0, 48) {
    let a = i * 360deg / 48
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  pl(pts, stroke: st(ink, 2.0pt), close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 锥台屏蔽罩 =================
  // 顶口椭圆
  ell(400, 200, 235, 35)
  // 两侧壁（向下收拢）
  draw.line(P(165, 200), P(275, 640), stroke: st(ink, 2.2pt))
  draw.line(P(635, 200), P(525, 640), stroke: st(ink, 2.2pt))
  // 壁面内侧高光短线
  for i in range(0, 9) {
    pl(((188 - i * 1, 220 + i * 15), (205 - i * 2, 290 + i * 15)), stroke: st(ink, 0.8pt))
  }
  for i in range(0, 9) {
    pl(((625 + i * 1, 230 + i * 15), (608 + i * 2, 300 + i * 15)), stroke: st(ink, 0.8pt))
  }
  // 顶口内壁阴影
  for i in range(0, 10) {
    pl(((190 + i * 9, 195), (202 + i * 9, 225)), stroke: st(ink, 0.8pt))
  }
  for i in range(0, 10) {
    pl(((555 + i * 4, 195), (563 + i * 4, 225)), stroke: st(ink, 0.8pt))
  }
  // 底部椭圆与加热器阴影
  ell(400, 640, 128, 22)
  for i in range(0, 34) {
    let xx = 290 + i * 6.6
    let yy = 632 + 14 * calc.sin((xx - 290) * 0.025)
    pl(((xx, yy), (xx + 14, yy + 14)), stroke: st(ink, 0.8pt))
  }

  // ================= 尺寸标注 =================
  // 顶部直径 20 cm
  pl(((165, 75), (165, 185)), stroke: st(ink, 0.9pt))
  pl(((635, 75), (635, 185)), stroke: st(ink, 0.9pt))
  arr((165, 75), (635, 75), t: 1.1pt, both: true)
  txt(400, 60, [20 cm], size: 9pt)
  // 左侧高度 20 cm
  pl(((95, 208), (150, 208)), stroke: st(ink, 0.9pt))
  pl(((95, 640), (270, 640)), stroke: st(ink, 0.9pt))
  arr((95, 208), (95, 640), t: 1.1pt, both: true)
  txt(55, 430, [20 cm], size: 9pt)
  // 底部直径 10 cm
  pl(((275, 650), (275, 750)), stroke: st(ink, 0.9pt))
  pl(((525, 650), (525, 750)), stroke: st(ink, 0.9pt))
  arr((275, 715), (525, 715), t: 1.1pt, both: true)
  txt(400, 700, [10 cm], size: 9pt)
  // 加热器箭头
  pl(((680, 616), (655, 590)), stroke: st(ink, 1.0pt))
  arr((655, 590), (505, 620), t: 1.0pt, scale: 0.6)
  draw.circle(P(505, 620), radius: 4 * u, fill: ink, stroke: none)

  // ================= 引线标注 =================
  // 屏蔽罩(s)
  curve(((630, 290), (680, 270), (750, 275)), stroke: st(ink, 1.1pt))
  txt(755, 280, [屏蔽罩(s)，顶部开口], size: 9pt, anchor: "west")
  txt(905, 345, [$T_s = 100°"C"$], size: 9pt)
  // 加热器(h)
  pl(((620, 540), (680, 545), (735, 545)), stroke: st(ink, 1.1pt))
  txt(740, 550, [加热器(h)，], size: 9pt, anchor: "west")
  txt(860, 550, [$T_h = 1200°"C"$], size: 9pt, anchor: "west")
})
