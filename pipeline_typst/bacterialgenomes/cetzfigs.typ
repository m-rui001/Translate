// ============================================================
//  CeTZ 重绘的关键示意图（中文标注；参照原书插图）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------- 图 2.1 生命之树（三域树） ----------
#let cetz-tree-of-life() = canvas({
  import draw: *
  let c-bact = rgb("#b9b6e4")
  let c-arch = rgb("#b7e1b0")
  let c-euk = rgb("#eab0ab")
  let br = (paint: luma(55), thickness: 0.55pt)

  // 细菌域：大型多边形，内部为辐射状分支树
  line((6.2, 5.3), (9.55, 7.35), (12.0, 6.0), (11.5, 2.5), (8.9, 0.5), (6.3, 1.75),
    close: true, fill: c-bact, stroke: none)
  let bn = (9.45, 2.95)
  let tips = ((6.95, 4.75), (7.45, 5.85), (8.3, 6.75), (9.35, 7.0), (10.45, 6.8),
    (11.25, 5.95), (11.7, 4.75), (11.4, 3.35), (10.9, 2.15), (9.95, 1.05),
    (8.95, 0.8), (7.75, 1.2), (6.85, 2.05), (6.7, 3.4))
  for e in tips {
    line(bn, e, stroke: br)
    let dx = e.at(0) - bn.at(0)
    let dy = e.at(1) - bn.at(1)
    let mx = (bn.at(0) + dx * 0.52, bn.at(1) + dy * 0.52)
    let ll = calc.sqrt(dx * dx + dy * dy)
    let off = if ll > 2.0 { 0.30 } else { 0.20 }
    let px = -dy / ll
    let py = dx / ll
    line(mx, (mx.at(0) + dx * 0.22 + px * off, mx.at(1) + dy * 0.22 + py * off), stroke: br)
    line(mx, (mx.at(0) + dx * 0.22 - px * off, mx.at(1) + dy * 0.22 - py * off), stroke: br)
  }

  // 古菌域（绿色楔形）与真核生物域（粉色楔形）
  let ae = (4.25, 7.25)
  line((0.25, 8.35), (1.45, 8.3), ae, (2.0, 6.8), (0.25, 6.65),
    close: true, fill: c-arch, stroke: none)
  line((1.95, 9.95), ae, (2.4, 8.65), (1.7, 9.45),
    close: true, fill: c-euk, stroke: none)

  // 连接古菌/真核分支与细菌域的长枝
  line(ae, (6.22, 5.2), stroke: (paint: luma(55), thickness: 0.7pt))

  // 古菌内部小枝
  for e in ((0.45, 8.2), (0.65, 7.8), (0.95, 7.4), (1.35, 7.0), (0.5, 6.8)) {
    line(ae, e, stroke: br)
  }
  // 真核生物内部小枝
  for e in ((2.08, 9.78), (2.48, 9.48), (2.9, 9.08), (2.2, 9.1)) {
    line(ae, e, stroke: br)
  }

  content((1.05, 6.05), text(size: 10pt, fill: luma(20))[古菌 Archaea])
  content((2.65, 9.55), text(size: 10pt, fill: luma(20))[真核生物 Eukarya])
  content((7.45, 4.25), text(size: 11pt, fill: luma(20))[细菌 Bacteria], frame: "rect", fill: c-bact, stroke: none, padding: 1.5pt)
})

