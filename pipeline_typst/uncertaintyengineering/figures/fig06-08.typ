// =====================================================================
// 图 6.8 —— 影响（扰动）因素分类：力/材料/能量场/能源传导及其细分类与实例
// 原图：figures/fig06-08.png（913×439）
// 说明：第一行 4 个大类框，第二行 7 个细分类框，下方为各项实例（保留原文）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 913
#let H = 439
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 分类框：多行居中，按字号换算为像素行距（本图 1pt ≈ 2.15px）
#let box(x0, y0, x1, y1, lines, size: 10pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st(1pt, black))
  let n = lines.len()
  let lh = size / 1pt * 2.4
  let ystart = (y0 + y1) / 2 - (n - 1) * lh / 2
  for (i, s) in lines.enumerate() {
    draw.content(P((x0 + x1) / 2, ystart + i * lh), text(size: size, lang: "zh", region: "cn")[#s], anchor: "center", padding: 0pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 第一行：4 个大类 ============
  box(8, 8, 400, 110, ([力影响、], [附加机械载荷]))
  box(412, 8, 576, 110, ([材料], [影响]))
  box(588, 8, 782, 110, ([能量场], [（辐射）]))
  box(794, 8, 905, 110, ([能源], [传导]))

  // ============ 第二行：7 个细分类 ============
  box(8, 120, 112, 240, ([体积], [力], [场力]))
  box(122, 120, 242, 240, ([表面], [力]))
  box(252, 120, 338, 240, ([机械], [], [接触]))
  box(348, 120, 442, 240, ([物理], [化学]))
  box(452, 120, 550, 240, ([电], [磁], [辐射]))
  box(560, 120, 712, 240, ([声],))
  box(722, 120, 905, 240, ([通过], [系统], [结构]))

  // ============ 下方实例文字（按列，8pt，行距 21px） ============
  // 列 1：体积力场力
  let col1 = ([• 重力], [• 自重], [• 动力学、], [  加速度], [• 磁、], [  电], [  影响], [• 惯性])
  for (i, s) in col1.enumerate() {
    txt(16, 260 + i * 21, s, size: 8pt, anchor: "west")
  }
  // 列 2：表面力
  txt(132, 262, [• 气动力], size: 8pt, anchor: "west")
  txt(132, 286, [• 液压力], size: 8pt, anchor: "west")
  // 列 3：机械接触
  txt(262, 262, [• 接触], size: 8pt, anchor: "west")
  txt(262, 286, [主动], size: 8pt, anchor: "west")
  txt(262, 310, [表面], size: 8pt, anchor: "west")
  // 列 4：物理化学
  let col4 = ([• 污染], [• 腐蚀], [• 粘附], [• 磨粒磨损], [• 自由], [  基], [• 对流])
  for (i, s) in col4.enumerate() {
    txt(350, 260 + i * 21, s, size: 8pt, anchor: "west")
  }
  // 列 5：电磁辐射
  let col5 = ([• 热辐射], [• 微波], [  射频], [  辐射], [  光（紫外）], [  X 射线])
  for (i, s) in col5.enumerate() {
    txt(462, 260 + i * 21, s, size: 8pt, anchor: "west")
  }
  // 列 6：声
  txt(576, 262, [• 振动], size: 8pt, anchor: "west")
  // 列 7：通过系统结构
  let col7 = ([• 温度], [• 电流], [  压力], [  在介质中])
  for (i, s) in col7.enumerate() {
    txt(736, 260 + i * 24, s, size: 8pt, anchor: "west")
  }
})
