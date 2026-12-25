// 图 10.5 等响曲线（等强度级曲线族）：0–120 phon，频率 20 Hz–15 kHz
#set page(width: 14cm, height: 10.71cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 953
#let H = 729
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 坐标映射：x 20..20000 Hz 对数；左 62，右 920；y -5..130 dB，底 700，顶 7
#let fx(f) = 62 + (920 - 62) * calc.log(f / 20, base: 10) / 3
#let gy(v) = 674 - 5.13 * v

// 低频灵敏度上升修正 A(f)（ISO 226 简化式），并对高频项限幅
#let corr(f) = {
  let x = f / 1000
  let t = calc.min(x, 10.5)
  let hi = 0.001 * t * t * t * t + 0.1 * calc.max(0, x - 10.5)
  3.64 * calc.pow(x, -0.8) - 6.5 * calc.exp(-0.6 * (x - 3.3) * (x - 3.3)) + hi
}
// 各响度级曲线的低频展开权重（响度越大，低频等响线越平坦）
#let weight(L) = 0.07 + 0.93 / (1 + calc.pow(L / 26, 1.5))
// 第 L phon 曲线在频率 f 处的声压级
#let curveY(f, L) = L + weight(L) * corr(f)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 水平网格（每 10 dB）
  for v in range(14).map(k => k * 10) {
    draw.line(P(62, gy(v)), P(920, gy(v)), stroke: 0.55pt + luma(120))
  }
  // 竖直对数网格
  for dec in range(3) {
    for m in (1, 2, 3, 4, 5, 6, 7, 8, 9) {
      let f = 20 * calc.pow(10, dec) * m
      if f <= 15200 {
        draw.line(P(fx(f), gy(130)), P(fx(f), gy(-5)), stroke: 0.5pt + luma(150))
      }
    }
  }
  // 边框
  draw.rect(P(62, 7), P(920, 700), stroke: 1.1pt + ink)
  // y 刻度与标签
  for v in (0, 20, 40, 60, 80, 100, 120) {
    draw.content(P(52, gy(v)), anchor: "east", text(size: 10pt)[#v])
  }
  // x 刻度与标签
  for (f, lab) in ((20, "20"), (100, "100"), (500, "500"), (1000, "1,000"), (5000, "5000"), (10000, "10 000")) {
    draw.content(P(fx(f), 716), anchor: "center", text(size: 10pt)[#lab])
  }
  // 轴标题
  draw.content(P(490, 700), anchor: "center", text(size: 11pt)[频率（周/秒）])
  draw.content(P(22, gy(60)), anchor: "center", rotate(-90deg, reflow: true, text(size: 11pt)[强度级—dB]))
  // 顶部响度感觉标注
  draw.content(P(fx(340), gy(129)), anchor: "center", text(size: 10pt)[响度感觉])
  // 等响曲线：0..120 phon，每 10 phon 一条
  for L in range(13).map(k => k * 10) {
    let pts = ()
    for i in range(240) {
      let f = 20 * calc.pow(10, 2.88 * i / 239)
      let v = calc.min(131, calc.max(-5, curveY(f, L)))
      pts.push(P(fx(f), gy(v)))
    }
    draw.line(..pts, stroke: 1.35pt + ink)
    // 在 1 kHz 附近标注响度级
    let labx = fx(930)
    let labv = calc.min(129, curveY(930, L))
    draw.rect(P(labx - 19, gy(labv) - 9), P(labx + 19, gy(labv) + 9), fill: white, stroke: none)
    draw.content(P(labx, gy(labv) - 1), anchor: "center", text(size: 9.5pt)[#L])
  }
})
