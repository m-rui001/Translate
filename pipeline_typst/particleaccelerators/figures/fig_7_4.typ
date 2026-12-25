// 图 7.4  同步加速器横向相空间与频率（工作点）随动量偏移的演化
// 左：不同动量偏移下的相空间椭圆族；右：两条工作点（标记）随动量偏移线性变化
// 原图 326×130 px，低分辨率双联图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 5.58cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4pt)
#let W = 326
#let H = 130
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let blk = rgb("#222222")
#let mag = rgb("#a020b0")
#let cyan = rgb("#20b0d0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左图：相空间椭圆族 =====
  let lx0 = 26
  let lx1 = 158
  let ly0 = 8
  let ly1 = 118
  draw.rect(P(lx0, ly0), P(lx1, ly1), stroke: (paint: blk, thickness: 0.4pt), fill: none)
  let lxm(v) = lx0 + (v + 0.8) / 1.6 * (lx1 - lx0)
  let lym(v) = ly1 - (v + 0.8) / 1.6 * (ly1 - ly0)
  // 刻度与数字
  for v in (-0.8, -0.4, 0.0, 0.4, 0.8) {
    draw.line(P(lxm(v), ly1), P(lxm(v), ly1 + 2), stroke: (paint: blk, thickness: 0.3pt))
    draw.content(P(lxm(v), ly1 + 5), anchor: "center", text(size: 3.4pt)[#v])
    draw.line(P(lx0, lym(v)), P(lx0 - 2, lym(v)), stroke: (paint: blk, thickness: 0.3pt))
    draw.content(P(lx0 - 3, lym(v)), anchor: "east", text(size: 3.4pt)[#v])
  }
  // 椭圆族：中心在 x=0，随 init 角度旋转并略微右移
  for k in range(0, 34) {
    let a = -0.35 + k * 0.02
    let cx = 0.02 + 0.004 * k
    let pts = range(0, 41).map(i => {
      let t = 2 * calc.pi * i / 40
      let uu = 0.42 * calc.cos(t)
      let vv = 0.40 * calc.sin(t)
      let x = cx + uu * calc.cos(a) - vv * calc.sin(a)
      let y = uu * calc.sin(a) + vv * calc.cos(a)
      P(lxm(x), lym(y))
    })
    draw.line(..pts, stroke: (paint: blk, thickness: 0.35pt))
    // 左边缘彩色竖标记（不同动量偏移）
    let yy = 0.40 * calc.sin(-0.35 + k * 0.02)
    let col = if k < 8 { mag } else { cyan }
    draw.line(P(lx0 + 0.5, lym(yy - 0.04)), P(lx0 + 0.5, lym(yy + 0.04)), stroke: (paint: col, thickness: 0.8pt))
  }
  draw.content(P(92, 5), anchor: "center", text(size: 3.8pt)[Zgoubi: Spop  13-10-2023])
  draw.content(P(92, 124), anchor: "center", text(size: 3.8pt)[$Y'("mrad")$ 随…变化 $Y("mm")$])

  // ===== 右图：工作点随 Δp/p = 0.3% 的变化 =====
  let rx0 = 186
  let rx1 = 320
  let ry0 = 8
  let ry1 = 118
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: (paint: blk, thickness: 0.4pt), fill: none)
  let rxm(v) = rx0 + v / 0.3 * (rx1 - rx0)
  let rym1(v) = ry1 - v / 70 * (ry1 - ry0)
  let rym2(v) = ry1 - v / 0.0036 * (ry1 - ry0)
  for v in (0, 0.1, 0.2, 0.3) {
    draw.line(P(rxm(v), ry1), P(rxm(v), ry1 + 2), stroke: (paint: blk, thickness: 0.3pt))
    draw.content(P(rxm(v), ry1 + 5), anchor: "center", text(size: 3.4pt)[#v])
  }
  for v in (0, 20, 40, 60) {
    draw.line(P(rx0, rym1(v)), P(rx0 - 2, rym1(v)), stroke: (paint: blk, thickness: 0.3pt))
    draw.content(P(rx0 - 3, rym1(v)), anchor: "east", text(size: 3.4pt)[#v])
  }
  for v in (0.0, 0.001, 0.002, 0.003) {
    draw.line(P(rx1, rym2(v)), P(rx1 + 2, rym2(v)), stroke: (paint: blk, thickness: 0.3pt))
    draw.content(P(rx1 + 3, rym2(v)), anchor: "west", text(size: 3.4pt)[#v])
  }
  // 两条线性序列：品红方块（上）、青色圆点（下）
  for i in range(0, 19) {
    let d = 0.03 + i * 0.015
    let y1 = 18 + i * 2.65
    let y2 = 0.0002 + i * 0.00017
    draw.rect(P(rxm(d) - 0.8, rym1(y1) - 0.8), P(rxm(d) + 0.8, rym1(y1) + 0.8), fill: mag, stroke: none)
    draw.circle(P(rxm(d), rym2(y2)), radius: 0.65 * u * 1cm, fill: cyan, stroke: none)
  }
  draw.content(P(253, 12), anchor: "center", text(size: 3.4pt)[Zgoubi: Spop  13-10-2023])
  draw.content(P(253, 124), anchor: "center", text(size: 3.8pt)[$Delta p\/p$ (%)])
})
