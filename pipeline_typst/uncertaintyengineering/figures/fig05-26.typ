// =====================================================================
// 图 5.26 —— 三种带传感器的机械构件实物：(a) 传感弯曲哑铃试件、
//             (b) 传感紧固件、(c) 传感传动轴（照片以灰度矢量示意近似）
// 原图：figures/fig05-26.png（925×424）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 925
#let H = 424
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)

// 无线信号弧（示意的三道弧）
#let waves(cx, cy, r0, n: 3, spread: 60deg) = {
  for k in range(n) {
    let r = r0 + k * 9
    // 用折线近似圆弧（-spread/2 .. +spread/2）
    let pts = ()
    for i in range(9) {
      let a = -spread / 2 + spread * i / 8
      pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
    }
    draw.line(..pts, stroke: st(0.7pt, rgb("#333333")))
  }
}
// 比例尺
#let scalebar(x0, x1, y, label) = {
  draw.line(P(x0, y), P(x1, y), stroke: st(0.9pt, black))
  draw.line(P(x0, y - 5), P(x0, y + 5), stroke: st(0.9pt, black))
  draw.line(P(x1, y - 5), P(x1, y + 5), stroke: st(0.9pt, black))
  txt((x0 + x1) / 2 - 10, y + 30, label, size: 11pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左上：传感弯曲哑铃试件（弯管）============
  // 弯管路径（粗灰管，带深色轮廓）
  let tube = (
    (25, 160), (25, 75), (30, 45), (48, 30), (78, 27), (140, 28), (196, 34),
    (235, 48), (262, 74), (284, 102), (302, 128),
  )
  // 用多段粗线叠加近似管状
  for i in range(tube.len() - 1) {
    draw.line(P(..tube.at(i)), P(..tube.at(i + 1)), stroke: st(15pt, rgb("#8f8f8f")), line-cap: "round")
  }
  for i in range(tube.len() - 1) {
    draw.line(P(..tube.at(i)), P(..tube.at(i + 1)), stroke: st(10pt, rgb("#b6b6b6")), line-cap: "round")
  }
  for i in range(tube.len() - 1) {
    draw.line(P(..tube.at(i)), P(..tube.at(i + 1)), stroke: st(3pt, rgb("#d8d8d8")), line-cap: "round")
  }
  // 管端截面（深色椭圆）
  draw.circle(P(302, 132), radius: (7 * u, 9 * u), fill: rgb("#333333"), stroke: none)
  // 传感器（椭圆，含内部小矩形）
  draw.circle(P(28, 136), radius: (12 * u, 20 * u), fill: rgb("#6e6e6e"), stroke: st(0.8pt, rgb("#333333")))
  draw.rect(P(23, 126), P(33, 146), fill: rgb("#cfcfcf"), stroke: none, radius: 2pt)
  // 无线波纹
  waves(56, 140, 10, n: 3, spread: 80deg)
  // 标签与比例尺
  txt(238, 184, [传感弯曲哑铃试件], size: 11pt)
  scalebar(42, 74, 228, [25 mm])

  // ============ 左下：传感紧固件（螺栓）============
  // 螺纹杆
  draw.rect(P(128, 290), P(212, 342), fill: rgb("#9a9a9a"), stroke: st(0.8pt, rgb("#555555")))
  for i in range(12) {
    draw.line(P(134 + i * 6.5, 290), P(128 + i * 6.5, 342), stroke: st(1.2pt, rgb("#6a6a6a")))
  }
  // 传感器椭圆（贴在螺纹侧面）
  draw.circle(P(160, 316), radius: (15 * u, 16 * u), fill: rgb("#777777"), stroke: st(0.8pt, rgb("#333333")))
  draw.rect(P(153, 311), P(167, 321), fill: rgb("#d0d0d0"), stroke: none, radius: 2pt)
  // 六角头
  draw.line(P(212, 280), P(252, 272), P(268, 292), P(266, 348), P(240, 364), P(212, 352), close: true,
    fill: rgb("#777777"), stroke: st(0.8pt, rgb("#444444")))
  draw.circle(P(240, 318), radius: 12 * u, fill: rgb("#555555"), stroke: st(0.8pt, rgb("#333333")))
  // 标签与比例尺
  txt(218, 408, [传感紧固件], size: 11pt)
  scalebar(96, 127, 372, [5 mm])

  // ============ 右侧：传感传动轴（长轴）============
  // 轴线：从左上 (390,88) 到右下 (880,300)
  let ax0 = 388
  let ay0 = 92
  let ax1 = 882
  let ay1 = 302
  // 计算垂直方向单位向量
  let dx = ax1 - ax0
  let dy = ay1 - ay0
  let L = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / L
  let ny = dx / L
  // 轴体（粗柱，渐变用叠层）
  let half = 24
  let band(t, col, hh) = {
    let y0 = 0.5 - hh / 48
    let cx0 = ax0 + nx * 0 + dx * 0.10
    // 用四边形沿轴分段
    let p0 = (ax0 + dx * 0.10, ay0 + dy * 0.10)
    let p1 = (ax0 + dx * 0.82, ay0 + dy * 0.82)
    draw.line(
      P(p0.at(0) + nx * half * y0, p0.at(1) + ny * half * y0),
      P(p1.at(0) + nx * half * y0, p1.at(1) + ny * half * y0),
      P(p1.at(0) - nx * half * y0, p1.at(1) - ny * half * y0),
      P(p0.at(0) - nx * half * y0, p0.at(1) - ny * half * y0),
      close: true, fill: col, stroke: none,
    )
  }
  // 自下而上分 6 层叠出圆柱明暗
  let layers = ((1.0, rgb("#4a4a4a")), (0.8, rgb("#6e6e6e")), (0.55, rgb("#909090")),
    (0.3, rgb("#b0b0b0")), (0.0, rgb("#c8c8c8")))
  for (t0, col) in layers {
    let f0 = 0.10
    let f1 = 0.84
    let p0 = (ax0 + dx * f0, ay0 + dy * f0)
    let p1 = (ax0 + dx * f1, ay0 + dy * f1)
    let w = half * (1 - t0)
    draw.line(
      P(p0.at(0) + nx * w, p0.at(1) + ny * w),
      P(p1.at(0) + nx * w, p1.at(1) + ny * w),
      P(p1.at(0) - nx * half, p1.at(1) - ny * half),
      P(p0.at(0) - nx * half, p0.at(1) - ny * half),
      close: true, fill: col, stroke: none,
    )
  }
  // 两端万向节（圆环与十字叉）
  for (jx, jy, rr) in ((408, 88, 40), (860, 300, 40)) {
    draw.circle(P(jx, jy), radius: rr * u, fill: rgb("#7a7a7a"), stroke: st(1pt, rgb("#3a3a3a")))
    draw.circle(P(jx, jy), radius: rr * 0.55 * u, fill: rgb("#adadad"), stroke: st(0.8pt, rgb("#444444")))
    draw.circle(P(jx, jy), radius: rr * 0.22 * u, fill: rgb("#4a4a4a"), stroke: none)
    for a in (0deg, 90deg) {
      draw.line(
        P(jx - rr * 0.9 * calc.cos(a), jy - rr * 0.9 * calc.sin(a)),
        P(jx + rr * 0.9 * calc.cos(a), jy + rr * 0.9 * calc.sin(a)),
        stroke: st(5pt, rgb("#555555")),
      )
    }
  }
  // 轴中部传感器（椭圆 + 贴片）
  draw.circle(P(680, 204), radius: (46 * u, 26 * u), fill: rgb("#6f6f6f"), stroke: st(0.8pt, rgb("#333333")))
  draw.rect(P(660, 196), P(700, 212), fill: rgb("#c4c4c4"), stroke: none, radius: 4pt)
  // 无线波纹
  waves(700, 160, 12, n: 3, spread: 75deg)
  // 标签与比例尺
  txt(704, 112, [传感传动轴], size: 11pt)
  scalebar(834, 876, 372, [40 mm])
})
