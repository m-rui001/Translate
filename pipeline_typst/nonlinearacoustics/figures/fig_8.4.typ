// =====================================================================
// 图 8.4 —— 不同距离 z/z₀ 处理论/实验时域波形与频谱的对比（5 行 × 3 列）
// 原图：figures/fig_8.4.png（1048×873 px）
//   列：THEORY（p/p₀）| EXPERIMENT（p/p₀）| 频谱 S（ω/ω₀）；右缘标注 z/z₀
//   行：0.21、0.60、0.68、0.77、1.15；各子图右下角标注相对声级（dB）
//   顶部窄带脉冲随距离演化：载波逐渐畸变、最后变为两个孤立激波脉冲
// 坐标沿用原图像素（左上原点，y 向下）；波形为合成函数采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1048
#let H = 873
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// 行 y 范围：每行高度 157 px，上下间隔 10
#let rowtop(r) = 28 + r * 168
#let rowbot(r) = rowtop(r) + 157
// 三列 x 范围
#let cols = ((20, 320), (370, 630), (650, 1015))
// 时域纵轴：p/p0 ∈ [-1,1] → 行内 20..137（中心 78.5）
#let Yt(r, v) = rowtop(r) + 78 + v * 57
// 频谱：S ∈ [0, 1.2] → 行内底部到底-120
#let Ys(r, v) = rowbot(r) - 4 - v * 108

// 第 r 行时域波形：包络 * 载波（行 0–3）；行 4 为两个孤立脉冲
#let wave(r, t, expMode: false) = {
  let e = calc.exp(-calc.pow((t - 0.5) / 0.16, 6)) // 平顶包络
  let edge = calc.exp(-calc.pow((t - 0.5) / 0.21, 8))
  if r == 0 {
    0.92 * edge * calc.sin(2 * calc.pi * 18 * t + 0.2 * calc.sin(2 * calc.pi * 18 * t))
  } else if r == 1 {
    let th = 2 * calc.pi * 16 * t
    0.85 * edge * (calc.sin(th) + 0.12 * calc.sin(2 * th))
  } else if r == 2 {
    let th = 2 * calc.pi * 14 * t
    0.86 * edge * (calc.sin(th) + 0.30 * calc.sin(2 * th) + 0.12 * calc.sin(3 * th))
  } else if r == 3 {
    let th = 2 * calc.pi * 12 * t
    0.90 * edge * (calc.sin(th) + 0.45 * calc.sin(2 * th) + 0.25 * calc.sin(3 * th))
  } else {
    // 两个孤立脉冲（先正峰、后负谷）
    let p1 = 0.95 * calc.exp(-calc.pow((t - 0.33) / 0.045, 2)) - 0.75 * calc.exp(-calc.pow((t - 0.42) / 0.06, 2))
    let p2 = 0.95 * calc.exp(-calc.pow((t - 0.70) / 0.045, 2)) - 0.75 * calc.exp(-calc.pow((t - 0.80) / 0.06, 2))
    p1 + p2
  }
}

