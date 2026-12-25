// =====================================================================
// 图 7.38 —— AM 加工材料中氧含量的演变
// 原图：figures/fig7.38.jpg（677×404）
// 结构：标题 氧含量演变；纵轴 氧含量 % 0–0.2；横轴为
//       三个 Build cycle；深蓝折线缓慢上升，顶部红线为 ASTM 上限。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 404
#let kit = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(338, 26, [氧含量演变], size: 15pt, fill: black, weight: "bold")
  txt(450, 58, [氧含量上限（ASTM F2924）], size: 11pt, fill: rgb("#d63a2a"))

  // 绘图区：x 84..644，y 82..360（0.2 → 82，0 → 360）
  let y0 = 360
  let yv(v) = y0 - v / 0.2 * 278
  // 水平网格线与刻度
  for k in range(0, 11) {
    let v = k * 0.02
    let y = yv(v)
    ln((84, y), (644, y), stroke: st(rgb("#c8c8c8"), 0.8pt))
    if calc.rem(k, 2) == 0 {
      txt(73, y, if k == 0 { [0] } else { str(v) }, size: 9pt, anchor: "east")
    }
  }
  // 左轴与底轴
  ln((84, 82), (84, 360), stroke: st(rgb("#333333"), 1.2pt))
  ln((84, 360), (644, 360), stroke: st(rgb("#333333"), 1.2pt))
  // 横轴三个刻度
  for (i, x) in (84, 364, 644).enumerate() {
    ln((x, 360), (x, 368), stroke: st(rgb("#333333"), 1.2pt))
  }
  txt(84, 388, [成形周期 1], size: 11pt)
  txt(364, 388, [成形周期 2], size: 11pt)
  txt(644, 388, [成形周期 3], size: 11pt)
  // 纵轴标题
  draw.content(P(26, 216), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt, fill: black, weight: "bold")[氧含量 %]))

  // 红色上限线（0.2）
  ln((84, yv(0.2)), (644, yv(0.2)), stroke: st(rgb("#e02a2a"), 2.2pt))
  // 深蓝数据线：y = 0.0047 x + 0.1403（x=1..3）
  let xp(c) = 84 + (c - 1) / 2 * 560
  let yp(c) = yv(0.0047 * c + 0.1403)
  pl(((xp(1), yp(1)), (xp(3), yp(3))), stroke: st(rgb("#1f3a6a"), 2.4pt))
  txt(540, 108, [y = 0.0047x + 0.1403], size: 11pt, fill: black)
})
