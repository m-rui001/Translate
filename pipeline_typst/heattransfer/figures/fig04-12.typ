// =====================================================================
// 图 4.12 —— 矩形直肋（宽度 b、厚度 δ、A(x)=2δ(x/L)b）几何模型
// 原图：figures/fig04-12.png（1521×775 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let Hpx = 775
#let u = W / 1521
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1521, 775), fill: white, stroke: none)

  // 斜视薄板（梯形透视）
  // 前边（左）、后边（右）
  let pA = P(260, 340)
  let pB = P(980, 300)
  let pC = P(1350, 170)
  let pD = P(620, 200)
  draw.line(pA, pB, pC, pD, close: true, fill: white, stroke: 2pt)
  // 下前边（薄板厚度 δ 的侧面）
  draw.line(P(260, 340), P(620, 200), stroke: 2pt)
  // 底部阴影小边（右侧）
  draw.line(P(980, 300), P(1350, 170), stroke: 2pt)
  // 厚度 δ 的双线（右下角）
  draw.line(P(980, 300), P(980, 350), stroke: 2pt)
  draw.line(P(1350, 170), P(1350, 220), stroke: 2pt)
  draw.line(P(980, 350), P(1350, 220), stroke: 2pt)
  // 右侧断口斜线
  for i in range(8) {
    draw.line(P(1050 + i * 36, 310 - i * 15), P(1050 + i * 36, 360 - i * 15), stroke: 1.1pt)
  }

  // 中心线（点划线）
  draw.line(P(300, 320), P(1050, 250), stroke: (paint: black, thickness: 1.2pt, dash: "dash-dotted"))
  // 纵向浅槽/尺寸线（前边中段）
  draw.line(P(620, 200), P(980, 300), stroke: 1.6pt)
  // 槽形（板面上的一小块）
  draw.line(P(560, 310), P(640, 260), P(820, 250), P(760, 300), close: true, fill: white, stroke: 1.4pt)

  // 标注
  // T=T0
  draw.line(P(1100, 250), P(1230, 140), stroke: 1.6pt)
  draw.line(P(1230, 140), P(1270, 140), stroke: 1.6pt)
  draw.content(P(1280, 140), text(size: fs(22))[$T = T_0$], anchor: "west")
  // P ≅ 2b
  draw.line(P(1120, 320), P(1280, 250), stroke: 1.6pt)
  draw.line(P(1280, 250), P(1310, 250), stroke: 1.6pt)
  draw.content(P(1320, 250), text(size: fs(22))[$P tilde.eq 2b$], anchor: "west")
  // A(x) 公式
  draw.line(P(600, 330), P(480, 350), stroke: 1.4pt)
  draw.content(P(360, 340), text(size: fs(22))[$A(x) = 2 delta (x\/L) b$], anchor: "east")
  // hbar
  draw.content(P(700, 200), text(size: fs(24))[$overline(h)$], anchor: "center")
  // (T∞)
  draw.content(P(1120, 470), text(size: fs(22))[$(T_infinity)$], anchor: "center")
  // δ
  draw.line(P(1390, 180), P(1400, 300), stroke: 1.4pt)
  draw.line(P(1390, 180), P(1382, 198), stroke: 1.4pt)
  draw.line(P(1390, 180), P(1398, 198), stroke: 1.4pt)
  draw.line(P(1400, 300), P(1392, 282), stroke: 1.4pt)
  draw.line(P(1400, 300), P(1408, 282), stroke: 1.4pt)
  draw.content(P(1420, 240), text(size: fs(22))[$delta$], anchor: "west")
  // b 尺寸（左下斜向）
  draw.line(P(330, 460), P(760, 540), stroke: 1.6pt)
  draw.line(P(330, 460), P(352, 454), stroke: 1.6pt)
  draw.line(P(330, 460), P(348, 476), stroke: 1.6pt)
  draw.line(P(760, 540), P(738, 546), stroke: 1.6pt)
  draw.line(P(760, 540), P(742, 524), stroke: 1.6pt)
  draw.content(P(560, 500), text(size: fs(24))[$b$], anchor: "center")
  // x=0 / x=L
  draw.line(P(700, 200), P(760, 420), stroke: 1.4pt)
  draw.content(P(770, 440), text(size: fs(22))[$x = 0$], anchor: "west")
  draw.line(P(1310, 160), P(1280, 400), stroke: 1.4pt)
  draw.content(P(1240, 420), text(size: fs(22))[$x = L$], anchor: "east")
  // x 箭头
  draw.line(P(1370, 230), P(1480, 190), stroke: 2pt)
  draw.line(P(1480, 190), P(1458, 186), stroke: 2pt)
  draw.line(P(1480, 190), P(1462, 208), stroke: 2pt)
  draw.content(P(1495, 180), text(size: fs(24))[$x$], anchor: "west")
})
