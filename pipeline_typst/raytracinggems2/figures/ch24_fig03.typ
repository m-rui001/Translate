// ============================================================
// 图 24-3：蓝噪声样本/DFT 与白噪声样本/DFT 对比（884×356 像素）
// 顶部保留英文残句；下方四格：蓝噪声点云、蓝噪声 DFT（中心暗环）、
// 白噪声点云、白噪声 DFT（均匀细颗粒）。点集确定性生成。
// ============================================================
#set page(width: 884pt, height: 356pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 16pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let N = 1024

// DFT 面板：蓝噪声呈径向暗环/暗心，白噪声为均匀细噪声
#let dft(x0, y0, sz, kind) = {
  draw.rect(P(x0, y0), P(x0 + sz, y0 + sz), fill: rgb(125, 125, 125), stroke: none)
  if kind == "blue" {
    // 由外向内逐渐变暗的同心圆，模拟低频衰减后的频谱
    for k in range(18) {
      let rr = sz * (0.44 - k * 0.024)
      let g = 120 - k * 5
      draw.circle(P(x0 + sz / 2, y0 + sz / 2), radius: rr, fill: rgb(g, g, g), stroke: none)
    }
    draw.circle(P(x0 + sz / 2, y0 + sz / 2), radius: sz * 0.05, fill: rgb(35, 35, 35), stroke: none)
  } else {
    // 均匀颗粒
    let s = 1664525; let c = 1013904223; let st = 777
    for ix in range(34) {
      for iy in range(34) {
        st = calc.rem(st * s + c, 2147483647)
        let v = 90 + 70 * (st / 2147483647)
        let px = x0 + ix * sz / 34; let py = y0 + iy * sz / 34
        draw.rect(P(px, py), P(px + sz / 34, py + sz / 34), fill: rgb(int(v), int(v), int(v)), stroke: none)
      }
    }
  }
}

#let points(x0, y0, sz, kind) = {
  draw.rect(P(x0, y0), P(x0 + sz, y0 + sz), fill: white, stroke: none)
  let s = 1664525; let c = 1013904223; let st = 4321
  for i in range(N) {
    let gx = calc.rem(i, 32); let gy = calc.quo(i, 32)
    st = calc.rem(st * s + c, 2147483647)
    let a = st / 2147483647
    st = calc.rem(st * s + c, 2147483647)
    let b = st / 2147483647
    let u = if kind == "blue" { (gx + a) / 32 } else { a }
    let v = if kind == "blue" { (gy + b) / 32 } else { b }
    draw.circle(P(x0 + u * sz, y0 + v * sz), radius: 1.15, fill: black, stroke: none)
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(884, 356), fill: white, stroke: none)
  draw.content(P(18, 18), anchor: "west",
    text(size: 16pt, style: "italic")[conceptually can go beyond 2D points in a square.])
  let y = 78; let sz = 162
  points(18, y, sz, "blue")
  dft(192, y, sz, "blue")
  points(390, y, sz, "white")
  dft(568, y, sz, "white")
  // 面板间细分隔线
  for x in (186, 384, 562, 736) {
    draw.line(P(x, y), P(x, y + sz), stroke: 0.8pt + rgb(200, 200, 200))
  }
  draw.line(P(14, 336), P(870, 336), stroke: 4pt + rgb(0, 71, 49))
})
