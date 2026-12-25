// 聚类树状图与动态剪枝（4 个红色簇框，树高 0–100）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

// 绘制一棵从叶向上合并的二叉聚类树（recursive 生成合并高度）
#let tree(x0, x1, y0, leaves, base_h, seed) = {
  // 递归：返回子簇的 (xcenter, height)
  if leaves <= 1 {
    draw.line(P(x0, y0), P(x0, base_h), stroke: 1.0pt + black)
    return (x0, base_h)
  }
  let mid = calc.floor(leaves / 2)
  let (xl, hl) = tree(x0, x0 + (x1 - x0) * mid / leaves, y0, mid, base_h, seed * 2 + 1)
  let (xr, hr) = tree(x0 + (x1 - x0) * mid / leaves, x1, y0, leaves - mid, base_h, seed * 2 + 2)
  let h = calc.max(hl, hr) + 6 + 22 * rnd(seed, 1)
  draw.line(P(xl, hl), P(xl, h), stroke: 1.0pt + black)
  draw.line(P(xr, hr), P(xr, h), stroke: 1.0pt + black)
  draw.line(P(xl, h), P(xr, h), stroke: 1.0pt + black)
  return ((xl + xr) / 2, h)
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(520, 82), text(size: 8.5pt, weight: "bold")[聚类树状图], anchor: "center")
  // 纵轴 Height 0..100，y 从 722(0) 到 170(110)
  let py(h) = 722 - h / 110 * 552
  draw.line(P(160, py(0)), P(160, py(108)), stroke: 1.4pt + black)
  for h in (0, 20, 40, 60, 80, 100) {
    draw.line(P(146, py(h)), P(160, py(h)), stroke: 1.4pt + black)
    draw.content(P(130, py(h)), text(size: 6.4pt, rot(90deg, reflow: true)[#h]), anchor: "center")
  }
  draw.content(P(40, 460), text(size: 7.1pt, rot(-90deg, reflow: true)[Height]), anchor: "center")
  // 用确定性合并算法画树（40 个叶，x 范围 180..850）
  let xs = ()
  let hs = ()
  for i in range(40) {
    xs.push(180 + i * 16.8)
    hs.push(0.0)
  }
  // 依次合并相邻簇（模拟真实树状图的层次）
  let clusters = range(40).map(i => (xs.at(i), 0.0))
  while clusters.len() > 1 {
    let i = 0
    while i + 1 < clusters.len() {
      let (xa, ha) = clusters.at(i)
      let (xb, hb) = clusters.at(i + 1)
      let h = calc.max(ha, hb) + 4.5 + 14 * rnd(i * 7 + clusters.len(), 2)
      if clusters.len() < 6 { h = calc.max(h, 80 + 10 * rnd(i, 3)) }
      draw.line(P(xa, py(ha)), P(xa, py(h)), stroke: 1.0pt + black)
      draw.line(P(xb, py(hb)), P(xb, py(h)), stroke: 1.0pt + black)
      draw.line(P(xa, py(h)), P(xb, py(h)), stroke: 1.0pt + black)
      clusters = clusters.slice(0, i) + (((xa + xb) / 2, h),) + clusters.slice(i + 2)
      i += 1
    }
  }
  // 四个红色簇框（高度 0..85，对应 k=4 的剪枝）
  let boxes = ((178, 320), (318, 450), (452, 720), (722, 862))
  for (a, b) in boxes {
    draw.rect(P(a, py(0)), P(b, py(86)), stroke: 1.6pt + rgb("#f00000"))
  }
  draw.content(P(520, 880), text(size: 6.7pt)[dist(t(mat))], anchor: "center")
  draw.content(P(520, 918), text(size: 6.7pt, raw("hclust (*,\"complete\")")), anchor: "center")
})
