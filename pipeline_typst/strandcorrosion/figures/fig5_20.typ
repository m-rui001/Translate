// 图 5.20 黏结机理：a 埋置于混凝土中的钢绞线；b 埋置于混凝土中的带肋钢筋
#set page(width: 15cm, height: 7.88cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 7.88)

  // ================ (a) 钢绞线 ================
  lbl(7.4, 7.62, [(a)], size: 9.5pt)
  // 左侧接触区局部放大圆
  let cx = 3.4
  let cy = 5.3
  circle((cx, cy), radius: 2.05, fill: white, stroke: 0.5pt + lgray)
  // 若干钢丝斜向圆柱（用平行斜线表示螺旋钢丝）
  for k in range(4) {
    let yy = cy - 1.35 + k * 0.85
    line((cx - 1.85, yy - 0.35), (cx + 1.85, yy + 0.55), stroke: 1.25pt + luma(120))
    line((cx - 1.85, yy - 0.2), (cx + 1.85, yy + 0.7), stroke: 1.25pt + luma(120))
  }
  // 核心受力与摩擦箭头
  arrow((cx - 1.5, cy + 0.1), (cx - 0.5, cy + 1.0), col: red, th: 0.85pt)
  arrow((cx - 0.9, cy - 0.55), (cx + 0.35, cy + 0.15), col: red, th: 0.85pt)
  lbl(cx - 1.95, cy + 1.25, "核心力", size: 7pt)
  lbl(cx - 1.85, cy - 0.95, "摩擦力", size: 7pt)
  lbl(cx - 0.45, cy + 1.35, "劈裂裂缝", size: 7pt)
  // 中间：混凝土与钢绞线接触面
  rect((5.65, 4.35), (8.7, 6.15), fill: luma(244), stroke: 0.55pt + lgray)
  // 混凝土圆（局部）
  circle((7.1, 5.25), radius: 0.85, fill: rgb("#e4e4e4"), stroke: 0.6pt + ink)
  for k in range(4) {
    let a = (30 + k * 90) * calc.pi / 180
    arrow((7.1 + 0.55 * calc.cos(a), 5.25 + 0.55 * calc.sin(a)), (7.1 + 1.05 * calc.cos(a), 5.25 + 1.05 * calc.sin(a)), th: 0.6pt)
  }
  lbl(7.15, 6.45, "混凝土约束", size: 6.8pt)
  arrow((7.1, 6.3), (7.1, 5.85), th: 0.55pt)
  lbl(7.15, 4.0, "扭转方向", size: 6.8pt)
  // 右：钢绞线表面拉出方向
  lbl(10.5, 6.8, "拉出", size: 6.8pt)
  lbl(10.5, 6.55, "方向", size: 6.8pt)
  arrow((10.5, 6.35), (10.5, 5.65), col: red, th: 1.0pt)
  lbl(9.15, 6.15, "局部压碎与微裂缝", size: 6.8pt)
  arrow((9.5, 5.95), (8.9, 5.35), th: 0.55pt)
  lbl(9.6, 5.0, "混凝土齿剪切破坏", size: 6.8pt)

  // ================ (b) 带肋钢筋 ================
  lbl(7.4, 3.72, [(b)], size: 9.5pt)
  // 水平带肋钢筋（上下两排钢筋示意）
  for row in range(2) {
    let yy = 2.4 - row * 1.35
    rect((0.85, yy - 0.22), (13.9, yy + 0.22), fill: luma(238), stroke: 0.55pt + ink)
    // 斜肋
    for i in range(16) {
      let xx = 1.05 + i * 0.8
      line((xx, yy + 0.2), (xx + 0.38, yy - 0.2), stroke: 0.8pt + ink)
    }
  }
  // 局部咬合/剪破示意
  let highlight(x, y) = circle((x, y), radius: 0.34, stroke: 0.6pt + red)
  highlight(6.15, 2.4)
  highlight(6.15, 1.05)
  lbl(0.85, 2.95, "局部压碎与微裂缝", size: 6.8pt)
  lbl(6.2, 2.95, "机械咬合力", size: 6.8pt)
  lbl(6.2, 0.45, "带肋钢筋", size: 6.8pt)
  lbl(11.1, 2.95, "肋间混凝土剪切破坏", size: 6.8pt)
  // 拉出方向（右侧红箭头）
  lbl(13.55, 2.75, "拉出", size: 6.8pt)
  lbl(13.55, 2.5, "方向", size: 6.8pt)
  arrow((13.4, 2.3), (13.4, 1.7), col: red, th: 1.0pt)
  lbl(12.9, 0.5, "带肋钢筋", size: 6.8pt)
})
