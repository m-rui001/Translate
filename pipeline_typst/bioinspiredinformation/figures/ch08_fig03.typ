// =====================================================================
//  图 ch08_fig03 —— 优化前后电压波形 u(t) 对比：参考（灰）与优化（绿），
//  标出阈值 Φ_opt / Φ_ref 及两条曲线之间的阴影差异带
//  原图：figures/ch08_fig03.png（685×313），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 313, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 313 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let gcol = rgb("#2f8a3a")
#let grayc = rgb("#8a8a8a")
// 单个周期内相对峰值时刻的关键点（d 为相对时间 ms，v 为电压 mV）
#let key = ((-58, -0.62), (-52, -0.10), (-46, -0.08), (-38, 0.02), (-30, 0.12), (-22, 0.26),
  (-14, 0.45), (-7, 0.78), (0, 1.05), (4, 0.95), (10, 0.36), (15, 0.13), (20, 0.02),
  (26, -0.12), (32, -0.42), (38, -0.62))
// 三个周期的峰值时刻
#let peaks = (20, 122, 224)

// 生成优化曲线（正峰放大 1.25）
#let opt-pts = {
  let out = ((0, -0.05),)
  for (i, pk) in peaks.enumerate() {
    for (d, v) in key {
      let t = pk + d
      if (i > 0 or d >= -22) and t > 0 and t <= 298 {
        let vv = if v > 0.15 { v * 1.25 } else { v }
        out.push((t, vv))
      }
    }
  }
  out
}

// 生成参考曲线（相位略右移，正峰 0.92 倍、负谷 0.62 倍）
#let ref-pts = {
  let out = ((0, -0.05),)
  for (i, pk) in peaks.enumerate() {
    for (d, v) in key {
      let t = pk + 4 + d * 1.02
      if (i > 0 or d >= -22) and t > 0 and t <= 298 {
        let vv = if v > 0.15 { v * 0.92 * 1.25 } else { v * 0.62 - 0.02 }
        out.push((t, vv))
      }
    }
  }
  out
}

#let smooth(pts, n: 8) = {
  // Catmull-Rom 平滑采样（返回若干插值点）
  let out = ()
  for i in range(pts.len() - 1) {
    let p0 = pts.at(calc.max(0, i - 1))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(pts.len() - 1, i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * ((2 * p1.at(0)) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * ((2 * p1.at(1)) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.at(-1))
  out
}

#context canvas({
  draw.rect(P(0, 0), P(W, 313), fill: white, stroke: none)

  let ax0 = 62
  let ax1 = 668
  let ay0 = 8
  let ay1 = 274
  let X(t) = ax0 + (ax1 - ax0) * t / 298
  let Y(v) = 180 - v * 112
  // 外框
  draw.line(P(ax0, ay1), P(ax0, ay0), P(ax1, ay0), stroke: st(ink, 1.4pt))
  draw.line(P(ax0, ay1), P(ax1, ay1), stroke: st(ink, 1.4pt))
  draw.line(P(ax1, ay0), P(ax1, ay1), stroke: st(ink, 1.4pt))
  // 内部浅灰网格
  for t in (50, 100, 150, 200, 250) { draw.line(P(X(t), ay0), P(X(t), ay1), stroke: st(rgb("#e2e2e2"), 0.7pt)) }
  for v in (-1, 1) { draw.line(P(ax0, Y(v)), P(ax1, Y(v)), stroke: st(rgb("#e2e2e2"), 0.7pt)) }
  draw.line(P(ax0, Y(0)), P(ax1, Y(0)), stroke: st(rgb("#cfcfcf"), 0.8pt))
  // 刻度与标签
  txt(ax0 - 6, Y(0), [0], size: 11pt, anchor: "east")
  txt(ax0 - 2, 292, [0], size: 15pt, anchor: "east")
  txt(ax1 - 4, 292, [298], size: 15pt, anchor: "east")
  txt(352, 298, [t（ms）], size: 17pt, style: "italic")
  txt(8, 110, [u（mV）], size: 11pt, angle: 90deg)
  // 阈值线
  draw.line(P(ax0, Y(-0.61)), P(ax1, Y(-0.61)), stroke: st(gcol, 1.2pt))
  txt(ax0 - 4, Y(-0.61), [$Φ_"opt"$], size: 9.5pt, anchor: "east")
  draw.line(P(ax0, Y(-0.78)), P(ax1, Y(-0.78)), stroke: st(grayc, 1.2pt, dash: "dashed"))
  txt(ax0 - 4, Y(-0.78), [$Φ_"ref"$], size: 9.5pt, anchor: "east")

  let o-s = smooth(opt-pts, n: 8)
  let r-s = smooth(ref-pts, n: 8)

  // 差异阴影（每个周期谷底附近两曲线之间的斜线填充带）
  for pk in peaks {
    let t0 = pk + 22
    let t1 = calc.min(298, pk + 56)
    let up = ()
    let dn = ()
    for (x, y) in r-s { if x >= t0 and x <= t1 { up.push((X(x), Y(y))) } }
    for (x, y) in o-s { if x >= t0 and x <= t1 { dn.push((X(x), Y(y))) } }
    if up.len() > 2 and dn.len() > 2 {
      pl(up + dn.rev(), close: true, fill: rgb(130, 170, 130, 60), stroke: none)
    }
  }
  // 参考（灰）与优化（绿）曲线
  draw.line(..r-s.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: st(grayc, 2.2pt))
  draw.line(..o-s.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: st(gcol, 2.4pt))

  // 图例
  rect(522, 10, 664, 56, fill: white, stroke: st(ink, 1.2pt))
  draw.line(P(530, 24), P(560, 24), stroke: st(grayc, 2.0pt))
  txt(566, 24, [参考], size: 12pt, anchor: "west")
  draw.line(P(530, 44), P(560, 44), stroke: st(gcol, 2.2pt))
  txt(566, 44, [优化后], size: 12pt, anchor: "west")
})