// ---------- 图 3.6 Ne 与 s 的关系热图 ----------
#let cetz-ne-s-heatmap() = canvas({
  import draw: *
  let x0 = 0.0
  let y0 = 0.0
  let W = 7.2
  let H = 5.4
  let nx = 48
  let ny = 36
  let cw = W / nx
  let ch = H / ny
  let blue = rgb("#1f3df0")
  let cyan = rgb("#6fa8ff")
  let yellow = rgb("#ffe600")
  let cream = rgb("#fff6b8")
  let black = rgb("#0a0a0a")

  // 逐格着色：对角线 y = 1-u 为选择/漂变分界，右下方为固定的黑色区域
  for i in range(nx) {
    for j in range(ny) {
      let u = (i + 0.5) / nx
      let v = (j + 0.5) / ny  // v=0 顶部，v=1 底部
      let d = (1 - u) - v
      let col = if d < -0.012 {
        black
      } else if d < 0.022 {
        blue
      } else if d < 0.075 {
        cyan.lighten(20%)
      } else if d < 0.16 {
        yellow.darken(4%)
      } else {
        cream
      }
      let xx = x0 + i * cw
      let yy = y0 + H - (j + 1) * ch
      rect((xx, yy), (xx + cw + 0.03, yy + ch + 0.03), fill: col, stroke: none)
    }
  }
  // 坐标轴
  line((x0, y0), (x0 + W + 0.15, y0), stroke: 0.8pt)
  line((x0, y0), (x0, y0 + H + 0.1), stroke: 0.8pt)
  // 刻度短线
  for k in range(5) {
    let xk = x0 + W * k / 4
    line((xk, y0), (xk, y0 - 0.10), stroke: 0.6pt)
    let yk = y0 + H * k / 4
    line((x0, yk), (x0 - 0.10, yk), stroke: 0.6pt)
  }
  // 坐标轴标签
  content((x0 + W / 2, y0 - 0.55), [$"Log"_10 (-s)$])
  content((x0 - 0.95, y0 + H / 2), text(size: 8.5pt)[$"Log"_10 N_e$], angle: -90deg)
  // 左上角色标：Log10(P) 由 0 到 1
  let cx = x0 + 0.15
  let cy = y0 + H + 0.55
  for k in range(12) {
    let t = k / 11
    let pal = (rgb("#1f3df0"), rgb("#3d5cf5"), rgb("#5c7cff"), rgb("#7f9dff"), rgb("#a8c3ff"), rgb("#d4d9a0"), rgb("#ffe600"), rgb("#ffe600"))
    let col = pal.at(calc.min(7, int(t * 8)))
    rect((cx + k * 0.16, cy - 0.08), (cx + k * 0.16 + 0.17, cy + 0.10), fill: col, stroke: none)
  }
  content((cx - 0.02, cy + 0.28), text(size: 7.5pt)[$"Log"_10 (P)$])
  content((cx - 0.32, cy), text(size: 7pt)[0])
  content((cx + 12 * 0.16 + 0.02, cy), text(size: 7pt)[1])
})

