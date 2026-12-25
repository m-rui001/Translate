// 图 6.6　SuperKamiokande I 与 II 的 hep 太阳中微子数据：标准差分析（SDA）
// 双对数坐标（x: 10^0–10^4，y: 10^-0.8–10^4）；蓝色 SDA 曲线中部出现一段平台，
// 红色 0.35·ln(t) 与绿色 0.5·ln(t) 为参考直线。
#set page(width: 16cm, height: 13.2cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let blue = rgb("#1f3fa8")
#let red = rgb("#c0392b")
#let green = rgb("#2e8b2e")
#let ink = rgb("#222222")

#let X(x) = 0.95 + x * 3.45
#let Y(l) = 0.85 + (l + 0.8) * 2.25

#context canvas({
  draw.rect((0cm, 0cm), (16cm, 13.2cm), fill: white, stroke: none)
  for k in range(5) {
    let xp = X(k)
    draw.line((xp, Y(-0.8)), (xp, Y(-0.8) - 0.09), stroke: 0.6pt + ink)
    draw.line((xp, Y(3.95)), (xp, Y(3.95) + 0.09), stroke: 0.6pt + ink)
    draw.content((xp, Y(-0.8) - 0.38), text(size: 8pt)[$10^#k$])
    if k < 4 {
      for m in range(2, 10) {
        let xp2 = X(k + calc.log(m))
        draw.line((xp2, Y(-0.8)), (xp2, Y(-0.8) - 0.05), stroke: 0.45pt + ink)
        draw.line((xp2, Y(3.95)), (xp2, Y(3.95) + 0.05), stroke: 0.45pt + ink)
      }
    }
  }
  for k in range(0, 4) {
    draw.line((X(0), Y(k)), (X(0) - 0.09, Y(k)), stroke: 0.6pt + ink)
    draw.line((X(4), Y(k)), (X(4) + 0.09, Y(k)), stroke: 0.6pt + ink)
    draw.content((X(0) - 0.42, Y(k)), text(size: 8pt)[$10^#k$])
    for m in range(2, 10) {
      let yv = k + calc.log(m)
      if yv < 3.95 {
        draw.line((X(0), Y(yv)), (X(0) - 0.05, Y(yv)), stroke: 0.45pt + ink)
        draw.line((X(4), Y(yv)), (X(4) + 0.05, Y(yv)), stroke: 0.45pt + ink)
      }
    }
  }
  draw.rect((X(0), Y(-0.8)), (X(4), Y(3.95)), stroke: 0.7pt + ink)
  draw.content(((X(0) + X(4)) / 2, 0.30), text(size: 9.5pt)[时间（对数）])
  draw.content((0.15, (Y(-0.8) + Y(3.95)) / 2), rotate(-90deg, reflow: true, text(size: 9.5pt)[熵（对数）]))
  draw.content(((X(0) + X(4)) / 2, Y(3.95) + 0.75), text(size: 9.5pt)[hep - SDA])

  let line-log(c, col) = {
    draw.line((X(0), Y(calc.log(c) / calc.ln(10))), (X(4), Y(4 + calc.log(c) / calc.ln(10))), stroke: 0.8pt + col)
  }
  line-log(0.35, red)
  line-log(0.5, green)

  // 蓝色 SDA 曲线：整体 y ≈ t^0.80，t ≈ 10^2–10^3 之间出现平台后继续上升
  let pts = ()
  let N = 320
  for i in range(N + 1) {
    let x = 4 * i / N
    // 平台修正：在 x ≈ 2.15 附近压低曲线，并在 x ≈ 2.55 处快速恢复
    let plateau = -0.16 * calc.exp(-calc.pow((x - 2.10) / 0.30, 2))
    let step = 0.10 * (1 / (1 + calc.exp(-(x - 2.55) / 0.08))) * calc.exp(-(x - 2.55) * 1.2)
    let wob = 0.02 * calc.sin(4.0 * x) + 0.012 * calc.sin(11.0 * x + 1.3)
    let ly = 0.80 * x + plateau + step + wob
    pts.push((X(x), Y(ly)))
  }
  for i in range(pts.len() - 1) {
    draw.line(pts.at(i), pts.at(i + 1), stroke: 0.85pt + blue)
  }

  draw.rect((X(0) + 0.55, Y(3.95) - 1.60), (X(0) + 3.55, Y(3.95) - 0.55), stroke: 0.6pt + ink, fill: white)
  draw.line((X(0) + 0.65, Y(3.95) - 0.70), (X(0) + 1.25, Y(3.95) - 0.70), stroke: 0.8pt + blue)
  draw.content((X(0) + 1.38, Y(3.95) - 0.73), text(size: 8pt)[SDA], anchor: "west")
  draw.line((X(0) + 0.65, Y(3.95) - 1.08), (X(0) + 1.25, Y(3.95) - 1.08), stroke: 0.8pt + red)
  draw.content((X(0) + 1.38, Y(3.95) - 1.10), text(size: 8pt, "0.35 * ln(t)"), anchor: "west")
  draw.line((X(0) + 0.65, Y(3.95) - 1.46), (X(0) + 1.25, Y(3.95) - 1.46), stroke: 0.8pt + green)
  draw.content((X(0) + 1.38, Y(3.95) - 1.48), text(size: 8pt, "0.5 * ln(t)"), anchor: "west")
})
