// =====================================================================
// 图 8.7 —— 六个传播距离处的时域波形与归一化频谱（4 行 × 3 列）
// 原图：figures/fig_8.7.png（1048×1326 px）
//   行 1：z/z₀=0、1、10 的波形 p/p₀；行 2：对应频谱 S/S₀；
//   行 3：z/z₀=30、50、100 的波形；行 4：对应频谱
//   波形横轴 ω₀τ/2π；频谱横轴 ω/ω₀；各列 y 量程按原图标注（含 ×10²、×10³、×10⁴）
// 坐标沿用原图像素（左上原点，y 向下）；波形与谱线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1048
#let H = 1326
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// 每列三组框的 x 范围（3 列，每列宽约 300 px）
#let colx = ((60, 360), (450, 700), (790, 1040))
// 行高：波形与频谱交替（4 行）
#let rowy = ((28, 228), (298, 498), (590, 790), (880, 1080))
// 实际原图 1326 高，最后一行到 1260：稍作缩放
#let rowy = ((30, 250), (320, 540), (640, 860), (950, 1170))
#let titles = ("z/z₀=0", "z/z₀=1", "z/z₀=10", "z/z₀=30", "z/z₀=50", "z/z₀=100")

// 波形函数：z 越大，脉冲越窄、振荡越少、激波化越明显
#let wav(k, t) = {
  // k=0..5 对应 z/z0 = 0,1,10,30,50,100
  let ncyc = (5.0, 4.5, 4.0, 3.0, 1.6, 1.0).at(k)
  let env = calc.exp(-calc.pow((t - 0.0) / (1.9 - 0.22 * k), 2))
  let th = 2 * calc.pi * ncyc * t / 4
  let amp = (0.95, 0.95, 0.95, 1.15, 0.9, 0.85).at(k)
  amp * env * (calc.sin(th) + (0.10 + 0.12 * k) * calc.sin(2 * th + 0.4 * k))
}

// 谱函数：峰值位置与宽度随 k 变化
#let spec(k, w) = {
  let peak = (1.0, 0.9, 1.0, 1.0, 0.85, 0.65).at(k)
  let wid = (0.22, 0.09, 0.16, 0.16, 0.16, 0.18).at(k)
  let amp = (1.0, 0.68, 0.9, 0.68, 0.55, 0.55).at(k)
  amp * calc.exp(-calc.pow((w - peak) / wid, 2))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for k in range(0, 6) {
    let ci = calc.rem(k, 3)
    let r = if k < 3 { 0 } else { 2 }
    let (x0, x1) = colx.at(ci)
    // 波形行（r）与频谱行（r+1）
    for row in (r, r + 1) {
      let (y0, y1) = rowy.at(row)
      draw.rect(P(x0, y0), P(x1, y1), stroke: 1.1pt)
    }
    // ---------------- 波形 ----------------
    let (y0, y1) = rowy.at(r)
    let ymid = (y0 + y1) / 2
    let amp = (y1 - y0) * 0.44
    draw.line(P(x0, ymid), P(x1, ymid), stroke: 0.5pt + luma(140))
    let wpts = ()
    for i in range(0, 301) {
      let tau = -4 + 8 * i / 300
      wpts.push((x0 + (x1 - x0) * (tau + 4) / 8, ymid - wav(k, tau) * amp))
    }
    draw.line(..wpts.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt)
    // 标题
    draw.content(P((x0 + x1) / 2, y0 + 20), text(size: 11pt)[#titles.at(k)], anchor: "center")
    // 横轴刻度 -4..4（示意居中）
    for tv in (-4, -2, 0, 2, 4) {
      let xp = x0 + (x1 - x0) * (tv + 4) / 8
      draw.line(P(xp, y1), P(xp, y1 + 6), stroke: 0.8pt)
      draw.content(P(xp, y1 + 17), text(size: 8pt)[#tv], anchor: "center")
    }
    draw.content(P((x0 + x1) / 2, y1 + 36), text(size: 9pt)[ω#sub[0]τ/2π], anchor: "center")
    // 纵轴标签 p/p0 及量程（按原图）
    let ylab = ("p/p#sub[0]", "p/p#sub[0]", "p/p#sub[0] [×10#super[2]]", "p/p#sub[0] [×10#super[3]]", "p/p#sub[0] [×10#super[4]]", "p/p#sub[0] [×10#super[4]]").at(k)
    draw.content(P(x0 + 8, y0 + 8), text(size: 8.5pt)[#ylab], anchor: "west")

    // ---------------- 频谱 ----------------
    let (y0s, y1s) = rowy.at(r + 1)
    let ybase = y1s - 2
    let hys = y1s - y0s - 8
    let wmax = if ci == 1 { 10 } else { 3 }
    let spts = ()
    for i in range(0, 301) {
      let w = wmax * i / 300
      let v = spec(k, w)
      spts.push((x0 + (x1 - x0) * w / wmax, ybase - v * hys))
    }
    draw.line(..spts.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt)
    // 刻度
    let ticks = if ci == 1 { (0, 2, 4, 6, 8, 10) } else { (0, 1, 2, 3) }
    for tv in ticks {
      let xp = x0 + (x1 - x0) * tv / wmax
      draw.line(P(xp, y1s), P(xp, y1s + 6), stroke: 0.8pt)
      draw.content(P(xp, y1s + 17), text(size: 8pt)[#tv], anchor: "center")
    }
    draw.content(P((x0 + x1) / 2, y1s + 36), text(size: 9pt)[ω/ω#sub[0]], anchor: "center")
    let sfact = (1, 1, 1, 1, 1, 1).at(k)
    let sl = ("S/S#sub[0]", "S/S#sub[0]", "S/S#sub[0] [×10#super[2]]", "S/S#sub[0] [×10#super[3]]", "S/S#sub[0] [×10#super[4]]", "S/S#sub[0] [×10#super[4]]").at(k)
    draw.content(P(x0 + 8, y0s + 8), text(size: 8.5pt)[#sl], anchor: "west")
  }
})
