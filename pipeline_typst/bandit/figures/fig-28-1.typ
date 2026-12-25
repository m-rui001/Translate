// =====================================================================
// 图 28.1 —— 三个相互追逐的“草履虫”（示意图）
// 原图：figures/fig-28-1.png（433×421）
// 三只带纤毛的小生物围成一圈，每只都朝着下一只的方向游动。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 433
#let H = 421
#let WCM = 9.5
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe UI", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 单只草履虫：位置 (x, y)，朝向角 ang
#let bug(x, y, ang, s: 1) = {
  let rot(px, py) = {
    (x + (px * calc.cos(ang) - py * calc.sin(ang)) * s, y + (px * calc.sin(ang) + py * calc.cos(ang)) * s)
  }
  // 身体（长椭圆轮廓）
  let body = ()
  for i in range(24) {
    let t = i / 24 * 2 * calc.pi
    let rx = 62 + 10 * calc.cos(2 * t)
    let ry = 30
    body.push(rot(rx * calc.cos(t), ry * calc.sin(t)))
  }
  draw.line(..body.map(p => P(p.at(0), p.at(1))), fill: luma(230), stroke: st(ink, 2.6pt), close: true)
  // 口沟
  draw.catmull(P(..rot(-6, 6)), P(..rot(10, 16)), P(..rot(28, 12)), stroke: st(ink, 2.2pt))
  // 细胞核
  draw.circle(P(..rot(-14, -8)), radius: 8 * u, fill: ink, stroke: none)
  // 纤毛（周缘短线）
  for i in range(0, 24, step: 2) {
    let t = i / 24 * 2 * calc.pi
    let rx = 62 + 10 * calc.cos(2 * t)
    let ry = 30
    let (bx, by) = rot(rx * calc.cos(t), ry * calc.sin(t))
    let (ox, oy) = rot((rx + 12) * calc.cos(t), (ry + 12) * calc.sin(t))
    draw.line(P(bx, by), P(ox, oy), stroke: st(ink, 1.6pt))
  }
  // 尾端鞭毛
  let tail = ()
  for i in range(8) {
    let t = i / 7
    tail.push(rot(-64 - 34 * t, 6 * calc.sin(6 * t)))
  }
  draw.catmull(..tail.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  bug(110, 250, -32deg, s: 1.05)
  bug(270, 120, 58deg, s: 1.0)
  bug(200, 330, -160deg, s: 0.95)
})
