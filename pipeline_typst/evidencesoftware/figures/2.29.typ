// 图 2.29 —— 教师与学生数据的层次聚类树状图（上下两幅）
// 原图：figures/2.29.png（683×1600）
// 说明：纵轴为聚类距离，横轴为项目/学生编号；不同颜色表示不同的聚类簇，
// 叶子标签按簇着色并按原图竖排旋转。
#import "hug13_kit.typ": *

#fig(683, 1600, wcm: 9.0, (u, P) => {
  let pink = rgb("#e05a7a")
  let grn = rgb("#55a030")
  let blu = rgb("#2f8fbf")
  let olive = rgb("#a08000")
  let purple = rgb("#9a4fc0")
  let teal = rgb("#2f9fb0")
  let redc = rgb("#d03030")

  // 树状图辅助：在高度 h 处画横线并向下连到各子树高度
  let branch(x1, h1, x2, h2, h, col) = {
    let y = (v) => 0
    y = 0
  }
  // ============ 上图：教师（纵轴 0—31，基线 y=655，比例 18.1 px/单位） ============
  let yt = 655
  let st = 18.1
  let YT(h) = yt - h * st
  let T(p1, p2, h, col, h1: 0, h2: 0) = {
    line(u, ((p1, YT(h)), (p2, YT(h))), color: col, w: 1.5pt)
    line(u, ((p1, YT(h1)), (p1, YT(h))), color: col, w: 1.5pt)
    line(u, ((p2, YT(h2)), (p2, YT(h))), color: col, w: 1.5pt)
  }
  // 纵轴
  line(u, ((72, YT(31)), (72, YT(0))), color: ink, w: 1.5pt)
  for h in (0, 5, 10, 15, 20, 25, 30) {
    line(u, ((72, YT(h)), (80, YT(h))), color: ink, w: 1.2pt)
    txt(u, 64, YT(h), str(h), size: 9.75pt, anchor: "east")
  }
  txt(u, 320, 36, [教师], size: 11pt)
  txt(u, 330, 690, [项目], size: 10.38pt)

  // 粉色簇（左侧 5 个项目）
  T(104, 128, 4, pink); T(176, 200, 4, pink); T(153, 188, 7, pink, h2: 4); T(116, 170, 11, pink, h1: 4, h2: 7)
  // 绿色簇
  T(255, 282, 3.5, grn); T(334, 359, 3.5, grn); T(308, 346, 6.7, grn, h2: 3.5); T(268, 327, 12.2, grn, h1: 3.5, h2: 6.7)
  // 蓝色簇
  T(412, 439, 5.5, blu); T(519, 569, 3.5, blu); T(494, 544, 9.7, blu, h2: 3.5); T(426, 519, 14.1, blu, h1: 5.5, h2: 9.7)
  // 绿色与蓝色在 22.8 汇合
  T(327, 426, 22.8, rgb("#1f8f3f"), h1: 12.2, h2: 14.1)
  // 顶层黑色连接（粉色与其余在 31 汇合）
  T(170, 372, 31, ink, h1: 11, h2: 22.8)

  // 上图叶子标签（旋转 90° 竖排）
  let tl = (
    (104, "2_0", pink), (128, "2_1", pink), (153, "2_2", pink), (176, "2_3", pink), (200, "2_4", pink),
    (255, "1_0", grn), (282, "1_1", grn), (308, "1_4", grn), (334, "1_2", grn), (359, "1_3", grn),
    (412, "3_4", blu), (439, "3_5", blu), (494, "3_0", blu), (519, "3_1", blu), (545, "3_2", blu), (569, "3_3", blu),
  )
  for l in tl {
    txt(u, l.at(0), 676, l.at(1), size: 9.12pt, color: l.at(2), rot: -90deg)
  }

  // ============ 下图：学生们（纵轴 0—19，基线 y=1420，比例 34.7 px/单位） ============
  let yb = 1420
  let sb = 34.7
  let YB(h) = yb - h * sb
  let B(p1, p2, h, col, h1: 0, h2: 0) = {
    line(u, ((p1, YB(h)), (p2, YB(h))), color: col, w: 1.5pt)
    line(u, ((p1, YB(h1)), (p1, YB(h))), color: col, w: 1.5pt)
    line(u, ((p2, YB(h2)), (p2, YB(h))), color: col, w: 1.5pt)
  }
  line(u, ((72, YB(19)), (72, YB(0))), color: ink, w: 1.5pt)
  for h in (0, 5, 10, 15, 20) {
    line(u, ((72, YB(h)), (80, YB(h))), color: ink, w: 1.2pt)
    txt(u, 64, YB(h), str(h), size: 9.75pt, anchor: "east")
  }
  txt(u, 320, 742, [学生们], size: 11pt)

  // 粉色簇（左侧 4 人）
  B(85, 112, 3.2, pink); B(140, 168, 3.8, pink); B(99, 154, 7.2, pink, h1: 3.2, h2: 3.8)
  // 橄榄色簇
  B(233, 259, 7.4, olive); B(207, 246, 10.5, olive, h2: 7.4)
  // 粉色 + 橄榄色在 12.6 汇合
  B(126, 226, 12.6, ink, h1: 7.2, h2: 10.5)
  // 蓝绿色簇（3_4-I 单独）
  line(u, ((310, YB(0)), (310, YB(14.8))), color: grn, w: 1.5pt)
  B(404, 436, 2.8, teal)
  B(476, 530, 7.0, teal)
  B(420, 503, 10.0, teal, h1: 2.8, h2: 7.0)
  B(310, 420, 14.8, teal, h2: 10.0)
  // 紫色簇
  B(640, 668, 5.5, purple); B(612, 654, 7.5, purple, h2: 5.5); B(573, 627, 11.2, purple, h2: 7.5)
  // 顶层黑色树：左簇与中簇在 19 汇合，中簇与紫簇在 14.8 汇合
  B(420, 600, 14.8, teal, h1: 14.8, h2: 11.2)
  B(175, 510, 19, ink, h1: 12.6, h2: 14.8)

  // 下图叶子标签（旋转 90° 竖排）
  let bl = (
    (85, "3_1-F", redc), (112, "3_2-F", redc), (140, "1_1-F", redc), (168, "1_2-F", redc),
    (207, "3_0-H", grn), (233, "1_0-H", grn), (259, "2_0-H", grn),
    (310, "3_4-I", rgb("#1f8f3f")),
    (404, "1_4-R", teal), (436, "3_5-R", teal), (476, "1_3-I", teal), (530, "2_2-I", teal),
    (573, "2_1-A", purple), (612, "2_4-I", purple), (640, "2_3-A", purple), (668, "3_3-A", purple),
  )
  for l in bl {
    txt(u, l.at(0), 1442, l.at(1), size: 8.5pt, color: l.at(2), rot: -90deg)
  }
})
