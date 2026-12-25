// =====================================================================
// 图 33.1 —— 老鼠从实验中永远获益不到
// 原图：figures/fig-33-1.png（396×295）
// 一只灰白的老鼠，左右两侧各有一支注射器指向它。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 396
#let H = 295
#let WCM = 9.5
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe UI", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 注射器：位置 (x, y)，角度 ang（朝下）
#let syringe(x, y, ang) = {
  let rot(px, py) = (x + px * calc.cos(ang) - py * calc.sin(ang), y + px * calc.sin(ang) + py * calc.cos(ang))
  // 针筒
  let a1 = rot(-14, -40); let a2 = rot(14, -40); let a3 = rot(14, 12); let a4 = rot(-14, 12)
  draw.line(P(a1.at(0), a1.at(1)), P(a2.at(0), a2.at(1)), P(a3.at(0), a3.at(1)), P(a4.at(0), a4.at(1)), fill: luma(240), stroke: st(ink, 2.6pt), close: true)
  // 药液
  let b1 = rot(-14, -8); let b2 = rot(14, -8); let b3 = rot(14, 12); let b4 = rot(-14, 12)
  draw.line(P(b1.at(0), b1.at(1)), P(b2.at(0), b2.at(1)), P(b3.at(0), b3.at(1)), P(b4.at(0), b4.at(1)), fill: luma(190), stroke: st(ink, 1.8pt), close: true)
  for i in range(3) {
    let p = rot(-5 + i * 5, -3 + i * 3)
    draw.circle(P(p.at(0), p.at(1)), radius: 1.6 * u, fill: ink, stroke: none)
  }
  // 推杆与活塞
  let p1 = rot(-4, -40); let p2 = rot(4, -40); let p3 = rot(4, -70); let p4 = rot(-4, -70)
  draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), P(p3.at(0), p3.at(1)), P(p4.at(0), p4.at(1)), fill: white, stroke: st(ink, 2.4pt), close: true)
  let q1 = rot(-20, -74); let q2 = rot(20, -74)
  draw.line(P(q1.at(0), q1.at(1)), P(q2.at(0), q2.at(1)), stroke: st(ink, 3pt))
  // 针头
  let s1 = rot(0, 12); let s2 = rot(0, 46)
  draw.line(P(s1.at(0), s1.at(1)), P(s2.at(0), s2.at(1)), stroke: st(ink, 2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  syringe(96, 96, 22deg)
  syringe(270, 96, -16deg)

  // ---- 老鼠身体 ----
  draw.catmull(P(60, 250), P(80, 180), P(130, 148), P(190, 152), P(236, 180), P(300, 200), P(346, 222), P(352, 254), P(300, 262), P(180, 262), P(100, 258), stroke: st(ink, 3pt), fill: luma(150), close: true)
  // 耳朵
  draw.line(P(268, 168), P(254, 132), P(288, 142), P(298, 172), fill: luma(175), stroke: st(ink, 3pt), close: true)
  // 眼睛
  draw.circle(P(322, 220), radius: 6 * u, fill: white, stroke: st(ink, 2.2pt))
  draw.circle(P(323, 220), radius: 2.6 * u, fill: ink, stroke: none)
  // 鼻子与胡须
  draw.circle(P(350, 248), radius: 4 * u, fill: ink, stroke: none)
  for (y1, y2) in ((232, 224), (238, 238), (244, 250)) {
    draw.line(P(334, y1), P(364, y2), stroke: st(ink, 2pt))
  }
  // 脚
  for x in (130, 180, 300, 330) {
    draw.catmull(P(x, 260), P(x - 2, 278), P(x + 12, 282), stroke: st(ink, 3pt))
  }
  // 尾巴
  draw.catmull(P(70, 256), P(40, 250), P(24, 232), P(34, 220), P(52, 226), stroke: st(ink, 3pt))
})
