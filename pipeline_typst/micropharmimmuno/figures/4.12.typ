// =====================================================================
// 图 4.12 —— 食品保存与烹饪温度范围：摄氏度/华氏度对照与危险温度带
// 原图：4.12.jpg（936×418）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 418
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt, lang: "zh")

// 颜色线性插值（Typst 颜色分量 0-255）
#let lerp(a, b, t) = a + (b - a) * t
#let thermo-color(t) = {
  // t: 0..1 → 蓝 → 浅蓝绿 → 黄 → 橙 → 红
  let stops = ((0.0, 176, 208, 236), (0.22, 196, 224, 220), (0.36, 226, 226, 168),
               (0.48, 244, 214, 112), (0.62, 240, 176, 72), (0.80, 224, 120, 56), (1.0, 196, 44, 44))
  let i = 0
  while i < stops.len() - 2 and t > stops.at(i + 1).at(0) { i += 1 }
  let s0 = stops.at(i)
  let s1 = stops.at(i + 1)
  let u = (t - s0.at(0)) / (s1.at(0) - s0.at(0))
  rgb(lerp(s0.at(1), s1.at(1), u) / 255 * 100%, lerp(s0.at(2), s1.at(2), u) / 255 * 100%, lerp(s0.at(3), s1.at(3), u) / 255 * 100%)
}

#let red = rgb("#c02020")
#let starb = rgb("#b83838")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 温度计 =================
  // 球部（左侧大圆，淡蓝）
  circle(64, 96, 62, fill: rgb("#d4e6f4"), stroke: st(rgb("#3a3a3a"), 2.4pt))
  circle(64, 96, 56, fill: rgb("#c8e0f2"), stroke: none)
  // 管体：圆角长条（用渐变分段填充）
  let x0 = 104
  let x1 = 902
  let ytop = 70
  let ybot = 122
  // 先画底色（白）
  draw.line(P(x0, 96), P(x1 - 10, 96), stroke: st(rgb("#f4f8fc"), 62pt))
  // 分段彩色（60 段）
  for i in range(72) {
    let t0 = i / 72
    let t1 = (i + 1) / 72
    let xa = x0 + t0 * (x1 - x0)
    let xb = x0 + t1 * (x1 - x0) + 0.6
    let col = thermo-color((t0 + t1) / 2)
    draw.rect(P(xa, ytop), P(xb, ybot), fill: col, stroke: none)
  }
  // 管体轮廓（上、下边线 + 右端半圆）
  draw.line(P(x0, ytop), P(x1 - 26, ytop), stroke: st(rgb("#3a3a3a"), 2.4pt))
  draw.line(P(x0, ybot), P(x1 - 26, ybot), stroke: st(rgb("#3a3a3a"), 2.4pt))
  // 右端半圆轮廓
  let cap = range(16).map(i => {
    let t = -calc.pi / 2 + i / 15 * calc.pi
    (x1 - 26 + 26 * calc.cos(t), 96 + 26 * calc.sin(t))
  })
  curve(cap, stroke: st(rgb("#3a3a3a"), 2.4pt))
  // 球部与管体的连接（覆盖交界线）
  draw.rect(P(104, ytop), P(124, ybot), fill: rgb("#c8e0f2"), stroke: none)
  // 球部高光
  curve(((34, 72), (50, 52), (76, 46)), stroke: st(rgb("#f0f8fc"), 5pt))

  // ================= 华氏度刻度（上方）=================
  txt(12, 18, [华氏度], size: 9.6pt, weight: "bold", anchor: "west")
  let ft = ((172, "0 °F"), (340, "40 °F"), (590, "140 °F"), (680, "145 °F"), (775, "160 °F"), (864, "165 °F"))
  for (x, lab) in ft {
    draw.line(P(x, 30), P(x, 64), stroke: st(rgb("#2a2a2a"), 1.8pt))
    txt(x, 20, lab, size: 8.8pt)
  }
  // ================= 摄氏度刻度（下方）=================
  txt(76, 168, [摄氏度], size: 9.6pt, weight: "bold")
  let ct = ((172, "−18 °C"), (340, "4 °C"), (590, "60 °C"), (680, "63 °C"), (775, "71 °C"), (864, "74 °C"))
  for (x, lab) in ct {
    draw.line(P(x, 136), P(x, 160), stroke: st(rgb("#2a2a2a"), 1.8pt))
    txt(x, 176, lab, size: 8.8pt)
  }

  // ================= 危险温度带（红边星芒 + 文字 + 双向箭头）=================
  let cx = 440
  let cy = 96
  // 星芒（尖角交替）
  let star = ()
  let n = 18
  for i in range(n * 2) {
    let a = i * 360 / (n * 2) * 1deg
    let rr = if calc.rem(i, 2) == 0 { 108 + 10 * calc.sin(i * 0.7) } else { 66 }
    star.push((cx + rr * 1.18 * calc.cos(a), cy + rr * 0.86 * calc.sin(a)))
  }
  pl(star, fill: rgb("#fbe8c8"), stroke: st(starb, 2.6pt), close: true)
  // 中心黄色区
  draw.rect(P(cx - 46, cy - 30), P(cx + 46, cy + 30), fill: rgb("#fbe8c8"), stroke: none)
  txt(cx, cy - 10, [危险], size: 9.4pt, weight: "bold", fill: starb)
  txt(cx, cy + 10, [区域], size: 9.4pt, weight: "bold", fill: starb)
  // 左右黑色箭头（在温度计管内）
  draw.line(P(cx - 50, cy), P(cx - 150, cy), stroke: st(ink, 3pt), mark: (end: "triangle", fill: ink, scale: 1.8))
  draw.line(P(cx + 50, cy), P(cx + 150, cy), stroke: st(ink, 3pt), mark: (end: "triangle", fill: ink, scale: 1.8))

  // ================= 下方温度用途说明 =================
  // 细竖线连接刻度与说明
  for x in (172, 340, 590, 680, 775, 864) {
    draw.line(P(x, 196), P(x, 208), stroke: st(rgb("#2a2a2a"), 1pt))
  }
  // 冻结 / 冷藏（粗体两行）
  txt(172, 218, [冷冻室], size: 9pt, weight: "bold")
  txt(172, 240, [温度], size: 9pt, weight: "bold")
  txt(340, 218, [冷藏室], size: 9pt, weight: "bold")
  txt(340, 240, [温度], size: 9pt, weight: "bold")
  // 保温 / 再加热
  for (i, ln) in ([保温], [温度], [用于已煮熟的], [食物；], [重新加热], [完全煮熟], [火腿]).enumerate() {
    txt(590, 214 + i * 19, ln, size: 8.6pt)
  }
  // 肉类
  for (i, ln) in ([牛肉、猪肉，], [羊肉、小牛肉，], [烤肉，], [牛排，], [肉排]).enumerate() {
    txt(680, 214 + i * 19, ln, size: 8.6pt)
  }
  // 蛋类与绞肉
  for (i, ln) in ([卵], [菜肴], [和], [绞碎], [肉]).enumerate() {
    txt(775, 214 + i * 19, ln, size: 8.6pt)
  }
  // 禽类 / 填料 / 砂锅菜 / 剩菜
  for (i, ln) in ([禽肉，], [填料，], [砂锅菜；], [重新加热], [剩菜]).enumerate() {
    txt(864, 214 + i * 19, ln, size: 8.6pt)
  }
})
