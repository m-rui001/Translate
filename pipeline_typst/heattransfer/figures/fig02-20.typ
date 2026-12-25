// =====================================================================
// 图 2.20 —— 锯末/松木复合保温层及其并联热阻网络
// 原图：figures/fig02-20.png（1371×803 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let Hpx = 803
#let u = W / 1371
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#let hres(x0, x1, y, amp: 11) = {
  let pts = ()
  for i in range(11) {
    let x = x0 + (x1 - x0) * i / 10
    let dy = if calc.rem(i, 2) == 1 { -amp } else { 0 }
    pts.push(P(x, y + dy))
  }
  draw.line(..pts, stroke: 1.8pt)
}

#context canvas({
  draw.rect(P(0, 0), P(1371, 803), fill: white, stroke: none)

  // ================= 左：复合层构型 =================
  let x0 = 140
  let x1 = 380
  let y0 = 120
  let y1 = 590
  // 左右表面（粗竖线）
  draw.line(P(x0, y0), P(x0, y1), stroke: 4pt)
  draw.line(P(x1, y0), P(x1, y1), stroke: 4pt)

  // 分层交替：锯末（波浪线层）与松木（点状层）
  // 顶板
  draw.line(P(x0, y0), P(x1, y0), stroke: 1.8pt)
  // 第 1 段锯末
  draw.content(P(260, 105), text(size: fs(21))[锯末], anchor: "center")
  for r in range(5) {
    let yy = 145 + r * 18
    draw.line(..(P(x0 + 15, yy), P(x0 + 80, yy + 5), P(x0 + 150, yy - 3), P(x1 - 15, yy + 2)), curve: "catmull-rom", stroke: 1.2pt)
  }
  // 分隔线
  draw.line(P(x0, 225), P(x1, 225), stroke: 1.4pt)
  // 松木点层 1
  for ix in range(10) {
    for iy in range(5) {
      draw.circle(P(x0 + 20 + ix * 24, 238 + iy * 12), radius: 1.4 * u * 1cm, fill: black, stroke: none)
    }
  }
  draw.line(P(x0, 305), P(x1, 305), stroke: 1.4pt)
  // 锯末层 2
  for r in range(5) {
    let yy = 325 + r * 16
    draw.line(..(P(x0 + 12, yy), P(x0 + 80, yy + 4), P(x0 + 160, yy - 3), P(x1 - 12, yy + 2)), curve: "catmull-rom", stroke: 1.2pt)
  }
  draw.line(P(x0, 400), P(x1, 400), stroke: 1.4pt)
  // 松木点层 2
  for ix in range(10) {
    for iy in range(5) {
      draw.circle(P(x0 + 20 + ix * 24, 415 + iy * 12), radius: 1.4 * u * 1cm, fill: black, stroke: none)
    }
  }
  draw.line(P(x0, 480), P(x1, 480), stroke: 1.4pt)
  // 锯末层 3
  for r in range(5) {
    let yy = 498 + r * 16
    draw.line(..(P(x0 + 12, yy), P(x0 + 80, yy + 4), P(x0 + 160, yy - 3), P(x1 - 12, yy + 2)), curve: "catmull-rom", stroke: 1.2pt)
  }
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.8pt)
  // 空白段（最底部，带两线）
  draw.content(P(260, 615), text(size: fs(20))[松木], anchor: "center")

  // 两侧温度与对流
  draw.content(P(60, 190), text(size: fs(20))[$(T_infinity)_l$], anchor: "center")
  draw.content(P(460, 220), text(size: fs(20))[$(T_infinity)_r$], anchor: "center")
  draw.content(P(85, 265), text(size: fs(21))[$overline(h)$], anchor: "center")
  draw.content(P(420, 290), text(size: fs(21))[$overline(h)$], anchor: "center")

  // Ap / As 截面标注（左侧/右侧双箭头）
  draw.line(P(100, 245), P(100, 320), stroke: 1.2pt)
  draw.line(P(100, 245), P(92, 262), stroke: 1.2pt)
  draw.line(P(100, 245), P(108, 262), stroke: 1.2pt)
  draw.line(P(100, 320), P(92, 303), stroke: 1.2pt)
  draw.line(P(100, 320), P(108, 303), stroke: 1.2pt)
  draw.content(P(65, 350), text(size: fs(20))[$A_p$], anchor: "center")
  draw.line(P(430, 420), P(430, 480), stroke: 1.2pt)
  draw.line(P(430, 420), P(422, 437), stroke: 1.2pt)
  draw.line(P(430, 420), P(438, 437), stroke: 1.2pt)
  draw.line(P(430, 480), P(422, 463), stroke: 1.2pt)
  draw.line(P(430, 480), P(438, 463), stroke: 1.2pt)
  draw.content(P(465, 505), text(size: fs(20))[$A_s$], anchor: "center")

  // 底部 L 尺寸线
  draw.line(P(x0, 680), P(x1, 680), stroke: 1.4pt)
  draw.line(P(x0, 680), P(x0 + 18, 672), stroke: 1.4pt)
  draw.line(P(x0, 680), P(x0 + 18, 688), stroke: 1.4pt)
  draw.line(P(x1, 680), P(x1 - 18, 672), stroke: 1.4pt)
  draw.line(P(x1, 680), P(x1 - 18, 688), stroke: 1.4pt)
  draw.line(P(x0, 650), P(x0, 700), stroke: 1.2pt)
  draw.line(P(x1, 650), P(x1, 700), stroke: 1.2pt)
  draw.content(P(260, 705), text(size: fs(21))[$L$], anchor: "center")
  draw.content(P(260, 760), text(size: fs(21))[构型], anchor: "center")

  // ================= 右：并联热阻网络 =================
  let cx0 = 640
  let cx1 = 1150
  let yT = 250
  let yM = 330
  let yB = 510
  let yT2 = 280
  let yB2 = 430
  // 主干线
  draw.line(P(cx0, yM), P(690, yM), stroke: 2pt)
  hres(690, 760, yM)
  draw.line(P(760, yM), P(790, yM), stroke: 2pt)
  draw.line(P(790, yM), P(790, yT2), stroke: 2pt)
  draw.line(P(790, yM), P(790, yB2), stroke: 2pt)
  draw.line(P(790, yT2), P(820, yT2), stroke: 2pt)
  hres(820, 870, yT2)
  draw.line(P(870, yT2), P(900, yT2), stroke: 2pt)
  draw.line(P(900, yT2), P(900, yB2), stroke: 2pt)
  draw.line(P(900, yB2), P(870, yB2), stroke: 2pt)
  hres(870, 820, yB2)
  draw.line(P(820, yB2), P(790, yB2), stroke: 2pt)
  draw.line(P(900, yM), P(940, yM), stroke: 2pt)
  hres(940, 1010, yM)
  draw.line(P(1010, yM), P(cx1, yM), stroke: 2pt)

  // 回路外框与电池
  draw.line(P(cx0, yM), P(cx0, yB), stroke: 2pt)
  draw.line(P(cx1, yM), P(cx1, yB), stroke: 2pt)
  draw.line(P(cx0, yB), P(860, yB), stroke: 2pt)
  draw.line(P(970, yB), P(cx1, yB), stroke: 2pt)
  for i in range(4) {
    let x = 870 + i * 18
    let h = if calc.rem(i, 2) == 0 { 46 } else { 26 }
    draw.line(P(x, yB - h / 2), P(x, yB + h / 2), stroke: 2.6pt)
  }
  draw.content(P(910, 570), text(size: fs(21))[$Delta T = T_(infinity l) - T_(infinity r)$], anchor: "center")

  // 热阻公式标签
  draw.content(P(725, 230), text(size: fs(20))[$R_t = 1 \/ (overline(h) A)$], anchor: "center")
  draw.content(P(845, 200), text(size: fs(19))[$R_t = L \/ (k_p A_p)$], anchor: "center")
  draw.content(P(845, 470), text(size: fs(19))[$R_t = L \/ (k_s A_s)$], anchor: "center")
  draw.content(P(975, 230), text(size: fs(20))[$R_t = 1 \/ (overline(h) A)$], anchor: "center")
  draw.content(P(900, 760), text(size: fs(21))[热路], anchor: "center")
})
