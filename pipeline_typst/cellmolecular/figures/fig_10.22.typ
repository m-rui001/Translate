// =====================================================================
// 图 10.22 —— 细胞核内染色质纤维的低倍与高倍透射电镜照片
// 原图：figures/fig_10.22.jpeg（1113×717）
// 左：Low power，整核切面（致密颗粒状染色质与深染核仁）；
// 右：high power，染色质纤丝解旋成环的局部高倍放大。
// 说明：电镜照片以灰阶纹理与确定性点画示意近似，标题与两处标注保留原大小写。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1113
#let H = 717
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.04pt, lang: "zh", region: "cn")

#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 4.1) * 43758.5453
  v - calc.floor(v)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 标题两行
  txt(556, 36, [两栖动物的光学显微照片], size: 8.07pt, weight: "bold")
  txt(556, 76, [灯刷染色体], size: 8.07pt, weight: "bold")

  // ================= 左：Low power（细胞核切面） =================
  circle(315, 385, 225, fill: rgb("#b0b0b0"), stroke: st(rgb("#3a3a3a"), 3pt))
  circle(315, 385, 210, fill: rgb("#8e8e8e"), stroke: st(rgb("#555555"), 1.4pt))
  // 致密小颗粒（染色质/核糖核蛋白颗粒）
  for i in range(1900) {
    let a = rnd(i) * 360 * 1deg
    let rr = calc.sqrt(rnd(i + 31)) * 200
    let x = 315 + rr * calc.cos(a)
    let y = 385 + rr * calc.sin(a)
    let dark = rnd(i + 7) > 0.35
    circle(x, y, 1.4 + rnd(i + 13) * 1.5,
      fill: if dark { rgb("#3f3f3f") } else { rgb("#d2d2d2") })
  }
  // 深染核仁区
  circle(245, 330, 52, fill: rgb("#4c4c4c"), stroke: st(rgb("#2a2a2a"), 1.2pt))
  circle(390, 455, 42, fill: rgb("#565656"), stroke: st(rgb("#2a2a2a"), 1.2pt))
  for i in range(80) {
    circle(245 + (rnd(i + 200) - 0.5) * 92, 330 + (rnd(i + 230) - 0.5) * 92, 1.6, fill: rgb("#1a1a1a"))
  }
  // 核膜外缘浅晕
  circle(315, 385, 236, fill: none, stroke: st(rgb("#dcdcdc"), 4pt))

  // ================= 右：high power（灯刷染色体侧环） =================
  rect(590, 130, 1113, 562, fill: rgb("#c4c4c4"), stroke: st(rgb("#888888"), 0.8pt))
  // 右下角较暗区域（相邻细胞/核质）
  poly(((900, 562), (950, 500), (1030, 470), (1113, 480), (1113, 562)),
    close: true, fill: rgb("#8a8a8a"), stroke: none)
  // 染色体主轴：从左下到右上的弧形带
  let axis = ((640, 515), (690, 470), (750, 430), (820, 395), (890, 355),
              (950, 305), (1005, 250), (1045, 195))
  curve(axis, stroke: st(rgb("#2a2a2a"), 6pt))
  // 沿主轴两侧伸出的侧环（lampbrush loops）
  for i in range(30) {
    let s2 = i / 29
    let idx = s2 * 7
    let k0 = calc.floor(idx)
    let k1 = calc.min(k0 + 1, 7)
    let f = idx - k0
    let bx = axis.at(k0).at(0) * (1 - f) + axis.at(k1).at(0) * f
    let by = axis.at(k0).at(1) * (1 - f) + axis.at(k1).at(1) * f
    let side = if calc.rem(i, 2) == 0 { 1 } else { -1 }
    let r = 14 + rnd(i + 20) * 18
    let q = ()
    for t in range(11) {
      let a = (t / 10) * 3.14159
      // 环从主轴法向向外弯出再回来
      q.push((bx + r * 1.15 * calc.cos(a) * 0.75 + side * 5 * calc.sin(a),
              by + side * (4 + r * calc.sin(a)) - 8 * calc.cos(a)))
    }
    poly(q, stroke: st(rgb("#2c2c2c"), 2.4pt))
  }
  // 纤维上的颗粒
  for i in range(80) {
    let x = 650 + rnd(i + 500) * 380
    let y = 220 + rnd(i + 600) * 290
    circle(x, y, 1.6 + rnd(i + 11) * 1.4, fill: rgb("#3a3a3a"))
  }

  // 标注（原图大小写：Low power / high power）
  txt(315, 660, [低倍率], size: 7.56pt, weight: "bold")
  txt(880, 660, [高倍], size: 7.56pt, weight: "bold")
})
