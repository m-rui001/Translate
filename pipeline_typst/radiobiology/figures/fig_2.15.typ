// =====================================================================
// 图 2.15 —— 放射性标记抗体（“魔法子弹”）识别癌细胞表面抗原并内化
// 原图：fig_2.15.png（441×373 px）
// 纯 CeTZ：抗体-抗原-核素复合物、细胞膜与受体、细胞核与 DNA、锁定符号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 441
#let H = 373
#let wcm = 10
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let red = rgb("#c0392b")
#let pink = rgb("#f2c6c6")
#let blue = rgb("#2b5fa8")

// 辐射标志
#let rad(cx, cy, r: 18) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#f5d33f"), stroke: (paint: rgb("#222222"), thickness: 1pt))
  for k in range(3) {
    let a = (k * 120 + 30) * 1deg
    draw.line(P(cx, cy), P(cx + r * 0.72 * calc.cos(a), cy + r * 0.72 * calc.sin(a)), stroke: (paint: rgb("#222222"), thickness: 2.6pt))
  }
  draw.circle(P(cx, cy), radius: r * 0.18 * u, fill: rgb("#222222"), stroke: none)
}
// 受体（U 形红色）
#let receptor(cx, cy, rot: 0) = {
  // 用粗弧线画 C/U 形
  for i in range(0, 16) {
    let a0 = (200 + i * 10) * 1deg
    let a1 = (200 + (i + 1) * 10) * 1deg
    draw.line(P(cx + 18 * calc.cos(a0), cy + 18 * calc.sin(a0)), P(cx + 18 * calc.cos(a1), cy + 18 * calc.sin(a1)), stroke: (paint: red, thickness: 7pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：标记抗体-抗原复合物 =================
  rad(30, 30, r: 19)
  // 蓝色星形（抗原）
  let pts = ()
  for i in range(10) {
    let a = (i * 36 - 90) * 1deg
    let rr = if calc.rem(i, 2) == 0 { 42 } else { 18 }
    pts.push(P(65 + rr * calc.cos(a), 78 + rr * calc.sin(a)))
  }
  for i in range(10) {
    draw.line(P(65, 78), pts.at(i), stroke: (paint: blue, thickness: 8pt))
  }
  for i in range(10) {
    draw.line(pts.at(i), pts.at(calc.rem(i + 1, 10)), stroke: (paint: blue, thickness: 3pt))
  }
  // 钥匙
  draw.circle(P(120, 40), radius: 8 * u, stroke: (paint: black, thickness: 2.4pt), fill: none)
  draw.line(P(126, 45), P(150, 68), stroke: 2.4pt)
  draw.line(P(142, 61), P(150, 53), stroke: 2.4pt)
  draw.line(P(148, 67), P(155, 60), stroke: 2.4pt)

  // 抗体长链 -> 受体
  for i in range(0, 30) {
    let t = i / 29
    let x = 95 + t * 140
    let y = 95 + 55 * calc.sin(t * calc.pi) - 5 * t
    let x2 = 95 + (i + 1) / 29 * 140
    let y2 = 95 + 55 * calc.sin((i + 1) / 29 * calc.pi) - 5 * (i + 1) / 29
    draw.line(P(x, y), P(x2, y2), stroke: (paint: rgb("#1f5a8c"), thickness: 3.4pt))
  }

  // ================= 锁符号 =================
  draw.rect(P(240, 62), P(265, 95), fill: rgb("#222222"), stroke: none)
  draw.circle(P(252, 62), radius: 11 * u, stroke: (paint: rgb("#222222"), thickness: 4pt), fill: none)

  // ================= 癌细胞 =================
  // 细胞膜不规则圆（用粉色大圆近似）
  draw.circle(P(305, 248), radius: 118 * u, fill: pink, stroke: (paint: rgb("#c98a8a"), thickness: 1.8pt))
  // 膜上小点缀
  for i in range(18) {
    let a = (i * 20) * 1deg
    draw.circle(P(305 + 105 * calc.cos(a), 248 + 105 * calc.sin(a)), radius: 3 * u, fill: rgb("#e0a8a8"), stroke: none)
  }
  // 细胞核
  draw.circle(P(318, 225), radius: 50 * u, fill: rgb("#e09a9a"), stroke: (paint: rgb("#b07070"), thickness: 1.2pt))
  T(315, 290, [细胞核], size: 12pt)
  // DNA 双螺旋
  for i in range(0, 14) {
    let xx = 285 + i * 6
    let yy = 235 + 6 * calc.sin(i * 0.7)
    draw.line(P(xx, yy), P(xx + 6, 235 - 6 * calc.sin((i + 1) * 0.7)), stroke: (paint: rgb("#8a6a3a"), thickness: 2pt))
  }
  // 细胞名称
  T(285, 335, [癌细胞], size: 12pt)

  // 四个红色受体（左上、右上、左下、右下）
  receptor(175, 155, rot: 45)
  receptor(400, 130, rot: -45)
  receptor(160, 310, rot: -45)
  receptor(420, 315, rot: 45)

  // 内化途径：蓝线 -> 核素圆 -> DNA
  for i in range(0, 20) {
    let t = i / 19
    let x = 200 + t * 80
    let y = 175 + 10 * calc.sin(t * 3 * calc.pi)
    let x2 = 200 + (i + 1) / 19 * 80
    let y2 = 175 + 10 * calc.sin((i + 1) / 19 * 3 * calc.pi)
    draw.line(P(x, y), P(x2, y2), stroke: (paint: rgb("#1f5a8c"), thickness: 2.4pt))
  }
  rad(245, 190, r: 20)
  // 核素到 DNA 的蓝线
  for i in range(0, 15) {
    let t = i / 14
    let x = 250 + t * 60
    let y = 205 + 25 * calc.sin(t * 2.4 * calc.pi)
    let x2 = 250 + (i + 1) / 14 * 65
    let y2 = 205 + 25 * calc.sin((i + 1) / 14 * 2.4 * calc.pi)
    draw.line(P(x, y), P(x2, y2), stroke: (paint: rgb("#1f5a8c"), thickness: 2.2pt))
  }
  // 紫色辐射/击中符号（DNA 旁）
  for i in range(3) {
    draw.line(P(250 + i * 6, 220 + i * 6), P(275 + i * 6, 240 + i * 6), stroke: (paint: rgb("#6a3d8c"), thickness: 2.4pt))
  }
  // 左下的紫折线
  for i in range(3) {
    draw.line(P(165 + i * 7, 292), P(185 + i * 7, 285), stroke: (paint: rgb("#6a3d8c"), thickness: 2.4pt))
    draw.line(P(185 + i * 7, 285), P(178 + i * 7, 272), stroke: (paint: rgb("#6a3d8c"), thickness: 2.4pt))
  }
})
