// 图 M.2 理想方波及其前七次谐波（DC + 1/3/5/7 次谐波分解）
// CeTZ 手绘：方波、各次谐波正弦曲线、网格、坐标轴与图例。
#import "./_kit.typ": *

#fig(633, 350, 15, u => {
  let x0 = 60.0
  let x1 = 595.0
  let ymid = 218.0
  let yscale = 165.0 // 1.0 对应像素
  let xp(t) = x0 + (x1 - x0) * (t / 2.0)
  let yp(v) = ymid - v * yscale
  // 网格与 y 轴刻度
  for k in range(-4, 7) {
    let v = k * 0.2
    let y = yp(v)
    draw.line(P(u, x0, y), P(u, x1, y), stroke: (paint: rgb("#c8c8c8"), thickness: 0.5pt))
  }
  let ticks = ((1.2, "1.2"), (1.0, "1"), (0.8, "0.8"), (0.6, "0.6"), (0.4, "0.4"), (0.2, "0.2"), (0.0, "0"), (-0.2, "−0.2"), (-0.4, "−0.4"), (-0.6, "−0.6"), (-0.8, "−0.8"))
  for (v, s) in ticks {
    txt(u, x0 - 4, yp(v), s, size: 7.5pt, anchor: "right")
  }
  // 坐标轴
  draw.line(P(u, x0, yp(-0.8)), P(u, x0, yp(1.2) - 10), stroke: 1.2pt + ink, mark: (end: "stealth", scale: 0.55, fill: ink))
  draw.line(P(u, x0, yp(0)), P(u, x1 + 8, yp(0)), stroke: 1.2pt + ink, mark: (end: "stealth", scale: 0.55, fill: ink))
  txt(u, 28, yp(0.4), [幅度[V]], size: 8pt, angle: 90deg)
  txt(u, x1 - 40, yp(-0.08), [时间[秒]], size: 8pt)
  // Vpp=1 标注（方波高电平）
  txt(u, 42, yp(1.0) - 12, [V#sub[pp]=1], size: 8pt, anchor: "right")
  // 理想方波（0/1 之间，高电平 1.0）
  pl(u, ((xp(0), yp(1)), (xp(1), yp(1)), (xp(1), yp(0)), (xp(2), yp(0)), (xp(2), yp(1)), (xp(2), yp(1))), stroke: 1.4pt + rgb("#1f5fa8"))
  // 图例
  let leg = ((0, "n=0（直流）", rgb("#2e8b2e")), (1, "n=1（第一个谐波）", rgb("#1f5fa8")), (3, "n=3（三次谐波）", rgb("#d95f02")), (5, "n=5（第五次谐波）", rgb("#7a7a7a")), (7, "n=7（第七次谐波）", rgb("#e6b800")))
  for (idx, (n, s, c)) in leg.enumerate() {
    let yy = 26 + idx * 16
    draw.line(P(u, 250, yy), P(u, 285, yy), stroke: 1.2pt + c)
    txt(u, 292, yy, s, size: 8pt, anchor: "left")
  }
  // 各次谐波曲线：方波 V(t)=0/1，均值 0.5；偶次为 0，奇次 n 的幅度 2/(pi n)
  // DC
  draw.line(P(u, xp(0), yp(0.5)), P(u, xp(2), yp(0.5)), stroke: 1.3pt + rgb("#2e8b2e"))
  for (n, col) in ((1, rgb("#1f5fa8")), (3, rgb("#d95f02")), (5, rgb("#7a7a7a")), (7, rgb("#e6b800"))) {
    let amp = 2.0 / (calc.pi * n)
    let pts = ()
    let m = 240
    for i in range(m + 1) {
      let t = 2.0 * i / m
      pts.push((xp(t), yp(0.5 + amp * calc.sin(2 * calc.pi * n * t / 2.0))))
    }
    curve(u, pts, stroke: 1.2pt + col)
  }
  txt(u, 150, 64, [理想方波], size: 9pt)
})
