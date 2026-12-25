// 原图 p201_x680.jpeg：群体意识工具 “My Team” 界面（显示协作词数）
#set page(width: 8cm, height: 8 * 725 / 296 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 6.6pt, fill: luma(35))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 296
#let H = 725
#let u = 8 / W
#let P(x, y) = (x * u, -y * u)
#let navy = rgb("#1c2b4a")
#let panel = rgb("#f1f1f1")

// 信封与对话气泡小图标
#let mail(x, y) = {
  draw.rect(P(x - 6, y - 4), P(x + 6, y + 4), fill: navy, stroke: none)
  draw.line(P(x - 6, y - 4), P(x, y + 1), P(x + 6, y - 4), stroke: 0.7pt + white)
}
#let chat(x, y) = {
  draw.circle(P(x, y), radius: 5 * u, fill: navy, stroke: none)
  draw.line(P(x - 3, y + 4), P(x - 5, y + 7), P(x - 1, y + 4), close: true, fill: navy, stroke: none)
}

#let check(x, y) = draw.line(P(x - 5, y), P(x - 1, y + 4), P(x + 6, y - 5), stroke: 1.5pt + navy)
#let cross(x, y) = {
  draw.line(P(x - 4, y - 4), P(x + 4, y + 4), stroke: 1.2pt + luma(110))
  draw.line(P(x - 4, y + 4), P(x + 4, y - 4), stroke: 1.2pt + luma(110))
}

