// =====================================================================
// 图 6.12 —— 正六边形膜等效为圆形膜（等效半径 2a = 1.82 b）
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_12.png（874×366 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 874
#let Hp = 366
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")

#let ink = luma(20)
#let dash-stroke = (paint: ink, thickness: 0.8pt, dash: (6pt, 4pt))

// 六边形顶点（平顶平底、左右尖角）
#let hexagon(cx, cy, R, angle: 0deg) = {
  let pts = ()
  for i in range(0, 6) {
    let a = 60deg * i + angle
    pts.push(P(cx + R * calc.cos(a), cy - R * calc.sin(a)))
  }
  pts
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ================= 左侧：正六边形 =================
  let lx = 137
  let ly = 178
  let R = 150
  // 六边形（平顶平底）
  let hp = hexagon(lx, ly, R, angle: 30deg)
  draw.line(..hp, close: true, stroke: 1.4pt + ink, fill: white)
  // 三条对角线（虚线）
  for i in range(0, 3) {
    let a = hp.at(i)
    let b = hp.at(i + 3)
    draw.line(a, b, stroke: dash-stroke)
  }
  // 下方等边三角形：中心 + 底部两顶点（密点填充）
  let bl = hp.at(3)
  let br = hp.at(4)
  let cpt = P(lx, ly)
  draw.line(cpt, bl, br, close: true, fill: luma(175), stroke: 1.0pt + ink)
  // 用细点纹表示密集阴影：叠加小点在三角形内
  for i in range(0, 16) {
    let t = i / 16
    for j in range(0, 16 - i) {
      let w = (1 - i / 16) * (13 - j) / 13
      let xp = lx - R * 0.5 * t + w * R * 0.5 * 2 / 13 * j
      let yp = ly + 75 * t
      if yp < ly + 150 {
        draw.circle(P(xp, yp), radius: 1.1 * u, fill: ink, stroke: none)
      }
    }
  }
  // 底边标注 b
  draw.line(P(bl.at(0) / u, 330), P(br.at(0) / u, 330), stroke: 0.8pt + ink)
  let bx0 = 87
  let bx1 = 270
  draw.line(P(bx0, 330), P(bx1, 330), stroke: 0.8pt + ink)
  draw.line(P(bx0, 324), P(bx0, 342), stroke: 0.8pt + ink)
  draw.line(P(bx1, 324), P(bx1, 342), stroke: 0.8pt + ink)
  draw.line(P(bx0, 330), P(bx0 + 11, 325), stroke: 0.8pt + ink)
  draw.line(P(bx0, 330), P(bx0 + 11, 335), stroke: 0.8pt + ink)
  draw.line(P(bx1, 330), P(bx1 - 11, 325), stroke: 0.8pt + ink)
  draw.line(P(bx1, 330), P(bx1 - 11, 335), stroke: 0.8pt + ink)
  draw.content(P(180, 348), text(size: 12pt, style: "italic")[b], anchor: "center")

  // ================= 中间的转换箭头 =================
  draw.line(
    P(345, 160), P(455, 160), P(455, 128), P(490, 180), P(455, 232), P(455, 200), P(345, 200),
    close: true, stroke: 1.4pt + ink, fill: white,
  )
  draw.rect(P(345, 160), P(362, 200), stroke: 0.9pt + ink, fill: luma(215))

  // ================= 右侧：外切圆与等效圆 =================
  let rx = 700
  let ry = 178
  let Rr = 150
  // 灰色外切六边形（平顶）
  let hg = hexagon(rx, ry, Rr / calc.cos(30deg), angle: 30deg)
  draw.line(..hg, close: true, stroke: 0.8pt + luma(160))
  // 圆
  draw.circle(P(rx, ry), radius: Rr * u, stroke: 1.4pt + ink, fill: none)
  // 三条径向虚线（水平 + 两条斜线）
  draw.line(P(rx - Rr, ry), P(rx + Rr, ry), stroke: dash-stroke)
  for a in (60deg, 120deg) {
    draw.line(
      P(rx + Rr * calc.cos(a), ry - Rr * calc.sin(a)),
      P(rx - Rr * calc.cos(a), ry + Rr * calc.sin(a)),
      stroke: dash-stroke,
    )
  }
  // 底部标注 2a = 1.82b
  let dx0 = 535
  let dx1 = 855
  draw.line(P(dx0, 330), P(dx1, 330), stroke: 0.8pt + ink)
  draw.line(P(dx0, 324), P(dx0, 342), stroke: 0.8pt + ink)
  draw.line(P(dx1, 324), P(dx1, 342), stroke: 0.8pt + ink)
  draw.line(P(dx0, 330), P(dx0 + 11, 325), stroke: 0.8pt + ink)
  draw.line(P(dx0, 330), P(dx0 + 11, 335), stroke: 0.8pt + ink)
  draw.line(P(dx1, 330), P(dx1 - 11, 325), stroke: 0.8pt + ink)
  draw.line(P(dx1, 330), P(dx1 - 11, 335), stroke: 0.8pt + ink)
  draw.content(P(695, 348), text(size: 12pt)[$2a = 1.82 b$], anchor: "center")
})
