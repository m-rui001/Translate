// =====================================================================
// 图 shot_vdp_particles —— Van der Pol 振子粒子轨迹截图（近似）
// 原图：data/shot_vdp_particles.png（397×566）
// 相平面上的极限环与若干初始点散布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 397
#let H = 566
#let k = kit(W, H, wcm: 7.0)
#let (P, circle, ln, curve, txt) = (k.P, k.circle, k.ln, k.curve, k.txt)

#set page(width: 7.0cm, height: H * k.u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  ln((30, 280), (370, 280), stroke: st(ink, 1.2pt))
  ln((200, 30), (200, 520), stroke: st(ink, 1.2pt))
  // 极限环（近椭圆）
  curve(((120, 280), (150, 200), (220, 180), (270, 240), (260, 330), (200, 370), (145, 340), (120, 280)),
    stroke: st(rgb("#1f77b4"), 2.6pt))
  // 初始点与短轨迹
  for i in range(18) {
    let a = i * 37deg
    let r = 90 + (calc.rem(i, 4)) * 18
    let x = 200 + r * calc.cos(a)
    let y = 280 + r * calc.sin(a) * 1.25
    circle(x, y, 3, fill: rgb("#d62728"), stroke: none)
  }
})
