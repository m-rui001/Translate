// ============================================================
// 图 4.6 公司发起的抖音产品推广培训群聊截图（矢量重绘）
// 原图：digitalanthropologychina/figures/fig4-6.jpeg（632×1298）
// 说明：重绘群聊顶部栏、白色长消息气泡、两张深蓝“抖音宣讲会”海报缩略图与底部语音输入栏。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8.4
#let H = W * 1298 / 632
#let u = W / 632
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "zh")

#let P(x, y) = (x * u, -y * u)

// 画椭圆环（以屏幕坐标给出中心与半径）
#let ellipse-pts(cx, cy, rx, ry, n: 48) = {
  let pts = ()
  for i in range(n + 1) {
    let t = (360deg) * i / n
    pts.push(P(cx + rx * calc.cos(t), cy + ry * calc.sin(t)))
  }
  pts
}

#context canvas({
  import draw: *
  // 满幅浅灰聊天背景
  draw.rect(P(0, 0), P(632, 1298), fill: rgb("#ededed"), stroke: none)

  // 顶部栏：返回、模糊群名与 (463)、更多按钮
  draw.line(..((58, 22), (44, 36), (58, 50)).map(p => P(p.at(0), p.at(1))), stroke: 2.0pt + luma(80))
  draw.rect(P(84, 26), P(246, 46), fill: rgb("#a9a9a9"), stroke: none, radius: 5 * u)
  draw.content(P(330, 37), anchor: "west", text(size: 9.4pt, weight: "bold", fill: luma(30))[练6群... (463)])
  for k in range(3) {
    draw.circle(P(566 + k * 12, 36), radius: 3.2 * u, fill: luma(80), stroke: none)
  }

  // 头像（模糊粉色）与气泡
  draw.rect(P(6, 112), P(78, 192), fill: rgb("#f2d8d2"), stroke: none, radius: 8 * u)
  draw.circle(P(40, 148), radius: 24 * u, fill: rgb("#e8b8ae"), stroke: none)
  draw.rect(P(95, 105), P(521, 772), fill: white, stroke: none, radius: 8 * u)

  // 消息正文（20 行）
  let lines = (
    "@所有人",
    "第三期新媒体训练营，明天宣",
    "讲，仅此一期，错过再无！",
    "很多人问，抖音是什么？",
    "一位来自2000年后的考古学家证",
    "实，抖音是“古人”的一种餐具。",
    "因为据史料记载，“古人”经常吃完",
    "饭“刷”抖音。",
    "抖音是是什么？",
    "抖音是信息化时代的产物",
    "抖音是快节奏社会的消遣",
    "抖音是碎片化时间的最大利用",
    "抖音目前日活8亿，平均在线人数",
    "4.6亿",
    "抖音2021年白皮书中提到，内容电",
    "商化、商品搜索化、变现精准化",
    "预测到2023年，抖音电商的市场份",
    "额将达到9.8万亿元。",
    "新媒体抖音训练营即将开营，",
    "你准备好了吗？",
  )
  for (i, s) in lines.enumerate() {
    draw.content(P(110, 123 + i * 32.2), anchor: "west", text(size: 8.0pt, fill: luma(22))[#s])
  }

  // 海报缩略图通用：深蓝底 + 霓虹圆环 + 白字
  let poster(y0, h, title, sub, time, place) = {
    let x0 = 95
    let x1 = 220
    draw.rect(P(x0, y0), P(x1, y0 + h), fill: rgb("#0f1836"), stroke: none, radius: 4 * u)
    // 霓虹椭圆环（由外到内：蓝紫、洋红、青蓝）
    let cols = (rgb("#6a5cff"), rgb("#c84aa8"), rgb("#4ad0e8"), rgb("#8a6cff"))
    for j in range(4) {
      draw.line(..ellipse-pts(157.5, y0 + 56, 48 - j * 7, 32 - j * 5, n: 40), stroke: 1.1pt + cols.at(j))
    }
    // 光晕点
    for k in range(10) {
      let a = k * 36deg
      draw.circle(P(157.5 + 51 * calc.cos(a), y0 + 56 + 35 * calc.sin(a)), radius: 0.7 * u, fill: rgb("#b8a8ff"), stroke: none)
    }
    draw.content(P(157.5, y0 + 52), anchor: "center", text(size: 9.2pt, weight: "bold", fill: white)[#title])
    if sub != "" {
      draw.rect(P(122, y0 + 66), P(194, y0 + 76), fill: rgb("#6fd08a"), stroke: none, radius: 2 * u)
      draw.content(P(157.5, y0 + 71), anchor: "center", text(size: 3.2pt, fill: white)[#sub])
    }
    if time != "" {
      draw.content(P(157.5, y0 + 94), anchor: "center", text(size: 4.2pt, fill: white)[#time])
    }
    if place != "" {
      draw.content(P(157.5, y0 + 108), anchor: "center", text(size: 4.0pt, fill: rgb("#d8d8e8"))[#place])
    }
  }
  poster(810, 226, "抖音宣讲会", "Live lesson × 抖音官方直播", "宣讲时间", "2021 5\\20:00")
  // 第一张海报下方地点行
  draw.content(P(157.5, 960), anchor: "center", text(size: 3.8pt, fill: rgb("#c8c8d8"))[直播地点 迈途商学院])
  // 第二张海报（仅露上半部分）
  poster(1080, 118, "抖音宣讲", "", "", "")

  // 右侧滚动条
  draw.line(P(598, 1012), P(598, 1180), stroke: 2.4pt + rgb("#c0c0c0"))

  // 底部语音输入栏
  draw.rect(P(0, 1195), P(632, 1298), fill: rgb("#ededed"), stroke: none)
  draw.line(P(0, 1195), P(632, 1195), stroke: 0.6pt + rgb("#dcdcdc"))
  // 键盘按钮
  draw.circle(P(31, 1222), radius: 17 * u, stroke: 1.2pt + luma(30), fill: none)
  for r in range(3) {
    for c in range(4) {
      draw.circle(P(22 + c * 6, 1215 + r * 7), radius: 1.0 * u, fill: luma(30), stroke: none)
    }
  }
  // 按住说话
  draw.rect(P(70, 1202), P(496, 1242), fill: white, stroke: none, radius: 5 * u)
  draw.content(P(283, 1222), anchor: "center", text(size: 9.4pt, weight: "bold", fill: luma(20))[按住 说话])
  // 表情按钮
  draw.circle(P(543, 1222), radius: 17 * u, stroke: 1.4pt + luma(30), fill: none)
  draw.circle(P(536, 1217), radius: 2.0 * u, fill: luma(30), stroke: none)
  draw.circle(P(550, 1217), radius: 2.0 * u, fill: luma(30), stroke: none)
  draw.line(..((533, 1224), (543, 1230), (553, 1224)).map(p => P(p.at(0), p.at(1))), stroke: 1.4pt + luma(30))
  // 加号按钮
  draw.circle(P(593, 1222), radius: 17 * u, stroke: 1.4pt + luma(30), fill: none)
  draw.line(P(585, 1222), P(601, 1222), stroke: 1.6pt + luma(30))
  draw.line(P(593, 1214), P(593, 1230), stroke: 1.6pt + luma(30))
})
