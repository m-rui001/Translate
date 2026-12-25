// 图 2-14　互动时间线示例（CeTZ 重绘）
// 原图：fig2_14.jpeg（1308×995 px）；网站表演曲目时间线页面。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 995 / 1308 * 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")
#let W = 1308
#let H = 995
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let blue = rgb("#1a2be0")
#let bluebg = rgb("#1f35f5")

// 两侧粉灰织物纹样边带（矢量示意）
#let pattern(x0, w) = {
  draw.rect(P(x0, 0), P(x0 + w, H), fill: rgb("#e9d9de"), stroke: none)
  for r in range(43) {
    for c in range(3) {
      let x = x0 + 4 + c * 20
      let y = 4 + r * 23
      draw.rect(P(x, y), P(x + 15, y + 15), fill: none, stroke: 0.6pt + rgb("#c99aa8"))
      draw.line(P(x + 7.5, y), P(x + 15, y + 7.5), P(x + 7.5, y + 15), P(x, y + 7.5), close: true, fill: none, stroke: 0.5pt + rgb("#b88496"))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  pattern(0, 72)
  pattern(1225, 83)

  // 顶部深色导航栏
  draw.rect(P(0, 0), P(W, 54), fill: rgb("#3f4747"), stroke: none)
  draw.content(P(20, 27), anchor: "west", text(size: 7pt, fill: white)[≡])
  draw.content(P(58, 27), anchor: "west", text(size: 6.6pt, weight: "bold", fill: white)[苏门答腊高地的歌谣])
  let icons = ("⚲", "?", "+", "✎", "⇩", "🗑", "🔧", "👤", "‹")
  for (i, ic) in icons.enumerate() {
    draw.content(P(1040 + i * 36, 27), anchor: "center", text(size: 7.5pt, fill: white, ic))
  }

  // 白底内容面板
  draw.rect(P(72, 54), P(1225, 995), fill: white, stroke: none)
  draw.content(P(190, 88), anchor: "west", text(size: 4.6pt, fill: rgb("#777777"))[演出：Sungai Baringin，2016 年 7 月 15 日])
  draw.content(P(190, 132), anchor: "west", text(size: 15pt, weight: "bold", fill: ink)[曲目：Sungai Baringin，])
  draw.content(P(190, 191), anchor: "west", text(size: 15pt, weight: "bold", fill: ink)[2016 年 7 月 15 日])

  // 蓝色当前曲目横幅
  draw.rect(P(120, 270), P(1165, 590), fill: bluebg, stroke: none)
  draw.content(P(305, 330), anchor: "west", text(size: 5.2pt, fill: white)[2016 年 7 月 15 日 23:15:10 — 23:23])
  draw.content(P(305, 386), anchor: "west", text(size: 19pt, weight: "bold", fill: white)[歌曲："MUDIAK SUAK])
  draw.content(P(305, 442), anchor: "west", text(size: 6.4pt, fill: white)[第 3 首])
  draw.content(P(305, 468), anchor: "west", text(size: 6.4pt, fill: white)[时长：7:50])
  draw.content(P(305, 494), anchor: "west", text(size: 6.4pt, fill: white)[演绎版本："Mudiak Suak" 2016/7/15])
  // 左右切换箭头与小字
  draw.content(P(165, 435), anchor: "center", text(size: 20pt, fill: white)[‹])
  draw.content(P(1145, 435), anchor: "center", text(size: 20pt, fill: white)[›])
  draw.content(P(166, 470), anchor: "center", text(size: 4.2pt, fill: rgb("#c7d0ff"))[歌曲："INTAN])
  draw.content(P(166, 485), anchor: "center", text(size: 4.2pt, fill: rgb("#c7d0ff"))[BAJALAN SORANG"])
  draw.content(P(166, 500), anchor: "center", text(size: 4.2pt, fill: rgb("#c7d0ff"))[23:08:09 —])
  draw.content(P(166, 514), anchor: "center", text(size: 4.2pt, fill: rgb("#c7d0ff"))[23:15:10])
  draw.content(P(1132, 470), anchor: "center", text(size: 4.2pt, fill: rgb("#c7d0ff"))[歌曲："LUBUAK BASUANG"])
  draw.content(P(1132, 500), anchor: "center", text(size: 4.2pt, fill: rgb("#c7d0ff"))[23:23 —])
  draw.content(P(1132, 514), anchor: "center", text(size: 4.2pt, fill: rgb("#c7d0ff"))[23:29:38])

  // 时间线区域
  let gx0 = 130
  let gx1 = 1155
  let gy0 = 590
  let gy1 = 825
  // 淡灰背景行
  for r in range(9) {
    if calc.rem(r, 2) == 0 {
      draw.rect(P(gx0, gy0 + r * 26), P(gx1, gy0 + (r + 1) * 26), fill: rgb("#f4f4f4"), stroke: none)
    }
  }
  // 左侧类别标签
  let cats = ("RATOK", "SATANGAH TIANG", "SINGGALANG", "JALU-JALU", "间歇", "TALINGKIN")
  for (i, c) in cats.enumerate() {
    draw.content(P(240, 617 + i * 29), anchor: "center", text(size: 5.6pt, weight: "bold", fill: rgb("#d8d8d8"), c))
  }
  // 四个时间块上方的标题条
  let blocks = (
    (x0: 132, x1: 360, label: "歌曲：\"Bola\""),
    (x0: 360, x1: 630, label: "歌曲：\"Intan Bajalan Sorang\""),
    (x0: 630, x1: 900, label: "歌曲：\"Mudiak Suak\""),
    (x0: 900, x1: 1155, label: "歌曲：\"Lubuak Basuang\""),
  )
  for b in blocks {
    draw.rect(P(b.x0, 586), P(b.x1, 603), fill: rgb("#ededed"), stroke: none)
    draw.content(P(b.x0 + 10, 595), anchor: "west", text(size: 4.6pt, fill: rgb("#555555"), b.label))
  }
  // 当前选中的区块框
  draw.rect(P(630, 603), P(900, 825), fill: white, stroke: 1.2pt + ink)
  draw.content(P(640, 620), anchor: "west", text(size: 4.8pt, fill: ink)[歌曲："Mudiak Suak"])
  // 时间轴
  draw.line(P(gx0, 825), P(gx1, 825), stroke: 0.6pt + rgb("#999999"))
  let ticks = (("11:03", 160), ("11:05", 240), ("11:07", 320), ("11:09", 400), ("11:11", 480), ("11:13", 560), ("11:15", 640), ("11:17", 720), ("11:19", 790), ("11:21", 860), ("11:23", 940), ("11:25", 1020), ("11:27", 1100))
  for (t, x) in ticks {
    draw.line(P(x, 825), P(x, 831), stroke: 0.5pt + rgb("#999999"))
    draw.content(P(x, 840), anchor: "center", text(size: 4.2pt, fill: rgb("#777777"), t))
  }
  // 当前块两端圆点
  draw.circle(P(632, 825), radius: 3 * u, fill: rgb("#555555"), stroke: none)
  draw.circle(P(898, 825), radius: 3 * u, fill: rgb("#555555"), stroke: none)
  draw.rect(P(640, 825), P(890, 833), fill: rgb("#555555"), stroke: none)
  draw.content(P(140, 852), anchor: "west", text(size: 4.2pt, fill: rgb("#999999"))[TimelineJS])

  // 底部歌曲列表
  let list = (
    "1.  歌曲：\"Bola\"",
    "2.  歌曲：\"Intan Bajalan Sorang\"",
    "3.  歌曲：\"Mudiak Suak\"",
    "4.  歌曲：\"Lubuak Basuang\"",
    "5.  歌曲：\"Lubuak Sao\"",
  )
  for (i, s) in list.enumerate() {
    draw.content(P(190, 888 + i * 24), anchor: "west", text(size: 5.4pt, fill: ink, s))
  }
})
