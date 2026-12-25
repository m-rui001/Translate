// 图 14.3：物质波干涉/衍射观测——(a)(b) 吸收像与光密度（OD）分布，(c) 极坐标方向分布
// 原图 1378×1603 px；蓝底吸收像为定性重绘（亮斑位置/数量与原图对应）。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1378
#let H = 1603
#let w-cm = 13
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

#let bluebg = rgb("#2a2587")
#let red = rgb("#c0392b")
#let blue = rgb("#1f4fa0")
#let rv(k) = calc.rem(calc.abs(k * 1103515245 + 12345), 2147483648) / 2147483648

// 画一个亮斑（黄-橙-红）
#let spot(cx, cy, r, inner: rgb("#d6402a")) = {
  draw.circle(P(cx, cy), radius: r * 1.9 * u, fill: rgb("#5d63b5"), stroke: none)
  draw.circle(P(cx, cy), radius: r * 1.35 * u, fill: rgb("#e8c94a"), stroke: none)
  draw.circle(P(cx, cy), radius: r * 0.85 * u, fill: inner, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 面板 (a)：左图为吸收像，右图为 OD 曲线 ============
  // 左图蓝底（x 0..310 px 宽，y 0..700）
  let a0x = 102
  let a1x = 512
  let a0y = 36
  let a1y = 690
  draw.rect(P(a0x, a0y), P(a1x, a1y), fill: bluebg, stroke: none)
  // 沿竖向的 11 个衍射亮斑（间距约 58 px），上方较宽、下方较窄
  let cxa = 300
  for i in range(0, 11) {
    let yy = 58 + i * 57
    let r = 14 - (if i > 6 { (i - 6) * 1.4 } else { 0 })
    spot(cxa, yy, r, inner: rgb("#b0302a"))
  }
  // 吸收像中的噪声点
  for k in range(0, 520) {
    let x = a0x + 4 + rv(k * 5 + 1) * (a1x - a0x - 8)
    let y = a0y + 4 + rv(k * 5 + 2) * (a1y - a0y - 8)
    let c = if rv(k * 5 + 3) > 0.5 { rgb("#4a58a8") } else { rgb("#6a78c8") }
    draw.circle(P(x, y), radius: 1.5 * u, fill: c, stroke: none)
  }
  draw.content(P(a0x + 10, a0y + 16), text(size: 11pt, fill: white, weight: "bold")[(a)])
  draw.content(P(268, 722), text(size: 8.5pt)[x（mm）])
  draw.content(P(126, 40), text(size: 8pt)[0])
  for (lab, xx) in (("0.3", 310),) {
    draw.content(P(xx, 722), text(size: 8.5pt)[#lab])
  }
  // z 轴（左）
  draw.content(P(48, 260), text(size: 9pt, rotate(-90deg, reflow: true)[z（mm）]))
  for i in range(0, 7) {
    let v = 1.3 + i * 0.1
    let yy = 62 + i * 86
    draw.line(P(a0x - 8, yy), P(a0x, yy), stroke: 0.7pt + black)
    draw.content(P(a0x - 42, yy - 7), text(size: 8pt)[#calc.round(v, digits: 1)])
  }
  // 右图 OD 轮廓（白底）：振荡的多峰曲线 + 数据点
  let ox0 = 532
  let ox1 = 700
  let oy0 = 36
  let oy1 = 720
  draw.rect(P(ox0, oy0), P(ox1, oy1), fill: white, stroke: 0.8pt + rgb("#cccccc"))
  draw.content(P(618, 750), text(size: 8.5pt)[光密度（OD）])
  draw.content(P(540, 720), text(size: 8pt)[0])
  draw.content(P(686, 720), text(size: 8pt)[0.2])
  // 拟合曲线（红色）与数据点（蓝点）
  let curve = ()
  for k in range(0, 46) {
    let t = k / 45
    let yy = oy0 + t * (oy1 - oy0)
    // 11 个高斯峰叠加，随 y 减小幅度
    let amp = 0.0
    for i in range(0, 11) {
      let c = 62 + i * 57
      let wdt = 16 + i * 0.8
      let h = 0.11 * calc.exp(-calc.pow(i / 10, 1.6) * 1.2)
      amp += h * calc.exp(-calc.pow((yy - c) / wdt, 2))
    }
    let xx = ox0 + 18 + amp * 1250
    curve.push(P(xx, yy))
  }
  draw.line(..curve, stroke: 1.0pt + red)
  // 数据点带噪声
  for k in range(0, 90) {
    let yy = oy0 + 8 + k * 7.4
    let t = (yy - oy0) / (oy1 - oy0)
    let amp = 0.0
    for i in range(0, 11) {
      let c = 62 + i * 57
      let wdt = 16 + i * 0.8
      let h = 0.11 * calc.exp(-calc.pow(i / 10, 1.6) * 1.2)
      amp += h * calc.exp(-calc.pow((yy - c) / wdt, 2))
    }
    let xx = ox0 + 18 + (amp + (rv(k + 200) - 0.5) * 0.035) * 1250
    draw.circle(P(xx, yy), radius: 2.2 * u, fill: blue, stroke: none)
  }
  draw.line(P(ox0, oy0), P(ox0, oy1), stroke: 0.8pt + black)
  draw.line(P(ox0, oy1), P(ox1, oy1), stroke: 0.8pt + black)

  // ============ 面板 (b)：类似但更稀疏 ============
  let b0x = 742
  let b1x = 1152
  let b0y = 36
  let b1y = 690
  draw.rect(P(b0x, b0y), P(b1x, b1y), fill: bluebg, stroke: none)
  // 中间竖直排列的 7 个亮斑
  for i in range(0, 7) {
    let yy = 210 + i * 58
    spot(947, yy, 15 - calc.abs(i - 2.5) * 1.6, inner: rgb("#b0302a"))
  }
  // 中央亮斑带两侧微弱伴斑
  draw.circle(P(947, 385), radius: 100 * u, fill: rgb("#3a3a98"), stroke: none)
  for i in range(0, 7) {
    let yy = 210 + i * 58
    spot(947, yy, 14 - calc.abs(i - 2.5) * 1.5, inner: rgb("#b0302a"))
  }
  // 少量噪声
  for k in range(0, 220) {
    let x = b0x + 4 + rv(k * 7 + 300) * (b1x - b0x - 8)
    let y = b0y + 4 + rv(k * 7 + 301) * (b1y - b0y - 8)
    draw.circle(P(x, y), radius: 1.4 * u, fill: rgb("#3c48a0"), stroke: none)
  }
  draw.content(P(b0x + 10, b0y + 16), text(size: 11pt, fill: white, weight: "bold")[(b)])
  draw.content(P(920, 722), text(size: 8.5pt)[x（mm）])
  draw.content(P(768, 722), text(size: 8.5pt)[0])
  draw.content(P(1116, 722), text(size: 8.5pt)[0.3])
  for i in range(0, 7) {
    let v = 1.3 + i * 0.1
    let yy = 62 + i * 86
    draw.line(P(b0x - 8, yy), P(b0x, yy), stroke: 0.7pt + black)
    draw.content(P(b0x - 42, yy - 7), text(size: 8pt)[#calc.round(v, digits: 1)])
  }
  // 右图 OD（面板 b）
  let ox0b = 1172
  let ox1b = 1340
  draw.rect(P(ox0b, oy0), P(ox1b, oy1), fill: white, stroke: 0.8pt + rgb("#cccccc"))
  draw.content(P(1258, 750), text(size: 8.5pt)[光密度（OD）])
  draw.content(P(1180, 720), text(size: 8pt)[0])
  draw.content(P(1326, 720), text(size: 8pt)[0.2])
  let curveb = ()
  for k in range(0, 46) {
    let t = k / 45
    let yy = oy0 + t * (oy1 - oy0)
    let amp = 0.0
    for i in range(0, 7) {
      let c = 210 + i * 58
      let wdt = 15
      let h = 0.095 * calc.exp(-calc.pow((i - 2.5) / 6, 2) * 1.5)
      amp += h * calc.exp(-calc.pow((yy - c) / wdt, 2))
    }
    let xx = ox0b + 16 + amp * 1500
    curveb.push(P(xx, yy))
  }
  draw.line(..curveb, stroke: 1.0pt + red)
  for k in range(0, 60) {
    let yy = oy0 + 8 + k * 11.5
    let amp = 0.0
    for i in range(0, 7) {
      let c = 210 + i * 58
      let h = 0.095 * calc.exp(-calc.pow((i - 2.5) / 6, 2) * 1.5)
      amp += h * calc.exp(-calc.pow((yy - c) / 15, 2))
    }
    let xx = ox0b + 16 + (amp + (rv(k + 500) - 0.5) * 0.012) * 1500
    draw.circle(P(xx, yy), radius: 2.2 * u, fill: blue, stroke: none)
  }
  draw.line(P(ox0b, oy0), P(ox0b, oy1), stroke: 0.8pt + black)
  draw.line(P(ox0b, oy1), P(ox1b, oy1), stroke: 0.8pt + black)

  // ============ 面板 (c)：极坐标图 ============
  let cx = 755
  let cy = 1235
  let R = 260
  draw.content(P(475, 905), text(size: 12pt, weight: "bold")[(c)])
  // 虚线同心圆（r=0.2, 0.4, 0.6, 0.8, 1.0）与射线
  for rv0 in (0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.circle(P(cx, cy), radius: R * rv0 * u, stroke: (paint: rgb("#555555"), thickness: 0.8pt, dash: "dotted"), fill: none)
  }
  for ang in range(0, 360, step: 30) {
    let dx = R * calc.cos(ang * 1deg)
    let dy = R * calc.sin(ang * 1deg)
    draw.line(P(cx, cy), P(cx + dx, cy + dy), stroke: (paint: rgb("#777777"), thickness: 0.6pt, dash: "dotted"))
    // 角度标签（原图 0° 在右，逆时针为正：上为 90°）
    if calc.rem(ang, 30) == 0 {
      let tx = cx + (R + 34) * calc.cos(ang * 1deg)
      let ty = cy - (R + 30) * calc.sin(ang * 1deg)
      draw.content(P(tx, ty), text(size: 8pt)[#ang])
    }
  }
  // 外圈实线圆
  draw.circle(P(cx, cy), radius: R * u, stroke: 1.4pt + black, fill: none)
  // 径向刻度标签 0.4 / 0.8
  draw.content(P(cx + R * 0.4 * 0.72 - 6, cy - R * 0.4 * 0.72), text(size: 8pt)[0.4])
  draw.content(P(cx + R * 0.8 * 0.72 - 6, cy - R * 0.8 * 0.72), text(size: 8pt)[0.8])
  draw.circle(P(cx, cy), radius: 3 * u, stroke: 0.8pt + black, fill: none)
  // 数据点：集中分布在 180° 附近（r≈0.35–0.45），另有少数在 150°–210°
  for k in range(0, 26) {
    let ang = 165 + rv(k * 3 + 700) * 32
    let rr = 0.33 + rv(k * 3 + 701) * 0.11
    let px = cx + R * rr * calc.cos(ang * 1deg)
    let py = cy - R * rr * calc.sin(ang * 1deg)
    draw.circle(P(px, py), radius: 6 * u, fill: none, stroke: 1.0pt + rgb("#3a5aa8"))
  }
  // 两个离群点
  for (ang, rr) in ((152, 0.58), (175, 0.52)) {
    let px = cx + R * rr * calc.cos(ang * 1deg)
    let py = cy - R * rr * calc.sin(ang * 1deg)
    draw.circle(P(px, py), radius: 6 * u, fill: none, stroke: 1.0pt + rgb("#3a5aa8"))
  }
})
