// 图 3.11 需求与供给的价格弹性：斜率、支出与弹性分类
// 原图比例按 1150×635 量取；左右两幅小图加右侧文字。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1150
#let H = 635
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题与说明 ----
  txt(18, 14, [价格弹性是价格每变动 1% 时数量变动的百分比], size: fs(24), anchor: "north-west")
  txt(38, 70, [各曲线的斜率是纵向变化/横向变化，其计量单位较易混淆：斜率 = ΔP / ΔQ], size: fs(21), fill: soft, anchor: "north-west")
  txt(38, 100, [弹性以百分比表示，因此单位相消以便比较：ε = %ΔQ / %ΔP], size: fs(21), anchor: "north-west")
  txt(38, 122, [需求斜率 \<0、供给斜率 \>0，因此按绝对值 |ε| 划分弹性], size: fs(21), fill: soft, anchor: "north-west")

  // ============ 左：三种弹性的需求曲线 ============
  txt(100, 182, [不同弹性的 \ 需求曲线], size: fs(21), fill: soft, anchor: "north-west")
  txt(65, 246, [价格 \ (\$/kg)], size: fs(21), anchor: "north-west")
  ln((140, 270), (140, 525), col: ink, t: 2.8pt)
  ln((140, 525), (330, 525), col: ink, t: 2.8pt)
  txt(245, 542, [数量 \ （kg/年）], size: fs(21), anchor: "north-west")
  ln((175, 270), (265, 375), col: soft, t: 3.0pt)                       // 陡峭（缺乏弹性）
  ln((160, 285), (280, 355), col: ink, t: 3.0pt)                        // 中等（单位弹性）
  ln((165, 305), (285, 328), col: ink, t: 3.0pt, dash: (7pt, 5pt))       // 平缓（富有弹性）
  dot(218, 315, r: 10, fill: ink)
  txt(182, 254, [D], size: fs(21))
  txt(148, 266, [D'], size: fs(21))
  txt(146, 300, [D''], size: fs(21))

  // ============ 中：三种弹性的供给曲线 ============
  txt(345, 182, [不同弹性的 \ 供给曲线], size: fs(21), fill: soft, anchor: "north-west")
  txt(300, 246, [价格 \ (\$/kg)], size: fs(21), anchor: "north-west")
  ln((365, 270), (365, 525), col: ink, t: 2.8pt)
  ln((365, 525), (560, 525), col: ink, t: 2.8pt)
  txt(475, 542, [数量 \ （kg/年）], size: fs(21), anchor: "north-west")
  ln((415, 375), (462, 270), col: soft, t: 3.0pt)
  ln((420, 350), (492, 265), col: ink, t: 3.0pt)
  ln((405, 340), (495, 305), col: ink, t: 3.0pt, dash: (7pt, 5pt))
  dot(438, 315, r: 10, fill: ink)
  txt(446, 254, [S], size: fs(21))
  txt(458, 272, [S'], size: fs(21))
  txt(490, 288, [S''], size: fs(21))

  // ============ 右侧：弹性分类说明 ============
  txt(565, 182, [价格弹性揭示某物品的 \ 人群支出如何随价格变化：], size: fs(21), weight: "bold", anchor: "north-west")
  txt(595, 232, [若曲线垂直，行为为“完全无弹性”： \ |ε| = 0，支出与价格成比例变化], size: fs(21), fill: soft, anchor: "north-west")
  txt(595, 292, [若曲线陡峭，行为为“缺乏弹性”： \ |ε| > 0 且 |ε|\<1，总支出随价格上升], size: fs(21), fill: soft, anchor: "north-west")
  txt(595, 356, [若曲线平缓，行为为“富有弹性”： \ |ε| > 1，价格上升时总支出下降], size: fs(21), fill: soft, anchor: "north-west")
  txt(595, 416, [某些情况下行为为“单位无弹性”： \ |ε| = 1，总支出保持不变], size: fs(21), fill: soft, anchor: "north-west")
  txt(595, 486, [若曲线水平，行为为“完全弹性” \ |ε| = ∞，价格固定，支出可为 0 到 ∞], size: fs(21), fill: soft, anchor: "north-west")
})
