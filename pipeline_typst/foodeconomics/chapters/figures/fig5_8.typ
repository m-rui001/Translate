// 图 5.8 出口作物的“销售秩序”限制与垄断定价
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 498
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let g8 = rgb("#8f8f8f")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(20, 8, [食品体系中一种重要的政策型垄断是 \ 对谁能销售什么的“营销令”限制], size: fs(24), fill: soft, anchor: "north-west")
  txt(42, 116, [美国联邦营销令用于设定产品标准、 \ 收取资助广告的费用，也被用于限制销售。], size: fs(21), anchor: "north-west")
  txt(20, 198, [美国葡萄干营销令提供了 \ 一个特别有趣且重要的例子：], size: fs(21), fill: soft, anchor: "north-west")
  txt(48, 282, [1937 – Agricultural marketing orders authorized by Congress \ 1949 – Raisin growers and the USDA create marketing order 989 \ 1986 – California Raisin ads introduce animated cartoon figures \ 2002 – Raisin farmer Marvin Horne violates the marketing order, \ selling more than allowed \ 2015 – Supreme Court rules that USDA cannot enforce the order \ 2018 – Marketing order 989 amended to focus on quality \ regulation, without quantity restriction], size: fs(20), fill: soft, anchor: "north-west")

  // ---- 右图 ----
  txt(590, 10, [国内营销令下可出口作物的 \ 垄断定价], size: fs(24), anchor: "north-west")
  txt(785, 165, [P#sub[m]], size: fs(20))
  txt(790, 195, [P#sub[t]], size: fs(20))
  ln((825, 120), (825, 330), col: ink, t: 3pt)
  ln((825, 330), (1000, 330), col: ink, t: 3pt)
  ln((825, 120), (975, 270), col: gray, t: 3.2pt)                         // D
  ln((825, 320), (1000, 178), col: ink, t: 4.0pt)                         // S
  ln((825, 125), (975, 188), col: soft, t: 3.0pt, dash: (9pt, 6pt))        // 进口/出口相关线
  ln((825, 120), (872, 295), col: soft, t: 2.4pt, dash: (2pt, 4pt))
  ln((815, 172), (875, 172), col: ink, t: 2.4pt, dash: (2pt, 4pt))
  ln((805, 208), (940, 208), col: ink, t: 2.4pt, dash: (2pt, 4pt))
  ln((875, 172), (875, 330), col: ink, t: 2.4pt, dash: (2pt, 4pt))
  ln((940, 208), (940, 330), col: ink, t: 2.8pt)
  circle(875, 168, 10, fill: none, stroke: (paint: soft, thickness: 3pt))
  dot(938, 208, r: 11, fill: ink)
  txt(868, 350, [Q#sub[m]], size: fs(20))
  txt(922, 350, [Q#sub[生产]], size: fs(20))
  txt(958, 270, [D], size: fs(21))
  txt(992, 178, [S], size: fs(21))
  txt(690, 350, [From 1949 to 2015, the U.S. raisin marketing order \ created a monopoly on sales within the country, \ using an elected committee to calculate Q#sub[m] and \ reserve any additional raisins for export at P#sub[t], with a \ ban on re-imports or other U.S. sales so above Q#sub[m] \ so that farmers could sell at P#sub[m].], size: fs(19), fill: soft, anchor: "north-west")
})
