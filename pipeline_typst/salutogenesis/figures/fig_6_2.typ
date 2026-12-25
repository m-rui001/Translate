// fig_6_2：STARS 协会官网首页截图（CeTZ 重绘）
// 原图 1500×1139 px；导航栏标签、横幅、正文逐行文字与页脚均按原图像素位置量取。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 10.6307cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "en")
#let W = 1500
#let H = 1139
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let blue = rgb(43, 124, 181)
#let banner1 = rgb(118, 183, 192)
#let banner2 = rgb(50, 139, 136)

// 单行正文：在 (x, y) 处左上对齐排一行
#let line(x, y, body) = draw.content(P(x, y), anchor: "north-west", text(size: 6.0pt, fill: ink, body))
#let b(body) = text(weight: "bold", body)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ── 页眉左侧标题 ──
  draw.content(P(16, 8), anchor: "north-west", text(size: 6.4pt, fill: blue, "STARS：健康生成理论与研究学会"))

  // ── 左上角 STARS 五节点徽标 ──
  let nodes = ((45, 20, "S", rgb(40, 90, 160)), (22, 52, "A", rgb(150, 200, 225)), (41, 80, "S", rgb(150, 205, 180)), (55, 58, "R", rgb(120, 180, 200)), (59, 84, "T", rgb(70, 150, 165)))
  // 连线（五角星式骨架）
  for (i, j) in ((0, 1), (0, 2), (0, 3), (1, 3), (1, 4), (2, 3), (2, 4), (3, 4)) {
    let (x0, y0, ..) = nodes.at(i)
    let (x1, y1, ..) = nodes.at(j)
    draw.line(P(x0, y0), P(x1, y1), stroke: 0.4pt + luma(120))
  }
  for (cx, cy, ch, col) in nodes {
    draw.circle(P(cx, cy), radius: 10.5 * u, fill: col, stroke: none)
    draw.content(P(cx, cy), anchor: "center", text(size: 4.2pt, fill: white, ch))
  }

  // ── 导航栏 ──
  let tabs = (
    (110, 205, "首页", rgb(203, 231, 250)),
    (205, 305, "STARS", rgb(238, 238, 238)),
    (307, 475, "新闻与活动", rgb(238, 238, 238)),
    (477, 622, "会议", rgb(238, 238, 238)),
    (624, 760, "会员资格", rgb(238, 238, 238)),
    (762, 892, "图书与量表", rgb(238, 238, 238)),
    (894, 1028, "论坛", rgb(238, 238, 238)),
  )
  for (x0, x1, lbl, col) in tabs {
    draw.rect(P(x0, 39), P(x1, 101), fill: col, stroke: none)
    draw.content(P((x0 + x1) / 2, 70), anchor: "center", text(size: 5.0pt, fill: ink, lbl))
  }
  draw.content(P(1078, 70), anchor: "west", text(size: 5.8pt, fill: rgb(80, 145, 200), "登录/注册"))

  // ── 青色横幅（左右渐变 + 淡网络纹理）──
  let by0 = 147
  let by1 = 394
  for i in range(30) {
    let t = i / 29
    let c = rgb(
      int(118 + (50 - 118) * t),
      int(183 + (139 - 183) * t),
      int(192 + (136 - 192) * t),
    )
    draw.rect(P(i * W / 30, by0), P((i + 1) * W / 30 + 0.5, by1), fill: c, stroke: none)
  }
  // 淡白色网络连线（节点 + 折线，示意原图背景纹理）
  let net = (
    ((0, 230), (120, 170), (240, 260), (330, 200)),
    ((120, 170), (210, 300), (400, 330)),
    ((500, 150), (640, 240), (780, 180), (980, 260)),
    ((640, 240), (700, 360), (900, 380)),
    ((1050, 150), (1180, 230), (1350, 160), (1490, 240)),
    ((1180, 230), (1290, 340), (1450, 310)),
    ((240, 260), (360, 390), (560, 360)),
    ((900, 250), (1020, 330), (1120, 290)),
  )
  for pl in net {
    for i in range(pl.len() - 1) {
      draw.line(P(pl.at(i).at(0), pl.at(i).at(1)), P(pl.at(i + 1).at(0), pl.at(i + 1).at(1)), stroke: 0.5pt + rgb(255, 255, 255, 50))
    }
  }
  for (nx, ny) in ((120, 170), (240, 260), (330, 200), (400, 330), (640, 240), (780, 180), (980, 260), (1180, 230), (1350, 160), (1290, 340), (1450, 310), (560, 360), (1020, 330), (1120, 290)) {
    draw.circle(P(nx, ny), radius: 4 * u, fill: rgb(255, 255, 255, 70), stroke: none)
  }

  // 横幅主标题（两行居中）
  draw.content(P(750, 166), anchor: "north", text(size: 13.6pt, weight: "bold", fill: white, "跨学科科学交流平台"))
  draw.content(P(750, 230), anchor: "north", text(size: 13.6pt, weight: "bold", fill: white, "健康生成（Salutogenesis）"))

  // 「Become a STARS member」圆角按钮
  draw.rect(P(1037, 320), P(1478, 366), radius: 23 * u, fill: rgb(86, 160, 196), stroke: none)
  draw.content(P(1258, 343), anchor: "center", text(size: 8pt, fill: white, "成为STARS会员"))

  // ── 正文右侧 Follow 按钮 ──
  draw.rect(P(1247, 417), P(1328, 442), radius: 4 * u, fill: rgb(88, 160, 208), stroke: none)
  // 白色小鸟图标（简笔）
  draw.line(P(1257, 431), P(1264, 425), P(1263, 430), P(1272, 426), P(1268, 432), P(1271, 438), P(1264, 436), P(1258, 440), fill: white, stroke: none, close: true)
  draw.content(P(1279, 430), anchor: "west", text(size: 5.6pt, fill: white, "关注"))

  // ── 正文（逐行排布，y 为原图各行顶端）──
  // 段落 1
  line(146, 457, [欢迎访问 #underline[健康生成理论与研究学会]（STARS）主页！本学会于 2017 年由国际健康促进与教育联盟（IUHPE）])
  line(146, 486, [健康生成全球工作组（GWG）创立。其总体目标是通过连接全球的研究与研究人员，])
  line(146, 514, [#b[推进和促进]健康生成科学的发展。])
  // 段落 2
  line(146, 600, [在本网站上，您可以了解更多关于 STARS 的#b[信息]，关注健康生成领域的#b[新闻与活动]，并了解即将举行的#b[会议]。])
  line(146, 628, [您也可以#b[成为 STARS 会员]。会员资格完全免费，且没有任何先决条件，例如是否发表过健康生成方面的文章。])
  line(146, 657, [会员可以免费使用#b[连贯感（SOC）量表]，并可在#b[论坛]上关注和参与关于健康生成的持续讨论。])
  // 段落 3
  line(146, 772, [我们邀请大家下载可免费获取的 Aaron Antonovsky 的#b[经典著作]，以及由 GWG 于 2017 年出版的#b[《健康生成手册》]，])
  line(146, 800, [该书深入概述了健康生成在广义上的最新科学进展与实践应用。])
  // 段落 4
  line(146, 886, [瑞士苏黎世大学的健康生成中心负责协调 STARS 学会网站。])
  line(146, 915, [我们邀请大家#b[分享]有关健康生成的出版物或其他工作与进展，从而以可理解、可管理、有意义的方式])
  line(146, 944, [#b[推进和促进]健康生成科学的发展。])
  // 段落 5
  line(146, 1001, [您可以在 #b[Twitter] 上#b[关注] STARS，了解健康生成领域最新发表的研究，])
  line(146, 1030, [并定期获取与 STARS 相关的更新。])

  // ── 页脚浅灰底 + 蓝色标题 ──
  draw.rect(P(0, 1090), P(W, H), fill: rgb(247, 247, 247), stroke: none)
  draw.content(P(772, 1090), anchor: "north", text(size: 10.5pt, fill: rgb(99, 164, 220), "最新消息和活动"))
})
