// 图 7.5  同步加速器：左为相空间分布（黑色椭圆盘与中心细丝），右为位置/发散角随圈数增长
// 原图 326×128 px，双联低分辨率 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 5.5cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4pt)
#let W = 326
#let H = 128
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let pur = rgb("#8010a8")
#let blu = rgb("#20a0e0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左图：相空间 =====
  let lx0 = 26
  let lx1 = 158
  let ly0 = 8
  let ly1 = 116
  draw.rect(P(lx0, ly0), P(lx1, ly1), stroke: (paint: blk, thickness: 0.4pt), fill: none)
  let lcx = 92
  let lcy = 62
  // 黑色实心椭圆盘
  draw.line(..range(0, 97).map(i => {
    let t = 2 * calc.pi * i / 96
    P(lcx + 58 * calc.cos(t), lcy + 52 * calc.sin(t))
  }), stroke: (paint: blk, thickness: 0.4pt))
  draw.rect(P(lcx - 56, lcy - 50), P(lcx + 56, lcy + 50), fill: blk, stroke: none)
  // 中央白色区域与细丝
  for k in range(0, 14) {
    let rr = 1.5 + k * 0.9
    draw.line(..range(0, 33).map(i => {
      let t = 2 * calc.pi * i / 32 + k * 0.2
      P(lcx + rr * 1.15 * calc.cos(t) + 0.8 * calc.sin(k), lcy + rr * calc.sin(t))
    }), stroke: (paint: white, thickness: 0.45pt))
  }
  draw.circle(P(lcx, lcy), radius: 16 * u, fill: white, stroke: none)
  for k in range(0, 6) {
    draw.line(..range(0, 17).map(i => {
      let t = 2 * calc.pi * i / 16 + k * 0.5
      P(lcx + (3 + k * 1.8) * calc.cos(t), lcy + (3 + k * 1.8) * calc.sin(t))
    }), stroke: (paint: blk, thickness: 0.35pt))
  }
  // 红/蓝竖线标记
  draw.line(P(lcx, lcy - 15), P(lcx, lcy), stroke: (paint: rgb("#d02020"), thickness: 0.8pt))
  draw.line(P(lcx + 6, lcy), P(lcx + 6, lcy + 12), stroke: (paint: rgb("#2020d0"), thickness: 0.8pt))
  // 刻度
  for v in (-0.8, -0.4, 0.0, 0.4, 0.8) {
    draw.line(P(lcx + v / 0.8 * 58, ly1), P(lcx + v / 0.8 * 58, ly1 + 2), stroke: (paint: blk, thickness: 0.3pt))
    draw.content(P(lcx + v / 0.8 * 58, ly1 + 5), anchor: "center", text(size: 3.2pt)[#v])
    draw.line(P(lx0, lcy - v / 0.8 * 52), P(lx0 - 2, lcy - v / 0.8 * 52), stroke: (paint: blk, thickness: 0.3pt))
    draw.content(P(lx0 - 3, lcy - v / 0.8 * 52), anchor: "east", text(size: 3.2pt)[#v])
  }
  draw.content(P(92, 5), anchor: "center", text(size: 3.4pt)[Zgoubi: Spop  13-10-2023])
  draw.content(P(92, 123), anchor: "center", text(size: 3.6pt)[$X("mrad")$ 随…变化 $X("mm")$])

  // ===== 右图：随圈数增长 =====
  let rx0 = 172
  let rx1 = 320
  let ry0 = 8
  let ry1 = 116
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: (paint: blk, thickness: 0.4pt), fill: none)
  let rxm(t) = rx0 + t / 500 * (rx1 - rx0)
  let rym1(v) = ry1 - v / 18 * (ry1 - ry0)
  let rym2(v) = ry1 - v / 7 * (ry1 - ry0)
  for t in (0, 100, 200, 300, 400, 500) {
    draw.line(P(rxm(t), ry1), P(rxm(t), ry1 + 2), stroke: (paint: blk, thickness: 0.3pt))
    draw.content(P(rxm(t), ry1 + 5), anchor: "center", text(size: 3.2pt)[#t])
  }
  for v in (0, 2, 4, 6, 8, 10, 12, 14, 16, 18) {
    draw.line(P(rx0, rym1(v)), P(rx0 - 2, rym1(v)), stroke: (paint: blk, thickness: 0.3pt))
    draw.content(P(rx0 - 3, rym1(v)), anchor: "east", text(size: 3.2pt)[#v])
  }
  for v in (0, 1, 2, 3, 4, 5, 6, 7) {
    draw.line(P(rx1, rym2(v)), P(rx1 + 2, rym2(v)), stroke: (paint: blk, thickness: 0.3pt))
    draw.content(P(rx1 + 3, rym2(v)), anchor: "west", text(size: 3.2pt)[#v])
  }
  // 紫色带：一族轻微离散的加速轨迹（上凸增长）
  for k in range(0, 7) {
    let pts = range(0, 90).map(i => {
      let t = i / 89 * 482
      let v = 0.8 + 16.6 * calc.pow(t / 482, 0.62) + (k - 3) * 0.13 * (t / 482)
      P(rxm(t), rym1(v))
    })
    draw.line(..pts, stroke: (paint: pur, thickness: 0.35pt))
  }
  // 蓝色直线（右轴 Y'）
  let bp = range(0, 60).map(i => {
    let t = i / 59 * 482
    let v = 6.55 * (t / 482)
    P(rxm(t), rym2(v))
  })
  draw.line(..bp, stroke: (paint: blu, thickness: 0.7pt))
  // 图例
  draw.content(P(248, 13), anchor: "center", text(size: 3.4pt)[Zgoubi: Spop  13-10-2023])
  draw.line(P(238, 18), P(252, 18), stroke: (paint: pur, thickness: 0.6pt))
  draw.content(P(286, 18), anchor: "center", text(size: 3.2pt)[$Y\/\/("m")$])
  draw.line(P(238, 23), P(252, 23), stroke: (paint: blu, thickness: 0.6pt))
  draw.content(P(286, 23), anchor: "center", text(size: 3.2pt)[$Y'\/\/("mrad")$])
  draw.content(P(246, 123), anchor: "center", text(size: 3.6pt)[圈数])
})
