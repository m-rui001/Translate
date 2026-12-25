// =====================================================================
// 图 12.2 —— 多国年增长率与“成立以来年数”散点图
// 原图：pipeline_typst/macro/figures/fig12_2.png（1334×823 px）
// 红色方块为国家数据点。密集区（右上）标签分置右侧留白列并加引线，
// 左侧标签向左排布，避免文字与数据点、相邻标签互相叠压。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1400
#set page(width: W * 1cm, height: 823 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(220, 30, 30)
#let lead = rgb(120, 120, 120)

// (点 x, 点 y, 标签, 标签 x, 标签 y, 锚点, 是否引线)
#let pts = (
  (195, 225, "乌拉圭", 208, 225, "west", false),
  (372, 150, "捷克斯洛伐克", 390, 150, "west", false),
  (350, 204, "匈牙利", 368, 205, "west", false),
  (526, 190, "以色列", 546, 189, "west", false),
  (877, 122, "瑞典", 764, 125, "west", false),
  (897, 123, "美国", 914, 123, "west", false),
  (875, 175, "瑞士", 1150, 150, "west", true),
  (895, 181, "加拿大", 1150, 188, "west", true),
  (821, 198, "挪威", 730, 188, "east", true),
  (873, 199, "智利", 1150, 226, "west", true),
  (739, 232, "墨西哥", 727, 224, "east", true),
  (795, 243, "芬兰", 783, 260, "east", true),
  (842, 242, "丹麦", 1150, 302, "west", true),
  (892, 233, "英国", 1150, 264, "west", true),
  (890, 262, "德国", 1150, 340, "west", true),
  (747, 275, "爱尔兰", 735, 296, "east", true),
  (888, 274, "荷兰", 1150, 416, "west", true),
  (795, 272, "澳大利亚", 718, 332, "east", true),
  (835, 270, "奥地利", 1150, 378, "west", true),
  (896, 307, "法国", 884, 310, "east", true),
  (812, 342, "意大利", 830, 348, "west", true),
  (493, 365, "巴西", 481, 366, "east", true),
  (773, 364, "新西兰", 761, 372, "east", true),
  (792, 387, "葡萄牙", 810, 406, "west", true),
  (892, 366, "比利时", 910, 368, "west", false),
  (893, 407, "日本", 946, 409, "west", true),
  (494, 451, "巴基斯坦", 514, 452, "west", false),
  (634, 444, "南非", 654, 438, "west", false),
  (713, 472, "委内瑞拉", 738, 476, "west", false),
  (891, 455, "西班牙", 916, 457, "west", false),
  (709, 482, "印度", 714, 514, "west", true),
  (273, 511, "埃及", 295, 513, "west", false),
  (327, 573, "波兰", 348, 574, "west", false),
  (537, 555, "菲律宾", 560, 557, "west", false),
  (728, 587, "哥伦比亚", 752, 589, "west", false),
  (526, 614, "阿根廷", 549, 616, "west", false),
  (691, 619, "秘鲁", 716, 624, "west", false),
  (251, 652, "希腊", 272, 655, "west", false),
)

#context canvas({
  draw.rect(P(0, 0), P(1400, 823), fill: white, stroke: none)

  // 网格线（y 整数刻度）
  for i in range(-6, 7) {
    let y = 360 - i * 54.6
    draw.line(P(125, y), P(1135, y), stroke: 0.4pt + rgb(170, 170, 170))
  }
  // 边框
  draw.rect(P(125, 30), P(1135, 685), stroke: 0.7pt)
  // 零线加粗
  draw.line(P(125, 360), P(1135, 360), stroke: 0.8pt)

  // y 轴刻度与标签
  for i in range(-6, 7) {
    let y = 360 - i * 54.6
    draw.line(P(125, y), P(117, y), stroke: 0.7pt)
    draw.content(P(108, y), text(size: 10pt)[#i], anchor: "east")
  }
  draw.content(P(45, 355), rotate(-90deg, reflow: true, text(size: 11pt, weight: "bold")[年化百分比]), anchor: "center")

  // x 轴刻度与标签
  for i in range(0, 11) {
    let x = 125 + i * 101
    draw.line(P(x, 685), P(x, 693), stroke: 0.7pt)
    if calc.even(i) { draw.content(P(x, 700), text(size: 10pt)[#(i * 10)], anchor: "north") }
  }
  draw.content(P(630, 756), text(size: 11pt, weight: "bold")[成立以来的年数], anchor: "center")

  // 引线（先画，位于文字/方块下层）
  for (x, y, lab, lx, ly, anchor, has-lead) in pts {
    if has-lead {
      let ex = if anchor == "west" { lx - 4 } else { lx + 4 }
      let ey = ly
      let dx = ex - x
      let dy = ey - y
      let len = calc.sqrt(dx * dx + dy * dy)
      if len > 10 {
        let sx = x + dx / len * 7
        let sy = y + dy / len * 7
        draw.line(P(sx, sy), P(ex, ey), stroke: 0.4pt + lead)
      }
    }
  }

  // 散点与标签
  for (x, y, lab, lx, ly, anchor, has-lead) in pts {
    draw.rect(P(x - 5, y - 5), P(x + 5, y + 5), fill: red, stroke: none)
    draw.content(P(lx, ly), text(size: 9pt)[#lab], anchor: anchor)
  }
})
