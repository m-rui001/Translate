// =====================================================================
// 图 5.38 —— 上下主轴位置 (z_su, z_sl) 工作空间上的网格灰度图与 4 个位形示意
// 原图：figures/fig05-38.png（982×472）
// 说明：中央为梯形网格区灰度云图（右侧色标 0.2~1.4×10^-3）；
//       四角方框为对应位形（杆件/支承/滑块）简图，用引线标出 1、2、3、q_ref。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 982
#let H = 472
#let wcm = 14.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let hash(i, j) = calc.fract(calc.sin(i * 12.9898 + j * 78.233) * 43758.5453)

// 位形简图（杆系 + 三角支座 + 滑块箭头）
#let mechanism(ox, oy, angle: 1, mirror: 1) = {
  let pt(x, y) = (ox + mirror * x * angle, oy + y)
  // 左侧三角形支座（尖端朝右）
  draw.line(P(..pt(8, -18)), P(..pt(34, 0)), P(..pt(8, 18)), close: true, fill: white, stroke: st(0.8pt, black))
  draw.line(P(..pt(2, 0)), P(..pt(34, 0)), stroke: st(0.6pt, black))
  // 主杆 1：支座 → 节点 A（斜向上）
  let A = pt(96, -18)
  draw.line(P(..pt(34, 0)), P(..A), stroke: st(1.1pt, black))
  // 短杆 2：A → B（斜向下）
  let B = pt(122, 6)
  draw.line(P(..A), P(..B), stroke: st(1.1pt, black))
  // 主杆 3：B → 右端 C（水平略上）
  let C = pt(190, -6)
  draw.line(P(..B), P(..C), stroke: st(1.1pt, black))
  // 右下小三角支座（朝左）
  draw.line(P(..pt(168, 2)), P(..pt(144, 14)), P(..pt(168, 26)), close: true, fill: white, stroke: st(0.8pt, black))
  draw.line(P(..pt(144, 14)), P(..pt(190, 14)), stroke: st(0.6pt, black))
  // 竖杆 4：B 附近向下（带下向箭头）
  draw.line(P(..pt(112, 8)), P(..pt(102, 70)), stroke: st(1.1pt, black), mark: (end: "stealth", fill: black, scale: 0.4))
  // 右上角竖杆 + 小三角
  draw.line(P(..pt(190, -6)), P(..pt(196, -34)), stroke: st(1.1pt, black))
  draw.line(P(..pt(184, -34)), P(..pt(202, -52)), P(..pt(202, -34)), close: true, fill: white, stroke: st(0.8pt, black))
  // 左上小三角
  draw.line(P(..pt(30, -40)), P(..pt(44, -58)), P(..pt(44, -40)), close: true, fill: white, stroke: st(0.8pt, black))
  draw.line(P(..pt(44, -58)), P(..pt(34, -28)), stroke: st(1pt, black))
}

