// =====================================================================
// 图 4-16 —— 过去 80 万年南极 Vostok 冰芯的 CO₂ 与温度记录
// 原图：figures/ch4_fig16.png（1200×1134）
// 红色：局地温度距平（左轴，°C）；蓝色：大气 CO₂ 浓度（右轴，ppm）。
// 横轴：距今年代（千年前，800 → 0）。右上标注 2100 年 IPCC 排放情景
// （900–1100 ppm）与 2020 年 415 ppm（星号）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 1134
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh", region: "cn")

#let c-red = rgb("#c0392b")
#let c-blue = rgb("#2c4f8a")
#let axis = rgb("#444444")

#let X(t) = 68 + (800 - t) * (1135 - 68) / 800.0
#let YT(v) = 1055 - (v + 12) * (1055 - 760) / 20.0
#let YC(v) = 1060 - (v - 150) * (1060 - 35) / 750.0

// 间冰期暖峰年代（千年前）与强度
#let peaks = ((-8, 3.0, 16), (125, 3.0, 15), (240, 3.6, 14), (330, 4.5, 12), (410, 2.6, 14), (500, 2.2, 14), (590, 3.2, 14), (690, 2.6, 14), (790, 3.2, 12))

// 温度：冷期基线约 -9 °C，叠加 41000 年与 23000 年岁差波动
#let temp-at(t) = {
  let v = -8.8
  for p in peaks {
    v += (p.at(1) + 9.0) * calc.exp(-0.5 * calc.pow((t - p.at(0)) / p.at(2), 2))
  }
  // 冰期内部的次级波动（41 ka + 23 ka）
  v += 1.5 * calc.sin(t * 2 * calc.pi / 41.0 + 0.8) * (0.5 + 0.5 * calc.exp(-0.5 * calc.pow((t - 130) / 80, 2)))
  v += 0.9 * calc.sin(t * 2 * calc.pi / 23.0 + 1.7) + 0.5 * calc.sin(t * 0.27)
  v
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  ln((68, 35), (68, 1060), stroke: st(luma(200), 0.6pt))
  ln((68, 1055), (1135, 1055), stroke: st(axis, 0.9pt))
  ln((1135, 35), (1135, 1060), stroke: st(axis, 0.9pt))
  // 左轴温度刻度
  for v in (-12, -8, -4, 0, 4, 8) {
    ln((68, YT(v)), (62, YT(v)), stroke: st(axis, 0.7pt))
    txt(54, YT(v), str(v), size: 8.0pt, anchor: "east")
  }
  txt(32, 905, [温度（°C）], size: 9.0pt, fill: c-red, angle: 90deg)
  // 右轴 CO2 刻度
  for v in range(150, 901, step: 50) {
    ln((1135, YC(v)), (1142, YC(v)), stroke: st(axis, 0.7pt))
    txt(1148, YC(v), str(v), size: 7.6pt, anchor: "west")
  }
  txt(1186, 540, [CO₂（ppm）], size: 9.0pt, fill: c-blue, angle: 90deg)
  // 横轴刻度（800 → 0，每 100）
  for t in range(0, 801, step: 10) {
    if calc.rem(t, 100) == 0 {
      ln((X(t), 1055), (X(t), 1064), stroke: st(axis, 0.7pt))
      txt(X(t), 1082, str(t), size: 8.0pt)
    } else if calc.rem(t, 50) == 0 {
      ln((X(t), 1055), (X(t), 1061), stroke: st(axis, 0.6pt))
    }
  }
  txt(600, 1118, [距今千年], size: 9.0pt)

  // 温度红色曲线
  let tp = ()
  for t in range(0, 801) {
    let v = temp-at(t) + 0.45 * calc.sin(t * 0.83) + 0.35 * calc.sin(t * 1.7 + 0.6) + 0.25 * calc.sin(t * 3.3 + 1.2)
    tp.push((X(t), YT(v)))
  }
  pl(tp, stroke: st(c-red, 1.1pt))

  // CO₂ 蓝色曲线：与温度强相关，冷期 185–200 ppm，暖期 280–300 ppm
  let cp = ()
  for t in range(0, 801) {
    let tv = temp-at(t)
    let frac = (tv + 10) / 15.0
    let v = 185 + 112 * calc.max(0, calc.min(1.15, frac)) + 18 * calc.exp(-0.5 * calc.pow((t - 330) / 25, 2))
    v += 4.5 * calc.sin(t * 1.1) + 3.5 * calc.sin(t * 2.7 + 0.5) + 2.5 * calc.sin(t * 4.9 + 1.4)
    v = calc.max(175, calc.min(310, v))
    cp.push((X(t), YC(v)))
  }
  pl(cp, stroke: st(c-blue, 1.5pt))

  // 2020 CE 415 ppm：右上方星号
  let y415 = YC(415)
  let star(x, y, r, fill) = {
    let pts = ()
    for i in range(10) {
      let a = -calc.pi / 2 + i * calc.pi / 5
      let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.42 }
      pts.push((x + rr * calc.cos(a), y + rr * calc.sin(a)))
    }
    pl(pts, fill: fill, stroke: st(c-blue, 0.8pt), close: true)
  }
  star(1118, y415, 12, c-blue)
  txt(870, y415 - 38, [CO₂ 在], size: 9.0pt, fill: c-blue)
  txt(870, y415 - 16, [公元 2020 年], size: 9.0pt, fill: c-blue)
  txt(870, y415 + 8, [415 ppm], size: 9.0pt, fill: c-blue)

  // 右上：IPCC 2100 年排放情景 900–1100 ppm
  txt(930, 12, [IPCC 温室], size: 9.0pt, fill: c-blue, anchor: "east")
  txt(930, 34, [气体排放], size: 9.0pt, fill: c-blue, anchor: "east")
  txt(930, 56, [情景], size: 9.0pt, fill: c-blue, anchor: "east")
  txt(930, 78, [到公元 2100 年], size: 9.0pt, fill: c-blue, anchor: "east")
  txt(1010, 12, [900 至], size: 9.0pt, fill: c-blue, anchor: "west")
  txt(1010, 34, [1100 ppm], size: 9.0pt, fill: c-blue, anchor: "west")
  ln((1135, 30), (1135, 55), stroke: st(c-blue, 1.1pt))
  pl(((1135, 20), (1130, 38), (1140, 38)), fill: c-blue, stroke: none, close: true)
})
