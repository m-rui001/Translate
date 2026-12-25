// 图 2.2 人工气候试验箱：a 照片（灰阶示意近似）；b 盐雾喷淋箱示意
#set page(width: 15cm, height: 3.96cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 3.96)

  // ---------- (a) 人工气候试验箱照片（灰阶示意） ----------
  // 左：气候箱正面
  rect((0.2, 1.1), (4.35, 3.65), fill: luma(236), stroke: 0.6pt + gray)
  rect((0.35, 2.35), (4.2, 3.5), fill: luma(250), stroke: 0.5pt + gray)
  for i in range(6) {
    line((1.35, 2.5 + i * 0.16), (3.2, 2.5 + i * 0.16), stroke: 0.45pt + mgray)
  }
  rect((0.35, 1.2), (4.2, 2.35), fill: luma(210), stroke: 0.5pt + mgray)
  line((1.55, 1.35), (1.55, 2.2), stroke: 0.6pt + gray)
  line((2.95, 1.35), (2.95, 2.2), stroke: 0.6pt + gray)
  circle((2.25, 1.95), radius: 0.09, fill: luma(120), stroke: none)
  // 右：盐雾试验箱（圆筒与管路）
  rect((4.5, 1.0), (8.9, 3.6), fill: luma(242), stroke: 0.6pt + gray)
  rect((5.0, 1.6), (8.3, 2.3), fill: luma(205), stroke: 0.5pt + mgray)
  rect((6.0, 1.15), (7.5, 1.6), fill: luma(180), stroke: 0.5pt + mgray)
  line((5.4, 2.3), (5.4, 3.35), (8.0, 3.35), (8.0, 2.3), stroke: 0.6pt + gray)
  circle((8.05, 3.05), radius: 0.18, fill: luma(195), stroke: 0.5pt + mgray)
  lbl(4.55, 0.55, [(a)], size: 10pt)

  // ---------- (b) 盐雾喷淋箱透视图 ----------
  // 箱体顶点（斜二测）：前左下 (9.7,1.0)、前右下 (14.2,1.0)、后移 (+0.55,+0.75)
  let A = (9.7, 1.0)
  let B = (14.0, 1.0)
  let C = (14.5, 1.75)
  let D = (10.2, 1.75)
  let T = (0.62, 1.85)  // 顶面各点再向上
  let A2 = (A.at(0) + T.at(0), A.at(1) + T.at(1))
  let B2 = (B.at(0) + T.at(0), B.at(1) + T.at(1))
  let C2 = (C.at(0) + T.at(0), C.at(1) + T.at(1))
  let D2 = (D.at(0) + T.at(0), D.at(1) + T.at(1))
  // 箱体线框
  poly((A, B, C, D), close: true)
  poly((D, C, C2, D2), close: true)
  poly((A, D, D2, A2), close: true)
  poly((B, C, C2, B2), close: true)
  poly((A2, B2, C2, D2), close: true)
  // 底面 4 根试件（长条梁，带端部凸台）
  for k in range(4) {
    let cx = 10.55 + k * 0.78
    let cy = 1.12 + k * 0.105
    poly(((cx, cy), (cx + 0.62, cy + 0.08), (cx + 0.62, cy + 0.2), (cx, cy + 0.12)), close: true, fill: white, col: ink, th: 0.55pt)
    poly(((cx, cy), (cx + 0.1, cy + 0.04), (cx + 0.1, cy + 0.16), (cx, cy + 0.12)), close: true, fill: white, col: ink, th: 0.55pt)
  }
  // 顶部 3 个喷头（扇形喷雾示意，向下的圆锥）
  let nozzle(x, y) = {
    dot(x, y, r: 0.03, fill: ink)
    line((x, y), (x - 0.32, y + 0.42), stroke: 0.45pt + ink)
    line((x, y), (x, y + 0.5), stroke: 0.45pt + ink)
    line((x, y), (x + 0.34, y + 0.36), stroke: 0.45pt + ink)
    // 喷淋扇面弧
    line((x - 0.32, y + 0.42), (x - 0.18, y + 0.56), (x + 0.02, y + 0.58), (x + 0.2, y + 0.5), (x + 0.34, y + 0.36), stroke: 0.45pt + ink)
  }
  nozzle(10.95, 2.55)
  nozzle(12.15, 2.9)
  nozzle(13.85, 2.55)
  lbl(12.2, 2.35, [盐雾喷淋], size: 7.5pt)
  lbl(12.35, 0.55, [(b)], size: 10pt)
})