#let row(id, name, online, y) = {
  draw.content(P(22, y), text(size: 6.8pt, fill: luma(45), id), anchor: "west")
  draw.content(P(46, y), text(size: 6.8pt, fill: luma(45), name), anchor: "west")
  if online { check(167, y) } else { cross(167, y) }
  mail(211, y)
  chat(245, y)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部红色时间条与左侧深色边
  draw.rect(P(0, 0), P(W, 3), fill: rgb("#d9534f"), stroke: none)
  draw.rect(P(0, 3), P(3, 240), fill: rgb("#26364f"), stroke: none)
  draw.rect(P(3, 3), P(W, 240), fill: panel, stroke: none)

  draw.content(P(20, 40), text(size: 10pt, weight: "bold", fill: luma(30), "我的团队"), anchor: "west")
  draw.line(P(248, 37), P(256, 44), P(264, 37), stroke: 1.4pt + navy)

  // 表头
  draw.content(P(22, 82), text(size: 6.6pt, weight: "bold", fill: luma(25), "编号"), anchor: "west")
  draw.content(P(46, 82), text(size: 6.6pt, weight: "bold", fill: luma(25), "姓名"), anchor: "west")
  draw.content(P(145, 82), text(size: 6.6pt, weight: "bold", fill: luma(25), "在线"), anchor: "west")
  draw.content(P(199, 82), text(size: 6.6pt, weight: "bold", fill: luma(25), "联系"), anchor: "west")

  row("1.", "Dennis Adeko", false, 106)
  row("2.", "Martina Conrad", false, 127)
  row("3.", "Theresa Lampre...", true, 148)
  row("4.", "Tim Sievers", false, 169)
  row("5.", "Verena Münster", true, 190)
  // 第三行加粗
  draw.content(P(46, 148), text(size: 6.8pt, weight: "bold", fill: luma(30), "Theresa Lampre..."), anchor: "west")

  // 联系全组
  draw.circle(P(24, 218), radius: 3.2 * u, fill: navy, stroke: none)
  draw.circle(P(18, 222), radius: 3 * u, fill: navy, stroke: none)
  draw.circle(P(30, 222), radius: 3 * u, fill: navy, stroke: none)
  draw.content(P(40, 219), text(size: 7pt, fill: luma(35), "联系团队"), anchor: "west")
  mail(211, 218)

  // 分隔条
  draw.rect(P(3, 240), P(W, 258), fill: white, stroke: none)

  // 工作面板
  draw.rect(P(3, 258), P(W, H), fill: panel, stroke: none)
  draw.content(P(20, 290), text(size: 10pt, weight: "bold", fill: luma(30), "我的团队工作"), anchor: "west")

  // 三个模式按钮
  draw.rect(P(20, 330), P(88, 416), fill: navy, stroke: none)
  draw.rect(P(99, 330), P(167, 416), fill: white, stroke: 0.8pt + luma(200))
  draw.rect(P(178, 330), P(244, 416), fill: white, stroke: 0.8pt + luma(200))
  draw.content(P(54, 400), text(size: 6.4pt, fill: white, "参与度"), anchor: "center")
  draw.content(P(133, 400), text(size: 6.4pt, fill: luma(50), "截止时间"), anchor: "center")
  draw.content(P(211, 400), text(size: 6.4pt, fill: luma(50), "待办清单"), anchor: "center")
  // 柱状图图标
  for (i, hh) in ((0, 11), (1, 19), (2, 27), (3, 15)) {
    draw.rect(P(41 + i * 9, 381 - hh), P(48 + i * 9, 381), fill: white, stroke: none)
  }
  draw.line(P(38, 381), P(79, 381), stroke: 1.4pt + white)
  // 沙漏图标
  draw.line(P(122, 355), P(144, 355), stroke: 1.4pt + navy)
  draw.line(P(122, 373), P(144, 373), stroke: 1.4pt + navy)
  draw.line(P(124, 356), P(142, 372), stroke: 1.2pt + navy)
  draw.line(P(142, 356), P(124, 372), stroke: 1.2pt + navy)
  // 便签图标
  draw.rect(P(199, 352), P(222, 380), radius: 2 * u, stroke: 1.4pt + navy)
  for i in range(0, 3) { draw.line(P(203, 360 + i * 6), P(218, 360 + i * 6), stroke: 1pt + navy) }

  // 图例
  draw.rect(P(61, 432), P(73, 446), fill: rgb("#b9c3cb"), stroke: none)
  draw.content(P(83, 439), text(size: 7.6pt, weight: "bold", fill: luma(30), "Wiki"), anchor: "west")
  draw.rect(P(143, 432), P(155, 446), fill: navy, stroke: none)
  draw.content(P(165, 439), text(size: 7.6pt, weight: "bold", fill: luma(30), "Forum"), anchor: "west")

  // 堆叠柱：成员 1/2/3/5（成员 3 高亮为选中）
  let bars = (
    (34, 64, 505, 452, false),
    (82, 114, 547, 494, false),
    (122, 152, 470, 420, true),
    (211, 235, 570, 515, false),
  )
  for (x0, x1, yf, yw, active) in bars {
    draw.rect(P(x0, yf), P(x1, 640), fill: if active { navy } else { rgb("#8f8f8f") }, stroke: none)
    draw.rect(P(x0, yw), P(x1, yf), fill: if active { rgb("#b9c3cb") } else { rgb("#d0d0d0") }, stroke: none)
  }
  // 坐标轴与成员编号
  draw.line(P(16, 640), P(274, 640), stroke: 1.2pt + luma(80))
  for (i, x) in ((1, 49), (2, 98), (3, 147), (4, 196), (5, 245)) {
    draw.content(P(x, 665), text(size: 7pt, fill: luma(40), str(i)), anchor: "center")
  }
  draw.content(P(148, 690), text(size: 7.8pt, weight: "bold", fill: luma(35), "成员编号"), anchor: "center")

  // 悬浮提示框与光标
  draw.line(P(157, 448), P(168, 440), P(168, 456), close: true, fill: rgb("#8b98a6"), stroke: none)
  draw.rect(P(168, 421), P(W, 477), fill: rgb("#8b98a6"), stroke: none)
  draw.content(P(176, 437), text(size: 7.2pt, fill: white, "Wiki：25 字"), anchor: "west")
  draw.content(P(176, 459), text(size: 7.2pt, fill: white, "论坛：400 字"), anchor: "west")
  // 鼠标指针
  draw.line(P(143, 465), P(155, 483), P(148, 483), P(152, 494), P(147, 496), P(143, 485), P(138, 492), close: true, fill: black, stroke: white)

  // 底部说明入口
  draw.content(P(20, 712), text(size: 7.8pt, weight: "bold", fill: luma(30), "可视化说明"), anchor: "west")
  draw.line(P(250, 706), P(258, 713), P(250, 720), stroke: 1.6pt + navy)
})