// 第 r 行频谱：单峰中心与宽度随行变化
#let spec(r, w) = {
  if r == 0 {
    1.0 * calc.exp(-calc.pow((w - 0.98) / 0.055, 2))
  } else if r == 1 {
    0.95 * calc.exp(-calc.pow((w - 0.86) / 0.06, 2)) + 0.10 * calc.exp(-calc.pow((w - 0.18) / 0.12, 2))
  } else if r == 2 {
    0.92 * calc.exp(-calc.pow((w - 0.95) / 0.055, 2)) + 0.45 * calc.exp(-calc.pow((w - 0.12) / 0.12, 2))
  } else if r == 3 {
    0.55 * calc.exp(-calc.pow((w - 0.80) / 0.08, 2)) + 0.75 * calc.exp(-calc.pow((w - 0.13) / 0.13, 2))
  } else {
    0.85 * calc.exp(-calc.pow((w - 0.12) / 0.10, 2)) + 0.25 * calc.exp(-calc.pow((w - 0.32) / 0.12, 2))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 列标题
  draw.content(P(200, 14), text(size: 10.5pt, weight: "bold")[理论], anchor: "center")
  draw.content(P(510, 14), text(size: 10.5pt, weight: "bold")[实验], anchor: "center")
  draw.content(P(840, 14), text(size: 10.5pt, weight: "bold")[z/z#sub[0]], anchor: "center")
  draw.content(P(1040, 14), text(size: 9pt, weight: "bold")[z/z#sub[0]], anchor: "east")

  let zvals = ("0.21", "0.60", "0.68", "0.77", "1.15")
  let dbsT = ("-25 dB", "-69 dB", "-75 dB", "-80 dB", "-90 dB")
  let dbsE = ("-25 dB", "-68 dB", "-75 dB", "-79 dB", "-89 dB")
  let dbsS = ("-25 dB", "-72 dB", "-83 dB", "-90 dB", "-93 dB")

  for r in range(0, 5) {
    // -------- 理论列 --------
    let (x0, x1) = cols.at(0)
    draw.line(P(x0, rowtop(r)), P(x1, rowtop(r)), stroke: 0.9pt)
    draw.line(P(x0, rowbot(r)), P(x1, rowbot(r)), stroke: 0.9pt)
    draw.line(P(x0, rowtop(r)), P(x0, rowbot(r)), stroke: 0.9pt)
    draw.line(P(x1, rowtop(r)), P(x1, rowbot(r)), stroke: 0.9pt)
    draw.line(P(x0, Yt(r, 0)), P(x1, Yt(r, 0)), stroke: 0.6pt + luma(120))
    let wt = ()
    for i in range(0, 301) {
      let t = i / 300
      wt.push((x0 + (x1 - x0) * t, Yt(r, wave(r, t))))
    }
    draw.line(..wt.map(p => P(p.at(0), p.at(1))), stroke: 1.0pt)
    draw.content(P((x0 + x1) / 2, rowtop(r) + 9), text(size: 8pt)[#dbsT.at(r)], anchor: "center")
    draw.content(P(x1 + 6, rowtop(r) + 12), text(size: 9.5pt, style: "italic")[#zvals.at(r)], anchor: "west")

    // -------- 实验列 --------
    let (x0, x1) = cols.at(1)
    draw.line(P(x0, rowtop(r)), P(x1, rowtop(r)), stroke: 0.9pt)
    draw.line(P(x0, rowbot(r)), P(x1, rowbot(r)), stroke: 0.9pt)
    draw.line(P(x0, rowtop(r)), P(x0, rowbot(r)), stroke: 0.9pt)
    draw.line(P(x1, rowtop(r)), P(x1, rowbot(r)), stroke: 0.9pt)
    draw.line(P(x0, Yt(r, 0)), P(x1, Yt(r, 0)), stroke: 0.6pt + luma(120))
    let we = ()
    for i in range(0, 301) {
      let t = i / 300
      we.push((x0 + (x1 - x0) * t, Yt(r, wave(r, t + 0.004))))
    }
    draw.line(..we.map(p => P(p.at(0), p.at(1))), stroke: 1.0pt)
    draw.content(P(x1 - 48, rowtop(r) + 9), text(size: 8pt)[#dbsE.at(r)], anchor: "center")

    // -------- 频谱列 --------
    let (x0, x1) = cols.at(2)
    draw.line(P(x0, rowtop(r) + 8), P(x1, rowtop(r) + 8), stroke: 0.9pt)
    draw.line(P(x0, rowbot(r)), P(x1, rowbot(r)), stroke: 0.9pt)
    draw.line(P(x0, rowtop(r) + 8), P(x0, rowbot(r)), stroke: 0.9pt)
    draw.line(P(x1, rowtop(r) + 8), P(x1, rowbot(r)), stroke: 0.9pt)
    let ws = ()
    for i in range(0, 301) {
      let w = 2 * i / 300
      ws.push((x0 + (x1 - x0) * w / 2, Ys(r, spec(r, w))))
    }
    draw.line(..ws.map(p => P(p.at(0), p.at(1))), stroke: 0.95pt)
    draw.content(P(x1 - 42, rowbot(r) - 9), text(size: 8pt)[#dbsS.at(r)], anchor: "center")

    // 行标签
    draw.content(P(1038, rowtop(r) + 72), text(size: 9.5pt)[#zvals.at(r)], anchor: "east")
  }

  // 左侧纵轴标注
  for r in (0, 1) {
    draw.content(P(11, Yt(r, 0)), text(size: 8pt)[0], anchor: "east")
    draw.content(P(11, Yt(r, 1)), text(size: 8pt)[1], anchor: "east")
    draw.content(P(11, Yt(r, -1)), text(size: 8pt)[-1], anchor: "east")
  }
  draw.content(P(14, 250), rotate(-90deg, reflow: true, text(size: 10pt)[#math.frac([$p$], [$p_0$])]), anchor: "center")
  draw.content(P(14, 590), rotate(-90deg, reflow: true, text(size: 10pt)[#math.frac([$p$], [$p_0$])]), anchor: "center")
  draw.content(P(640, 300), rotate(-90deg, reflow: true, text(size: 10pt)[$S$]), anchor: "center")
  draw.content(P(14, 1000), text(size: 8pt)[], anchor: "center")

  // 频谱列刻度（在最后一行下方标 ω/ω₀ 0, 0.5, 1, 1.5, 2）
  let (sx0, sx1) = cols.at(2)
  for (lab, w) in (("0", 0), ("0.5", 0.5), ("1.0", 1.0), ("1.5", 1.5), ("2", 2.0)) {
    let xp = sx0 + (sx1 - sx0) * w / 2
    draw.line(P(xp, rowbot(4)), P(xp, rowbot(4) + 6), stroke: 0.8pt)
    draw.content(P(xp, rowbot(4) + 18), text(size: 8pt)[#lab], anchor: "center")
  }
  draw.content(P(830, 858), text(size: 9pt)[ω/ω#sub[0]], anchor: "center")

  // 时间标尺（2 μs）
  for r in (4,) {
    let (x0, x1) = cols.at(0)
    draw.line(P(180, rowbot(r) + 6), P(235, rowbot(r) + 6), stroke: 0.9pt)
    draw.line(P(180, rowbot(r) + 3), P(180, rowbot(r) + 9), stroke: 0.9pt)
    draw.line(P(235, rowbot(r) + 3), P(235, rowbot(r) + 9), stroke: 0.9pt)
    draw.content(P(207, rowbot(r) + 20), text(size: 7.5pt)[2 μs], anchor: "center")
    let (x0, x1) = cols.at(1)
    draw.line(P(435, rowbot(r) + 6), P(490, rowbot(r) + 6), stroke: 0.9pt)
    draw.line(P(435, rowbot(r) + 3), P(435, rowbot(r) + 9), stroke: 0.9pt)
    draw.line(P(490, rowbot(r) + 3), P(490, rowbot(r) + 9), stroke: 0.9pt)
    draw.content(P(462, rowbot(r) + 20), text(size: 7.5pt)[2 μs], anchor: "center")
  }
})
