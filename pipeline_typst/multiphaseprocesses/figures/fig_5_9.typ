// =====================================================================
// 图 5.9 —— 动力学模型速率方程（27）–（33）（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_9.png（1062×613 px）
//
// 画面为文献/论文页面截图的重排版本：
//   * 淡米色纸面，右侧与下方带投影；纸面右缘裁切了过长的公式（29）（31）；
//   * 自上而下依次排印 7 个方程，编号 (27)…(33) 位于左侧页边；
//   * 解析器在公式上叠加了中文提示“表面活性剂”（对应 n^Surfactant 指数）
//     与“1经验值”（对应经验常数 K^LM 项），本图按原位置复现。
// 方程主体使用 Typst 数学排版，字体取 Cambria Math 以贴近原印刷体。
// 页面按原图像素比例（1062:613）设置，宽 21 cm；坐标经 P(x,y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：按原图 1062:613 比例，宽 21 cm
#let u = 21 / 1062
#set page(width: 21cm, height: 613 * u * 1cm, margin: 0pt, background: rect(width: 100%, height: 100%, fill: white))
#set text(font: ("Noto Sans SC", "Cambria Math"), size: 10pt, lang: "zh", region: "cn")
#show math.equation: set text(font: "Cambria Math")

#let P(x, y) = (x * u, -y * u)

// 颜色（取自原图）：纸面米白、投影灰阶、正文墨色
#let c-paper = rgb("#F5F3EF")
#let c-ink   = rgb("#141414")
#let c-num   = rgb("#1A1A1A")
#let c-edge  = rgb("#D8D6D0")

// 方程排版辅助：在 (x,y) 处左对齐放置数学式
#let eq(x, y, body, size: 9.6pt) = {
  draw.content(P(x, y), box(inset: 0pt, text(size: size, fill: c-ink, body)), anchor: "west")
}
// 方程编号
#let eqno(x, y, body) = {
  draw.content(P(x, y), box(inset: 0pt, text(size: 11pt, fill: c-num, body)), anchor: "east")
}
// 中文叠加注释（解析器提示）
#let note(x, y, body) = {
  draw.content(P(x, y), box(inset: 1pt, fill: c-paper, text(size: 9.5pt, fill: c-ink, body)))
}