// ---------- 图 5.1 转录起始示意图 ----------
#let cetz-transcription-init() = canvas({
  import draw: *
  let c-core = rgb("#dbe8f7")
  let c-sigma = rgb("#f6d7b8")
  let c-blue = rgb("#2a4d8f")
  let c-orange = rgb("#c77b2e")
  let c-green = rgb("#3d8a4b")

  // (A) RNAP 核心酶 + σ 因子 → RNAP 全酶
  content((0.1, 8.9), text(size: 8.5pt, weight: "bold")[(A)])
  // 核心酶
  circle((2.3, 7.5), radius: (0.80, 0.55), fill: c-core, stroke: (paint: c-blue, thickness: 0.9pt))
  // 内部亚基示意
  circle((2.05, 7.35), radius: (0.28, 0.22), fill: rgb("#c7d7ee"), stroke: 0.5pt + c-blue)
  circle((2.55, 7.65), radius: (0.30, 0.24), fill: rgb("#e8c7c7"), stroke: 0.5pt + c-blue)
  circle((2.55, 7.20), radius: (0.22, 0.17), fill: rgb("#c7e4c9"), stroke: 0.5pt + c-blue)
  circle((1.75, 7.75), radius: (0.12, 0.12), fill: c-core, stroke: 0.5pt + c-blue)
  circle((1.72, 7.28), radius: (0.12, 0.12), fill: c-core, stroke: 0.5pt + c-blue)
  content((2.3, 8.45), text(size: 8pt)[RNAP 核心酶])
  content((3.45, 7.5), text(size: 11pt)[+])
  // σ 因子
  circle((4.15, 7.5), radius: (0.42, 0.30), fill: c-sigma, stroke: (paint: c-orange, thickness: 0.9pt))
  content((4.15, 8.15), text(size: 8pt)[σ 因子])
  line((4.85, 7.5), (6.25, 7.5), stroke: (paint: luma(30), thickness: 1.1pt), mark: (end: "stealth"))
  // 全酶
  circle((8.35, 7.5), radius: (1.20, 0.72), fill: c-core.lighten(25%), stroke: (paint: c-blue, thickness: 1.0pt))
  circle((7.85, 7.45), radius: (0.62, 0.46), fill: c-core, stroke: 0.6pt + c-blue)
  circle((9.15, 7.42), radius: (0.34, 0.26), fill: c-sigma, stroke: 0.7pt + c-orange)
  content((8.35, 8.5), text(size: 8pt)[RNAP 全酶])

  // (B) RNAP 全酶与启动子结合
  content((0.1, 5.15), text(size: 8.5pt, weight: "bold")[(B)])
  // DNA 双螺旋（两条相位相反的绿色波浪线）
  let n = 80
  let pts1 = range(n + 1).map(k => {
    let t = k / n
    (0.55 + t * 11.0, 1.55 + 0.13 * calc.sin(2 * calc.pi * 9 * t))
  })
  let pts2 = range(n + 1).map(k => {
    let t = k / n
    (0.55 + t * 11.0, 1.55 - 0.13 * calc.sin(2 * calc.pi * 9 * t))
  })
  line(..pts1, stroke: (paint: c-green, thickness: 1.5pt))
  line(..pts2, stroke: (paint: rgb("#2f6b3a"), thickness: 1.5pt))

  // 启动子元件框（−35 / 间隔 / −10）
  rect((3.70, 1.38), (4.60, 1.72), fill: rgb("#bfe3ea"), stroke: 0.5pt + rgb("#2a6f7a"))
  rect((4.60, 1.38), (6.10, 1.72), fill: rgb("#d9eef1"), stroke: none)
  rect((6.10, 1.38), (7.00, 1.72), fill: rgb("#bfe3ea"), stroke: 0.5pt + rgb("#2a6f7a"))
  content((4.15, 0.97), text(size: 6.4pt)[−35 元件])
  content((4.15, 0.68), text(size: 6.2pt)[(TTGACA)])
  content((5.35, 0.97), text(size: 6.4pt)[间隔区])
  content((5.35, 0.68), text(size: 6.2pt)[(17 bp)])
  content((6.55, 0.97), text(size: 6.4pt)[−10 元件])
  content((6.55, 0.68), text(size: 6.2pt)[(TATAAT)])
  content((5.35, 0.18), text(size: 8.5pt)[启动子])

  // RNAP 全酶位于 DNA 上方
  circle((5.55, 3.15), radius: (2.15, 1.25), fill: c-core.lighten(30%), stroke: (paint: c-blue, thickness: 1.0pt))
  circle((5.25, 3.05), radius: (1.25, 0.85), fill: c-core, stroke: 0.7pt + c-blue)
  // 内部亚基
  circle((4.65, 3.35), radius: (0.36, 0.28), fill: rgb("#e8c7c7"), stroke: 0.4pt + c-blue)
  circle((5.3, 2.8), radius: (0.32, 0.24), fill: rgb("#c7e4c9"), stroke: 0.4pt + c-blue)
  circle((5.75, 3.4), radius: (0.30, 0.22), fill: rgb("#c7d7ee"), stroke: 0.4pt + c-blue)
  // σ 因子
  circle((6.35, 2.85), radius: (0.42, 0.32), fill: c-sigma, stroke: (paint: c-orange, thickness: 1.0pt))
  // σ 因子与 −35 / −10 元件的接触虚线
  line((5.95, 2.62), (4.75, 1.74), stroke: (paint: c-orange, thickness: 0.7pt, dash: "dashed"))
  line((6.35, 2.54), (6.68, 1.74), stroke: (paint: c-orange, thickness: 0.7pt, dash: "dashed"))
  // 转录起始箭头
  line((7.15, 1.9), (8.1, 1.9), stroke: (paint: luma(20), thickness: 1.4pt), mark: (end: "stealth"))
  content((8.25, 1.9), text(size: 7pt)[转录方向])
  content((5.55, 4.72), text(size: 8pt)[RNAP 全酶])
})

