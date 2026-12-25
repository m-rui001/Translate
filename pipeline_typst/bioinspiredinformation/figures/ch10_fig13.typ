// =====================================================================
//  图 ch10_fig13 —— (a–d) 通道区不同阶段的原位光学显微图像（矢量示意近似，
//  颗粒/团簇增多，标尺 200 μm）；(下) 归一化透射率随时间衰减曲线
//  （绿为参考；红/蓝为样品测量，黑线为拟合）
//  原图：figures/ch10_fig13.png（685×395），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 395, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 395 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let rnd(i) = calc.abs(calc.fract(calc.sin(i * 12.9898 + 6.1) * 43758.5453))
#let green = rgb("#2f9a4a")
#let red = rgb("#d02020")
#let blue = rgb("#2f4f9f")

// 单个显微面板：x0 左边界，阶段 stage = 0..3
#let micro(x0, stage, label) = {
  let w = 156
  let h = 106
  draw.rect(P(x0, 2), P(x0 + w, 2 + h), fill: rgb("#e6e6e6"), stroke: st(ink, 0.6pt))
  // 通道区（水平浅色带，两端斜切）
  let chan = ((x0, 40), (x0 + w * 0.28, 40), (x0 + w * 0.33, 32), (x0 + w, 32), (x0 + w, 80), (x0 + w * 0.30, 80), (x0 + w * 0.25, 88), (x0, 88))
  pl(chan, close: true, fill: rgb("#f4f4f4"), stroke: st(rgb("#999999"), 0.6pt))
  // 颗粒/团簇（随阶段增加变暗变密）
  let n = (18, 130, 380, 520).at(stage)
  for k in range(n) {
    let xx = x0 + 4 + rnd(k * 3.1 + stage * 17) * (w - 8)
    let yy = 36 + rnd(k * 7.7 + stage * 29) * 44
    let r = 0.8 + rnd(k * 5.3) * (1.0 + stage * 0.5)
    let g = (if stage == 0 { 120 } else if stage == 1 { 90 } else if stage == 2 { 70 } else { 40 }) + rnd(k * 9.1) * 60
    circle(xx, yy, r, fill: rgb(calc.clamp(int(g), 0, 255), calc.clamp(int(g), 0, 255), calc.clamp(int(g), 0, 255)), stroke: none)
  }
  // 阶段 (d)：连成大片深色
  if stage == 3 {
    pl(((x0 + 20, 34), (x0 + w, 34), (x0 + w, 82), (x0 + 12, 82)), close: true, fill: rgb(40, 40, 40, 150), stroke: none)
  }
  // 面板标签
  txt(x0 + 14, 14, label, size: 13pt)
  // 面板 d 的标尺 200 μm
  if stage == 3 {
    draw.rect(P(x0 + 74, 90), P(x0 + 156, 104), fill: rgb("#efefef"), stroke: none)
    ln((x0 + 78, 100), (x0 + 120, 100), stroke: st(ink, 3.0pt))
    txt(x0 + 122, 98, [200 $μ$m], size: 12pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, 395), fill: white, stroke: none)

  // ================= 四个显微面板 =================
  micro(0, 0, [(a)])
  micro(172, 1, [(b)])
  micro(342, 2, [(c)])
  micro(512, 3, [(d)])

  // ================= 底部：透射率曲线 =================
  let ax0 = 32
  let ax1 = 680
  let ay0 = 126
  let ay1 = 348
  rect(ax0, ay0, ax1, ay1, fill: white, stroke: st(ink, 1.0pt))
  let X(t) = ax0 + (ax1 - ax0) * t / 950
  let Y(v) = ay1 - (ay1 - ay0) * (v - 0.2) / 0.8
  for t in (0, 100, 200, 300, 400, 500, 600, 700, 800, 900) {
    ln((X(t), ay1), (X(t), ay1 + 5), stroke: st(ink, 0.9pt))
    txt(X(t), ay1 + 16, str(t), size: 10pt)
  }
  for v in (0.2, 0.4, 0.6, 0.8, 1.0) {
    ln((ax0, Y(v)), (ax0 - 5, Y(v)), stroke: st(ink, 0.9pt))
    txt(ax0 - 8, Y(v), str(v), size: 10pt, anchor: "east")
  }
  txt(8, (ay0 + ay1) / 2, [透射率], size: 11pt, angle: 90deg)
  txt((ax0 + ax1) / 2, ay1 + 34, [时间 [分钟]], size: 11pt)
  for v in (0.2, 0.4, 0.6, 0.8, 1.0) { draw.line(P(ax0, Y(v)), P(ax1, Y(v)), stroke: st(rgb("#e2e2e2"), 0.6pt)) }
  for t in (100, 200, 300, 400, 500, 600, 700, 800, 900) { draw.line(P(X(t), ay0), P(X(t), ay1), stroke: st(rgb("#e2e2e2"), 0.6pt)) }

  // 绿色参考曲线（≈1，带若干向下暂态尖峰）
  let pg = ()
  for k in range(901) {
    let v = 0.995 + (rnd(k * 1.3) - 0.5) * 0.008
    for c in (36, 150, 260, 385, 482, 560, 735, 905) {
      let d = calc.abs(k - c)
      if d < 8 { v -= (8 - d) * 0.012 }
    }
    if k > 470 and k < 486 { v -= 0.06 * calc.sin((k - 470) / 16 * calc.pi) }
    if k > 890 and k < 915 { v -= 0.05 * calc.sin((k - 890) / 25 * calc.pi) }
    pg.push((X(k), Y(v)))
  }
  draw.line(..pg.map(p => P(p.at(0), p.at(1))), stroke: st(green, 1.3pt))

  // 红色与蓝色测量曲线（指数衰减 + 小尖峰）
  let pr = ()
  let pb = ()
  for k in range(901) {
    let base = 0.32 + 0.68 * calc.exp(-k / 300)
    let vr = base + (rnd(k * 2.1) - 0.5) * 0.008
    let vb = base - 0.025 - 0.015 * (1 - calc.exp(-k / 200)) + (rnd(k * 3.7 + 11) - 0.5) * 0.008
    for c in (38, 150, 250, 385, 482, 560, 735, 900) {
      let d = calc.abs(k - c)
      if d < 5 { vr -= (5 - d) * 0.008; vb -= (5 - d) * 0.01 }
    }
    pr.push((X(k), Y(vr)))
    pb.push((X(k), Y(vb)))
  }
  draw.line(..pr.map(p => P(p.at(0), p.at(1))), stroke: st(red, 1.1pt))
  draw.line(..pb.map(p => P(p.at(0), p.at(1))), stroke: st(blue, 1.1pt))
  // 黑色拟合线（平滑指数）
  let pf = ()
  for k in range(901) {
    pf.push((X(k), Y(0.315 + 0.685 * calc.exp(-k / 300))))
  }
  draw.line(..pf.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 0.8pt))
})
