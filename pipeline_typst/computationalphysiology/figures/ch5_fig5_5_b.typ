// ============================================================
//  ch5_fig5_5_b —— 图 5.5(b) 六个相邻细胞的膜电位时间序列
//  原图 779×564 px。2 行 × 3 列：Cell 141/153/154（上）、
//  Cell 156/157/158（下）；y 轴 −70–−10 mV，x 轴 0–300 s，
//  仅左列标 y 刻度、仅底行标 x 刻度（标签旋转 90°）与 Time (s)。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 779
#let H = 564
#let u = 12.0cm / W
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let boxes = (
  ((130, 72, 320, 210), [细胞 141]),
  ((348, 72, 536, 210), [细胞 153]),
  ((564, 72, 752, 210), [细胞 154]),
  ((130, 294, 320, 432), [细胞 156]),
  ((348, 294, 536, 432), [细胞 157]),
  ((564, 294, 752, 432), [细胞 158]),
)

#let X(b, t) = b.at(0) + t / 300 * (b.at(2) - b.at(0))
#let Y(b, v) = b.at(3) - (v + 70) / 60 * (b.at(3) - b.at(1))

// 各细胞波形函数
#let wave(idx, t) = {
  if idx == 0 {
    if t < 10 { -68 + 23 * t / 10 }
    else if t < 90 { -45 }
    else if t < 180 { -45 }
    else { -45 }
  } else if idx == 1 {
    if t < 3 { -56 + 2 * t / 3 } else { -54 + 0.5 * calc.exp(-((t - 130) / 50) * ((t - 130) / 50)) }
  } else if idx == 2 {
    if t < 6 { -48 - 4 * t / 6 } else { -52 + 0.3 * calc.exp(-((t - 110) / 40) * ((t - 110) / 40)) }
  } else if idx == 3 {
    if t < 4 { -54 } else { -54 + 3.5 * calc.exp(-((t - 125) / 38) * ((t - 125) / 38)) }
  } else if idx == 4 {
    if t < 3 { -50 } else { -50 + 1.5 * calc.exp(-((t - 130) / 35) * ((t - 130) / 35)) }
  } else {
    if t < 8 { -50 + 6 * t / 8 } else if t < 30 { -44 - 1 * (t - 8) / 22 } else { -47 + 0.4 * calc.exp(-((t - 60) / 40) * ((t - 60) / 40)) }
  }
}

#context canvas({
  p-rect(u, 0, 0, W, H, fill: white)

  for (idx, (b, title)) in boxes.enumerate() {
    // 波形
    let pts = ()
    for i in range(241) {
      let t = 300 * i / 240
      pts.push((X(b, t), Y(b, wave(idx, t))))
    }
    // Cell 141 的爆发放电（t = 90–180）
    if idx == 0 {
      for i in range(320) {
        let t = 90 + 90 * i / 319
        let ph = (t - 90) * 2 * 3.14159 * 1.6
        let v = -45 + 17 * calc.sin(ph) - 1.5
        draw.line(p-pt(X(b, t), Y(b, v), u), p-pt(X(b, t + 0.28), Y(b, -45 + 17 * calc.sin(ph + 0.88)), u), stroke: 0.45pt + blue)
      }
    }
    p-line(u, pts, color: blue, thickness: 1.1pt)

    // 框
    draw.rect(p-pt(b.at(0), b.at(1), u), p-pt(b.at(2), b.at(3), u), fill: none, stroke: 0.9pt + rgb("#222222"))
    // 标题
    p-text(u, (b.at(0) + b.at(2)) / 2, b.at(1) - 14, title, size: 10pt, weight: "bold")

    let row = int(idx / 3)
    let col = calc.rem(idx, 3)
    // y 刻度（仅左列）
    if col == 0 {
      let yts = (-70, -50, -30, -10).map(v => Y(b, v))
      p-yticks(u, yts, ("−70", "−50", "−30", "−10"), b.at(0), fs: 6.6pt, len: 4, lw: 0.9pt, label-dx: 5)
    }
    // x 刻度（每图均有刻度线；标签与标题仅底行）
    let xts = (0, 100, 200, 300).map(v => X(b, v))
    if row == 1 {
      for (i, x) in xts.enumerate() {
        draw.line(p-pt(x, b.at(3), u), p-pt(x, b.at(3) + 4, u), stroke: 0.9pt + rgb("#222222"))
        p-text(u, x + 2, b.at(3) + 26, ("0", "100", "200", "300").at(i), size: 6.6pt, anchor: "center", angle: 90deg)
      }
      p-text(u, (b.at(0) + b.at(2)) / 2, b.at(3) + 72, [时间 (s)], size: 8.8pt)
    } else {
      for x in xts {
        draw.line(p-pt(x, b.at(3), u), p-pt(x, b.at(3) + 4, u), stroke: 0.9pt + rgb("#222222"))
      }
    }
    // 行 y 轴标题
    if col == 0 {
      p-text(u, b.at(0) - 46, (b.at(1) + b.at(3)) / 2, [膜电位 (mV)], size: 8.2pt, angle: -90deg)
    }
  }
})
