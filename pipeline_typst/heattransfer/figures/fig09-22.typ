// =====================================================================
// 图 9.22 —— 热管（wick 热管）结构与工作原理示意
// 原图：figures/fig09-22.png（1386×853）
// 说明：左侧为蒸发段（Q_in），中间弯曲管段（蒸汽向右上、液体回流），
//       右侧为冷凝段（Q_out）；左上角给出带吸液芯的横截面。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1386
#let H = 853
#let wcm = 13.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

// 沿折线路径画吸液芯的卷曲纹理（小弧线）
#let wick(pts, n, amp: 11) = {
  for i in range(0, n) {
    let t = i / n
    let f = t * (pts.len() - 1)
    let j = calc.floor(f)
    let a = f - j
    let p0 = pts.at(j)
    let p1 = pts.at(calc.min(j + 1, pts.len() - 1))
    let xx = p0.at(0) + (p1.at(0) - p0.at(0)) * a
    let yy = p0.at(1) + (p1.at(1) - p0.at(1)) * a
    // 垂直于路径方向的波动
    let dx = p1.at(0) - p0.at(0)
    let dy = p1.at(1) - p0.at(1)
    let ll = calc.sqrt(dx * dx + dy * dy)
    let nx = -dy / ll
    let ny = dx / ll
    let ph = i * 2.1
    curve(((xx + amp * nx * 0.2, yy + amp * ny * 0.2),
      (xx + amp * nx * calc.sin(ph), yy + amp * ny * calc.sin(ph)),
      (xx - amp * nx * 0.5, yy - amp * ny * 0.5)), stroke: st(ink, 0.8pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：横截面 =================
  let cx = 345.0
  let cy = 235.0
  draw.circle(P(cx, cy), radius: 95 * u, stroke: st(ink, 1.6pt))
  // 吸液芯环（波浪边界）
  draw.circle(P(cx, cy), radius: 72 * u, stroke: st(ink, 1.0pt))
  draw.circle(P(cx, cy), radius: 52 * u, stroke: st(ink, 1.0pt))
  for i in range(0, 36) {
    let a = i * 10deg
    let r0 = 70 + 5 * calc.sin(i * 1.7)
    let r1 = 54 + 4 * calc.cos(i * 1.3)
    pl(((cx + r0 * calc.cos(a), cy + r0 * calc.sin(a)), (cx + r1 * calc.cos(a + 7deg), cy + r1 * calc.sin(a + 7deg))),
      stroke: st(ink, 0.8pt))
  }
  txt(cx, cy + 5, [蒸气], size: 7pt)
  txt(cx, 345, [截面], size: 6.8pt)
  // 吸液芯引线标注
  pl(((430, 125), (382, 128)), stroke: st(ink, 0.9pt))
  txt(435, 125, [吸液芯材料], size: 6.8pt, anchor: "west")

  // ================= 热管管体 =================
  let top = ((45, 590), (310, 590), (310, 560), (650, 340), (890, 220), (1310, 200))
  let bot = ((45, 760), (320, 760), (320, 740), (700, 500), (960, 380), (1310, 380))
  // 外壁
  pl(top, stroke: st(ink, 1.8pt))
  pl(bot, stroke: st(ink, 1.8pt))
  pl(((45, 590), (45, 760)), stroke: st(ink, 1.8pt))
  pl(((1310, 200), (1310, 380)), stroke: st(ink, 1.8pt))
  // 绝热层（壁内浅阴影）
  pl(top.map(p => (p.at(0), p.at(1) + 22)), stroke: st(ink, 0.7pt))
  pl(bot.map(p => (p.at(0), p.at(1) - 22)), stroke: st(ink, 0.7pt))
  // 吸液芯纹理（上下壁面）
  wick(((60, 612), (300, 612), (640, 365), (880, 245), (1300, 224)), 110)
  wick(((60, 738), (310, 738), (690, 478), (950, 358), (1300, 358)), 115)

  // ================= 蒸发段（左） =================
  txt(140, 800, [蒸发段], size: 7.6pt)
  // 热量输入箭头 Q_in
  pl(((140, 450), (150, 520), (210, 600)), stroke: st(ink, 1.0pt))
  arr((195, 575), (210, 600), t: 1.0pt, scale: 0.5)
  txt(140, 405, [$Q_"in"$], size: 8pt)
  // 液体蒸发箭头（从上下吸液芯指向中心）
  for (xx, yy, yy2) in ((150, 625, 680), (180, 630, 700), (210, 640, 690), (140, 725, 670),
    (175, 735, 680), (210, 730, 690)) {
    arr((xx, yy), (xx + 12, yy2), t: 0.8pt, scale: 0.42)
  }

  // ================= 冷凝段（右） =================
  txt(1035, 465, [冷凝段], size: 7.6pt)
  pl(((1210, 190), (1160, 120), (1110, 96)), stroke: st(ink, 1.0pt))
  arr((1125, 105), (1110, 96), t: 1.0pt, scale: 0.5)
  txt(1105, 80, [$Q_"out"$], size: 8pt)
  // 蒸汽冷凝箭头（流向吸液芯）
  for (xx, yy, yy2) in ((1140, 225, 265), (1200, 220, 260), (1260, 215, 250),
    (1150, 355, 320), (1210, 355, 320), (1270, 360, 325)) {
    arr((xx, yy), (xx - 8, yy2), t: 0.8pt, scale: 0.42)
  }

  // ================= 蒸汽与液体流动 =================
  // 蒸汽向右上的粗箭头
  arr((330, 690), (720, 350), t: 2.4pt, scale: 0.9)
  txt(430, 480, rotate(-32deg, reflow: true)[蒸气流动], size: 7.2pt)
  // 液体回流箭头（沿下壁向左）
  arr((700, 470), (360, 720), t: 1.4pt, scale: 0.7)
  arr((790, 420), (470, 650), t: 1.0pt, scale: 0.55)
  txt(455, 610, rotate(-32deg, reflow: true)[液体回流], size: 7.2pt)

  // 绝热段标注
  txt(520, 690, rotate(-32deg, reflow: true)[保温层], size: 7.2pt)
  // 绝热层斜线阴影（管壁外侧）
  for i in range(0, 10) {
    let xx = 290 + i * 8
    pl(((xx, 520), (xx - 18, 545)), stroke: st(ink, 0.6pt))
  }
  for i in range(0, 10) {
    let xx = 300 + i * 8
    pl(((xx, 775), (xx - 18, 800)), stroke: st(ink, 0.6pt))
  }
})
