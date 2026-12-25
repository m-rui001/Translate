// =====================================================================
// 图 7.22 —— 相对压强（relative pressure）与绝对压强（absolute pressure）
// 原图：figures/fig7.22.png（1047×632）
// 左：自由液面 p=0，深处 p₁=ρg h₁；右：液面受 p₀ 作用，p₁=p₀+ρg h₁。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1047
#let H = 632
#let k = kit(W, H, wcm: 14.0)
#let (P, arr, txt, u) = (k.P, k.arr, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let facec = rgb("#e8e8e8")

#let wtri(x, y) = {
  draw.line(P(x - 14, y - 12), P(x + 14, y - 12), P(x, y + 4), close: true,
    fill: blue, stroke: st(blue, 0.8pt))
  draw.line(P(x - 10, y + 8), P(x + 10, y + 8), stroke: st(blue, 1.3pt))
  draw.line(P(x - 6, y + 14), P(x + 6, y + 14), stroke: st(blue, 1.3pt))
}
// 笑脸
#let smiley(cx, cy) = {
  draw.circle(P(cx, cy), radius: 18 * u, stroke: st(ink, 2.4pt))
  draw.circle(P(cx - 6, cy - 4), radius: 3 * u, fill: rgb("#3aa0e0"), stroke: st(ink, 0.8pt))
  draw.circle(P(cx + 6, cy - 4), radius: 3 * u, fill: rgb("#3aa0e0"), stroke: st(ink, 0.8pt))
  let pts = ()
  for i in range(9) {
    let a = (25 + 130 * i / 8) * calc.pi / 180
    pts.push(P(cx + 9 * calc.cos(a), cy + 5 + 7 * calc.sin(a)))
  }
  draw.line(..pts, stroke: st(ink, 2.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左图：relative pressure ============
  txt(190, 42, [相对压强], size: 21pt)
  draw.line(P(0, 78), P(440, 78), stroke: st(blue, 2.2pt))
  wtri(240, 78)
  smiley(52, 158)
  txt(100, 142, [$p=0$], size: 18pt)
  // h' 箭头
  draw.line(P(340, 84), P(340, 168), stroke: st(ink, 2.8pt),
    mark: (end: "triangle", scale: 1.2, fill: ink))
  txt(360, 172, [$h'$], size: 18pt)
  // 深度线 h
  draw.line(P(270, 84), P(270, 435), stroke: st(ink, 2.4pt))
  draw.line(P(258, 90), P(282, 76), stroke: st(ink, 2.6pt))
  draw.line(P(258, 443), P(282, 429), stroke: st(ink, 2.6pt))
  txt(286, 280, [$h$], size: 18pt)
  // 深处测点
  draw.line(P(232, 435), P(270, 435), stroke: st(ink, 2.4pt),
    mark: (end: "triangle", scale: 1.0, fill: ink))
  txt(282, 445, [$p#sub[1] = rho g h#sub[1]$], size: 18pt)
  smiley(210, 435)
  // 面板分隔与底边
  draw.line(P(450, 20), P(450, 600), stroke: st(ink, 2.2pt))
  draw.line(P(0, 600), P(450, 600), stroke: st(ink, 2.2pt))

  // ============ 右图：absolute pressure ============
  txt(760, 42, [绝对压强], size: 21pt)
  draw.line(P(530, 78), P(1040, 78), stroke: st(blue, 2.2pt))
  wtri(760, 78)
  smiley(555, 158)
  txt(608, 130, [$p#sub[0]$], size: 18pt)
  // 液面上方向下压力箭头
  for xx in (596, 648, 700, 752, 804, 856, 908, 960, 1008) {
    draw.line(P(xx, 22), P(xx, 70), stroke: st(ink, 2.8pt),
      mark: (end: "triangle", scale: 1.0, fill: ink))
  }
  // h' 箭头
  draw.line(P(875, 84), P(875, 168), stroke: st(ink, 2.8pt),
    mark: (end: "triangle", scale: 1.2, fill: ink))
  txt(892, 172, [$h'$], size: 18pt)
  // 深度线 h1
  draw.line(P(805, 84), P(805, 435), stroke: st(ink, 2.4pt))
  draw.line(P(793, 90), P(817, 76), stroke: st(ink, 2.6pt))
  draw.line(P(793, 443), P(817, 429), stroke: st(ink, 2.6pt))
  txt(820, 280, [$h#sub[1]$], size: 18pt)
  // 深处测点
  draw.line(P(767, 435), P(805, 435), stroke: st(ink, 2.4pt),
    mark: (end: "triangle", scale: 1.0, fill: ink))
  txt(818, 445, [$p#sub[1] = p#sub[0] + rho g h#sub[1]$], size: 18pt)
  smiley(745, 435)
  // 面板边框与底边
  draw.line(P(515, 20), P(515, 600), stroke: st(ink, 2.2pt))
  draw.line(P(515, 600), P(1035, 600), stroke: st(ink, 2.2pt))
  draw.line(P(1035, 20), P(1035, 600), stroke: st(ink, 2.2pt))
})
