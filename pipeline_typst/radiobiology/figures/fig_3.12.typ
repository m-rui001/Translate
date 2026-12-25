// =====================================================================
// 图 3.12 —— 染色质从 DNA 双螺旋到中期染色体的包装层次
// 原图：pipeline_typst/radiobiology/figures/fig_3.12.png（933×1045 px）
// 自上而下：2 nm DNA 双螺旋 → 11 nm 核小体 → 30 nm 纤维 →
// 300 nm 高级染色质纤维 → 间期（染色体领地）/ 中期（凝聚染色体）。
// 左侧为尺度标注，右侧为各层次名称。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 933
#set page(width: W * 1cm, height: 1045 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// DNA 双螺旋：两条紫色正弦链 + 横档
#let helix(x0, x1, cy, amp, wl, col: rgb(130, 60, 140)) = {
  let n = 80
  for ph in (0deg, 180deg) {
    let pts = ()
    for i in range(n + 1) {
      let t = i / n
      let x = x0 + (x1 - x0) * t
      let y = cy + amp * calc.sin(360deg * (x - x0) / wl + ph)
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: 2pt + col)
  }
  let bars = int((x1 - x0) / (wl / 6))
  for i in range(bars + 1) {
    let x = x0 + (x1 - x0) * i / bars
    let dy = amp * calc.sin(360deg * (x - x0) / wl)
    draw.line(P(x, cy + dy), P(x, cy - dy), stroke: 1pt + col)
  }
}