// ---------- 图 5.3 转录因子的激活与阻遏 ----------
#let cetz-activation-repression() = canvas({
  import draw: *
  let c-blue = rgb("#2a4d8f")
  let c-core = rgb("#dbe8f7")
  let c-sigma = rgb("#f6d7b8")
  let c-green = rgb("#3d8a4b")
  let c-red = rgb("#b03030")

  let dnawave(x0, x1, y) = {
    let n = 40
    let p1 = range(n + 1).map(k => {
      let t = k / n
      (x0 + (x1 - x0) * t, y + 0.10 * calc.sin(2 * calc.pi * 5 * t))
    })
    let p2 = range(n + 1).map(k => {
      let t = k / n
      (x0 + (x1 - x0) * t, y - 0.10 * calc.sin(2 * calc.pi * 5 * t))
    })
    line(..p1, stroke: (paint: c-green, thickness: 1.3pt))
    line(..p2, stroke: (paint: rgb("#2f6b3a"), thickness: 1.3pt))
  }
  let rnap(x, y, s) = {
    circle((x, y), radius: (0.95 * s, 0.52 * s), fill: c-core.lighten(15%), stroke: 1.0pt + c-blue)
    circle((x - 0.32 * s, y - 0.02 * s), radius: (0.42 * s, 0.30 * s), fill: c-core, stroke: 0.5pt + c-blue)
    circle((x + 0.42 * s, y - 0.05 * s), radius: (0.26 * s, 0.20 * s), fill: c-sigma, stroke: 0.6pt + rgb("#c77b2e"))
  }
  let tri(x, y, s, fillc, strokec) = line((x, y + 0.32 * s), (x - 0.30 * s, y - 0.22 * s), (x + 0.30 * s, y - 0.22 * s),
    close: true, fill: fillc, stroke: (paint: strokec, thickness: 1.0pt))

  // (A) 阻遏
  content((0.1, 8.85), text(size: 8.5pt, weight: "bold")[(A)])
  // 左：空间位阻
  dnawave(0.6, 5.4, 6.55)
  rect((2.15, 6.40), (3.10, 6.70), fill: rgb("#bfe3ea"), stroke: 0.4pt + rgb("#2a6f7a"))
  rnap(2.6, 7.45, 0.85)
  tri(2.25, 6.95, 0.72, rgb("#f7d6d6"), c-red)
  line((3.5, 6.9), (4.2, 6.9), stroke: (paint: luma(30), thickness: 1.0pt), mark: (end: "stealth"))
  content((2.95, 5.75), align(center, text(size: 7.2pt)[阻遏蛋白通过空间位阻\ 阻断 RNAP]))
  // 右：DNA 成环
  dnawave(6.5, 11.5, 6.55)
  // 成环的 DNA 曲线
  bezier((7.4, 6.55), (7.3, 7.8), (8.6, 7.8), (8.7, 6.55), stroke: (paint: c-green, thickness: 1.4pt))
  rnap(9.85, 7.45, 0.85)
  tri(8.15, 7.15, 0.70, rgb("#f7d6d6"), c-red)
  content((9.0, 5.75), align(center, text(size: 7.2pt)[阻遏蛋白通过 DNA 成环\ 阻断 RNAP]))

  // (B) 激活
  content((0.1, 4.6), text(size: 8.5pt, weight: "bold")[(B)])
  // 左：招募 RNAP
  dnawave(0.6, 5.4, 2.6)
  rect((2.15, 2.46), (3.10, 2.76), fill: rgb("#bfe3ea"), stroke: 0.4pt + rgb("#2a6f7a"))
  rnap(2.85, 3.45, 0.85)
  tri(1.75, 2.95, 0.68, rgb("#d6efd8"), rgb("#2f6b3a"))
  line((1.95, 3.25), (2.35, 3.55), stroke: (paint: rgb("#2f6b3a"), thickness: 0.8pt, dash: "dashed"))
  content((2.95, 1.65), align(center, text(size: 7.2pt)[激活蛋白与 RNAP 相互作用，\ 招募 RNAP 并启动转录]))
  // 右：改变 DNA 构象
  bezier((6.7, 2.6), (7.3, 2.1), (8.1, 3.1), (8.9, 2.6), stroke: (paint: c-green, thickness: 1.4pt))
  bezier((8.9, 2.6), (9.5, 2.35), (10.4, 2.75), (11.3, 2.6), stroke: (paint: c-green, thickness: 1.4pt))
  rnap(9.6, 3.45, 0.85)
  tri(7.65, 2.85, 0.68, rgb("#d6efd8"), rgb("#2f6b3a"))
  content((9.0, 1.65), align(center, text(size: 7.2pt)[激活蛋白改变 DNA 构象，\ 使 RNAP 得以启动转录]))
})

