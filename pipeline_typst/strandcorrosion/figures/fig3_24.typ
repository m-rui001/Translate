// 图 3.24 混凝土梁三维有限元网格模型（1/4 对称，含加载板与支座）
#set page(width: 12.5cm, height: 10.1cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(12.5, 10.1)

  // 斜二测长方体：梁 1/4 模型（x 向右、y 向上、z 斜向左上）
  let A = (2.4, 2.3)   // 前左下
  let B = (9.6, 2.3)   // 前右下
  let C = (9.6, 5.8)   // 前右上
  let D = (2.4, 5.8)   // 前左上
  let dx = 1.9
  let dy = 1.55
  // 前面（网格）
  poly((A, B, C, D), fill: luma(242), col: ink, th: 0.8pt)
  // 顶面
  poly((D, C, (C.at(0) + dx, C.at(1) + dy), (D.at(0) + dx, D.at(1) + dy)), fill: luma(250), col: ink, th: 0.8pt)
  // 右侧面
  poly((B, C, (C.at(0) + dx, C.at(1) + dy), (B.at(0) + dx, B.at(1) + dy)), fill: luma(232), col: ink, th: 0.8pt)
  // 前面网格线（8×4）
  for i in range(1, 10) {
    let x = A.at(0) + i * (B.at(0) - A.at(0)) / 10
    line((x, A.at(1)), (x, D.at(1)), stroke: 0.35pt + luma(150))
  }
  for j in range(1, 5) {
    let y = A.at(1) + j * (D.at(1) - A.at(1)) / 5
    line((A.at(0), y), (B.at(0), y), stroke: 0.35pt + luma(150))
  }
  // 顶面网格（沿深度方向 4 格）
  for i in range(1, 10) {
    let x = A.at(0) + i * (B.at(0) - A.at(0)) / 10
    line((x, D.at(1)), (x + dx, D.at(1) + dy), stroke: 0.35pt + luma(150))
  }
  for k in range(1, 5) {
    let t = k / 5
    line((D.at(0) + dx * t, D.at(1) + dy * t), (C.at(0) + dx * t, C.at(1) + dy * t), stroke: 0.35pt + luma(150))
  }
  // 右侧面网格
  for j in range(1, 5) {
    let y = B.at(1) + j * (D.at(1) - A.at(1)) / 5
    line((B.at(0), y), (B.at(0) + dx, y + dy), stroke: 0.35pt + luma(150))
  }
  // 钢绞线（沿构件纵向，虚线，位于截面下部）
  line((A.at(0) - 0.35, A.at(1) + 0.55), (B.at(0) - 0.1, B.at(1) + 0.55), stroke: 1.1pt + ink, dash: "dashed")
  // 加载板（顶面中央，灰色小块）
  let lx = 5.4
  let ly = D.at(1) + 0.72
  poly(((lx, ly), (lx + 2.1, ly + 0.12), (lx + 2.1 + dx * 0.55, ly + 0.12 + dy * 0.55), (lx + dx * 0.55, ly + dy * 0.55)), fill: luma(180), col: ink, th: 0.6pt, close: true)
  // 荷载箭头（向下）
  for k in range(3) {
    let ax = lx + 0.35 + k * 0.62 + dx * 0.2
    let ay = ly + 0.28 + dy * 0.2
    arrow((ax, ay + 1.15), (ax, ay + 0.06), th: 0.85pt)
  }
  lbl(lx + 1.25 + dx * 0.2, ly + 1.72 + dy * 0.2, [$P$], size: 10pt, style: "italic")
  // 支座（右端底部）
  poly(((B.at(0) - 0.7, B.at(1) - 0.55), (B.at(0) - 0.1, B.at(1) - 0.55), (B.at(0) - 0.4, B.at(1))), fill: luma(200), col: ink, th: 0.6pt, close: true)
  // 对称面标注
  lbl(A.at(0) - 0.1, A.at(1) - 0.35, [对称面], size: 7pt)
  lbl(1.0, 4.0, [$x$], size: 9pt, style: "italic")
  arrow((1.55, 3.7), (2.35, 3.55), th: 0.6pt)
  // 尺寸
  line((A.at(0), A.at(1) - 0.75), (B.at(0), B.at(1) - 0.75), stroke: 0.45pt + ink)
  lbl((A.at(0) + B.at(0)) / 2, A.at(1) - 1.0, [1500], size: 6.6pt)
  line((D.at(0), D.at(1) + 0.25), (D.at(0), D.at(1) + 0.25), stroke: 0.0pt + ink)
  // 局部放大：钢绞线与混凝土界面网格（右上角小方框）
  let zx = 10.1
  let zy = 6.9
  rect((zx, zy), (zx + 2.1, zy + 2.4), fill: white, stroke: 0.6pt + ink)
  // 放大的网格（弧+放射）
  let cx = zx + 0.55
  let cy = zy + 1.35
  for a in range(7) {
    let th = (a * 15) * calc.pi / 180
    line((cx + 0.35 * calc.cos(th), cy + 0.35 * calc.sin(th)), (cx + 1.7 * calc.cos(th), cy + 1.7 * calc.sin(th)), stroke: 0.35pt + purple
    )
  }
  for rr in (0.55, 0.9, 1.25, 1.6) {
    let ps = ()
    for k in range(13) {
      let th = k * 90deg / 12
      ps.push((cx + rr * calc.cos(th), cy + rr * calc.sin(th)))
    }
    line(..ps, stroke: 0.35pt + purple)
  }
  line((zx - 0.2, zy + 0.2), (10.6, 5.2), stroke: 0.45pt + ink)
  lbl(zx + 1.05, zy + 2.62, [局部网格加密], size: 6.4pt)
})
