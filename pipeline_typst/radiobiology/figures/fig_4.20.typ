// =====================================================================
// 图 4.20 —— 线性二次模型中高、低 α/β 比值的存活曲线
// 原图：pipeline_typst/radiobiology/figures/fig_4.20.png（617×566 px）
// 实线：α/β 高（曲线较小弯曲）；虚线：α/β 低（弯曲明显）。
// 过 1.0 的灰色切线与曲线相切处给出 αD/βD，与 α/β 虚线对应。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 617
#set page(width: W * 1cm, height: 566 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 坐标映射：log10(S) 从 0 到 -3.6 → y 35..480；剂量 0..8 → x 70..540
#let gx(d) = 70 + d / 8 * 470
#let gy(v) = 35 - 445 * calc.log(v, base: 10) / 3.6

#context canvas({
  draw.rect(P(0, 0), P(617, 566), fill: white, stroke: none)

  // ---------- 网格（浅灰） ----------
  for d in (0, 2, 4, 6, 8) {
    draw.line(P(gx(d), 35), P(gx(d), 480), stroke: 0.6pt + rgb(225, 225, 225))
  }
  for (t, v) in (("1.000", 1.0), ("0.100", 0.1), ("0.010", 0.01), ("0.001", 0.001)) {
    let y = gy(v)
    draw.line(P(70, y), P(540, y), stroke: 0.6pt + rgb(225, 225, 225))
    draw.line(P(64, y), P(70, y), stroke: 1pt + black)
    draw.content(P(58, y), text(size: 11pt)[#t], anchor: "mid-east")
  }
  for d in (0, 2, 4, 6, 8) {
    draw.line(P(gx(d), 480), P(gx(d), 486), stroke: 1pt + black)
    draw.content(P(gx(d), 505), text(size: 11pt)[#d], anchor: "center")
  }
  // 坐标轴
  draw.line(P(70, 30), P(70, 480), P(555, 480), stroke: 1.4pt + black)
  draw.content(P(305, 540), text(size: 13pt)[剂量 (Gy)], anchor: "center")
  draw.content(P(26, 270), rotate(-90deg, reflow: true, text(size: 13pt)[存活分数]), anchor: "center")

  // ---------- 两条存活曲线 ----------
  // 实线：α/β 高（近似指数，斜率小）
  let high = ()
  for i in range(41) {
    let d = i / 40 * 8
    let v = calc.exp(-1.3 * d - 0.02 * d * d * 1.0)
    high.push(P(gx(d), gy(v)))
  }
  draw.line(..high, stroke: 2.6pt + black)
  // 虚线：α/β 低（弯曲明显，末端更陡）
  let low = ()
  for i in range(41) {
    let d = i / 40 * 8
    let v = calc.exp(-0.35 * d - 0.09 * d * d)
    low.push(P(gx(d), gy(v)))
  }
  for i in range(40) {
    // 手工虚线：每 4 段画 3 段
    if calc.rem(i, 4) != 3 {
      draw.line(low.at(i), low.at(i + 1), stroke: 2.6pt + black)
    }
  }

  // ---------- 过 S=1 的切线（灰色虚线） ----------
  draw.line(P(gx(0), gy(1.0)), P(gx(8), gy(0.62)), stroke: (paint: rgb(130, 130, 130), thickness: 1.4pt, dash: "dashed"))

  // ---------- αD/βD 与 α/β 标记 ----------
  // 连接低 α/β 曲线切点 (6, 0.01) 的垂直虚线
  draw.line(P(gx(6), 35), P(gx(6), 480), stroke: (paint: rgb(130, 130, 130), thickness: 1.4pt, dash: "dashed"))
  // 顶部横杠 αD/βD
  draw.line(P(gx(6.12), 40), P(gx(7.12), 40), stroke: 1.4pt + black)
  draw.line(P(gx(6.12), 32), P(gx(6.12), 48), stroke: 1.4pt + black)
  draw.line(P(gx(7.12), 32), P(gx(7.12), 48), stroke: 1.4pt + black)
  draw.content(P(gx(8.35), 40), text(size: 12pt)[αD], anchor: "mid-west")
  draw.content(P(gx(8.35), 60), text(size: 12pt)[βD], anchor: "mid-west")
  draw.content(P(gx(6.22), 495), text(size: 12pt)[α/β], anchor: "mid-west")

  // ---------- 图例 ----------
  draw.line(P(95, 428), P(150, 428), stroke: 2.6pt + black)
  draw.content(P(160, 428), text(size: 11pt)[α/β 高], anchor: "mid-west")
  draw.line(P(95, 455), P(110, 455), stroke: 2.6pt + black)
  draw.line(P(115, 455), P(130, 455), stroke: 2.6pt + black)
  draw.line(P(135, 455), P(150, 455), stroke: 2.6pt + black)
  draw.content(P(160, 455), text(size: 11pt)[α/β 低], anchor: "mid-west")
})
