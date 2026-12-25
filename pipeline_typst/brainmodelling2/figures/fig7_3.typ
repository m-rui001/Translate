// 图 7.3  PINN 方法训练过程中不同损失项、D 与 r 的可视化（w_p = 10^3）
// 三面板：A（左上，对数纵轴损失）、B（右上，D）、C（下中，r）；横轴均为 Epoch。
#set page(width: 14cm, height: 10.20cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let PXW = 1028
#let PXH = 749
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt
// 纵向文字旋转
#let zrot(body) = rotate(-90deg, reflow: true, body)

#let rnd(i, s) = calc.abs(calc.rem(calc.sin(i * 12.9898 + s * 78.233) * 43758.5453, 1))

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // ---- 面板 A：损失项（对数纵轴，左上） ----
  let x0 = 90
  let x1 = 470
  let y0 = 245
  let y1 = 40
  let sx(e) = x0 + e / 200000 * (x1 - x0)
  let sy(logv) = y0 - (logv + 4) / 4 * (y0 - y1)
  line(P(x0, y0), P(x1, y0), stroke: (paint: black, thickness: 0.7pt))
  line(P(x0, y0), P(x0, y1), stroke: (paint: black, thickness: 0.7pt))
  for d in range(0, 5) {
    let y = sy(-d)
    line(P(x0 - 5, y), P(x0, y), stroke: (paint: black, thickness: 0.55pt))
    let lab = $10^(-#d)$
    content(P(x0 - 9, y), anchor: "east", text(size: fs(20), lab))
  }
  for e in (0, 100000, 200000) {
    let x = sx(e)
    line(P(x, y0), P(x, y0 + 5), stroke: (paint: black, thickness: 0.55pt))
    content(P(x, y0 + 17), text(size: fs(20))[#e])
  }
  content(P(x0, 24), anchor: "north-west", text(size: fs(22))[A])
  content(P(x0 + (x1 - x0) / 2, y0 + 44), text(size: fs(20))[Epoch])
  content(P(x0 - 55, (y0 + y1) / 2), zrot(text(size: fs(20))[Loss]))
  // 三条损失曲线
  let cols = (rgb(40, 110, 200), rgb(235, 125, 30), rgb(40, 160, 80))
  let names = ("PDE", "Data", "BC")
  for ci in range(3) {
    let pts = ()
    for k in range(0, 60) {
      let e = k / 59 * 200000
      let lv = -1.2 - ci * 0.2 - 2.0 * (1 - calc.exp(-e / 18000)) - 0.5 * calc.exp(-e / 120000)
      let noise = (rnd(k, ci + 1) - 0.5) * 0.25 * calc.exp(-e / 40000)
      pts.push(P(sx(e), sy(calc.min(-0.02, lv + noise))))
    }
    draw.line(..pts, stroke: (paint: cols.at(ci), thickness: 0.9pt))
    // 图例（绘图区右上方）
    let lx = 300 + 0 * ci
    let ly = 58 + ci * 20
    line(P(lx, ly), P(lx + 26, ly), stroke: (paint: cols.at(ci), thickness: 1.4pt))
    content(P(lx + 30, ly), anchor: "west", text(size: fs(18))[#names.at(ci)])
  }

  // ---- 面板 B：D（右上） ----
  let xb0 = 590
  let xb1 = 970
  let y0b = 245
  let y1b = 40
  let sxb(e) = xb0 + e / 200000 * (xb1 - xb0)
  let syb(v) = y0b - v / 4.5 * (y0b - y1b)
  line(P(xb0, y0b), P(xb1, y0b), stroke: (paint: black, thickness: 0.7pt))
  line(P(xb0, y0b), P(xb0, y1b), stroke: (paint: black, thickness: 0.7pt))
  for v in (0, 1, 2, 3, 4) {
    let y = syb(v)
    line(P(xb0 - 5, y), P(xb0, y), stroke: (paint: black, thickness: 0.55pt))
    content(P(xb0 - 9, y), anchor: "east", text(size: fs(20))[#v])
  }
  for e in (0, 100000, 200000) {
    let x = sxb(e)
    line(P(x, y0b), P(x, y0b + 5), stroke: (paint: black, thickness: 0.55pt))
    content(P(x, y0b + 17), text(size: fs(20))[#e])
  }
  content(P(xb0, 24), anchor: "north-west", text(size: fs(22))[B])
  content(P(xb0 + (xb1 - xb0) / 2, y0b + 44), text(size: fs(20))[Epoch])
  content(P(xb0 - 55, (y0b + y1b) / 2), zrot(text(size: fs(22))[$D$]))
  // D 曲线：先升后降，后期突降
  let dp = ()
  for k in range(0, 70) {
    let e = k / 69 * 200000
    let v = 0.5 + 3.6 * calc.exp(-((e - 12000) / 16000) * ((e - 12000) / 16000))
    v = v + 0.6 * calc.exp(-((e - 80000) / 30000) * ((e - 80000) / 30000))
    if e > 150000 { v = v - 1.4 * (e - 150000) / 50000 }
    v = v + (rnd(k, 9) - 0.5) * 0.25
    dp.push(P(sxb(e), syb(calc.max(0.2, v))))
  }
  draw.line(..dp, stroke: (paint: rgb(40, 110, 200), thickness: 1.0pt))

  // ---- 面板 C：r（下中） ----
  let xc0 = 335
  let xc1 = 715
  let y0c = 695
  let y1c = 505
  let sxc(e) = xc0 + e / 200000 * (xc1 - xc0)
  let syc(v) = y0c - v / 38 * (y0c - y1c)
  line(P(xc0, y0c), P(xc1, y0c), stroke: (paint: black, thickness: 0.7pt))
  line(P(xc0, y0c), P(xc0, y1c), stroke: (paint: black, thickness: 0.7pt))
  for v in (0, 10, 20, 30) {
    let y = syc(v)
    line(P(xc0 - 5, y), P(xc0, y), stroke: (paint: black, thickness: 0.55pt))
    content(P(xc0 - 9, y), anchor: "east", text(size: fs(20))[#v])
  }
  for e in (0, 100000, 200000) {
    let x = sxc(e)
    line(P(x, y0c), P(x, y0c + 5), stroke: (paint: black, thickness: 0.55pt))
    content(P(x, y0c + 17), text(size: fs(20))[#e])
  }
  content(P(xc0, 488), anchor: "north-west", text(size: fs(22))[C])
  content(P(xc0 + (xc1 - xc0) / 2, y0c + 40), text(size: fs(20))[Epoch])
  content(P(xc0 - 55, (y0c + y1c) / 2), zrot(text(size: fs(22))[$r$]))
  // r 曲线：从 36 快速下降到 ~4
  let rp = ()
  for k in range(0, 70) {
    let e = k / 69 * 200000
    let v = 4.0 + 32 * calc.exp(-e / 9000) + 0.6 * calc.exp(-((e - 170000) / 40000) * ((e - 170000) / 40000))
    v = v + (rnd(k, 21) - 0.5) * 1.2
    rp.push(P(sxc(e), syc(calc.max(0.5, v))))
  }
  draw.line(..rp, stroke: (paint: rgb(40, 110, 200), thickness: 1.0pt))
})
