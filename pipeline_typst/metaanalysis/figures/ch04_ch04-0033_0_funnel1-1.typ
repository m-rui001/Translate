// ============================================================
// 图 4.2 效应量与标准误之间的关系（漏斗形散点云）
// 原图：ch04_ch04-0033_0_funnel1-1.png（960×960）
// 大量研究点呈漏斗状：标准误越大、效应量离散越宽；中心 x=0 处有灰色竖带。
// 散点由确定性伪随机序列生成，密度/包络与原图一致。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray

#let W = 960
#let H = 960
#let k = kit(W, H, wcm: 10.5)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot
#let rect = k.rect

#set page(width: 10.5cm, height: 10.5cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let rnd(i, s) = calc.abs(calc.fract(calc.sin(i * 12.9898 + s * 78.233) * 43758.5453))
// 近似正态：4 个均匀数之和
#let gauss(i, s) = rnd(i, s) + rnd(i + 17, s + 3) + rnd(i + 41, s + 7) + rnd(i + 73, s + 11) - 2

// 数据坐标 → 像素：x：-12→95, 12→950（32.3px/单位）；y：0→62, 2→784（361px/单位）
#let px(x) = 483 + x * 32.3
#let py(y) = 62 + y * 361

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 中心灰色竖带（x ≈ 0） ----
  rect(477, 22, 491, 885, fill: rgb("#bdbdbd"), stroke: none)

  // ---- 漏斗状散点云 ----
  for i in range(0, 1100) {
    let v = calc.pow(rnd(i + 1, 1), 1.35)
    let y = 0.05 + 2.18 * v
    let rad = 0.55 + 4.7 * y
    let x = 0.92 * rad * gauss(i + 1, 2)
    if calc.abs(x) < 11.2 {
      let xp = px(x)
      let yp = py(y)
      let fillc = if rnd(i + 5, 9) > 0.35 { rgb("#3a3a3a") } else { rgb("#777777") }
      dot(xp, yp, 2.6, fill: fillc)
    }
  }

  // ---- 坐标轴 ----
  ln((95, 20), (95, 885), stroke: st(ink, 1.0pt))
  ln((95, 885), (950, 885), stroke: st(ink, 1.0pt))
  for x in (-10, -5, 0, 5, 10) {
    ln((px(x), 885), (px(x), 892), stroke: st(ink, 0.8pt))
    txt(px(x), 914, str(x), size: 10pt)
  }
  for y in (0, 0.5, 1.0, 1.5, 2.0) {
    ln((88, py(y)), (95, py(y)), stroke: st(ink, 0.8pt))
    txt(80, py(y), if y == 0 { "0.0" } else { str(y) }, size: 10pt, anchor: "east")
  }
  txt(482, 950, [Effect Size], size: 12pt)
  txt(22, 460, [log-Standard Error], size: 12pt, angle: -90deg)
})
