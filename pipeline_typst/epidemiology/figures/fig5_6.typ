// 图 5.6 健康社会决定因素的因果网示例
// 深橙框为结构性决定因素（Slavery、Jim Crow、GI bill、Redlining、13th amendment），
// 浅桃色框为社会性/中介因素；实线表示直接作用，虚线表示间接或假设路径。
#import "@preview/cetz:0.5.3"
#set page(width: 16.000cm, height: 10.370cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#cetz.canvas({
  import cetz.draw: *
  let U = 16.0cm / 810
  let P(x, y) = (x * U, -y * U)
  let lw(px) = px * U

  rect(P(0, 0), P(810, 525), fill: white, stroke: none)

  let c-orange = rgb("#dc5428")
  let c-orange-line = rgb("#bf451f")
  let c-peach = rgb("#ead0c4")
  let c-peach-line = rgb("#d9b9ab")
  let c-text = rgb("#1f1f1f")

  // 先画连线（位于方框下方）
  let solid(a, b) = line(P(..a), P(..b), stroke: (paint: rgb("#111111"), thickness: lw(1.5)))
  let dashed(a, b) = line(P(..a), P(..b),
    stroke: (paint: rgb("#111111"), thickness: lw(1.6), dash: (5pt, 4pt)))

  // 虚线路径
  dashed((136, 35), (352, 150))     // Slavery → 母婴死亡率
  dashed((68, 143), (68, 277))      // Slavery → Jim Crow
  dashed((137, 312), (352, 150))    // Jim Crow → 母婴死亡率
  dashed((137, 337), (179, 337))    // Jim Crow → 监禁率
  dashed((295, 382), (338, 410))    // 监禁率 → 第 13 修正案
  dashed((672, 112), (452, 190))    // GI bill → 母婴死亡率
  dashed((740, 133), (740, 279))    // GI bill → Redlining
  dashed((609, 337), (672, 337))    // Housing → Redlining
  dashed((630, 245), (672, 285))    // 邻里人口构成 → Redlining
  dashed((455, 384), (520, 350))    // 第 13 修正案 → Housing 方向
  dashed((300, 292), (352, 150))    // 监禁率 → 母婴死亡率（替代路径）

  // 实线路径
  solid((280, 107), (355, 155))     // 食物保障 → 母婴死亡率
  solid((405, 107), (405, 144))     // 教育 → 母婴死亡率
  solid((452, 62), (508, 62))       // 教育 → 收入
  solid((370, 107), (303, 292))     // 教育 → 监禁率
  solid((535, 107), (448, 164))     // 收入 → 母婴死亡率
  solid((217, 197), (353, 197))     // Safety → 母婴死亡率
  solid((140, 245), (137, 285))     // Safety ↔ Jim Crow
  solid((353, 240), (300, 285))     // 母婴死亡率 → 监禁率
  solid((405, 263), (405, 280))     // 母婴死亡率 → 就医可及性
  solid((450, 245), (523, 285))     // 母婴死亡率 → 住房
  solid((447, 197), (575, 197))     // 母婴死亡率 → 邻里人口构成
  solid((450, 250), (672, 330))     // 母婴死亡率 → Redlining
  solid((625, 245), (672, 286))     // 邻里人口构成 → Redlining

  // 方框绘制辅助
  let box(x0, y0, x1, y1, body, fill, line-col, size: 7.0pt, weight: "bold", text-col: c-text) = {
    rect(P(x0, y0), P(x1, y1), fill: fill, stroke: (paint: line-col, thickness: lw(1.0)))
    content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center",
      text(size: size, weight: weight, fill: text-col, align(center, body)))
  }

  // 深橙结构因素
  box(0, 0, 136, 143, [奴隶制], c-orange, c-orange-line)
  box(0, 277, 137, 407, [吉姆·克劳法], c-orange, c-orange-line)
  box(338, 385, 473, 518, [第 13 #linebreak()修正案], c-orange, c-orange-line, size: 6.8pt)
  box(672, 0, 807, 133, [《退伍军人#linebreak()权利法案》], c-orange, c-orange-line)
  box(672, 279, 807, 408, [红线政策], c-orange, c-orange-line)

  // 浅桃色中介因素
  box(198, 15, 290, 128, [食物保障], c-peach, c-peach-line, size: 6.8pt)
  box(350, 15, 452, 107, [教育], c-peach, c-peach-line)
  box(508, 15, 604, 107, [收入], c-peach, c-peach-line)
  box(125, 146, 217, 245, [安全], c-peach, c-peach-line)
  box(351, 144, 446, 263, [孕产妇/婴儿#linebreak()死亡率上升], c-peach, c-peach-line, size: 6.8pt)
  box(575, 145, 712, 245, [邻里人口#linebreak()构成], c-peach, c-peach-line, size: 6.5pt)
  box(179, 281, 301, 378, [监禁率], c-peach, c-peach-line, size: 6.8pt)
  box(353, 280, 450, 384, [就医可及性], c-peach, c-peach-line, size: 6.8pt)
  box(518, 283, 609, 376, [住房], c-peach, c-peach-line, size: 6.8pt)
})
