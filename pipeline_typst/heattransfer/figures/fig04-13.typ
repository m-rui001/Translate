// =====================================================================
// 图 4.13 —— 各种形状肋片的肋效率曲线对比
// 原图：figures/fig04-13.png（1143×2178 px）
// 上：等厚度环形肋与双曲线形肋；下：四种直肋（等厚/三角/抛物线/双曲线）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let Hpx = 2178
#let u = W / 1143
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1143, 2178), fill: white, stroke: none)

  // ================= 上图 =================
  let x0 = 170
  let x1 = 900
  let y0 = 140
  let y1 = 480
  draw.line(P(x0, y1), P(x0, y0), stroke: 2pt)
  draw.line(P(x0, y1), P(x1, y1), stroke: 2pt)
  draw.line(P(x0, y0), P(x0 - 8, y0 + 18), stroke: 2pt)
  draw.line(P(x0, y0), P(x0 + 8, y0 + 18), stroke: 2pt)
  draw.line(P(x1, y1), P(x1 - 18, y1 - 8), stroke: 2pt)
  draw.line(P(x1, y1), P(x1 - 18, y1 + 8), stroke: 2pt)
  // 纵轴标题
  draw.content(P(55, 310), rotate(-90deg, reflow: true, text(size: fs(17))[翅片效率 $eta_f$（%）]), anchor: "center")
  // 刻度 y: 0,20,40,60,80,100
  for v in (0, 20, 40, 60, 80, 100) {
    let yy = y1 - v / 100 * (y1 - y0)
    draw.line(P(x0 - 10, yy), P(x0, yy), stroke: 1.2pt)
    draw.content(P(x0 - 18, yy), text(size: fs(15))[#v], anchor: "east")
  }
  // 刻度 x: 0..3
  for v in (0, 0.5, 1.0, 1.5, 2.0, 2.5, 3.0) {
    let xx = x0 + v / 3 * (x1 - x0)
    draw.line(P(xx, y1), P(xx, y1 + 10), stroke: 1.2pt)
    draw.content(P(xx, y1 + 32), text(size: fs(15))[#v], anchor: "center")
  }
  draw.content(P(600, y1 + 65), text(size: fs(17))[$m L sqrt(L\/P) = sqrt(h L^3 \/ k A)$], anchor: "center")

  // 五条下降曲线（示意，r2/r1 = 1, 2, 4 等）
  let curves = (0.012, 0.018, 0.024, 0.030, 0.038)
  for k in range(curves.len()) {
    let a = curves.at(k)
    let pts = ()
    for i in range(31) {
      let t = i / 30 * 3
      let eta = 100 * calc.exp(-a * t * t) / (1 + 0.25 * t)
      if eta > 100 { eta = 100 }
      pts.push(P(x0 + t / 3 * (x1 - x0), y1 - eta / 100 * (y1 - y0)))
    }
    draw.line(..pts, curve: "catmull-rom", stroke: if k == 0 { 2pt } else { 1.4pt })
  }

  // 右侧曲线标注
  draw.content(P(x0 + 90, y0 + 30), text(size: fs(16))[$r_2 / r_1 = 1$], anchor: "west")
  draw.content(P(x0 + 380, y0 + 200), text(size: fs(16))[$r_2 / r_1 = 2$], anchor: "west")
  draw.content(P(x0 + 480, y0 + 300), text(size: fs(16))[$r_2 / r_1 = 4$], anchor: "west")
  draw.content(P(x0 + 600, y0 + 100), text(size: fs(16))[虚线], anchor: "west")
  draw.content(P(x0 + 600, y0 + 130), text(size: fs(16))[线], anchor: "west")

  // 小插图：等厚度环形肋（solid）与双曲线肋（dashed）
  // 插 1：环形肋截面
  draw.rect(P(x0 + 100, y0 + 230), P(x0 + 140, y0 + 380), fill: rgb("#444"), stroke: 1.2pt)
  draw.line(P(x0 + 80, y0 + 270), P(x0 + 160, y0 + 250), stroke: 1.2pt)
  draw.line(P(x0 + 80, y0 + 360), P(x0 + 160, y0 + 335), stroke: 1.2pt)
  draw.content(P(x0 + 160, y0 + 225), text(size: fs(14))[r2], anchor: "west")
  draw.content(P(x0 + 160, y0 + 310), text(size: fs(14))[r1], anchor: "west")
  draw.content(P(x0 + 40, y0 + 315), text(size: fs(14))[实线], anchor: "west")
  draw.content(P(x0 + 40, y0 + 340), text(size: fs(14))[线], anchor: "west")
  // 插 2：双曲线肋截面
  draw.line(..(P(x0 + 160, y0 + 250), P(x0 + 190, y0 + 230), P(x0 + 210, y0 + 310), P(x0 + 195, y0 + 360), P(x0 + 160, y0 + 380)), close: true, fill: rgb("#444"), stroke: 1.2pt)
  draw.content(P(x0 + 215, y0 + 225), text(size: fs(14))[r2], anchor: "west")
  draw.content(P(x0 + 215, y0 + 310), text(size: fs(14))[r1], anchor: "west")

  // 上图图注
  draw.content(
    P(160, 590),
    block(width: 700 * u * 1cm, {
      set text(size: fs(16))
      par(justify: true, leading: 0.8em)[
        等厚圆翅片与厚度反比于半径的双曲翅片比较（即 $r_2 \/ r_1 = r_1$，m 基于黑色所示面积 A。）
      ]
    }),
    anchor: "north-west",
  )

  // ================= 下图 =================
  let hx0 = 170
  let hx1 = 900
  let hy0 = 980
  let hy1 = 1320
  draw.line(P(hx0, hy1), P(hx0, hy0), stroke: 2pt)
  draw.line(P(hx0, hy1), P(hx1, hy1), stroke: 2pt)
  draw.line(P(hx0, hy0), P(hx0 - 8, hy0 + 18), stroke: 2pt)
  draw.line(P(hx0, hy0), P(hx0 + 8, hy0 + 18), stroke: 2pt)
  draw.line(P(hx1, hy1), P(hx1 - 18, hy1 - 8), stroke: 2pt)
  draw.line(P(hx1, hy1), P(hx1 - 18, hy1 + 8), stroke: 2pt)
  draw.content(P(55, 1150), rotate(-90deg, reflow: true, text(size: fs(17))[翅片效率 $eta_f$（%）]), anchor: "center")
  for v in (0, 20, 40, 60, 80, 100) {
    let yy = hy1 - v / 100 * (hy1 - hy0)
    draw.line(P(hx0 - 10, yy), P(hx0, yy), stroke: 1.2pt)
    draw.content(P(hx0 - 18, yy), text(size: fs(15))[#v], anchor: "east")
  }
  for v in (0, 0.5, 1.0, 1.5, 2.0, 2.5, 3.0) {
    let xx = hx0 + v / 3 * (hx1 - hx0)
    draw.line(P(xx, hy1), P(xx, hy1 + 10), stroke: 1.2pt)
    draw.content(P(xx, hy1 + 32), text(size: fs(15))[#v], anchor: "center")
  }
  draw.content(P(600, hy1 + 65), text(size: fs(17))[$m L sqrt(L\/P) = sqrt(h L^3 \/ k A)$], anchor: "center")

  // 四条曲线（等厚/三角/抛物线/双曲线）
  let curves2 = (0.010, 0.014, 0.018, 0.022)
  for k in range(curves2.len()) {
    let a = curves2.at(k)
    let pts = ()
    for i in range(31) {
      let t = i / 30 * 3
      let eta = 100 * calc.exp(-a * t * t) / (1 + 0.12 * t)
      if eta > 100 { eta = 100 }
      pts.push(P(hx0 + t / 3 * (hx1 - hx0), hy1 - eta / 100 * (hy1 - hy0)))
    }
    draw.line(..pts, curve: "catmull-rom", stroke: if k == 0 { 2pt } else { 1.4pt })
  }
  // 小插图：四种直肋截面
  let ins = ((220, 1080), (310, 1060), (400, 1030), (490, 1010))
  for j in range(4) {
    let x = ins.at(j).at(0)
    let y = ins.at(j).at(1)
    if j == 0 {
      draw.rect(P(x - 12, y), P(x + 12, y + 110), fill: rgb("#444"), stroke: 1.2pt)
    } else if j == 1 {
      draw.line(P(x - 18, y + 110), P(x, y), P(x + 18, y + 110), close: true, fill: rgb("#444"), stroke: 1.2pt)
    } else if j == 2 {
      draw.line(..(P(x - 16, y + 110), P(x - 16, y + 40), P(x, y), P(x + 16, y + 40), P(x + 16, y + 110)), close: true, fill: rgb("#444"), stroke: 1.2pt)
    } else {
      draw.line(..(P(x - 14, y + 110), P(x - 14, y + 50), P(x, y), P(x + 14, y + 50), P(x + 14, y + 110)), close: true, fill: rgb("#444"), stroke: 1.2pt)
    }
  }
  draw.content(P(390, 1190), text(size: fs(15))[图 4.12], anchor: "center")

  // 下图图注
  draw.content(
    P(160, 1400),
    block(width: 700 * u * 1cm, {
      set text(size: fs(16))
      par(justify: true, leading: 0.8em)[
        四种直翅片比较：等厚、三角形、抛物线形与双曲形（m 基于黑色所示面积 A。）
      ]
    }),
    anchor: "north-west",
  )

  // 底部大片留白（原图)
})
