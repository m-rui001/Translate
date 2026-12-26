// 图 19.12 细胞融合实验：S 期因子诱导 G1 期细胞进入 S 期
#import "_kit.typ": *

#let mem = rgb(60, 120, 190)
#let yel = rgb(255, 240, 0)
#let cyan = rgb(0, 225, 225)
#let red = rgb(230, 20, 20)

// 三次贝塞尔采样为折线点（像素坐标）
#let cubic_pts(p0, p1, p2, p3, n: 18) = {
  let out = ()
  for k in range(n + 1) {
    let t = k / n
    let a = (1 - t) * (1 - t) * (1 - t)
    let b = 3 * (1 - t) * (1 - t) * t
    let c = 3 * (1 - t) * t * t
    let d = t * t * t
    out.push((
      a * p0.at(0) + b * p1.at(0) + c * p2.at(0) + d * p3.at(0),
      a * p0.at(1) + b * p1.at(1) + c * p2.at(1) + d * p3.at(1),
    ))
  }
  out
}

// 细胞质：蓝色细胞膜 + 灰色颗粒纹理（黄金角螺旋分布，确定性）
#let cyto(P, cx, cy, r) = {
  circ(P(cx, cy), r, fill: rgb(224, 224, 224), stroke: (paint: mem, thickness: 1.8pt))
  for k in range(120) {
    let a = (k * 137.5) * 1deg
    let rr = calc.sqrt((k + 0.5) / 120) * r * 0.88
    circ(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)), 1.0, fill: rgb(185, 185, 185))
  }
}

// 细胞核；grain 为真时画黑色放射自显影银粒
#let nuc(P, nx, ny, nr, col, grain: false) = {
  circ(P(nx, ny), nr, fill: col, stroke: (paint: mem, thickness: 1.6pt))
  if grain {
    for k in range(11) {
      let a = (k * 137.5 + 20) * 1deg
      let rr = calc.sqrt((k + 0.4) / 11) * nr * 0.62
      circ(P(nx + rr * calc.cos(a), ny + rr * calc.sin(a)), 2.6, fill: rgb(20, 20, 20))
    }
  }
}

#fig(954, 618, (u, P) => {
  // 标题（两行）
  txt(P(477, 30), "细胞融合实验揭示细胞周期", size: 12pt, weight: "bold")
  txt(P(477, 70), "其他阶段的调控", size: 12pt, weight: "bold")

  // 左侧：G1 期细胞与 S 期细胞
  cyto(P, 171, 238, 58)
  nuc(P, 171, 238, 24, yel)
  cyto(P, 171, 398, 68)
  nuc(P, 171, 398, 25, cyan)
  txt(P(88, 240), "G₁", size: 11pt, weight: "bold")
  txt(P(68, 398), "S", size: 11.5pt, weight: "bold")

  // 融合：两条曲线汇合成箭头指向融合细胞
  let fu1 = cubic_pts((226, 255), (260, 272), (290, 292), (312, 300))
  let fu2 = cubic_pts((228, 358), (262, 332), (288, 312), (312, 300))
  poly(fu1.map(q => P(q.at(0), q.at(1))), lw: 1.8pt, color: black)
  poly(fu2.map(q => P(q.at(0), q.at(1))), lw: 1.8pt, color: black)
  arrow(P(308, 300), P(388, 300), lw: 1.8pt, color: black, head: 12)
  txt(P(322, 264), "融合", size: 10pt, weight: "bold")

  // 中间：融合后的双核细胞（上黄核、下青核）
  cyto(P, 438, 368, 64)
  nuc(P, 438, 370, 24, cyan)
  cyto(P, 438, 256, 50)
  nuc(P, 438, 252, 22, yel)

  // 箭头：³H-T 脉冲标记并追踪一段时间
  arrow(P(492, 300), P(662, 300), lw: 1.8pt, color: black, head: 12)
  txt(P(575, 270), "³H-T", size: 10pt, weight: "bold", fill: red)
  txt(P(575, 332), "时间", size: 9.8pt, weight: "bold")

  // 右上说明
  txt(P(820, 142), "将细胞铺展，", size: 9.6pt, weight: "bold")
  txt(P(820, 172), "制备放射自显影图", size: 9.6pt, weight: "bold")

  // 右侧：大细胞，两个核都掺入 ³H-T（黑色银粒）
  cyto(P, 782, 318, 112)
  nuc(P, 748, 282, 27, yel, grain: true)
  nuc(P, 797, 354, 26, cyan, grain: true)

  // 右下说明
  txt(P(775, 448), "两个细胞核", size: 9.8pt, weight: "bold")
  txt(P(775, 480), "都进行复制", size: 9.8pt, weight: "bold")

  // 底部结论
  txt(P(477, 535), "结论：S 期的“因子”诱导 G₁ 期细胞复制", size: 11pt, weight: "bold")
  txt(P(477, 574), "（即开始 S 期）。", size: 11pt, weight: "bold")
})
