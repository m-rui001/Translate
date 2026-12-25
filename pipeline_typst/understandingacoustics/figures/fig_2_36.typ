// =====================================================================
// 图 2.36 —— 球腔内的竖直细管与小球（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_36.png（401×400 px）
//
// 大圆（球腔截面）内有一条贯穿上下的竖直虚线细管（上下端为椭圆口），
// 管内上部有一小球，一根竖直向上的箭头由下方指向小球。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 401
#let H = 400
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 椭圆折线
#let ell(cx, cy, rx, ry, n: 60) = {
  let pts = ()
  for i in range(0, n) {
    let a = 2 * calc.pi * i / n
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, stroke: stroke(paint: ink, thickness: 1.6pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 外球腔 ----------
  draw.circle(P(200, 200), radius: 192 * u, stroke: stroke(paint: ink, thickness: 3pt))

  // ---------- 竖直细管（虚线两侧壁） ----------
  draw.line(P(166, 20), P(166, 382), stroke: (paint: ink, thickness: 2pt, dash: (5pt, 4pt)))
  draw.line(P(234, 20), P(234, 382), stroke: (paint: ink, thickness: 2pt, dash: (5pt, 4pt)))
  // 上下管口椭圆
  ell(200, 20, 34, 11)
  ell(200, 382, 34, 11)

  // ---------- 管内小球与向上箭头 ----------
  draw.circle(P(200, 58), radius: 11 * u, stroke: stroke(paint: ink, thickness: 1.6pt), fill: white)
  draw.line(P(200, 190), P(200, 70), stroke: stroke(paint: ink, thickness: 2pt), mark: (end: "stealth", scale: 1.1))
})