#canvas({
  // 铺满整页的白色矩形，固定画布边界
  draw.rect(P(0, 0), P(1062, 613), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 1. 纸面、右/下投影
  // -------------------------------------------------------------------
  // 纸面下方的柔和投影（由深到浅的细条带近似高斯阴影）
  draw.rect(P(66, 520), P(1016, 524), fill: rgb("#D9D7D3"), stroke: none)
  draw.rect(P(58, 524), P(1024, 530), fill: rgb("#D0CEC9"), stroke: none)
  draw.rect(P(50, 530), P(1030, 537), fill: rgb("#DDDBD6"), stroke: none)
  draw.rect(P(44, 537), P(1034, 546), fill: rgb("#EAE8E4"), stroke: none)
  draw.rect(P(40, 546), P(1036, 558), fill: rgb("#F4F2EE"), stroke: none)
  // 纸面右侧的投影
  draw.rect(P(1005, 32), P(1012, 520), fill: rgb("#D8D6D1"), stroke: none)
  draw.rect(P(1012, 34), P(1018, 524), fill: rgb("#E6E4E0"), stroke: none)
  draw.rect(P(1018, 36), P(1024, 528), fill: rgb("#F2F0EC"), stroke: none)
  // 纸面本体 + 细边框
  draw.rect(P(40, 30), P(1005, 522), fill: c-paper, stroke: stroke(paint: c-edge, thickness: 0.8pt))

  // -------------------------------------------------------------------
  // 2. 方程 (27) —— 反应 r=1：吸附/抑制项 + 表面活性剂指数 + 经验常数
  // -------------------------------------------------------------------
  eqno(85, 75, [(27)])
  eq(96, 75, $ r_(r=1,f e,c p) dot (1 + K_(r=1,e=1) dot c_(u=9,i=1,f e,c p) + K_(r=1,e=2) dot c_(u=9,i=2,f e,c p)) = (n_(i=12,u=9,f e,c p)) / (A_(u=9) dot L_(u=9,f e,c p)) ^(n^"Surfactant") dot (1 + k_(r=1)^"LM" / (K^"LM" - (n_(i=11,u=9,f e,c p)) / (n_(i=10,u=9,f e,c p)))) $)

  // -------------------------------------------------------------------
  // 3. 方程 (28) —— 反应 r=2：幂函数动力学 + Arrhenius 温度修正
  // -------------------------------------------------------------------
  eqno(85, 141, [(28)])
  eq(96, 141, $ r_(r=2,f e,c p) = (n_(i=12,u=9,f e,c p)) / (A_(u=9) dot L_(u=9,f e,c p)) dot psi_("cat",f e,c p) dot k_(r=2)^"ref" dot "exp"(- E_(r=2) / R (1 / T_(u=9,f e) - 1 / T^"ref")) dot c_(u=9,i=2,f e,c p) dot c_(u=9,i=6,f e,c p) $)

  // -------------------------------------------------------------------
  // 4. 方程 (29) —— 反应 r=3：三项竞争吸附，右端被页面右缘裁切
  // -------------------------------------------------------------------
  eqno(85, 206, [(29)])
  eq(96, 206, $ r_(r=3,f e,c p) dot (1 + K_(r=3,e=1) dot c_(u=9,i=1,f e,c p) + K_(r=3,e=2) dot c_(u=9,i=4,f e,c p) + K_(r=3,e=3) dot c_(u=9,i=6,f e,c p)) = (n_(i=12,u=9,f e,c p)) / (A_(u=9) dot L_(u=9,f e,c p))^(n^"Surfactant") dot psi_("cat",f e,c p) dot k_(r=3)^"ref" $, size: 9.0pt)

  // -------------------------------------------------------------------
  // 5. 方程 (30) —— 反应 r=4：加氢甲酰化（Hyfo）S 形抑制因子
  // -------------------------------------------------------------------
  eqno(85, 280, [(30)])
  eq(96, 280, $ "Fr=4,fecp" pi (n_(i=12,u=9,f e,c p)) / (A_(u=9) dot L_(u=9,f e,c p)) dot (1 + k_("Hyfo")^"LM" / (1 + "exp"(- (K^"LM" - n_(i=11,u=9,f e,c p) / n_(i=10,u=9,f e,c p)) dot P_("Hyfo")^"rig"))) dot psi_("cat",f e,c p) dot k_(r=4)^"ref" dot "exp"(- E_(r=4) / R (1 / T_(u=9,f e) - 1 / T^"ref")) dot c_i $, size: 9.1pt)

  // -------------------------------------------------------------------
  // 6. 方程 (31) —— 反应 r=5：三项竞争吸附，右端同样被裁切
  // -------------------------------------------------------------------
  eqno(85, 345, [(31)])
  eq(96, 345, $ r_(r=5,f e,c p) dot (1 + K_(r=5,e=1) dot c_(u=9,i=1,f e,c p) + K_(r=5,e=2) dot c_(u=9,i=5,f e,c p) + K_(r=5,e=3) dot c_(u=9,i=6,f e,c p)) = (n_(i=12,u=9,f e,c p)) / (A_(u=9) dot L_(u=9,f e,c p))^(n^"Surfactant") dot (1 + 1 / (1 + "exp"(- (K^"LM" - n_(i=11,u=9,f e,c p) / n_(i=10,u=9,f e,c p)) dot P_("Hyfo")^"rig"))) $, size: 9.0pt)

  // -------------------------------------------------------------------
  // 7. 方程 (32) —— 反应 r=6：与 (30) 同型的抑制因子与 Arrhenius 项
  // -------------------------------------------------------------------
  eqno(85, 409, [(32)])
  eq(96, 409, $ r_(r=6,f e,c p) = (n_(i=12,u=9,f e,c p)) / (A_(u=9) dot L_(u=9,f e,c p)) dot (1 + k_("Hyfo")^"LM" / ((K^"LM" - n_(i=11,u=9,f e,c p) / n_(i=10,u=9,f e,c p)) dot P_("Hyfo")^"rig")) dot psi_("cat",f e,c p) dot k_(r=6)^"ref" dot "exp"(- E_(r=6) / R (1 / T_(u=9,f e) - 1 / T^"ref")) dot c_i $)

  // -------------------------------------------------------------------
  // 8. 方程 (33) —— 组分 i=7 的相平衡/摩尔分数关系
  // -------------------------------------------------------------------
  eqno(85, 486, [(33)])
  eq(96, 486, $ c_(u=9,i=7,f e,c p) dot A_(u=9) dot L_(u=9,f e,c p) = (n_(u=9,f e,c p)^(L) dot x_(i=7,f e,c p)) / (1 - x_(i=7,f e,c p)) $, size: 10pt)

  // -------------------------------------------------------------------
  // 9. 页面右缘裁切：用过长的公式被纸边截断（(29)、(31) 右侧）
  // -------------------------------------------------------------------
  draw.rect(P(1005, 30), P(1006.5, 522), fill: c-paper, stroke: none)
  draw.rect(P(1006, 30), P(1012, 522), fill: rgb("#D8D6D1"), stroke: none)
  draw.rect(P(1012, 30), P(1018, 522), fill: rgb("#E6E4E0"), stroke: none)

  // -------------------------------------------------------------------
  // 10. 叠加的中文提示（解析器标注）
  // -------------------------------------------------------------------
  note(889, 116, [1经验值])
  note(332, 112, [表面活性剂])
  note(340, 246, [表面活性剂])
  note(330, 371, [表面活性剂])
  note(585, 461, [1经验值])

  // -------------------------------------------------------------------
  // 11. 纸面右缘裁切：覆盖纸外区域，把 (29)(31) 溢出纸边的部分真正裁掉
  // -------------------------------------------------------------------
  draw.rect(P(1005, 0), P(1062, 522), fill: white, stroke: none)
  draw.rect(P(1005, 30), P(1012, 522), fill: rgb("#D8D6D1"), stroke: none)
  draw.rect(P(1012, 30), P(1018, 522), fill: rgb("#E6E4E0"), stroke: none)
  draw.rect(P(1018, 30), P(1024, 522), fill: rgb("#F2F0EC"), stroke: none)
  // 纸面右缘细边框
  draw.line(P(1005, 30), P(1005, 522), stroke: stroke(paint: c-edge, thickness: 0.8pt))
})
