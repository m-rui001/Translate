// =====================================================================
// 图 7.24 —— 浮力与液面：倒置烧瓶照片（左）与三柱压力示意图（右）
// 原图：figures/fig7.24.png（1257×995）
// 左：烧瓶内红色小气球 + 金属球（照片示意近似，以灰/红矢量色块近似）；
// 右：三根立柱中黄色小球随液面位置（z、z₁、z₂、z₃ 标注）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1257
#let H = 995
#let k = kit(W, H, wcm: 14.0)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let red = rgb("#d83030")
#let yellow = rgb("#f5d21a")
#let dark = rgb("#22381f")

#let wtri(x, y) = {
  draw.line(P(x - 12, y - 10), P(x + 12, y - 10), P(x, y + 3), close: true,
    fill: blue, stroke: st(blue, 1.0pt))
  draw.line(P(x - 9, y + 7), P(x + 9, y + 7), stroke: st(blue, 1.4pt))
  draw.line(P(x - 6, y + 12), P(x + 6, y + 12), stroke: st(blue, 1.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：烧瓶照片（示意近似） =================
  draw.rect(P(25, 25), P(490, 730), fill: rgb("#d9d0ba"), stroke: none)
  // 瓶身淡色轮廓
  draw.line(P(170, 25), P(170, 180), stroke: st(rgb("#cfc6b0"), 4.0pt))
  draw.line(P(320, 25), P(320, 180), stroke: st(rgb("#cfc6b0"), 4.0pt))
  // 顶部红色气球团
  for (cx, cy, r) in ((170, 60, 42), (255, 55, 46), (220, 95, 30)) {
    draw.circle(P(cx, cy), radius: r * u, fill: red, stroke: st(rgb("#a02020"), 1.2pt))
  }
  // 黑色网兜（用波浪线与交叉线示意）
  let net = ()
  for i in range(26) {
    let t = i / 25
    let yy = 110 + t * 290
    let ww = 95 - 25 * t * t
    net.push((195 - ww, yy))
  }
  draw.line(..net.map(p => P(p.at(0), p.at(1))), stroke: st(dark, 2.4pt))
  draw.line(..net.map(p => P(390 - p.at(0), p.at(1))), stroke: st(dark, 2.4pt))
  for i in range(9) {
    let yy = 120 + i * 32
    draw.line(P(115 + i * 2, yy), P(290 - i * 3, yy + 14), stroke: st(dark, 1.8pt))
    draw.line(P(115 + i * 2, yy + 14), P(290 - i * 3, yy), stroke: st(dark, 1.8pt))
  }
  // 中央细管
  draw.line(P(200, 70), P(200, 560), stroke: st(ink, 2.2pt))
  draw.line(P(213, 70), P(213, 560), stroke: st(ink, 2.2pt))
  // 金属球
  draw.circle(P(198, 655), radius: 38 * u, fill: rgb("#c8c4bc"), stroke: st(rgb("#8c887e"), 2.0pt))
  draw.circle(P(186, 644), radius: 14 * u, fill: rgb("#eeeae2"), stroke: none)

  // ================= 右：三柱压力示意 =================
  // 三根立柱
  for (x0, x1) in ((740, 830), (880, 975), (1050, 1145)) {
    draw.rect(P(x0, 25), P(x1, 905), fill: rgb("#ececec"), stroke: st(ink, 2.4pt))
    draw.rect(P(x0 - 8, 905), P(x1 + 8, 938), fill: rgb("#b4b4b4"), stroke: none)
  }
  // 蓝色液面线
  for (xa, xb, y, tx) in ((742, 830, 78, 795), (882, 975, 72, 972), (1052, 1145, 78, 1142)) {
    draw.line(P(xa, y), P(xb, y), stroke: st(blue, 2.4pt))
    wtri(tx, y)
  }
  // 黄色小球
  draw.circle(P(795, 62), radius: 36 * u, fill: yellow, stroke: none)
  draw.circle(P(958, 104), radius: 32 * u, fill: yellow, stroke: none)
  draw.circle(P(1110, 630), radius: 18 * u, fill: yellow, stroke: none)

  // 虚线（液面基准）
  draw.line(P(760, 72), P(1015, 72), stroke: st(ink, 1.4pt, dash: (2pt, 3pt)))
  draw.line(P(1015, 72), P(1040, 56), stroke: st(ink, 2.2pt))
  // 底部基准线
  draw.line(P(690, 880), P(1180, 880), stroke: st(ink, 1.8pt))

  // z 轴箭头（左下）
  draw.line(P(600, 885), P(600, 785), stroke: st(ink, 2.4pt),
    mark: (end: "triangle", scale: 1.0, fill: ink))
  txt(585, 772, [$z$], size: 14pt)

  // 标注 z1、z2、z3
  txt(855, 490, [$z#sub[1]$], size: 15pt)
  txt(1045, 480, [$z#sub[2]$], size: 15pt)
  txt(1108, 560, [$z#sub[3]$], size: 15pt)
})
