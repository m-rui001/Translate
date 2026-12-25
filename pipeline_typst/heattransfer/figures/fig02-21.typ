// =====================================================================
// 图 2.21 —— 新管道与结垢老化管道的截面几何（管内对流+保温层）
// 原图：figures/fig02-21.png（1640×741 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let Hpx = 741
#let u = W / 1640
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 绘制环带剖面条纹（位于 r1..r2 之间，以 cx,cy 为圆心）
#let ring-fill(cx, cy, r1, r2, n: 36) = {
  for i in range(n) {
    let a = i / n * 2 * calc.pi
    let a2 = a + 0.6
    draw.line(
      P(cx + r1 * calc.cos(a), cy + r1 * calc.sin(a)),
      P(cx + r2 * calc.cos(a2), cy + r2 * calc.sin(a2)),
      stroke: 0.9pt,
    )
  }
}

// 绘制一个带厚度的环壁（层 r1..r2）
#let ring(cx, cy, r1, r2, stroke-w: 2pt) = {
  draw.circle(P(cx, cy), radius: r2 * u * 1cm, fill: none, stroke: stroke-w)
  draw.circle(P(cx, cy), radius: r1 * u * 1cm, fill: none, stroke: stroke-w)
}

#context canvas({
  draw.rect(P(0, 0), P(1640, 741), fill: white, stroke: none)

  // ================= 新管（New pipe） =================
  let cx1 = 400
  let cy1 = 350
  let r_i1 = 105
  let r_o1 = 155
  let r_out1 = 280
  // 外保温层（点状）
  ring-fill(cx1, cy1, r_o1, r_out1, n: 70)
  ring(cx1, cy1, r_o1, r_out1, stroke-w: 2pt)
  // 管壁
  ring-fill(cx1, cy1, r_i1, r_o1, n: 40)
  ring(cx1, cy1, r_i1, r_o1, stroke-w: 2pt)
  // 十字中心
  draw.line(P(cx1 - 315, cy1), P(cx1 + 315, cy1), stroke: 1.2pt)
  draw.line(P(cx1, cy1 - 300), P(cx1, cy1 + 300), stroke: 1.2pt)
  // 内腔
  draw.circle(P(cx1, cy1), radius: r_i1 * u * 1cm, fill: white, stroke: 2pt)

  // 标注
  draw.line(P(cx1 - 40, cy1 - 40), P(cx1 - 165, cy1 - 250), stroke: 1.4pt)
  draw.line(P(cx1 - 165, cy1 - 250), P(cx1 - 220, cy1 - 250), stroke: 1.4pt)
  draw.content(P(cx1 - 230, cy1 - 250), text(size: fs(21))[$r_i$], anchor: "east")
  draw.line(P(cx1 + 100, cy1 + 30), P(cx1 + 200, cy1 + 130), stroke: 1.4pt)
  draw.line(P(cx1 + 200, cy1 + 130), P(cx1 + 250, cy1 + 130), stroke: 1.4pt)
  draw.content(P(cx1 + 260, cy1 + 130), text(size: fs(21))[$r_o$], anchor: "west")
  draw.content(P(cx1 + 10, cy1 + 45), text(size: fs(21))[$r$], anchor: "center")
  draw.line(P(cx1, cy1), P(cx1 + 60, cy1 + 55), stroke: 1.2pt)
  draw.content(P(cx1, cy1 + 160), text(size: fs(23))[$overline(h)_i$], anchor: "center")

  // Pipe 标注引线
  draw.line(P(cx1 + 100, cy1 - 130), P(cx1 + 180, cy1 - 250), stroke: 1.4pt)
  draw.line(P(cx1 + 180, cy1 - 250), P(cx1 + 230, cy1 - 250), stroke: 1.4pt)
  draw.content(P(cx1 + 245, cy1 - 250), text(size: fs(23))[管道], anchor: "west")

  draw.content(P(cx1, 720), text(size: fs(22))[新管], anchor: "center")

  // ================= 老化管（Older pipe） =================
  let cx2 = 1150
  let cy2 = 350
  let r_i2 = 105
  let r_s1 = 130
  let r_p2 = 155
  let r_out2 = 280
  // 外保温（点状）
  ring-fill(cx2, cy2, r_s1, r_out2, n: 70)
  ring(cx2, cy2, r_s1, r_out2, stroke-w: 2pt)
  // 管壁
  ring-fill(cx2, cy2, r_p2, r_s1, n: 40)
  ring(cx2, cy2, r_p2, r_s1, stroke-w: 2pt)
  // 结垢层（Scale）
  ring-fill(cx2, cy2, r_i2, r_p2, n: 36)
  ring(cx2, cy2, r_i2, r_p2, stroke-w: 2pt)
  // 内腔
  draw.circle(P(cx2, cy2), radius: r_i2 * u * 1cm, fill: white, stroke: 2pt)
  // 十字中心
  draw.line(P(cx2 - 315, cy2), P(cx2 + 315, cy2), stroke: 1.2pt)
  draw.line(P(cx2, cy2 - 300), P(cx2, cy2 + 300), stroke: 1.2pt)

  // 标注
  draw.content(P(cx2 - 110, cy2 - 40), text(size: fs(21))[$r_p$], anchor: "center")
  draw.line(P(cx2 - 80, cy2 - 35), P(cx2 - 55, cy2 - 10), stroke: 1.2pt)
  draw.content(P(cx2 - 50, cy2 + 130), text(size: fs(21))[$r_i$], anchor: "center")
  draw.line(P(cx2 - 55, cy2 + 125), P(cx2 - 40, cy2 + 80), stroke: 1.2pt)
  draw.content(P(cx2 + 230, cy2 + 130), text(size: fs(21))[$r_o$], anchor: "center")
  draw.line(P(cx2 + 165, cy2 + 120), P(cx2 + 100, cy2 + 50), stroke: 1.2pt)
  draw.content(P(cx2 + 20, cy2 + 175), text(size: fs(23))[$overline(h)_i$], anchor: "center")

  // 层标注
  draw.line(P(cx2 - 90, cy2 - 180), P(cx2 - 180, cy2 - 250), stroke: 1.4pt)
  draw.line(P(cx2 - 180, cy2 - 250), P(cx2 - 230, cy2 - 250), stroke: 1.4pt)
  draw.content(P(cx2 - 245, cy2 - 250), text(size: fs(21))[保温层], anchor: "east")
  draw.line(P(cx2 + 80, cy2 + 170), P(cx2 + 150, cy2 + 250), stroke: 1.4pt)
  draw.line(P(cx2 + 150, cy2 + 250), P(cx2 + 200, cy2 + 250), stroke: 1.4pt)
  draw.content(P(cx2 + 215, cy2 + 250), text(size: fs(21))[水垢], anchor: "west")

  draw.content(P(cx2, 680), text(size: fs(22))[旧管], anchor: "center")
  draw.content(P(cx2, 720), text(size: fs(22))[（使用一段时间后）], anchor: "center")
})
