// =====================================================================
// 图 26.1 —— 凸集、非凸集、凸包与凸/非凸函数示意
// 原图：figures/fig-26-1-fixed.png（878×502）
// 上排：(a) 凸集，(b) 非凸集，(c) 非凸集的凸包；
// 下排：(d) 凸函数，(e) 非凸但所有局部极小点均为全局极小点，(f) 不凸。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 878
#let H = 502
#let WCM = 14.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe UI", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

#let gfill = rgb("#d9d9d9")

// 单个子图面板：边框 + 标签
#let panel(x0, y0, x1, y1, label) = {
  rect(x0, y0, x1, y1, fill: white, stroke: st(ink, 1.6pt))
  txt(x0 + 22, y1 - 18, label, size: 14pt)
}

#let aarc(pts, dash: none, w: 1.8pt) = {
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, w, dash: dash))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上排 =================
  // (a) 凸集
  panel(16, 16, 294, 250, [(a)])
  let ellpts = ()
  for i in range(48) {
    let t = i / 48 * 2 * calc.pi
    ellpts.push((155 + 86 * calc.cos(t), 130 + 56 * calc.sin(t)))
  }
  draw.line(..ellpts.map(p => P(p.at(0), p.at(1))), fill: gfill, stroke: st(ink, 2.6pt), close: true)

  // (b) 非凸集（腰果形）
  panel(311, 16, 589, 250, [(b)])
  draw.catmull(P(380, 120), P(420, 70), P(480, 78), P(500, 120), P(486, 165), P(440, 186), P(396, 172), stroke: st(ink, 2.6pt), fill: gfill, close: true)

  // (c) 非凸集的凸包
  panel(606, 16, 862, 250, [(c)])
  draw.catmull(P(676, 120), P(716, 70), P(776, 78), P(796, 120), P(782, 165), P(736, 186), P(692, 172), stroke: st(ink, 2.6pt), fill: gfill, close: true)
  draw.line(P(672, 170), P(700, 62), P(806, 86), P(796, 176), stroke: st(ink, 1.8pt, dash: (6pt, 4pt)), close: true)
  for p in ((672, 170), (700, 62), (806, 86), (796, 176)) {
    draw.circle(P(p.at(0), p.at(1)), radius: 4.5 * u, fill: ink, stroke: none)
  }

  // ================= 下排 =================
  // (d) 凸函数
  panel(16, 268, 294, 486, [(d)])
  draw.line(P(40, 290), P(40, 462), stroke: st(ink, 1.8pt))
  draw.line(P(40, 462), P(276, 462), stroke: st(ink, 1.8pt))
  draw.catmull(P(48, 318), P(120, 340), P(190, 386), P(262, 450), stroke: st(ink, 2.8pt))

  // (e) 非凸但局部极小点均为全局极小点（双井）
  panel(311, 268, 589, 486, [(e)])
  draw.line(P(335, 290), P(335, 462), stroke: st(ink, 1.8pt))
  draw.line(P(335, 462), P(566, 462), stroke: st(ink, 1.8pt))
  draw.catmull(P(342, 330), P(390, 350), P(430, 440), P(468, 446), P(505, 350), P(548, 332), stroke: st(ink, 2.8pt))

  // (f) 不凸
  panel(606, 268, 862, 486, [(f)])
  draw.line(P(630, 290), P(630, 462), stroke: st(ink, 1.8pt))
  draw.line(P(630, 462), P(842, 462), stroke: st(ink, 1.8pt))
  draw.catmull(P(638, 400), P(686, 420), P(720, 388), P(750, 350), P(786, 424), P(834, 438), stroke: st(ink, 2.8pt))
})
