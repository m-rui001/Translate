// 图 8.24  四块 90° 扇形磁铁组成的分离作用磁铁与参考轨道 ρ0、间隙 2l
// 原图 886×913 px，黑白线稿
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12.5cm, height: 12.88cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.1pt)
#let W = 886
#let H = 913
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")

#let arc(cx, cy, r, a0, a1, n: 60) = range(n + 1).map(i => {
  let t = (a0 + (a1 - a0) * i / n) * calc.pi / 180
  P(cx + r * calc.cos(t), cy - r * calc.sin(t))
})

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 四个 90° 圆角磁极：TL、TR、BL、BR
  let ro = 342
  let ri = 250
  // TL：圆心 (345,372)，角度 180..270（屏幕上方为 y 负，使用 P 翻 y 后角度取 180..270 表示左上方）
  let sectors = (
    (345, 372, 180, 270),
    (520, 372, 270, 360),
    (345, 558, 90, 180),
    (520, 558, 0, 90),
  )
  for (cx, cy, a0, a1) in sectors {
    draw.line(..arc(cx, cy, ro, a0, a1), stroke: 2.0pt)
    draw.line(..arc(cx, cy, ri, a0, a1), stroke: 2.0pt)
    // 两条径向端边
    draw.line(P(cx + ri * calc.cos(a0 * calc.pi / 180), cy - ri * calc.sin(a0 * calc.pi / 180)),
      P(cx + ro * calc.cos(a0 * calc.pi / 180), cy - ro * calc.sin(a0 * calc.pi / 180)), stroke: 2.0pt)
    draw.line(P(cx + ri * calc.cos(a1 * calc.pi / 180), cy - ri * calc.sin(a1 * calc.pi / 180)),
      P(cx + ro * calc.cos(a1 * calc.pi / 180), cy - ro * calc.sin(a1 * calc.pi / 180)), stroke: 2.0pt)
    // 端面接入缝隙的短横线（到中心）
  }
  // 顶部/底部水平虚线连接缝隙
  for yy in (372, 558) {
    draw.line(P(0, yy), P(W, yy), stroke: (paint: blk, thickness: 1.2pt, dash: "dashed"))
  }
  // 竖直虚线：x=345,440,520
  for xx in (345, 520) {
    draw.line(P(xx, 88), P(xx, 845), stroke: (paint: blk, thickness: 1.2pt, dash: "dashed"))
  }
  draw.line(P(441, 88), P(441, 845), stroke: (paint: blk, thickness: 1.4pt, dash: "dashed"))
  // 参考圆（虚线）
  draw.line(..arc(433, 465, 310, 180, 360), stroke: (paint: blk, thickness: 1.3pt, dash: "dashed"))
  draw.line(..arc(433, 465, 310, 0, 180), stroke: (paint: blk, thickness: 1.3pt, dash: "dashed"))
  // 水平中心虚线
  draw.line(P(0, 466), P(W, 466), stroke: (paint: blk, thickness: 1.4pt, dash: "dashed"))
  // 顶部 2l 标注
  draw.line(P(345, 46), P(520, 46), stroke: 1.6pt)
  draw.content(P(432, 42), anchor: "center", text(size: 13pt)[$2 l$])
  // ρ0 箭头
  draw.line(P(520, 372), P(700, 262), stroke: 2.0pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(590, 285), anchor: "center", text(size: 12pt)[$rho_0$])
})
