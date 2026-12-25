// 三维代价函数曲面示意（碗状曲面上的梯度下降路径）。原图 960×768。
#set page(width: 13cm, height: 10.4cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 13.0 / 960
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))
// 颜色：低值深蓝 -> 青 -> 黄 -> 高值红
#let cmap(v) = {
  let t = calc.max(0, calc.min(1, v))
  let pal = (rgb("#00008a"), rgb("#1040c0"), rgb("#20a0e0"), rgb("#60d0c0"), rgb("#f0e040"), rgb("#ff9020"), rgb("#d02010"))
  let idx = int(calc.floor(t * 6 + 0.5))
  pal.at(calc.max(0, calc.min(6, idx)))
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 768), fill: white, stroke: none)
  // 透视参数：网格 ix, iy ∈ [-1,1]，投影到屏幕
  let n = 22
  let cx = 470
  let cy = 500
  // 高度函数：碗状 + 边缘翘起
  let height(ix, iy) = 0.5 * (ix * ix + iy * iy) + 0.12 * calc.pow(ix * ix + iy * iy, 2)
  // 投影：x 轴向右下、y 轴向右上
  let proj(ix, iy, h) = {
    let sx = cx + ix * 230 - iy * 150
    let sy = cy + ix * 95 + iy * 62 - h * 190
    (sx, sy)
  }
  // 先画深到浅的四边形（按平均高度排序）
  let cells = ()
  for i in range(n) {
    for j in range(n) {
      let ix0 = -1 + 2 * i / n
      let ix1 = -1 + 2 * (i + 1) / n
      let iy0 = -1 + 2 * j / n
      let iy1 = -1 + 2 * (j + 1) / n
      let h = (height(ix0, iy0) + height(ix1, iy0) + height(ix0, iy1) + height(ix1, iy1)) / 4
      cells.push((h + (ix0 + ix1) * 0.02 + (iy0 + iy1) * 0.01, ix0, ix1, iy0, iy1))
    }
  }
  cells = cells.sorted(key: c => c.at(0))
  for c in cells {
    let (hh, ix0, ix1, iy0, iy1) = c
    let p1 = proj(ix0, iy0, height(ix0, iy0))
    let p2 = proj(ix1, iy0, height(ix1, iy0))
    let p3 = proj(ix1, iy1, height(ix1, iy1))
    let p4 = proj(ix0, iy1, height(ix0, iy1))
    let z = calc.max(0, calc.min(1, hh / 1.5))
    draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), P(p3.at(0), p3.at(1)), P(p4.at(0), p4.at(1)), close: true, fill: cmap(z), stroke: cmap(z))
  }
  // 坐标轴
  draw.line(P(200, 610), P(700, 740), stroke: 2.4pt + black, mark: (end: "stealth", size: 3.5pt))
  draw.line(P(440, 650), P(760, 520), stroke: 2.4pt + black, mark: (end: "stealth", size: 3.5pt))
  draw.line(P(470, 560), P(470, 150), stroke: 2.4pt + black, mark: (end: "stealth", size: 3.5pt))
  draw.content(P(730, 748), text(size: 8.4pt)[θ#sub[1]], anchor: "west")
  draw.content(P(790, 520), text(size: 8.4pt)[θ#sub[0]], anchor: "west")
  draw.content(P(470, 120), text(size: 8.4pt)[J(θ)], anchor: "center")
  // 梯度下降路径（红点序列）
  let path = ()
  for k in range(14) {
    let t = calc.pow(0.78, k)
    let ang = 0.8 + k * 0.35
    let ix = 0.85 * t * calc.cos(ang)
    let iy = 0.85 * t * calc.sin(ang)
    path.push((proj(ix, iy, height(ix, iy) + 0.04), ix, iy))
  }
  for i in range(path.len() - 1) {
    let a = path.at(i).at(0)
    let b = path.at(i + 1).at(0)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 2.2pt + rgb("#ff2020"))
  }
  for item in path {
    let p = item.at(0)
    draw.circle(P(p.at(0), p.at(1)), radius: 6.5 * u, fill: rgb("#ff2020"), stroke: white)
  }
})
