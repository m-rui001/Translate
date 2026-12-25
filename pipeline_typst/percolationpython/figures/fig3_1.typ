// 图 3.1：配位数 Z = 3 的 Bethe 晶格四代结构
// (a) 晶格的二维嵌入；(b) 从中心点出发的三条分支及分区虚线。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.5cm, height: 6.38cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let W = 1392
#let H = 613
#let u = 14.5 / W
#let P(x, y) = (x * u, -y * u)

// 46 个节点的位置（由原图像素量取；0 号对应左上角叶节点）
#let nodes = (
  (242.5, 18.5), (323.5, 20.5), (330.5, 20.5), (413.5, 20.5),
  (175.5, 60.5), (482.5, 60.5), (285.5, 88.5), (370.5, 88.5),
  (134.5, 132.5), (216.5, 132.5), (441.5, 132.5), (523.5, 132.5),
  (287.5, 173.5), (369.5, 173.5), (328.5, 245.5), (60.5, 255.5),
  (593.5, 255.5), (101.5, 326.5), (552.5, 326.5), (19.5, 327.5),
  (328.5, 327.5), (634.5, 327.5), (399.5, 367.5), (173.5, 368.5),
  (255.5, 368.5), (481.5, 368.5), (18.5, 406.5), (637.5, 406.5),
  (555.5, 409.5), (99.5, 410.5), (440.5, 438.5), (214.5, 439.5),
  (596.5, 475.5), (59.5, 478.5), (513.5, 482.5), (592.5, 482.5),
  (141.5, 483.5), (63.5, 485.5), (214.5, 521.5), (440.5, 521.5),
  (550.5, 553.5), (102.5, 555.5), (172.5, 592.5), (255.5, 592.5),
  (398.5, 593.5), (481.5, 593.5),
)
// 45 条树边（节点编号对）
#let edges = (
  (0,6),(1,6),(2,7),(3,7),(4,9),(5,10),(6,12),(7,13),(8,9),(9,12),
  (10,11),(10,13),(12,14),(13,14),(14,20),(15,17),(16,18),(17,19),
  (17,23),(18,21),(18,25),(20,22),(20,24),(22,25),(22,30),(23,24),
  (23,29),(24,31),(25,28),(26,29),(27,28),(28,32),(29,33),(30,34),
  (30,39),(31,36),(31,38),(34,35),(34,40),(36,37),(36,41),(38,42),
  (38,43),(39,44),(39,45),
)
// 由根（节点 20）出发的 BFS：深度（用于灰度）与所属分支（1 红 / 2 蓝 / 3 绿）
#let depth = (4,4,4,4,4,4,3,3,4,3,3,4,2,2,1,4,4,3,3,4,0,4,1,2,1,2,4,4,3,3,2,2,4,4,3,4,3,4,3,3,4,4,4,4,4,4)
#let br = (
  1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,
  2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,
  3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,
)
// 节点在三条分支中的具体归属（与 br 对应，根节点单独处理）
#let branch_of = (
  1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 3, 2, 3, 2, 0, 3, 3, 2, 2, 3, 2, 3, 3, 2, 3, 2, 3, 2, 3, 3, 2, 2, 2, 3, 3, 2, 2, 2, 3, 3,
)
#let col_red = rgb("#dc2a1a")
#let col_blue = rgb("#392a97")
#let col_green = rgb("#00a659")
#let branch_color = (col_red, col_blue, col_green)
// 预先绑定 Typst 的 rotate（避免被 CeTZ 的 draw.rotate 遮蔽）
#let trot = rotate

// 绘制一棵树：dx 为整体平移，colored 为是否按分支着色
#let draw_tree(dx, colored) = {
  // 边
  for (a, b) in edges {
    let (ax, ay) = nodes.at(a)
    let (bx, by) = nodes.at(b)
    let ca = branch_of.at(a)
    let cb = branch_of.at(b)
    // 边的颜色取子节点（非根节点）的分支
    let cidx = if ca == 0 { cb } else if cb == 0 { ca } else { ca }
    let paint = if colored { branch_color.at(cidx - 1) } else { luma(45) }
    draw.line(P(ax + dx, ay), P(bx + dx, by), stroke: (thickness: 1.15pt, paint: paint))
  }
  // 节点
  for i in range(46) {
    let (x, y) = nodes.at(i)
    let d = depth.at(i)
    // 深度越浅填充越深（与原图灰度层次一致）
    let fill = luma(255 - 44 * (4 - d))
    let paint = if colored and branch_of.at(i) != 0 { branch_color.at(branch_of.at(i) - 1) } else { luma(60) }
    draw.circle(P(x + dx, y), radius: 5.8 * u, fill: fill, stroke: (thickness: 1.0pt, paint: paint))
  }
}

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- (a) 黑色单色树 ----
  draw_tree(0, false)
  draw.content(P(30, 32), align(left + top, text(size: 8.5pt)[(a)]))

  // ---- (b) 彩色分支树（整体平移 +735 像素）----
  let dx = 735
  draw_tree(dx, true)
  draw.content(P(705, 32), align(left + top, text(size: 8.5pt)[(b)]))

  // 两条虚线分界：把三条分支隔开
  let left_curve = (
    (850, 230), (867, 235), (889, 250), (914, 270), (940, 290), (970, 310),
    (990, 330), (1007, 350), (1018, 370), (1024, 390), (1029, 410),
    (1032, 430), (1035, 450), (1036, 470), (1039, 490), (1040, 510),
    (1043, 530), (1045, 550), (1047, 570), (1048, 588),
  )
  let right_curve = (
    (1280, 230), (1265, 240), (1245, 250), (1224, 260), (1210, 270),
    (1180, 290), (1156, 310), (1136, 330), (1118, 350), (1108, 370),
    (1100, 390), (1096, 410), (1093, 430), (1091, 450), (1089, 470),
    (1087, 490), (1085, 510), (1083, 530), (1080, 550), (1078, 570), (1077, 588),
  )
  draw.line(..left_curve.map(p => P(p.at(0), p.at(1))), stroke: (thickness: 1.0pt, paint: black, dash: "dashed"))
  draw.line(..right_curve.map(p => P(p.at(0), p.at(1))), stroke: (thickness: 1.0pt, paint: black, dash: "dashed"))

  // 分支文字标注
  draw.content(P(1063, 212), text(size: 8pt, fill: col_red)[分支 1], frame: "rect", fill: white, stroke: none, padding: 1.2pt)
  draw.content(P(945, 420), text(size: 8pt, fill: col_blue)[分支 2], frame: "rect", fill: white, stroke: none, padding: 1.2pt)
  draw.content(P(1175, 400), text(size: 8pt, fill: col_green)[分支 3], frame: "rect", fill: white, stroke: none, padding: 1.2pt)
  // 中心点：斜向文字 + 指向根节点的细箭头
  draw.line(P(1138, 314), P(1070, 327), stroke: (thickness: 0.6pt, paint: black), mark: (end: "stealth"))
  draw.content(P(1200, 285), trot(-24deg, reflow: true, text(size: 7.5pt)[中心点]), frame: "rect", fill: white, stroke: none, padding: 1.2pt)
})
