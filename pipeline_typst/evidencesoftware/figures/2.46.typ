// 图 2.46 —— 六个三维概念立方体（I—VI）与原文说明
// 原图：figures/2.46.png（1683×802）
// 说明：左列为概念立方体 I、II、III，中列为 IV、V、VI；
// 蓝色边连接 8 个顶点，红点/白点表示正负样例；右侧为原图截入的英文正文。
#import "hug13_kit.typ": *

#fig(1683, 802, wcm: 15.0, (u, P) => {
  let bluec = rgb("#2a35c8")
  let redc = red
  // 画一个立方体：ox,oy 为外接区域左上角；red-set 为涂红顶点编号
  let cube(ox, oy, label, redset) = {
    // 8 个顶点（后左/后右/前右/前左，上下两层）
    let V = (
      (25, 20), (165, 12), (240, 46), (100, 58),
      (25, 175), (165, 185), (240, 150), (100, 165),
    )
    let E = ((0, 1), (1, 2), (2, 3), (3, 0), (4, 5), (5, 6), (6, 7), (7, 4), (0, 4), (1, 5), (2, 6), (3, 7))
    for e in E {
      let a = V.at(e.at(0))
      let b = V.at(e.at(1))
      line(u, ((ox + a.at(0), oy + a.at(1)), (ox + b.at(0), oy + b.at(1))), color: bluec, w: 1.4pt)
    }
    for i in range(8) {
      let v = V.at(i)
      let fillc = if redset.contains(i) { redc } else { white }
      circle(u, ox + v.at(0), oy + v.at(1), 8, fill: fillc, color: bluec, w: 1.4pt)
    }
    txt(u, ox + 88, oy + 115, label, size: 11pt)
  }
  let S = (0, 1, 2, 3, 4, 5, 6, 7)
  // 顶点编号：0 后左上，1 后右上，2 前右上，3 前左上，4 后左下，5 后右下，6 前右下，7 前左下
  cube(18, 10, [I], (0, 1, 2, 4, 5, 6, 7))
  cube(303, 8, [IV], (0, 1, 4, 5, 6, 7))
  cube(18, 265, [II], (0, 1, 3, 6, 7))
  cube(303, 263, [V], (0, 3, 4, 6))
  cube(18, 525, [III], (0, 2, 3, 4, 5, 6, 7))
  cube(303, 523, [VI], (0, 2, 3, 4, 5, 7))

  // 右侧英文正文（原图截入的正文段落，按行还原）
  let lines = (
    "红/绿与三角形/方形的组合：将红色三角形归入类别 A；",
    "将绿色三角形和绿色方形归入另一类别，分类由颜色决定。",
    "表 2.3 列出了各组合与类别 A、B 的相似度。",
    "看第一行：红色三角形与类别 A 的所有成员相似",
    "（均为 1 + s，因为它与类别 A 的另一成员只差一个属性），",
    "而与类别 B 的所有成员……",
  )
  for i in range(lines.len()) {
    txt(u, 735, 18 + i * 48, lines.at(i), size: 8.5pt, anchor: "west", color: ink)
  }
  let lines2 = (
    "若向被试呈现一个属于类别 A 的刺激，",
    "将其归入该类别的概率为：",
    "当概率不优于随机选择时；当 s 为 0 时，",
  )
  for i in range(lines2.len()) {
    txt(u, 735, 395 + i * 50, lines2.at(i), size: 8.5pt, anchor: "west", color: ink)
  }
  // 公式分式 (1+s)/((1+s)+(s+s^2)) -> 1/(1+s)
  txt(u, 1255, 440, $frac(1 + s, (1 + s) + (s + s^2)) -> frac(1, 1 + s) dot$, size: 9.75pt)
  let lines3 = (
    "Feldman^{588} 的一项研究考察了包含四个属性的类别。",
    "在初始训练阶段，被试学习具有给定属性组合的生物，",
    "并观察一系列示例生物，然后必须判断",
    "它们属于已学习的哪个类别。",
  )
  for i in range(lines3.len()) {
    txt(u, 735, 525 + i * 48, lines3.at(i), size: 8.5pt, anchor: "west", color: ink)
  }
})
