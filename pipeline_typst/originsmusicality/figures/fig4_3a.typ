// 图 4-3（A、B 上半）　双声部音高偏差刺激与听觉神经响应（CeTZ 重绘）
// A：a) 双声部（高/低音各 15 音）、b) 仅高音声部、c) 仅低音声部；
//    标注高/低音向上、向下偏差。
// B：G3、A#4、G3+A#4 三种条件下的幅值包络（平滑曲线，左轴 dB SPL）与
//    放电计数（锯齿曲线，右轴 spike count）；虚线标出 L1–L15 / H1–H6 位置。
// 注：B 中曲线为依据原图峰位与量级重绘的近似曲线。
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *

#set page(width: 12cm, height: 806 / 557 * 12cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let W = 557
#let H = 806
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let g(v) = luma(calc.clamp(v, 0, 255) / 255 * 100%)

#context canvas({
  rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ═══════════ 面板 A：音高刺激 ═══════════
  content(P(2, 3), anchor: "north-west", text(size: 9pt)[A])
  content(P(10, 22), anchor: "north-west", text(size: 8pt)[a) 双声部])

  // 谱号（简化手绘）
  let treble-clef(x, ytop) = {
    line(P(x, ytop - 3), P(x, ytop + 27), stroke: 0.8pt + black, line-cap: "round")
    line(P(x, ytop - 3), P(x - 4, ytop + 2), P(x - 4, ytop + 8), P(x, ytop + 11), P(x + 4, ytop + 7), P(x + 4, ytop + 1),
      P(x, ytop - 4), P(x - 6, ytop), P(x - 7, ytop + 8), P(x - 3, ytop + 14), P(x + 3, ytop + 16),
      P(x + 6, ytop + 12), P(x + 5, ytop + 6), P(x, ytop + 4), stroke: 0.8pt + black, line-cap: "round", line-join: "round")
  }
  let bass-clef(x, ytop) = {
    circle(P(x - 1, ytop), radius: 1.9 * u, fill: white, stroke: 0.7pt + black)
    line(P(x - 1, ytop), P(x - 1, ytop + 24), stroke: 0.8pt + black)
    line(P(x - 1, ytop + 4), P(x + 5, ytop + 6), P(x + 7, ytop + 12), P(x + 4, ytop + 18), P(x - 1, ytop + 19),
      stroke: 0.9pt + black, line-cap: "round")
    circle(P(x + 11, ytop + 10), radius: 1.2 * u, fill: black, stroke: none)
    circle(P(x + 11, ytop + 17), radius: 1.2 * u, fill: black, stroke: none)
  }
  let notehead(x, y, open: false) = circle(P(x, y), radius: (3.0 * u, 2.3 * u),
    fill: if open { white } else { black }, stroke: 0.55pt + black)

  // ── a) Two-voice ──
  for i in range(5) {
    line(P(15, 62 + i * 6.5), P(410, 62 + i * 6.5), stroke: 0.55pt + black)
    line(P(15, 133 + i * 6.5), P(410, 133 + i * 6.5), stroke: 0.55pt + black)
  }
  treble-clef(28, 62)
  bass-clef(28, 133)
  let xsA = range(15).map(i => 86 + i * 19.3)
  for i in range(15) {
    let x = xsA.at(i)
    let yt = if i == 10 or i == 14 { 79.5 } else { 75 } // 高音基音 B4，向下偏差到 A4
    let yb0 = if i == 10 { 133 } else if i == 14 { 142 } else { 136 }
    // 高音音符
    notehead(x, yt)
    // 长符干（贯穿上下谱表）
    line(P(x + 2.8, yt), P(x + 2.8, yb0), stroke: 0.65pt + black)
    // 低音音符
    notehead(x, yb0)
    // 变音记号
    let acc = if i == 4 { "♮" } else if i == 10 { "♯" } else if i == 11 { "♮" } else if i == 14 { "♯" } else { "♭" }
    content(P(x - 9, yt), anchor: "center", text(size: 7.5pt)[#acc])
    let accb = if i == 10 { "♯" } else if i == 11 { "♮" } else if i == 14 { "♯" } else { "" }
    if accb != "" { content(P(x - 8.5, yb0), anchor: "center", text(size: 7.5pt)[#accb]) }
  }
  // 标注：高音向上/向下偏差（弧线 + 文字）
  let arc(x, y, w: 12) = line(P(x - w, y), P(x - w / 2, y - 5), P(x + w / 2, y - 5), P(x + w, y), stroke: 0.7pt + black)
  content(P(163, 18), anchor: "center", text(size: 7.2pt)[高音])
  content(P(163, 28), anchor: "center", text(size: 7.2pt)[偏差上移])
  arc(163, 41)
  content(P(279, 18), anchor: "center", text(size: 7.2pt)[高音])
  content(P(279, 28), anchor: "center", text(size: 7.2pt)[偏差下移])
  arc(279, 41)
  arc(289, 171)
  content(P(289, 182), anchor: "center", text(size: 7.2pt)[低音])
  content(P(289, 193), anchor: "center", text(size: 7.2pt)[偏差上移])
  arc(356, 171)
  content(P(352, 182), anchor: "center", text(size: 7.2pt)[低音])
  content(P(352, 193), anchor: "center", text(size: 7.2pt)[偏差下移])

  // ── b) High-voice alone ──
  content(P(10, 210), anchor: "north-west", text(size: 8pt)[b) 仅高声部])
  for i in range(5) {
    line(P(15, 241 + i * 6.5), P(330, 241 + i * 6.5), stroke: 0.55pt + black)
  }
  treble-clef(28, 241)
  let xsB = range(12).map(i => 92 + i * 17.1)
  for i in range(12) {
    let x = xsB.at(i)
    let y = if i == 8 { 258 } else { 254 }
    notehead(x, y)
    line(P(x + 2.8, y), P(x + 2.8, y - 20), stroke: 0.65pt + black)
    let acc = if i == 3 { "♮" } else { "♭" }
    content(P(x - 9, y), anchor: "center", text(size: 7.5pt)[#acc])
  }
  content(P(143, 213), anchor: "center", text(size: 7.2pt)[高音])
  content(P(143, 224), anchor: "center", text(size: 7.2pt)[偏差上移])
  arc(143, 237)
  content(P(229, 213), anchor: "center", text(size: 7.2pt)[高音])
  content(P(229, 224), anchor: "center", text(size: 7.2pt)[偏差下移])
  arc(229, 237)

  // ── c) Low-voice alone ──
  content(P(10, 294), anchor: "north-west", text(size: 8pt)[c) 仅低声部])
  for i in range(5) {
    line(P(15, 327 + i * 6.5), P(330, 327 + i * 6.5), stroke: 0.55pt + black)
  }
  bass-clef(28, 327)
  for i in range(12) {
    let x = xsB.at(i)
    let y = if i == 3 { 331.5 } else if i == 11 { 340 } else { 334 }
    notehead(x, y)
    line(P(x + 2.8, y), P(x + 2.8, y - 20), stroke: 0.65pt + black)
    let acc = if i == 3 or i == 11 { "♯" } else if i == 4 { "♮" } else { "" }
    if acc != "" { content(P(x - 9, y), anchor: "center", text(size: 7.5pt)[#acc]) }
  }
  arc(143, 365)
  content(P(143, 376), anchor: "center", text(size: 7.2pt)[低音])
  content(P(143, 387), anchor: "center", text(size: 7.2pt)[偏差上移])
  arc(280, 365)
  content(P(278, 376), anchor: "center", text(size: 7.2pt)[低音])
  content(P(278, 387), anchor: "center", text(size: 7.2pt)[偏差下移])

  // ═══════════ 面板 B：三幅响应曲线图 ═══════════
  content(P(2, 402), anchor: "north-west", text(size: 9pt)[B])
  let x0 = 30
  let x1 = 384
  let plots = (
    (title: "G3", top: 431, bot: 513, L: true, Hlab: ""),
    (title: "A#4", top: 556, bot: 637, L: false, Hlab: "H"),
    (title: "G3 + A#4", top: 695, bot: 776, L: true, Hlab: "H"),
  )
  let lx = range(15).map(i => 53 + i * 23.14)
  let hx = range(6).map(i => 85 + i * 55)

  // 曲线插值：给定 (x, v) 控制点，线性细分后绘制
  let draw-curve(ctrl, top, bot, vmax, w: 1.1pt, col: black) = {
    let pts = ()
    for i in range(ctrl.len() - 1) {
      let (xa, va) = ctrl.at(i)
      let (xb, vb) = ctrl.at(i + 1)
      let n = calc.max(2, int(calc.round((xb - xa) / 2)))
      for k in range(n) {
        let t = k / n
        let xx = xa + (xb - xa) * t
        let vv = va + (vb - va) * t
        pts.push((xx, bot - (bot - top) * vv / vmax))
      }
    }
    pts.push((ctrl.last().at(0), bot - (bot - top) * ctrl.last().at(1) / vmax))
    line(..pts.map(p => P(p.at(0), p.at(1))), stroke: w + col, line-join: "round")
  }
  // 锯齿放电曲线：确定性伪随机噪声 + 在给定峰位叠加高斯峰
  let draw-spikes(top, bot, peaks, seed: 0) = {
    let pts = ()
    let n = 210
    for k in range(n) {
      let xx = x0 + (x1 - x0) * k / (n - 1)
      // 基线噪声
      let base = 70 + 45 * calc.sin(k * 2.7 + seed) + 35 * calc.sin(k * 5.1 + seed * 1.7) + 25 * calc.sin(k * 8.3 + seed)
      let v = calc.max(10, base)
      for (px, ph, pw) in peaks {
        let d = (xx - px) / pw
        v = v + ph * calc.exp(-d * d)
      }
      pts.push((xx, bot - (bot - top) * v / 1000))
    }
    line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 0.75pt + black, line-join: "round")
  }

  for (pi, pl) in plots.enumerate() {
    let top = pl.top
    let bot = pl.bot
    // 标题
    content(P(200, top - 22), anchor: "center", text(size: 8pt)[#pl.title])
    // 轴框
    line(P(x0, top), P(x0, bot), stroke: 0.7pt + black)
    line(P(x0, bot), P(x1, bot), stroke: 0.7pt + black)
    line(P(x1, top), P(x1, bot), stroke: 0.7pt + black)
    // 右轴刻度 0/500/1000
    for (vv, lab) in ((0, "0"), (500, "500"), (1000, "1000")) {
      let yy = bot - (bot - top) * vv / 1000
      line(P(x1, yy), P(x1 + 4, yy), stroke: 0.6pt + black)
      content(P(x1 + 6, yy), anchor: "west", text(size: 6.8pt)[#lab])
    }
    // 左轴刻度 0/20/40/60
    for (vv, lab) in ((0, "0"), (20, "20"), (40, "40"), (60, "60")) {
      let yy = bot - (bot - top) * vv / 60
      line(P(x0 - 4, yy), P(x0, yy), stroke: 0.6pt + black)
      content(P(x0 - 6, yy), anchor: "east", text(size: 6.8pt)[#lab])
    }
    // x 轴刻度 0,0.5,...,3
    for (k, lab) in ((0, "0"), (1, "0.5"), (2, "1"), (3, "1.5"), (4, "2"), (5, "2.5"), (6, "3")) {
      let xx = x0 + (x1 - x0) * k / 6
      line(P(xx, bot), P(xx, bot + 4), stroke: 0.6pt + black)
      content(P(xx, bot + 5), anchor: "north", text(size: 6.8pt)[#lab])
    }
    // 虚线 L 位置
    if pl.L {
      for (i, xx) in lx.enumerate() {
        line(P(xx, top), P(xx, bot), stroke: 0.7pt + black, dash: "dashed")
        content(P(xx, top - 4), anchor: "south", text(size: 6.2pt)[L#(i + 1)])
      }
    }
    // 虚线 H 位置
    if pl.L == false {
      for (i, xx) in hx.enumerate() {
        line(P(xx, top), P(xx, bot), stroke: 0.7pt + black, dash: "dashed")
        content(P(xx, top - 4), anchor: "south", text(size: 6.2pt)[H#(i + 1)])
      }
    } else if pi == 2 {
      for (i, xx) in hx.enumerate() {
        line(P(xx, top), P(xx, bot), stroke: 0.5pt + g(120), dash: "dashed")
        content(P(xx + 8, top - 16), anchor: "south", text(size: 6pt)[H#(i + 1)])
      }
    }
  }

  // 各图数据曲线
  // 顶部 G3：幅值包络（平滑）与放电计数（锯齿）
  draw-curve(((30, 8), (53, 42), (77, 46), (98, 40), (122, 38), (145, 58), (168, 44), (192, 52), (216, 42),
    (239, 55), (262, 45), (285, 48), (308, 44), (331, 47), (354, 45), (377, 44), (384, 43)), 431, 513, 60, w: 1.0pt)
  draw-spikes(431, 513, ((53, 350, 3), (77, 520, 3), (98, 560, 3), (122, 420, 3), (145, 620, 3), (168, 320, 2.5),
    (192, 540, 3), (216, 450, 3), (239, 520, 3), (262, 420, 3), (285, 560, 3), (308, 500, 3), (331, 560, 3),
    (354, 520, 3), (377, 560, 3)), seed: 0)

  // 中部 A#4：幅值包络有 H2/H3/H5 附近的大峰，放电计数的 6 个谐波尖峰
  draw-curve(((30, 8), (60, 20), (85, 40), (110, 56), (140, 60), (165, 42), (195, 60), (220, 48), (250, 45),
    (280, 52), (305, 58), (330, 52), (360, 48), (384, 45)), 556, 637, 60, w: 1.0pt)
  draw-spikes(556, 637, ((85, 460, 3), (140, 700, 3), (195, 680, 3), (250, 560, 3), (305, 660, 3), (360, 660, 3)),
    seed: 2)

  // 底部 G3 + A#4：两者叠加
  draw-curve(((30, 8), (53, 46), (77, 56), (98, 50), (122, 44), (145, 60), (168, 48), (192, 56), (216, 46),
    (239, 58), (262, 50), (285, 52), (305, 56), (331, 50), (354, 52), (377, 48), (384, 47)), 695, 776, 60, w: 1.0pt)
  draw-spikes(695, 776, ((53, 360, 3), (77, 520, 3), (85, 380, 2.5), (98, 560, 3), (122, 420, 3), (140, 520, 3),
    (145, 600, 3), (168, 340, 2.5), (192, 520, 3), (195, 520, 3), (216, 450, 3), (239, 540, 3), (250, 420, 3),
    (262, 460, 3), (285, 520, 3), (305, 520, 3), (308, 520, 3), (331, 560, 3), (354, 500, 3), (360, 520, 3),
    (377, 540, 3)), seed: 4)

  // 纵轴与横轴标题
  content(P(14, 594), anchor: "center", angle: -90deg, text(size: 7.6pt)[幅值（dB SPL）])
  content(P(406, 594), anchor: "center", angle: 90deg, text(size: 7.6pt)[放电计数])
  content(P(200, 799), anchor: "center", text(size: 7.6pt)[频率或特征频率 CF（kHz）])
})
