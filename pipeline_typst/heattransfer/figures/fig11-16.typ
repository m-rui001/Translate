// =====================================================================
// 图 11.16 —— 干湿球湿度计（旋转式）与湿纱布表面传热传质示意
// 原图：figures/fig11-16.png（1251×1062）
// 说明：上部为带两支温度计的旋转架（湿球/干球）及潮湿空气；
//       左下为湿纱布（u、s、e 面）上的质量分数与热流 q_s。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1251
#let H = 1062
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.6pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部：潮湿空气云团 =================
  for i in range(0, 260) {
    let xx = 720 + calc.rem(i * 43, 250)
    let yy = 20 + calc.rem(i * 29, 190)
    if calc.pow((xx - 840) / 120, 2) + calc.pow((yy - 100) / 90, 2) < 1.1 {
      draw.circle(P(xx, yy), radius: 1.2 * u, fill: ink, stroke: none)
    }
  }
  txt(790, 95, [湿], size: 12pt)
  txt(790, 140, [空气], size: 12pt)

  // ================= 旋转架与两支温度计 =================
  // 长槽（斜放）
  let tray = ((55, 220), (760, 500), (985, 465), (280, 175))
  pl(tray, fill: white, stroke: st(ink, 3.0pt), close: true)
  // 槽侧壁
  pl(((55, 220), (55, 280), (760, 565), (760, 500)), stroke: st(ink, 3.0pt))
  pl(((760, 565), (985, 525), (985, 465)), stroke: st(ink, 3.0pt))
  // 槽内刻度
  for i in range(0, 32) {
    let t = i / 31
    let xx = 100 + t * 600
    let yy = 250 + t * 250
    pl(((xx, yy), (xx + 8, yy - 10)), stroke: st(ink, 1.0pt))
  }
  // 槽内阴影短线
  for i in range(0, 10) {
    pl(((100 + i * 22, 250 + i * 8), (140 + i * 22, 280 + i * 8)), stroke: st(ink, 0.7pt))
  }

  // 干球温度计（长杆 + 圆泡）
  let t1 = ((70, 115), (500, 320), (510, 300), (80, 95))
  pl(t1, fill: white, stroke: st(ink, 2.4pt), close: true)
  draw.circle(P(72, 110), radius: 24 * u, fill: white, stroke: st(ink, 2.6pt))
  draw.circle(P(72, 110), radius: 10 * u, fill: ink, stroke: none)
  // 湿球温度计（更靠右上，末端包湿纱布）
  let t2 = ((195, 55), (790, 330), (800, 310), (205, 35))
  pl(t2, fill: white, stroke: st(ink, 2.4pt), close: true)
  draw.circle(P(198, 55), radius: 26 * u, fill: white, stroke: st(ink, 2.6pt))
  draw.circle(P(198, 55), radius: 10 * u, fill: ink, stroke: none)
  // 湿纱布端（波浪团）
  let gauze = ()
  for i in range(0, 26) {
    let a = i * 360deg / 26
    let r = 42 + 10 * calc.sin(i * 1.8)
    gauze.push((845 + r * calc.cos(a) * 1.15, 405 + r * 0.8 * calc.sin(a)))
  }
  pl(gauze, fill: white, stroke: st(ink, 2.2pt), close: true)
  // 纱布内部皱褶
  for i in range(0, 5) {
    curve(((805 + i * 15, 380), (820 + i * 15, 405), (812 + i * 15, 430)), stroke: st(ink, 1.2pt))
  }

  // 标注
  pl(((420, 175), (555, 145)), stroke: st(ink, 1.2pt))
  txt(560, 145, [$T_"wet bulb"$], size: 11pt, anchor: "west")
  pl(((135, 300), (225, 255)), stroke: st(ink, 1.2pt))
  txt(120, 330, [$T_"dry bulb"$], size: 11pt, angle: 30deg)
  pl(((815, 310), (900, 320)), stroke: st(ink, 1.2pt))
  txt(900, 305, [湿], size: 12pt, anchor: "west")
  txt(900, 360, [球], size: 12pt, anchor: "west")

  // 旋转箭头
  curve(((1010, 435), (1040, 520), (1035, 610), (960, 680)), stroke: st(ink, 3.0pt))
  arr((975, 660), (945, 685), t: 3.0pt, scale: 0.9)
  txt(1030, 560, [旋转], size: 11pt, angle: 78deg)

  // ================= 左下：湿纱布截面局部 =================
  // u、s、e 三条边界
  let uprof = ()
  let sprof = ()
  let eprof = ()
  for i in range(0, 24) {
    let t = i / 23
    let yy = 520 + t * 440
    uprof.push((190 + 28 * t + 8 * calc.sin(yy * 0.05), yy))
    sprof.push((235 + 30 * t + 10 * calc.sin(yy * 0.05 + 0.8), yy))
    eprof.push((360 + 34 * t + 10 * calc.sin(yy * 0.04 + 1.6), yy))
  }
  pl(uprof, stroke: st(ink, 2.2pt))
  pl(sprof, stroke: st(ink, 2.2pt))
  pl(eprof, stroke: st(ink, 2.4pt, dash: (12pt, 7pt)))
  txt(170, 550, [$u$], size: 9pt)
  txt(210, 525, [$s$], size: 9pt)
  txt(305, 520, [$e$], size: 9pt)
  txt(215, 1000, [$u$], size: 9pt)
  txt(255, 1000, [$s$], size: 9pt)
  txt(375, 1025, [$e$], size: 9pt)
  // 湿纱布文字
  txt(165, 640, [湿], size: 9pt)
  txt(155, 680, [纱布], size: 9pt)
  // 潮湿空气
  txt(430, 800, [湿], size: 9pt)
  txt(430, 840, [空气], size: 9pt)

  // 标注与箭头
  txt(430, 600, [$(n h)_("H"_2"O,s")$], size: 9pt)
  curve(((365, 625), (330, 660), (280, 700)), stroke: st(ink, 1.4pt))
  arr((288, 692), (272, 704), t: 1.4pt, scale: 0.5)
  txt(130, 820, [$(n h)_("H"_2"O,u")$], size: 9pt)
  pl(((250, 815), (290, 815)), stroke: st(ink, 1.4pt))
  arr((285, 815), (300, 815), t: 1.4pt, scale: 0.5)
  // q_s 箭头
  arr((325, 880), (300, 880), t: 1.6pt, scale: 0.55)
  txt(305, 920, [$q_s$], size: 9pt)
})