// 坐标：主轴位置 (mm) → 像素
#let X(mm) = 170 + (mm - 200) * 2.0
#let Y(mm) = 250 - mm * 1.15

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 中央工作空间网格云图 ----------
  // 网格区域：梯形（上宽下窄）
  let mm2 = 2.1
  let cells = ()
  let ytop = 55
  let ybot = -98
  let j = 0
  let y = ytop
  while y >= ybot {
    // 每行左右边界（mm）
    let frac = (y - ybot) / (ytop - ybot)
    let xl = 218 + 8 * (1 - frac)
    let xr = 238 + 65 * frac
    let i = 0
    let x = xl
    while x <= xr {
      // 灰度值：随 y 增大而变亮，随 x 略微变暗，叠加随机颗粒
      let val = 0.25 + 0.95 * frac + 0.25 * calc.exp(-((x - 285) / 24) * ((x - 285) / 24))
      val += (hash(i, j) - 0.5) * 0.18
      let g = int(255 - calc.clamp(val / 1.5, 0, 1) * 225)
      draw.rect(P(X(x) - 6.5, Y(y) - 6.5), P(X(x) + 6.5, Y(y) + 6.5), fill: rgb(g, g, g), stroke: none)
      x += mm2
      i += 1
    }
    y -= 2.9
    j += 1
  }
  // 网格轮廓线
  draw.line(
    P(X(220), Y(55)), P(X(300), Y(55)), P(X(240), Y(-98)), P(X(218), Y(-98)), close: true,
    stroke: st(0.6pt, rgb("#555555")),
  )
  // 网格线（淡灰）
  for k in range(1, 26) {
    let yy = 55 - k * 6
    if yy < -98 { break }
    draw.line(P(X(218), Y(yy)), P(X(300), Y(yy)), stroke: st(0.25pt, rgb("#ffffff")))
  }

  // ---------- 坐标轴 ----------
  draw.line(P(X(218), Y(-98)), P(X(305), Y(-98)), stroke: st(0.8pt, rgb("#333333")))
  draw.line(P(X(218), Y(-98)), P(X(218), Y(58)), stroke: st(0.8pt, rgb("#333333")))
  for (mm, label) in ((200, "200"), (250, "250"), (300, "300")) {
    draw.line(P(X(mm), Y(-98)), P(X(mm), Y(-104)), stroke: st(0.7pt, black))
    txt(X(mm), 398, label, size: 10pt)
  }
  for (mm, label) in ((50, "50"), (0, "0"), (-50, "-50"), (-100, "-100")) {
    draw.line(P(X(218), Y(mm)), P(X(211), Y(mm)), stroke: st(0.7pt, black))
    txt(X(218) - 26, Y(mm), label, size: 11pt)
  }
  // 轴标题
  txt(400, 448, [上主轴位置 $z_"su"$（mm）], size: 11pt, style: "italic")
  txt(146, 205, [下主轴位置 $z_"sl"$（mm）], size: 11pt, rot: 90deg, style: "italic")

  // ---------- 标记点 1、2、3 与 q_ref ----------
  let tag(xmm, ymm, label, lx, ly) = {
    let px = X(xmm)
    let py = Y(ymm)
    draw.rect(P(px - 11, py - 12), P(px + 11, py + 12), fill: rgb("#f4f4f4"), stroke: st(0.7pt, rgb("#555555")))
    txt(px, py, label, size: 11pt)
  }
  tag(280, 48, "1", 0, 0)
  tag(272, 2, "2", 0, 0)
  tag(272, -40, "3", 0, 0)
  // q_ref 方框（左下）
  draw.rect(P(X(205) - 4, Y(-92) - 13), P(X(205) + 38, Y(-92) + 13), fill: rgb("#f4f4f4"), stroke: st(0.7pt, rgb("#555555")))
  txt(X(205) + 17, Y(-92), [$q_"ref"$], size: 11pt)

  // ---------- 色标 ----------
  let cbx0 = 748
  let cbx1 = 774
  let cby0 = 96
  let cby1 = 408
  for k in range(50) {
    let t = k / 49
    let g = int(20 + t * 230)
    let ya = cby1 - t * (cby1 - cby0)
    let yb = cby1 - (t + 1 / 49) * (cby1 - cby0)
    draw.rect(P(cbx0, ya), P(cbx1, yb + 0.5), fill: rgb(g, g, g), stroke: none)
  }
  for (v, label) in ((1.4, "1.4"), (1.2, "1.2"), (1.0, "1.0"), (0.8, "0.8"), (0.6, "0.6"), (0.4, "0.4"), (0.2, "0.2")) {
    let yy = cby1 - (v / 1.4) * (cby1 - cby0)
    draw.line(P(cbx0, yy), P(cbx0 - 6, yy), stroke: st(0.7pt, black))
    txt(cbx1 + 14, yy, label, size: 11pt, anchor: "west")
  }
  draw.content(P(cbx0 - 2, 80), text(size: 11pt, style: "italic")[×10#super[-3]], anchor: "west", padding: 0pt)

  // ---------- 四角位形框与引线 ----------
  draw.rect(P(16, 8), P(218, 176), fill: white, stroke: st(0.8pt, black))
  mechanism(36, 88, angle: 1.0, mirror: 1)
  draw.line(P(218, 60), P(400, 176), stroke: st(0.7pt, rgb("#444444")))
  draw.line(P(400, 176), P(X(280) - 10, Y(48) + 12), stroke: st(0.7pt, rgb("#444444")))

  draw.rect(P(844, 8), P(974, 176), fill: white, stroke: st(0.8pt, black))
  mechanism(858, 90, angle: 1.0, mirror: 1)
  draw.line(P(844, 108), P(740, 200), stroke: st(0.7pt, rgb("#444444")))
  draw.line(P(740, 200), P(X(272) + 10, Y(2) - 6), stroke: st(0.7pt, rgb("#444444")))

  draw.rect(P(12, 330), P(200, 462), fill: white, stroke: st(0.8pt, black))
  mechanism(28, 398, angle: 1.0, mirror: 1)
  draw.line(P(200, 396), P(310, 300), stroke: st(0.7pt, rgb("#444444")))
  draw.line(P(310, 300), P(X(205) + 20, Y(-92) + 12), stroke: st(0.7pt, rgb("#444444")))

  draw.rect(P(822, 300), P(974, 462), fill: white, stroke: st(0.8pt, black))
  mechanism(838, 382, angle: 1.0, mirror: 1)
  draw.line(P(822, 402), P(700, 300), stroke: st(0.7pt, rgb("#444444")))
  draw.line(P(700, 300), P(X(272) + 10, Y(-40) - 6), stroke: st(0.7pt, rgb("#444444")))
})
