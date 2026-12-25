// =====================================================================
// 图 5.16 —— 频谱/频响分析仪屏幕截图（三幅：右上 dB-频率、左下 Mag-频率、右下 FREQ RESP）
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_16.png（1120×725 px）
// 屏幕点阵文字与网格用等宽字体近似；三条实测曲线按峰值位置与高度定性重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1120
#let Hp = 725
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Courier New", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)
#let grid = 0.8pt + luma(70)
#let ax = 1.1pt + ink
#let mono(c, sz: 10pt) = text(font: "Courier New", size: sz)[#c]

// 分段插值控制点
#let interp(ctrl, xv) = {
  let res = ctrl.first().at(1)
  for i in range(0, ctrl.len() - 1) {
    let (x0, y0) = ctrl.at(i)
    let (x1, y1) = ctrl.at(i + 1)
    if xv >= x0 and xv <= x1 { res = y0 + (y1 - y0) * (xv - x0) / (x1 - x0) }
  }
  res
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ================= 右上：dB 频谱（1k～9k） =================
  // 绘图区 (630,8)-(1105,353)，10 个横向分格、6 个纵向分格
  let bx0 = 630; let bx1 = 1105; let by0 = 8; let by1 = 353
  for i in range(0, 11) {
    draw.line(P(bx0 + (bx1 - bx0) * i / 10, by0), P(bx0 + (bx1 - bx0) * i / 10, by1), stroke: grid)
  }
  for j in range(0, 7) {
    draw.line(P(bx0, by0 + (by1 - by0) * j / 6), P(bx1, by0 + (by1 - by0) * j / 6), stroke: grid)
  }
  draw.line(P(bx0, by0), P(bx0, by1), P(bx1, by1), stroke: ax)
  // 纵轴刻度
  for j in range(1, 6) {
    let yy = by0 + (by1 - by0) * j / 6
    draw.line(P(bx0, yy), P(bx0 - 10, yy), stroke: 1.0pt + ink)
  }
  // 数据：五个逐次降低的共振峰
  // 横轴 1k..9k → bx0..bx1；y: 0 dB→by0，-72 dB→by1
  let xk(k) = bx0 + (k - 1) / 8 * (bx1 - bx0)
  let yd(db) = by0 + (-db) / 72 * (by1 - by0)
  let peaks = ((1.45, -1.0, 14), (2.75, -18.0, 17), (4.05, -30.0, 22), (5.35, -42.0, 26), (6.65, -54.0, 28), (8.80, -68.0, 12))
  // 实线：基线缓慢下降 + 各峰洛伦兹叠加
  let cvals(k) = {
    let base = -24 - (k - 1) * 7.5
    let v = base
    for (pk, ph, w) in peaks {
      v = v + (ph - base) * calc.exp(-calc.pow((k - pk) / 0.15, 2))
    }
    v
  }
  let sp = ()
  let dp = ()
  for i in range(0, 320) {
    let k = 1 + i / 319 * 8.2
    let v = cvals(k)
    let vv = if v < -72 { -71.5 } else if v > 0 { 0 } else { v }
    sp.push(P(bx0 + (k - 1) / 8.2 * (bx1 - bx0), yd(vv)))
    let v2 = if k > 1.15 { vv - 2.5 } else { vv - 6 }
    dp.push(P(bx0 + (k - 1) / 8.2 * (bx1 - bx0), yd(v2)))
  }
  draw.line(..sp, stroke: 1.3pt + ink, smooth: true)
  draw.line(..dp, stroke: (paint: ink, thickness: 1.0pt, dash: (3pt, 2pt)), smooth: true)
  // 文字
  draw.content(P(608, 12), anchor: "east", text(size: 10pt)[0.0])
  draw.content(P(608, 345), anchor: "east", text(size: 10pt)[-72.0])
  draw.content(P(576, 160), anchor: "east", mono("dB", sz: 10.5pt))
  draw.content(P(628, 368), anchor: "west", mono("FxdXY", sz: 10.5pt))
  draw.content(P(676, 368), anchor: "center", mono("1k", sz: 10pt))
  draw.content(P(866, 368), anchor: "center", mono("Hz", sz: 10pt))
  draw.content(P(1104, 368), anchor: "east", mono("9k", sz: 10pt))
  for i in range(1, 10) {
    let xx = bx0 + (bx1 - bx0) * i / 10
    draw.line(P(xx, by1), P(xx, by1 + 8), stroke: 1.0pt + ink)
  }

  // ================= 左下：Mag（2k～10k） =================
  let cx0 = 65; let cx1 = 585; let cy0 = 392; let cy1 = 705
  draw.line(P(cx0, cy0), P(cx0, cy1), P(cx1, cy1), stroke: ax)
  // 纵轴刻度（8 格），仅顶部写 "8.0" 和 "m"，底部 "0.0"
  for j in range(0, 9) {
    let yy = cy0 + (cy1 - cy0) * j / 8
    draw.line(P(cx0, yy), P(cx0 + 12, yy), stroke: 1.0pt + ink)
  }
  draw.content(P(92, cy0 - 4), anchor: "south-west", text(size: 10.5pt)[8.0])
  draw.content(P(104, cy0 + 8), anchor: "north-west", text(size: 7pt)[m])
  draw.content(P(92, cy1 + 6), anchor: "north-west", text(size: 10.5pt)[0.0])
  draw.content(P(30, 548), anchor: "east", text(size: 10.5pt)[幅值])
  // 横轴刻度
  draw.content(P(4, 709), anchor: "west", mono("Fxd Y", sz: 10.5pt))
  draw.content(P(86, 709), anchor: "west", mono("2k", sz: 10.5pt))
  draw.content(P(290, 709), anchor: "center", mono("Hz", sz: 10.5pt))
  draw.content(P(585, 709), anchor: "east", mono("10k", sz: 10.5pt))
  // 曲线：2k..10k，主峰 ~5.3k 高 7.6，次峰 ~7.0k，小鼓包 ~9.7k
  let mag(k) = {
    let v = 0.25
    v = v + 7.4 * calc.exp(-((k - 5.25) / 0.22) * ((k - 5.25) / 0.22))
    v = v + 0.7 * calc.exp(-((k - 7.0) / 0.14) * ((k - 7.0) / 0.14))
    v = v + 0.18 * calc.exp(-((k - 9.6) / 0.16) * ((k - 9.6) / 0.16))
    v
  }
  let mp = ()
  let md = ()
  for i in range(0, 300) {
    let k = 2 + i / 299 * 8
    let v = mag(k)
    mp.push(P(cx0 + (k - 2) / 8 * (cx1 - cx0), cy1 - v / 8 * (cy1 - cy0)))
    md.push(P(cx0 + (k - 2) / 8 * (cx1 - cx0), cy1 - (v * 0.92 + 0.05) / 8 * (cy1 - cy0)))
  }
  draw.line(..mp, stroke: 1.3pt + ink, smooth: true)
  draw.line(..md, stroke: (paint: ink, thickness: 1.0pt, dash: (3pt, 2pt)), smooth: true)

  // ================= 右下：FREQ RESP（100～1.3k） =================
  let dx0 = 639; let dx1 = 1105; let dy0 = 400; let dy1 = 697
  for i in range(0, 11) {
    draw.line(P(dx0 + (dx1 - dx0) * i / 10, dy0), P(dx0 + (dx1 - dx0) * i / 10, dy1), stroke: grid)
  }
  for j in range(0, 9) {
    draw.line(P(dx0, dy0 + (dy1 - dy0) * j / 8), P(dx1, dy0 + (dy1 - dy0) * j / 8), stroke: grid)
  }
  draw.rect(P(dx0, dy0), P(dx1, dy1), stroke: ax, fill: none)
  // 文字
  draw.content(P(630, 392), anchor: "south-west", mono("FREQ RESP", sz: 9pt))
  draw.content(P(630, 404), anchor: "east", text(size: 10pt)[2.0])
  draw.content(P(630, 470), anchor: "east", text(size: 10pt)[10.0])
  draw.content(P(630, 500), anchor: "east", mono("/Div", sz: 9.5pt))
  draw.content(P(620, 548), anchor: "east", mono("dB", sz: 10pt))
  draw.content(P(630, 686), anchor: "east", text(size: 10pt)[-78.0])
  draw.content(P(604, 709), anchor: "west", mono("Fxd Y", sz: 9.5pt))
  draw.content(P(658, 709), anchor: "west", mono("100", sz: 9.5pt))
  draw.content(P(860, 709), anchor: "center", mono("Hz", sz: 9.5pt))
  draw.content(P(1100, 709), anchor: "east", mono("1.3k", sz: 9.5pt))
  // 曲线：对数频率 100..1.3k 三个峰
  let resp(k) = {
    // k 为相对位置 0..1（按对数分布）
    let f = 100 * calc.pow(13, k)
    let v = 0.35
    v = v + 0.55 * calc.exp(-((f - 140) / 38) * ((f - 140) / 38))
    v = v + 0.28 * calc.exp(-((f - 470) / 90) * ((f - 470) / 90))
    v = v + 0.18 * calc.exp(-((f - 1010) / 120) * ((f - 1010) / 120))
    v
  }
  let rp = ()
  for i in range(0, 300) {
    let k = i / 299
    let v = resp(k)
    rp.push(P(dx0 + k * (dx1 - dx0), dy1 - v * (dy1 - dy0)))
  }
  draw.line(..rp, stroke: 1.3pt + ink, smooth: true)
})
