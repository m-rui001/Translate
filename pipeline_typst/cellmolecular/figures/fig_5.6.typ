// =====================================================================
// 图 5.6 —— 饱和动力学：底物浓度对酶促反应速率的影响（示意）
// 原图：figures/fig_5.6.png（1025×475）
// 三组：low / medium / high [底物]；浅蓝酶分子上结合的红色底物逐渐增多。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1025
#let H = 475
#let k = kit(W, H, wcm: 14.0)
#let (P, ellipse, circle, ln, curve, txt, u) = (k.P, k.ellipse, k.circle, k.ln, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.13pt, lang: "zh", region: "cn")

#let redc = rgb("#e02020")
#let enc = rgb("#cfe3f5")
#let encd = rgb("#8fb0d0")

// 酶（浅蓝凹槽块）
#let enzyme(cx, cy) = {
  curve(((cx - 40, cy - 20), (cx - 15, cy - 32), (cx + 18, cy - 28), (cx + 36, cy - 8),
         (cx + 40, cy + 16), (cx + 20, cy + 30), (cx - 12, cy + 32), (cx - 34, cy + 18),
         (cx - 26, cy + 4), (cx - 36, cy - 4)),
        fill: enc, stroke: st(encd, 1.1pt), close: true)
}

// 红色底物圆点
#let sub(x, y, r) = circle(x, y, r, fill: redc, stroke: st(rgb("#a01010"), 0.7pt))

// 一组酶 + 底物
#let group(x0, y0, n_sub) = {
  // 3×2 网格共 6 个酶
  for row in range(2) {
    for col in range(3) {
      enzyme(x0 + col * 110, y0 + row * 100)
    }
  }
  // 底物点按数量分布（随 n_sub 增加逐渐占满活性位点）
  let slots = ()
  for row in range(2) {
    for col in range(3) {
      slots.push((x0 + col * 110 + 8, y0 + row * 100 - 4))
    }
  }
  let free = ((x0 + 55, y0 - 45), (x0 + 165, y0 - 45), (x0 + 280, y0 - 40),
              (x0 + 160, y0 + 140), (x0 + 280, y0 + 140), (x0 + 58, y0 + 55),
              (x0 + 165, y0 + 55))
  for i in range(n_sub) {
    if i < slots.len() { sub(slots.at(i).at(0), slots.at(i).at(1), 9) }
    else { sub(free.at(calc.rem(i - slots.len(), free.len())).at(0), free.at(calc.rem(i - slots.len(), free.len())).at(1), 8) }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(480, 40, [饱和动力学], size: 9.38pt, weight: "bold")

  // 三组
  group(90, 210, 1)
  txt(270, 370, [低], size: 7.81pt, weight: "bold")
  txt(270, 405, [[底物]], size: 7.81pt, weight: "bold")

  group(455, 210, 4)
  txt(610, 370, [培养基], size: 7.81pt, weight: "bold")
  txt(610, 405, [[底物]], size: 7.81pt, weight: "bold")

  group(790, 210, 13)
  txt(955, 370, [高], size: 7.81pt, weight: "bold")
  txt(955, 405, [[底物]], size: 7.81pt, weight: "bold")
})