// 左侧尺度标注：文字 + 竖括号
#let scale-label(y0, y1, txt) = {
  draw.line(P(118, y0), P(100, y0), P(100, y1), P(118, y1), stroke: 0.8pt + black)
  draw.content(P(48, (y0 + y1) / 2), text(size: 9pt)[#txt], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(933, 1045), fill: white, stroke: none)

  // ---------- 第 1 层：DNA 双螺旋 ----------
  scale-label(18, 78, [2nm])
  helix(160, 720, 48, 20, 75)
  draw.content(P(760, 38), text(size: 9pt)[DNA 双螺旋], anchor: "mid-west")
  // 引向下一层的薄线
  draw.line(P(170, 70), P(360, 122), stroke: 0.8pt + black)
  draw.line(P(710, 70), P(420, 122), stroke: 0.8pt + black)

  // ---------- 第 2 层：核小体（11nm 珠串） ----------
  scale-label(100, 185, [11nm])
  // 连接 DNA 的波浪线
  let pts = ()
  for i in range(41) {
    let x = 175 + i * 13.5
    let y = 150 + 22 * calc.sin(i * 34deg)
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: 1.5pt + rgb(120, 70, 150))
  // 4 个核小体圆盘（深蓝椭圆 + 缠绕的紫带）
  for (kx, ky) in ((265, 135), (415, 132), (550, 138), (680, 132)) {
    draw.circle(P(kx, ky), radius: (32 * u, 22 * u), fill: rgb(40, 70, 150), stroke: none, angle: -15deg)
    draw.line(P(kx - 26, ky + 12), P(kx + 22, ky - 16), stroke: 2pt + rgb(140, 80, 160))
    draw.line(P(kx - 22, ky - 8), P(kx + 26, ky + 14), stroke: 1.5pt + rgb(150, 100, 180))
  }
  draw.content(P(740, 142), text(size: 9pt)[核小体], anchor: "mid-west")
  draw.line(P(190, 185), P(330, 240), stroke: 0.8pt + black)
  draw.line(P(700, 180), P(430, 240), stroke: 0.8pt + black)

  // ---------- 第 3 层：30nm 纤维（两排紧密堆叠的核小体） ----------
  scale-label(270, 360, [30nm])
  // 中间细纤维
  draw.line(P(230, 318), P(600, 318), stroke: 2pt + rgb(130, 70, 160))
  draw.line(P(230, 330), P(600, 330), stroke: 1.5pt + rgb(160, 110, 190))
  for i in range(12) {
    let x = 245 + i * 30
    draw.circle(P(x, 300), radius: 19 * u, fill: rgb(40, 65, 150), stroke: rgb(130, 70, 160) + 1pt)
    draw.circle(P(x, 348), radius: 19 * u, fill: rgb(40, 65, 150), stroke: rgb(130, 70, 160) + 1pt)
  }
  draw.content(P(740, 318), text(size: 9pt)[30 nm 纤维], anchor: "mid-west")
  draw.line(P(220, 365), P(360, 415), stroke: 0.8pt + black)
  draw.line(P(600, 365), P(450, 415), stroke: 0.8pt + black)

  // ---------- 第 4 层：300nm 高级染色质纤维（环状结构） ----------
  scale-label(430, 570, [300nm])
  // 由多个环组成的波浪曲线，用一条连续路径近似
  let loop-pts = ()
  let loops = 6
  for i in range(loops * 24 + 1) {
    let t = i / (loops * 24)
    let x = 190 + t * 500
    let phase = t * loops
    let y = 500 - 70 * calc.sin(calc.pi * phase) - 22 * calc.sin(2 * calc.pi * phase)
    // 让每个环呈向下开口的 U 形：叠加高频分量
    let y2 = 490 + 65 * calc.abs(calc.sin(calc.pi * phase)) - 20
    loop-pts.push(P(x, y2))
  }
  draw.line(..loop-pts, stroke: 2pt + rgb(110, 55, 130))
  draw.content(P(742, 490), text(size: 9pt)[高级], anchor: "mid-west")
  draw.content(P(742, 520), text(size: 9pt)[染色质纤维], anchor: "mid-west")
  draw.line(P(180, 575), P(350, 655), stroke: 0.8pt + black)
  draw.line(P(680, 575), P(410, 655), stroke: 0.8pt + black)

  // ---------- 分叉箭头：间期 / 中期 ----------
  draw.line(P(385, 675), P(255, 745), stroke: 1.2pt + black)
  draw.line(P(255, 745), P(268, 737), stroke: 1.2pt + black)
  draw.line(P(255, 745), P(272, 729), stroke: 1.2pt + black)
  draw.line(P(385, 675), P(520, 745), stroke: 1.2pt + black)
  draw.line(P(520, 745), P(508, 731), stroke: 1.2pt + black)
  draw.line(P(520, 745), P(502, 737), stroke: 1.2pt + black)
  draw.content(P(235, 665), text(size: 9pt)[间期], anchor: "center")
  draw.content(P(520, 672), text(size: 9pt)[中期], anchor: "center")

  // ---------- 第 5 层左：间期染色体领地（缠绕的紫色曲线） ----------
  scale-label(790, 880, [1.5 μm])
  let terr = ()
  // 用李萨如曲线模拟一团缠绕的染色质
  for i in range(241) {
    let t = i / 240
    let a = 2 * calc.pi * t
    let x = 325 + 105 * calc.sin(3 * a + 0.4) * calc.cos(a) + 30 * calc.sin(7 * a)
    let y = 860 + 95 * calc.cos(2 * a) * calc.sin(a + 0.7) + 25 * calc.cos(5 * a)
    terr.push(P(x, y))
  }
  draw.line(..terr, stroke: 2pt + rgb(110, 55, 130), close: true)
  // 小方框标示局部放大
  draw.rect(P(320, 768), P(362, 808), fill: none, stroke: 1pt + black)

  // 第 5 层右：中期凝聚染色体（X 形双染色单体）
  let chrom(x0, x1, yy, bend) = {
    let pts = ()
    for i in range(31) {
      let t = i / 30
      let x = x0 + (x1 - x0) * t
      let y = yy + bend * calc.sin(calc.pi * t)
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: 6pt + rgb(100, 50, 125))
  }
  chrom(540, 790, 830, -22)
  chrom(540, 790, 870, 22)
  draw.rect(P(700, 812), P(722, 888), fill: none, stroke: 1pt + black)

  // 底部标签
  draw.content(P(255, 960), text(size: 10pt)[染色体], anchor: "center")
  draw.content(P(255, 990), text(size: 10pt)[领地], anchor: "center")
  draw.content(P(660, 955), text(size: 10pt)[凝聚], anchor: "center")
  draw.content(P(660, 990), text(size: 10pt)[染色体], anchor: "center")
})
