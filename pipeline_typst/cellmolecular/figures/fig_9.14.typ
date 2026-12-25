// =====================================================================
// 图 9.14 -- 端粒酶:核糖核蛋白(RNP)补足染色体末端
// 原图:figures/fig_9.14.jpeg(1269×905)
// 端粒酶携带自身 RNA 模板,延伸模板链 3' 末端;下方 6 条列出机制步骤。
// 饵色块 = 端粒酶蛋白/RNA 复合体,粉色为已合成的端粒重复 DNA 链。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1269
#let H = 905
#let U = 0.03 * 1cm
#let P(x, y) = (x * U, -y * U)
#let beige = rgb("#f7f5c8")
#let grayb = rgb("#999999")
#let mag = rgb("#e040e0")
#let org = rgb("#f0a020")

#canvas({
  draw.rect((0, 0), (W * U, -H * U), fill: white, stroke: none)

  // 标题
  draw.content(P(20, 40), anchor: "west", text(size: 25.11pt, weight: "bold")[
    Telomerase: a ribonucleoprotein (RNP)
  ])

  // 顶部标签 telomerase
  draw.content(P(940, 115), text(size: 18.56pt, weight: "bold")[端粒酶])

  // 端粒酶阴影(灰色)
  draw.rect(P(782, 182), (300 * U, -150 * U), radius: 22pt, fill: rgb("#bdbdbd"), stroke: none)
  // 主体米色蛋白块
  draw.rect(P(760, 162), (310 * U, -162 * U), radius: 24pt, fill: beige, stroke: (paint: black, thickness: 2pt))
  // 左侧小突出(含 RNA 模板 UCUA)
  draw.rect(P(780, 160), (46 * U, -110 * U), radius: 8pt, fill: beige, stroke: (paint: black, thickness: 2pt))
  draw.content(P(794, 180), rotate(90deg, text(size: 9.83pt, weight: "bold")[UCUA]))
  // 右侧小突出(含 CUUAC)
  draw.rect(P(1040, 165), (46 * U, -105 * U), radius: 8pt, fill: beige, stroke: (paint: black, thickness: 2pt))
  draw.content(P(1052, 180), rotate(90deg, text(size: 9.28pt, weight: "bold")[CUUAC]))
  // 底部凹口与碱基序列 AAACCCCAA
  draw.content(P(895, 305), text(size: 10.37pt, weight: "bold")[AAA CCC CAA])

  // 上链:粉色(已延伸端粒重复序列)与右侧黑色模板
  draw.line(P(45, 277), P(795, 277), stroke: (paint: mag, thickness: 7pt))
  draw.line(P(795, 277), P(1155, 277), stroke: (paint: black, thickness: 4pt))
  draw.content(P(520, 250), anchor: "west", text(size: 11.46pt, weight: "bold")[CAACCCCAACCC])

  // 下链:黑色模板链 + 3' 端序列(后半橙色)
  draw.line(P(45, 337), P(505, 337), stroke: (paint: black, thickness: 8pt))
  draw.content(P(510, 335), anchor: "west", text(size: 11.46pt, weight: "bold")[CTTGGGGTTGGGGTT])
  draw.content(P(760, 335), anchor: "west", text(size: 11.46pt, weight: "bold", fill: org)[GGGGTTGGGGTTG -3']) 

  // 编号步骤列表
  let item(y, text-body) = draw.content(P(28, y), anchor: "west", text(size: 18.56pt, weight: "bold")[#text-body])
  item(412, [1.  引物去除（DNA聚合酶I）])
  item(468, [2.  端粒酶的结合])
  item(525, [3.  端粒酶对模板链的延伸：合成])
  draw.content(P(108, 578), anchor: "west", text(size: 18.56pt, weight: "bold", fill: org)[端粒重复序列的])
  item(634, [4.  端粒酶向右移动])
  item(690, [5.  more extension of (#emph[3'端]) template strand by])
  draw.content(P(108, 742), anchor: "west", text(size: 18.56pt, weight: "bold")[端粒酶])
  item(797, [6. “额外”冈崎片段的引物合成和连接])
  draw.content(P(108, 850), anchor: "west", text(size: 18.56pt, weight: "bold")[来自延伸模板链的片段……])
})
