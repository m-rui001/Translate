// =====================================================================
// 图 5.4 —— 受调控的酶是生化代谢途径的关键
// 原图：figures/fig_5.4.png（1056×537）
// A ⇌ B ⇌ C ⇌ D 三步反应，由 enzyme 1（蓝）/2（绿）/3（品红）催化；
// 终产物 D 积累后经虚线箭头反馈抑制酶 1（红色双斜线示意阻断）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1056
#let H = 537
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ellipse, circle, ln, curve, poly, txt, u) = (k.P, k.rect, k.ellipse, k.circle, k.ln, k.curve, k.poly, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.13pt, lang: "zh", region: "cn")

#let bluec = rgb("#1a2ad0")
#let greenc = rgb("#1a8a2a")
#let magc = rgb("#d820a8")
#let redc = rgb("#e03010")
#let dgreenc = rgb("#1a7a1a")

// 不规则酶块
#let blob(cx, cy, s, col, seed) = {
  let pts = ()
  for i in range(11) {
    let a = i * 360deg / 11
    let r = (26 + 6 * calc.sin(3 * a + seed * 25deg)) * s
    pts.push((cx + r * calc.cos(a) * 1.1, cy + r * calc.sin(a) * 0.95))
  }
  curve(pts, fill: col, stroke: st(col, 0.5pt), close: true)
}

// 可逆双线箭头
#let rev(x0, x1, y) = {
  ln((x0, y - 16), (x1, y - 16), stroke: st(ink, 2.4pt), mark: (end: "stealth", scale: 0.6, fill: ink))
  ln((x0, y + 22), (x1, y + 22), stroke: st(ink, 2.4pt), mark: (start: "stealth", scale: 0.6, fill: ink))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(530, 45, [受调节的酶是关键], size: 9.77pt, weight: "bold")
  txt(530, 112, [生化途径中的参与者], size: 9.77pt, weight: "bold")

  // ---------------- 底物/中间产物 ----------------
  txt(45, 290, [A], size: 12.5pt, weight: "bold")
  txt(272, 290, [B], size: 12.5pt, weight: "bold")
  txt(525, 290, [C], size: 12.5pt, weight: "bold")
  txt(790, 290, [D], size: 12.5pt, weight: "bold")
  rev(88, 238, 292)
  rev(340, 505, 292)
  rev(585, 732, 292)

  // 酶 1 上的红色阻断双斜线
  ln((158, 252), (178, 332), stroke: st(redc, 5pt))
  ln((172, 246), (192, 326), stroke: st(redc, 5pt))

  // 酶块与标签
  blob(153, 375, 1.25, bluec, 1)
  blob(430, 365, 1.25, greenc, 2)
  blob(680, 370, 1.2, magc, 3)
  txt(168, 425, [酶1], size: 7.03pt, weight: "bold")
  txt(432, 425, [酶 2], size: 7.03pt, weight: "bold")
  txt(680, 425, [酶 3], size: 7.03pt, weight: "bold")

  // ---------------- 终产物 D 池 ----------------
  let pool = (
    (840, 240), (878, 238), (905, 250), (950, 238), (982, 245),
    (838, 275), (870, 272), (912, 282), (942, 268), (972, 275),
    (850, 308), (885, 305), (920, 312), (958, 305), (990, 300),
    (860, 342), (900, 345), (940, 335), (975, 342), (910, 368),
    (860, 380), (975, 372), (985, 330),
  )
  for (i, (x, y)) in pool.enumerate() {
    blob(x, y, 0.38, dgreenc, i)
  }

  // ---------------- 反馈虚线箭头 ----------------
  poly(((800, 205), (700, 185), (550, 180), (380, 180), (220, 182), (100, 195), (30, 228)),
        stroke: st(ink, 2pt, dash: (7pt, 5pt)),
        mark: (end: "stealth", scale: 0.8, fill: ink))

  // ---------------- 右下说明文字 ----------------
  txt(838, 402, [当最终], size: 7.81pt, weight: "bold", anchor: "west")
  draw.content(P(838, 447), anchor: "west", text(size: 7.81pt, weight: "bold")[
    product (#text(fill: dgreenc, style: "italic")[D])
  ])
  txt(838, 492, [积累……], size: 7.81pt, weight: "bold", anchor: "west")
})
