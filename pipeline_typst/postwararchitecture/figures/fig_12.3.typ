// =====================================================================
// 图 12.3 —— 埃塞克斯的纪念性住宅塔楼，在天际线上与公园树木形成对比
// （黑白照片的矢量示意重绘）。
// 原图：figures/fig_12.3.png（819×605 px）
// 画面：左侧近景大树树干，枝桠与叶簇横跨画面上部；中景山丘上并排
// 四栋板式高层住宅（窗格立面）；前景为粗糙草地；天空浅灰。
// 说明：照片以灰阶色块、窗格线条与叶簇/草叶笔触示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 819
#let H = 605
#let u = 14.0 / W
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 一栋塔楼：x0..x1；顶部若干凹凸（楼梯间/屋顶设备）
#let tower(x0, x1, y0, y1, seed) = {
  let w = x1 - x0
  let h = y1 - y0
  // 主体立面（浅灰）
  draw.rect(P(x0, y0), P(x1, y1), fill: luma(150), stroke: 0.4pt + luma(70))
  // 右侧暗面/体块
  draw.rect(P(x0 + w * 0.55, y0 + 4), P(x1, y1), fill: luma(112), stroke: none)
  // 中部竖向阳台/楼梯间带
  draw.rect(P(x0 + w * 0.28, y0 - 12), P(x0 + w * 0.52, y1), fill: luma(170), stroke: 0.4pt + luma(85))
  // 屋顶小凸起
  draw.rect(P(x0 + w * 0.16, y0 - 7), P(x0 + w * 0.34, y0), fill: luma(130), stroke: 0.3pt + luma(70))
  draw.rect(P(x0 + w * 0.62, y0 - 5), P(x0 + w * 0.82, y0), fill: luma(120), stroke: 0.3pt + luma(70))
  // 窗格：竖列与横排
  let cols = int(w / 8.5)
  for c in range(0, cols) {
    let xx = x0 + 4 + c * (w - 8) / cols
    draw.line(P(xx, y0 + 8), P(xx, y1 - 4), stroke: 0.55pt + luma(70).transparentize(25%))
  }
  let rows = int(h / 8.2)
  for r in range(0, rows) {
    let yy = y0 + 8 + r * (h - 12) / rows
    draw.line(P(x0 + 3, yy), P(x1 - 3, yy), stroke: 0.45pt + luma(80).transparentize(30%))
  }
  // 竖向受光条（混凝土板/阳台）
  for c in range(0, 3) {
    let xx = x0 + w * (0.1 + c * 0.3)
    draw.line(P(xx, y0), P(xx, y1), stroke: 1.4pt + luma(200).transparentize(30%))
  }
  // 底部深色基座
  draw.rect(P(x0, y1 - 6), P(x1, y1), fill: luma(85), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 天空 ----------
  draw.rect(P(0, 0), P(W, 400), fill: luma(232), stroke: none)
  for i in range(0, 5) {
    draw.rect(P(0, 40 + i * 60), P(W, 46 + i * 60), fill: luma(238), stroke: none)
  }

  // ---------- 远处地平线与山丘 ----------
  draw.line(P(0, 388), P(120, 380), P(260, 392), P(420, 374), P(600, 380), P(819, 372), P(819, 420), P(0, 430), close: true, fill: luma(178), stroke: none)
  // 塔楼间低矮树丛
  for (cx, cy, r) in ((126, 368, 22), (430, 372, 16), (610, 378, 14), (650, 382, 16), (704, 372, 24), (770, 380, 12)) {
    draw.circle(P(cx, cy), radius: r * u, fill: luma(70).transparentize(20%), stroke: none)
  }

  // ---------- 四栋板式塔楼 ----------
  tower(142, 252, 218, 396, 1)
  tower(310, 424, 202, 390, 2)
  tower(486, 574, 232, 392, 3)
  tower(678, 808, 226, 378, 4)

  // ---------- 中景草坡 ----------
  draw.line(P(0, 392), P(300, 385), P(600, 382), P(819, 376), P(819, 606), P(0, 606), close: true, fill: luma(128), stroke: none)
  // 草坡明暗带
  draw.line(P(0, 392), P(300, 385), P(600, 382), P(819, 376), P(819, 420), P(600, 426), P(300, 428), P(0, 430), close: true, fill: luma(158), stroke: none)
  draw.line(P(0, 450), P(260, 442), P(560, 448), P(819, 438), P(819, 606), P(0, 606), close: true, fill: luma(105), stroke: none)

  // ---------- 前景高草纹理（大量短笔触） ----------
  for i in range(0, 700) {
    let xx = calc.rem(i * 59 + calc.rem(i * 13, 7) * 11, W)
    let yy = 410 + calc.rem(i * 37 + calc.rem(i * 7, 5) * 17, 190)
    let ln = 6 + calc.rem(i * 11, 12)
    let lean = calc.rem(i * 19, 9) - 4
    let g = 70 + calc.rem(i * 23, 90)
    draw.line(P(xx, yy), P(xx + lean, yy + ln), stroke: 0.5pt + luma(int(g)).transparentize(20%))
  }
  // 左下角浓密暗草
  for i in range(0, 180) {
    let xx = calc.rem(i * 41, 260)
    let yy = 450 + calc.rem(i * 29, 140)
    draw.line(P(xx, yy), P(xx + calc.rem(i, 7) - 3, yy + 14), stroke: 0.8pt + luma(45).transparentize(15%))
  }

  // ---------- 左侧近景大树 ----------
  // 树干（自左缘向右上倾斜，覆盖 y 0..480）
  let trunk = ((0, 0), (60, 0), (78, 60), (86, 140), (94, 230), (102, 320), (106, 420), (100, 500), (60, 520), (20, 500), (0, 460))
  draw.line(..trunk.map(((x, y)) => P(x, y)), close: true, fill: luma(62), stroke: none)
  // 树皮纹理（纵向曲折亮纹）
  for i in range(0, 28) {
    let xx = 6 + calc.rem(i * 17, 92)
    let y0 = 10 + calc.rem(i * 31, 90)
    let y1 = y0 + 180 + calc.rem(i * 7, 120)
    draw.catmull(..((xx, y0), (xx + 5, y0 + 40), (xx - 3, y0 + 90), (xx + 4, y1)).map(((x, y)) => P(x, y)), stroke: 0.9pt + luma(130).transparentize(35%))
  }
  // 右侧受光边
  draw.line(P(60, 0), P(78, 60), P(88, 150), P(96, 250), P(104, 340), P(108, 420), stroke: 2.4pt + luma(155).transparentize(30%))

  // 主枝：自树干顶部向右侧伸展
  let branches = (
    ((46, 18), (110, 8), (180, 36), (250, 72), (330, 62), (410, 98), (500, 90), (600, 60), (700, 84), (790, 60)),
    ((250, 72), (290, 120), (330, 160), (360, 200)),
    ((330, 62), (380, 30), (440, 10), (500, 26)),
    ((410, 98), (470, 140), (540, 152), (610, 132), (680, 150)),
    ((500, 90), (560, 40), (620, 20), (690, 34)),
    ((600, 60), (660, 100), (720, 150), (780, 170)),
    ((110, 8), (160, 50), (200, 100), (230, 150)),
  )
  for b in branches {
    draw.catmull(..b.map(((x, y)) => P(x, y)), stroke: 4.2pt + luma(55))
    draw.catmull(..b.map(((x, y)) => P(x, y)), stroke: 1.2pt + luma(115).transparentize(35%))
  }
  // 细枝末梢
  for i in range(0, 55) {
    let tx = 110 + calc.rem(i * 53, 690)
    let ty = 30 + calc.rem(i * 37, 150)
    draw.line(P(tx, ty), P(tx + calc.rem(i * 7, 30) - 12, ty + calc.rem(i * 11, 26) + 6), stroke: 0.8pt + luma(52))
  }
  // 叶簇（小椭圆团，成片分布在枝桠带 y 20..200）
  for i in range(0, 260) {
    let lx = 100 + calc.rem(i * 67 + calc.rem(i * 13, 9) * 9, 710)
    let ly = 20 + calc.rem(i * 41 + calc.rem(i * 7, 5) * 13, 190)
    // 让叶簇大致沿枝桠带聚集：离最近主枝高度不超过 40px 的才画
    let dense = calc.rem(i * 17, 10) < 7
    if dense {
      draw.circle(P(lx, ly), radius: (1.4 + calc.rem(i * 5, 3) * 0.7) * u, fill: (if calc.even(i) { luma(42) } else { luma(88) }).transparentize(15%), stroke: none)
    }
  }
})
