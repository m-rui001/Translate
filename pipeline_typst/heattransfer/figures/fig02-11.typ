// =====================================================================
// 图 2.11 —— 带对流边界的圆筒壁：几何与无量纲温度解答
// 原图：figures/fig02-11.png（1445×767 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 767
#let u = W / 1445
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14.51cm, height: 7.52cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1445, 767), fill: white, stroke: none)

  // ================= 左：几何示意 =================
  let cx = 130
  let cy = 350
  // 圆心星号
  // 圆心星号标记
  draw.line(P(cx - 18, cy), P(cx + 18, cy), stroke: 2pt)
  draw.line(P(cx, cy - 18), P(cx, cy + 18), stroke: 2pt)
  draw.line(P(cx - 12, cy - 12), P(cx + 12, cy + 12), stroke: 2pt)
  draw.line(P(cx - 12, cy + 12), P(cx + 12, cy - 12), stroke: 2pt)
  // 内、外圆弧（右侧开口弧）
  draw.arc(P(cx, cy), radius: 200 * u * 1cm, start: 115deg, stop: 245deg, stroke: 2.2pt)
  draw.arc(P(cx, cy), radius: 300 * u * 1cm, start: 25deg, stop: 65deg, stroke: 2.2pt)
  // 径向箭头
  draw.line(P(cx, cy), P(cx + 260, cy - 120), stroke: 1.8pt)
  draw.line(P(cx + 260, cy - 120), P(cx + 235, cy - 112), stroke: 1.8pt)
  draw.line(P(cx + 260, cy - 120), P(cx + 240, cy - 135), stroke: 1.8pt)
  draw.line(P(cx, cy), P(cx + 280, cy + 85), stroke: 1.8pt)
  draw.line(P(cx + 280, cy + 85), P(cx + 255, cy + 82), stroke: 1.8pt)
  draw.line(P(cx + 280, cy + 85), P(cx + 262, cy + 100), stroke: 1.8pt)

  // 标注
  draw.content(P(cx + 70, cy - 215), text(size: fs(21))[$T_i$], anchor: "center")
  draw.line(P(cx + 90, cy - 205), P(cx + 135, cy - 170), stroke: 1.2pt)
  draw.content(P(cx + 315, cy - 140), text(size: fs(21))[$r_o$], anchor: "center")
  draw.line(P(cx + 290, cy - 130), P(cx + 260, cy - 120), stroke: 1.2pt)
  draw.content(P(cx + 250, cy + 180), text(size: fs(21))[$r_i$], anchor: "center")
  draw.line(P(cx + 240, cy + 160), P(cx + 190, cy + 110), stroke: 1.2pt)
  draw.content(P(cx + 360, cy + 45), text(size: fs(24))[$overline(h)$], anchor: "center")
  draw.content(P(cx + 400, cy + 200), text(size: fs(22))[$(T_infinity)$], anchor: "center")
  // 外弧/内弧标注引线
  draw.line(P(cx - 180, cy - 80), P(cx - 120, cy - 150), stroke: 1.2pt)
  draw.line(P(cx + 160, cy + 260), P(cx + 90, cy + 225), stroke: 1.2pt)

  draw.content(P(240, 760), text(size: fs(21))[构型], anchor: "center")

  // ================= 右：解（无量纲温度） =================
  let gx0 = 620
  let gx1 = 1080
  let gy0 = 190
  let gy1 = 660
  // 图框
  draw.rect(P(gx0, gy0), P(gx1, gy1), fill: white, stroke: 2pt)

  // 纵轴标注
  draw.content(P(510, 400), text(size: fs(23))[$(T - T_i) / (T_infinity - T_i)$], anchor: "center")
  // 横轴标注
  draw.content(P(850, 750), text(size: fs(22))[$r \/ r_i$], anchor: "center")

  // 纵轴刻度 0, 0.5, 1.0
  draw.content(P(600, gy1), text(size: fs(20))[0], anchor: "east")
  draw.content(P(600, (gy0 + gy1) / 2), text(size: fs(20))[0.5], anchor: "east")
  draw.content(P(600, gy0), text(size: fs(20))[1.0], anchor: "east")
  draw.line(P(gx0 - 10, (gy0 + gy1) / 2), P(gx0, (gy0 + gy1) / 2), stroke: 1.4pt)
  draw.line(P(gx0 - 10, gy0), P(gx0, gy0), stroke: 1.4pt)
  // 横轴刻度 0, 1, 2
  let xAt(v) = gx0 + v / 2 * (gx1 - gx0)
  for v in (0, 1, 2) {
    draw.line(P(xAt(v), gy1), P(xAt(v), gy1 - 12), stroke: 1.4pt)
    draw.content(P(xAt(v), gy1 + 35), text(size: fs(20))[#v], anchor: "center")
  }
  draw.line(P(xAt(1), gy0), P(xAt(1), gy0 + 12), stroke: 1.4pt)
  draw.line(P(xAt(2), (gy0 + gy1) / 2), P(xAt(2) - 12, (gy0 + gy1) / 2), stroke: 1.4pt)

  // 三条解答直线，均从 (1,0) 出发
  let x1 = xAt(1)
  let y0 = gy1
  // Bi = 10
  draw.line(P(x1, y0), P(xAt(2), gy0 + 0), stroke: 1.8pt)
  draw.content(P(xAt(2) - 20, gy0 + 32), text(size: fs(20))[Bi = 10], anchor: "east")
  // Bi = 1.0
  draw.line(P(x1, y0), P(xAt(2), (gy0 + gy1) / 2), stroke: 1.8pt)
  draw.content(P(xAt(2) - 20, (gy0 + gy1) / 2 + 32), text(size: fs(20))[Bi = 1.0], anchor: "east")
  // Bi = 0.1
  draw.line(P(x1, y0), P(xAt(2), gy1 - 30), stroke: 1.8pt)
  draw.content(P(xAt(2) - 20, gy1 - 55), text(size: fs(20))[Bi = 0.1], anchor: "east")

  draw.content(P(850, 765), text(size: fs(21))[解], anchor: "center")
})
