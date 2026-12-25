// 图 8.2 竖直受热板上的自然对流（温度剖面、速度剖面与浮力平衡）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15.02cm, height: 7.98cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1666
#let ph = 861
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.8pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 竖直加热板（粗竖线 + 右侧短剖面线）
  let wx = 585.0
  draw.line(P(wx, 80), P(wx, 830), stroke: 3.4pt)
  for k in range(0, 42) {
    let y = 90 + k * 17.5
    draw.line(P(wx, y), P(wx + 16, y - 10), stroke: 1.4pt)
  }
  // x 轴（向上，沿板面）
  arrow((wx, 110), (wx, 45), stroke: 2.6pt)
  L(wx, 35, [x], size: 14pt)
  L(510, 830, [x = 0], size: 13pt)
  // ===== 上半：温度剖面 =====
  // T 轴（水平向右）
  arrow((620, 290), (855, 290), stroke: 2.6pt)
  L(870, 290, [y], size: 14pt)
  L(505, 185, $T_w$, size: 14pt)
  draw.line(P(540, 185), P(700, 185), stroke: 2.0pt)
  let tprof = ()
  let tpts = ((wx, 140), (wx + 35, 190), (wx + 85, 235), (wx + 150, 270), (wx + 215, 285), (wx + 245, 290))
  for p in tpts { tprof.push(P(p.at(0), p.at(1))) }
  draw.line(..tprof, stroke: 2.6pt)
  L(505, 420, $T_infinity$, size: 14pt)
  draw.line(P(540, 420), P(wx + 250, 420), stroke: 2.0pt)
  // 温度曲线：过 Tw 与 T∞（更高 x 处趋于 T∞）
  let tprof2 = ()
  let tpts2 = ((695, 185), (710, 240), (740, 290), (790, 335), (wx + 245, 380), (wx + 255, 420))
  for p in tpts2 { tprof2.push(P(p.at(0), p.at(1))) }
  draw.line(..tprof2, stroke: 2.6pt)
  // 速度剖面（下半）
  // u 轴水平
  arrow((620, 640), (855, 640), stroke: 2.6pt)
  L(870, 640, [y], size: 14pt)
  // 自由流边界曲线（竖直）
  let bnd = ()
  let bpts = ((wx + 250, 120), (wx + 250, 380), (wx + 245, 460), (wx + 230, 540), (wx + 170, 600), (wx + 90, 625), (wx + 40, 640), (wx + 25, 680), (wx + 20, 740), (wx + 30, 800), (wx + 70, 830))
  for p in bpts { bnd.push(P(p.at(0), p.at(1))) }
  draw.line(..bnd, stroke: 2.6pt)
  // 近壁速度峰（钟形）
  let ucurve = ()
  let upts = ((wx, 640), (wx + 48, 560), (wx + 80, 600), (wx + 110, 680), (wx + 140, 720), (wx + 170, 730), (wx + 190, 700), (wx + 215, 640))
  for p in upts { ucurve.push(P(p.at(0), p.at(1))) }
  draw.line(..ucurve, stroke: 2.6pt)
  // 竖直 u 轴箭头（向上）
  arrow((730, 560), (730, 440), stroke: 2.2pt)
  L(700, 645, [u], size: 14pt)
  // ===== 右侧公式 =====
  L(1070, 235, [$ - 1/rho (d p) / (d x) = 1/rho rho_infinity g $], size: 17pt)
  L(1000, 400, [$ - 1/rho (d p) / (d x) - g = - (1 - rho_infinity / rho) g $], size: 17pt)
  L(1230, 530, [$ approx beta g (T - T_infinity) $], size: 17pt)
  // 右侧重力说明与箭头
  arrow((1015, 800), (1015, 540), stroke: 2.6pt)
  L(1080, 585, [重力 g：当 g], size: 15pt, anchor: "start")
  L(1080, 630, [与 x 轴反向], size: 15pt, anchor: "start")
  L(1080, 675, [（此处向下）时，], size: 15pt, anchor: "start")
  L(1080, 720, [取其为], size: 15pt, anchor: "start")
  L(1080, 765, [负值。], size: 15pt, anchor: "start")
  // 左下标题
  L(30, 780, [加热板], size: 16pt, anchor: "start")
  L(30, 830, [自然对流。], size: 16pt, anchor: "start")
})