// ---------- 图 5.13 转录与超螺旋示意 ----------
#let cetz-transcription-supercoiling() = canvas({
  import draw: *
  let c-blue = rgb("#2a4d8f")
  let c-dna = rgb("#5a7fb5")
  let c-green = rgb("#3d8a4b")

  // 主 DNA 横线
  line((1.0, 2.0), (11.0, 2.0), stroke: (paint: c-dna, thickness: 1.8pt))

  // 左右扩散屏障（黑色球体）
  circle((1.0, 2.0), radius: 0.28, fill: luma(20), stroke: none)
  circle((11.0, 2.0), radius: 0.28, fill: luma(20), stroke: none)

  // 核心 RNA 聚合酶
  circle((6.0, 2.0), radius: (0.82, 0.42), fill: rgb("#d6efd8"), stroke: (paint: c-green, thickness: 1.2pt))
  content((6.0, 1.15), text(size: 8pt, fill: rgb("#2f6b3a"))[核心 RNA 聚合酶])

  // 转录方向箭头
  line((5.15, 3.05), (7.05, 3.05), stroke: (paint: luma(10), thickness: 2.0pt), mark: (end: "stealth"))
  content((6.1, 3.45), text(size: 8pt, weight: "bold")[转录方向])

  // 上游：欠旋、负超螺旋 DNA（左侧双链螺旋环）
  let loops = 3
  for k in range(loops) {
    let cx = 3.05 + k * 0.72
    // 两条交错的贝塞尔曲线构成超螺旋环
    bezier((cx - 0.22, 2.1), (cx - 0.55, 2.9 + k * 0.12), (cx + 0.55, 3.3 + k * 0.12), (cx + 0.22, 2.1),
      stroke: (paint: c-dna, thickness: 1.2pt))
    bezier((cx - 0.22, 2.1), (cx - 0.22, 3.05 + k * 0.12), (cx + 0.5, 2.75 + k * 0.12), (cx + 0.22, 2.1),
      stroke: (paint: rgb("#8aa8d4"), thickness: 1.0pt))
  }
  content((3.85, 4.35), text(size: 8pt)[欠旋、负超螺旋 DNA])

  // 下游：过旋、正超螺旋 DNA（右侧螺旋环）
  for k in range(loops) {
    let cx = 7.35 + k * 0.72
    bezier((cx - 0.22, 2.1), (cx - 0.55, 2.9 + k * 0.12), (cx + 0.55, 3.3 + k * 0.12), (cx + 0.22, 2.1),
      stroke: (paint: c-dna, thickness: 1.2pt))
    bezier((cx - 0.22, 2.1), (cx - 0.22, 3.05 + k * 0.12), (cx + 0.5, 2.75 + k * 0.12), (cx + 0.22, 2.1),
      stroke: (paint: rgb("#8aa8d4"), thickness: 1.0pt))
  }
  content((8.15, 4.35), text(size: 8pt)[过旋、正超螺旋 DNA])

  // 屏障标注
  content((1.85, 1.25), text(size: 7.5pt)[上游超螺旋扩散屏障])
  content((10.15, 1.25), text(size: 7.5pt)[下游超螺旋扩散屏障])
})
