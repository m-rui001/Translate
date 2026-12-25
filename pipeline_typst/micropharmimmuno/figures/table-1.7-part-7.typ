// 表 1.7 第 7 部分 —— 血小板（platelets）：无核、不规则小碎片
// 原图：table-1.7-part-7.png（57×77）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 57
#let H = 77
#let k = kit(W, H, wcm: 2.0)
#let (P, circle, curve, pl) = (k.P, k.circle, k.curve, k.pl)
#set page(width: 2.0cm, height: H * k.u * 1cm, margin: 0pt)

// 旋转的杏仁形小片（长轴 len、短轴 wid）
#let shard(cx, cy, ang, len, wid, fill: rgb("#dba58f"), stroke: rgb("#c4836a")) = {
  let pts = range(16).map(i => {
    let t = i / 16 * 2 * calc.pi
    let lx = len * calc.cos(t)
    let ly = wid * calc.sin(t) * (0.6 + 0.4 * calc.abs(calc.sin(t)))
    let x = cx + lx * calc.cos(ang) - ly * calc.sin(ang)
    let y = cy + lx * calc.sin(ang) + ly * calc.cos(ang)
    (x, y)
  })
  curve(pts, fill: fill, stroke: st(stroke, 0.8pt), close: true)
  // 中央浅色高光
  circle(cx, cy, 1.2, fill: rgb("#efc9b8"), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for (x, y, a, l, w) in (
    (14, 12, -0.4, 7, 3), (28, 10, 0.2, 8, 3.2), (44, 14, 0.8, 7, 3),
    (10, 30, 0.6, 8, 3), (30, 28, -0.5, 8, 3.2), (46, 34, -0.9, 8, 3.2),
    (16, 46, 0.3, 7.5, 3), (36, 45, 0.4, 9, 3.4), (48, 52, 1.1, 8, 3.2),
    (12, 62, -0.6, 8, 3.2), (28, 64, 0.2, 9, 3.4), (42, 68, 0.7, 8, 3.2),
  ) { shard(x, y, a, l, w) }
})
