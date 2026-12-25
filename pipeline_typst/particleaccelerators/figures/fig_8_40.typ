// 图 8.40  s_z 随圈数的精细演化：1695 圈处平滑下降，随后在 0.99983 附近振荡（黑：光滑；蓝：含噪）
// 原图 1064×700 px，单面板 gnuplot 图 + 文字注释
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 9.21cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt)
#let W = 1064
#let H = 700
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let blue = rgb("#1a3fc0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 100
  let x1 = 900
  let y0 = 45
  let y1 = 600
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(t) = x0 + (t - 1600) / 200 * (x1 - x0)
  let ym(v) = y1 - (v - 0.9996) / 0.0004 * (y1 - y0)
  for i in range(0, 5) {
    draw.line(P(xm(1600 + i * 50), y1), P(xm(1600 + i * 50), y1 + 8), stroke: 0.7pt)
    draw.content(P(xm(1600 + i * 50), y1 + 22), anchor: "center", text(size: 9pt)[#(1600 + i * 50)])
  }
  for (v, lab) in ((0.9996, "0.9996"), (0.99965, "0.99965"), (0.9997, "0.9997"), (0.99975, "0.99975"), (0.9998, "0.9998"), (0.99985, "0.99985"), (0.9999, "0.9999")) {
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(v)), anchor: "east", text(size: 9pt)[#lab])
  }
  // 光滑黑线：1600-1780 从 1 降至 0.9997，之后振荡
  let smooth = range(0, 500).map(i => {
    let t = 1600 + i / 499 * 200
    let v = if t < 1780 {
      1.0 - 0.0003 * calc.pow((t - 1600) / 180, 1.5)
    } else {
      0.9997 + 0.00012 * (1 - calc.exp(-(t - 1780) / 12)) + 0.000055 * calc.sin((t - 1780) * 0.21) * calc.exp(-(t - 1780) / 55) + 0.00001 * calc.sin((t - 1780) * 0.7)
    }
    P(xm(t), ym(v))
  })
  draw.line(..smooth, stroke: (paint: blk, thickness: 1.2pt))
  // 蓝色含噪曲线
  let noisy = range(0, 500).map(i => {
    let t = 1600 + i / 499 * 200
    let v = if t < 1780 {
      1.0 - 0.0003 * calc.pow((t - 1600) / 180, 1.5)
    } else {
      0.9997 + 0.00012 * (1 - calc.exp(-(t - 1780) / 12)) + 0.000055 * calc.sin((t - 1780) * 0.21) * calc.exp(-(t - 1780) / 55)
    }
    let n = 0.000012 * (calc.sin(i * 1.7) + 0.6 * calc.sin(i * 2.9))
    P(xm(t), ym(v + n))
  })
  draw.line(..noisy, stroke: (paint: blue, thickness: 0.5pt))
  // 竖直参考线与标注
  draw.line(P(xm(1695), y0), P(xm(1695), y1), stroke: (paint: blk, thickness: 0.7pt, dash: "dashed"))
  draw.content(P(xm(1655), y0 + 40), anchor: "center", text(size: 9pt)[1695])
  draw.content(P(x0 + 200, y0 + 60), anchor: "center", text(size: 9pt)[开始 的 saturation])
  draw.line(P(x0 + 200, y0 + 72), P(xm(1695), y0 + 150), stroke: 0.7pt, mark: (end: "stealth", fill: blk, scale: 0.35))
  draw.content(P(720, 250), anchor: "center", text(size: 9pt)[振荡])
  draw.line(P(720, 262), P(xm(1815), ym(0.99972)), stroke: 0.7pt)
  draw.content(P(480, 660), anchor: "center", text(size: 9pt)[Parameter: 初始 自旋 $s_z = 1$, $p = 0.5$ GeV/c, $E = 50$ MeV])
  draw.content(P(500, 680), anchor: "center", text(size: 9pt)[$v_"rf" = 1.04$ MHz, $G = 1.793$, $gamma = 1.07$])
  draw.content(P(500, 700), anchor: "center", text(size: 10pt)[圈数])
  draw.content(P(34, 320), anchor: "center", rotate(-90deg, reflow: true, text(size: 10pt)[$s_z$]))
})
