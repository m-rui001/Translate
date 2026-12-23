// ============================================================
//  CeTZ 重绘的关键示意图（中文标注；参照原书插图）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = luma(55)
#let soft = luma(110)
#let blue = rgb("#2d6a9f")
#let orange = rgb("#c0662a")
#let green = rgb("#3f7d4f")
#let purple = rgb("#7a5a9a")
#let light-blue = rgb("#e8f0f7")
#let light-orange = rgb("#fbefe3")
#let light-green = rgb("#eaf2ec")

// ---------- 图 3.1 传统松茸贸易结构 ----------
#let cetz-fig3-1() = canvas({
  import draw: *
  let boxw = 1.75
  let boxh = 0.62
  let nb(x, y, label, fill: white, stroke: 0.65pt + ink, w: boxw) = {
    rect((x - w / 2, y), (x + w / 2, y + boxh), fill: fill, stroke: stroke)
    content((x, y + boxh / 2), text(size: 7.6pt, fill: luma(25), label))
  }
  let ar(x1, y1, x2, y2, col: ink) = {
    line((x1, y1), (x2, y2), stroke: (paint: col, thickness: 0.7pt), mark: (end: "stealth", scale: 0.55, fill: col))
  }
  let gx = (1.9, 5.3, 8.7)
  for x in gx {
    for dx in (-0.58, 0.58) {
      nb(x + dx, 0.0, [小老板], fill: luma(246), w: 1.05)
    }
    nb(x, 1.35, [三老板], fill: light-green)
  }
  let sx = (3.6, 7.0)
  for x in sx {
    nb(x, 2.85, [二老板], fill: luma(246))
  }
  nb(5.3, 4.35, [大老板], fill: luma(246))
  nb(5.3, 5.75, [零售超市], fill: luma(246))
  nb(5.3, 7.1, [松茸消费者], fill: light-orange)
  // 箭头：小老板 -> 三老板
  for x in gx {
    ar(x - 0.58, boxh, x - 0.22, 1.35)
    ar(x + 0.58, boxh, x + 0.22, 1.35)
  }
  // 三老板 -> 二老板
  ar(1.9 + 0.55, 1.35 + boxh, 3.6 - 0.3, 2.85)
  ar(1.9, 1.35 + boxh, 3.6 - 0.55, 2.85)
  ar(5.3, 1.35 + boxh, 3.6 + 0.5, 2.85)
  ar(5.3 - 0.4, 1.35 + boxh, 7.0 - 0.5, 2.85)
  ar(8.7, 1.35 + boxh, 7.0 + 0.55, 2.85)
  ar(8.7 - 0.55, 1.35 + boxh, 7.0 + 0.3, 2.85)
  // 二老板 -> 大老板
  ar(3.6 + 0.55, 2.85 + boxh, 5.3 - 0.4, 4.35)
  ar(7.0 - 0.55, 2.85 + boxh, 5.3 + 0.4, 4.35)
  // 大老板 -> 超市 -> 消费者
  ar(5.3, 4.35 + boxh, 5.3, 5.75)
  ar(5.3, 5.75 + boxh, 5.3, 7.1)
  content((5.3, 8.2), text(size: 7.2pt, fill: soft)[村庄 → 中心村 → 镇 → 城市 → 消费者])
})

// ---------- 图 3.2 中间商被绕开 ----------
#let cetz-fig3-2() = canvas({
  import draw: *
  let boxw = 1.75
  let boxh = 0.62
  let nb(x, y, label, fill: white, stroke: 0.65pt + ink, tc: luma(25), w: boxw) = {
    rect((x - w / 2, y), (x + w / 2, y + boxh), fill: fill, stroke: stroke)
    content((x, y + boxh / 2), text(size: 7.6pt, fill: tc, label))
  }
  let ar(x1, y1, x2, y2, col: ink, dash: none) = {
    if dash == none {
      line((x1, y1), (x2, y2), stroke: (paint: col, thickness: 0.7pt), mark: (end: "stealth", scale: 0.55, fill: col))
    } else {
      line((x1, y1), (x2, y2), stroke: (paint: col, thickness: 0.65pt, dash: "dashed"), mark: (end: "stealth", scale: 0.5, fill: col))
    }
  }
  let gx = (1.9, 5.0, 8.1)
  for x in gx {
    for dx in (-0.58, 0.58) {
      nb(x + dx, 0.0, [小老板], fill: luma(246), w: 1.05)
    }
    ar(x - 0.58, boxh, x - 0.22, 1.35)
    ar(x + 0.58, boxh, x + 0.22, 1.35)
    nb(x, 1.35, [三老板], fill: light-green)
  }
  // 被绕开的中间商（灰色虚线框）
  let cut = luma(145)
  nb(3.1, 2.85, [二老板], fill: luma(250), stroke: (paint: cut, thickness: 0.65pt, dash: "dashed"), tc: luma(105))
  nb(6.8, 2.85, [二老板], fill: luma(250), stroke: (paint: cut, thickness: 0.65pt, dash: "dashed"), tc: luma(105))
  nb(5.0, 4.35, [大老板], fill: luma(250), stroke: (paint: cut, thickness: 0.65pt, dash: "dashed"), tc: luma(105))
  nb(5.0, 5.75, [零售超市], fill: luma(250), stroke: (paint: cut, thickness: 0.65pt, dash: "dashed"), tc: luma(105))
  nb(5.0, 7.1, [松茸消费者], fill: light-orange)
  // 旧链虚线箭头
  ar(1.9 + 0.5, 1.35 + boxh, 3.1 - 0.3, 2.85, col: cut, dash: true)
  ar(8.1 - 0.5, 1.35 + boxh, 6.8 + 0.3, 2.85, col: cut, dash: true)
  ar(5.0, 1.35 + boxh, 3.1 + 0.4, 2.85, col: cut, dash: true)
  ar(8.1, 1.35 + boxh, 6.8 + 0.5, 2.85, col: cut, dash: true)
  ar(3.1 + 0.5, 2.85 + boxh, 5.0 - 0.4, 4.35, col: cut, dash: true)
  ar(6.8 - 0.5, 2.85 + boxh, 5.0 + 0.4, 4.35, col: cut, dash: true)
  ar(5.0, 4.35 + boxh, 5.0, 5.75, col: cut, dash: true)
  ar(5.0, 5.75 + boxh, 5.0, 7.1, col: cut, dash: true)
  // 蓝色虚线框：中间商被绕开
  rect((2.05, 2.72), (7.95, 6.55), fill: none, stroke: (paint: blue, thickness: 0.9pt, dash: "dashed"), radius: 0.12)
  content((1.42, 4.65), text(size: 7.4pt, fill: blue, weight: "bold")[被绕开的中间商], angle: 90deg)
  // 蓝色直销通道（三老板直接送到消费者）
  line((8.1 + boxw / 2, 1.66), (9.35, 1.66), stroke: (paint: blue, thickness: 1pt))
  line((9.35, 1.66), (9.35, 7.41), stroke: (paint: blue, thickness: 1pt))
  line((9.35, 7.41), (5.0 + boxw / 2 + 0.06, 7.41), stroke: (paint: blue, thickness: 1pt), mark: (end: "stealth", scale: 0.55, fill: blue))
  content((9.85, 4.5), text(size: 7.4pt, fill: blue, weight: "bold")[微信直销], angle: 90deg)
})

// ---------- 图 3.4 供应链公司重组网络 ----------
#let cetz-fig3-4() = canvas({
  import draw: *
  let boxw = 1.9
  let boxh = 0.62
  let nb(x, y, label, fill: white, stroke: 0.65pt + ink, tc: luma(25), w: boxw) = {
    rect((x - w / 2, y), (x + w / 2, y + boxh), fill: fill, stroke: stroke)
    content((x, y + boxh / 2), text(size: 7.6pt, fill: tc, label))
  }
  let ar(x1, y1, x2, y2, col: ink, dash: none, th: 0.7pt) = {
    if dash == none {
      line((x1, y1), (x2, y2), stroke: (paint: col, thickness: th), mark: (end: "stealth", scale: 0.55, fill: col))
    } else {
      line((x1, y1), (x2, y2), stroke: (paint: col, thickness: th, dash: "dashed"), mark: (end: "stealth", scale: 0.5, fill: col))
    }
  }
  let cut = luma(145)
  // 左侧旧链条
  nb(1.5, 0.0, [小老板], fill: luma(246))
  nb(1.5, 1.35, [三老板], fill: light-green)
  nb(1.5, 2.85, [二老板], fill: luma(250), stroke: (paint: cut, thickness: 0.65pt, dash: "dashed"), tc: luma(105))
  nb(1.5, 4.35, [大老板], fill: luma(250), stroke: (paint: cut, thickness: 0.65pt, dash: "dashed"), tc: luma(105))
  nb(1.5, 5.85, [零售超市], fill: luma(250), stroke: (paint: cut, thickness: 0.65pt, dash: "dashed"), tc: luma(105))
  ar(1.5, boxh, 1.5, 1.35)
  ar(1.5, 1.35 + boxh, 1.5, 2.85, col: cut, dash: true)
  ar(1.5, 2.85 + boxh, 1.5, 4.35, col: cut, dash: true)
  ar(1.5, 4.35 + boxh, 1.5, 5.85, col: cut, dash: true)
  // 被绕开的中间商标记
  rect((0.35, 2.72), (2.65, 6.58), fill: none, stroke: (paint: orange, thickness: 0.85pt, dash: "dashed"), radius: 0.1)
  content((1.5, 6.95), text(size: 7.2pt, fill: orange, weight: "bold")[绕开的中间商])
  // 供应链公司及新通路
  nb(5.6, 1.35, [供应链公司], fill: light-orange, stroke: 0.8pt + orange)
  nb(4.2, 3.6, [网店], fill: light-orange)
  nb(7.0, 3.6, [物流公司], fill: light-orange)
  nb(5.6, 5.85, [松茸消费者], fill: light-orange)
  // 箭头
  ar(1.5 + boxw / 2, 1.66, 5.6 - boxw / 2, 1.66, col: orange, th: 0.9pt)
  ar(5.6 - 0.35, 1.35 + boxh, 4.2 + 0.35, 3.6, col: orange, th: 0.9pt)
  ar(5.6 + 0.35, 1.35 + boxh, 7.0 - 0.35, 3.6, col: orange, th: 0.9pt)
  ar(4.2, 3.6 + boxh, 5.6 - 0.45, 5.85, col: orange, th: 0.9pt)
  ar(7.0, 3.6 + boxh, 5.6 + 0.45, 5.85, col: orange, th: 0.9pt)
  // 旧超市到消费者的虚线
  ar(1.5 + boxw / 2, 6.16, 5.6 - boxw / 2 - 0.05, 6.16, col: cut, dash: true)
  content((4.05, 6.35), text(size: 6.8pt, fill: soft)[传统零售通道])
})

// ---------- 图 6.1 芒果超媒生态系统 ----------
#let cetz-fig6-1() = canvas({
  import draw: *
  let cx = 5.3
  let cy = 3.75
  let nodes = (
    ("芒果 TV", "在线视频", (5.3, 6.75)),
    ("快乐购", "电商", (1.95, 5.75)),
    ("芒果娱乐", "社交", (8.65, 5.75)),
    ("芒果影视", "知识产权（IP）", (8.8, 3.75)),
    ("快乐通宝", "金融", (7.5, 1.45)),
    ("天娱传媒", "经纪", (3.1, 1.45)),
    ("芒果互娱", "游戏", (1.8, 3.75)),
  )
  // 连线（先画，避免压住中心文字）
  for (name, cat, pos) in nodes {
    line((cx, cy), pos, stroke: (paint: orange, thickness: 0.75pt), mark: (end: "stealth", scale: 0.5, fill: orange))
  }
  // 中心圆
  circle((cx, cy), radius: 1.5, fill: light-orange, stroke: (paint: orange, thickness: 1.2pt))
  content((cx, cy + 0.25), text(size: 9.8pt, weight: "bold", fill: orange)[芒果超媒])
  content((cx, cy - 0.22), text(size: 7.4pt, fill: luma(50))[（300413.SZ）])
  // 节点框
  for (name, cat, pos) in nodes {
    let (x, y) = pos
    rect((x - 1.15, y - 0.44), (x + 1.15, y + 0.44), fill: white, stroke: (paint: orange, thickness: 0.8pt), radius: 0.3)
    content((x, y + 0.13), text(size: 7.9pt, weight: "bold", fill: luma(30), name))
    content((x, y - 0.21), text(size: 6.8pt, fill: soft, cat))
  }
})

// ---------- 图 7.1 短视频内容池筛选流程 ----------
#let cetz-fig7-1() = canvas({
  import draw: *
  let blue-l = rgb("#dce8f4")
  let pink-l = rgb("#f6dcd6")
  let green-l = rgb("#dcebdd")
  let green-d = rgb("#8fb793")
  // 顶部阶段标注
  content((2.1, 5.85), text(size: 8.2pt, weight: "bold", fill: blue)[召回：人工筛选])
  content((7.5, 5.85), text(size: 8.2pt, weight: "bold", fill: orange)[排序：算法分发])
  // 左侧：全部用户与品味仲裁群体
  circle((1.85, 3.9), radius: 1.35, fill: blue-l, stroke: (paint: blue, thickness: 0.8pt))
  content((1.85, 4.78), text(size: 8.2pt, weight: "bold", fill: luma(40))[全部用户])
  circle((2.15, 3.5), radius: 0.98, fill: pink-l, stroke: (paint: rgb("#b4574a"), thickness: 0.75pt))
  content((2.15, 3.5), text(size: 6.4pt, fill: luma(30))[20–30 岁#linebreak()高学历#linebreak()收入不错#linebreak()都市生活方式])
  // 下方：全部用户生成内容与内容池
  circle((3.5, 1.25), radius: 1.28, fill: green-l, stroke: (paint: green-d, thickness: 0.8pt))
  content((3.5, -0.3), text(size: 7.4pt, fill: luma(40))[全部用户生成内容])
  circle((2.55, 1.28), radius: 0.82, fill: rgb("#b9d3bb"), stroke: (paint: green, thickness: 0.75pt))
  content((2.55, 1.28), text(size: 6.3pt, fill: luma(20))[内容池#linebreak()该群体观看史])
  // 箭头：仲裁群体 -> 内容池
  line((2.18, 2.52), (2.42, 2.12), stroke: (paint: blue, thickness: 0.85pt), mark: (end: "stealth", scale: 0.5, fill: blue))
  // 右侧：手机与分发
  rect((6.35, 0.1), (8.75, 4.85), fill: luma(249), stroke: (paint: luma(80), thickness: 0.9pt), radius: 0.25)
  rect((6.6, 4.0), (8.5, 4.62), fill: light-blue, stroke: none, radius: 0.1)
  content((7.55, 4.31), text(size: 7.0pt, fill: luma(35))[推荐信息流])
  let rows = (
    ("政治宣传", rgb("#f3d7cf")),
    ("广告", rgb("#f6ecc9")),
    ("兴趣探索", rgb("#d9e9d9")),
    ("优质内容", rgb("#d6e4f2")),
    ("优质内容", rgb("#d6e4f2")),
  )
  for (i, (lab, col)) in rows.enumerate() {
    let y = 3.32 - i * 0.66
    rect((6.62, y - 0.46), (8.48, y), fill: col, stroke: none, radius: 0.08)
    content((7.55, y - 0.23), text(size: 6.9pt, fill: luma(30), lab))
  }
  // 算法分发箭头
  line((4.82, 1.25), (6.25, 1.25), stroke: (paint: orange, thickness: 1pt), mark: (end: "stealth", scale: 0.55, fill: orange))
  content((5.55, 1.68), text(size: 7.0pt, fill: orange, weight: "bold")[算法分发])
})

// ---------- 图 7.3 热门内容排序算法模拟 ----------
#let cetz-fig7-3() = canvas({
  import draw: *
  let bw = 3.05
  let bh = 0.92
  let nb(x, y, title, sub, col) = {
    rect((x - bw / 2, y - bh / 2), (x + bw / 2, y + bh / 2), fill: white, stroke: (paint: col, thickness: 0.8pt), radius: 0.1)
    content((x, y + 0.18), text(size: 7.8pt, weight: "bold", fill: luma(30), title))
    content((x, y - 0.2), text(size: 6.6pt, fill: soft, sub))
  }
  let ar(x1, y1, x2, y2, col) = {
    line((x1, y1), (x2, y2), stroke: (paint: col, thickness: 0.85pt), mark: (end: "stealth", scale: 0.55, fill: col))
  }
  nb(2.0, 4.7, [用户参与指标], [浏览 · 点赞 · 评论 · 分享], blue)
  nb(8.6, 4.7, [时间衰减], [偏好新近发布的内容], orange)
  nb(2.0, 0.85, [外部语境因素], [地理 · 社会趋势], green)
  nb(8.6, 0.85, [人工审核输入], [编辑干预与加权], purple)
  circle((5.3, 2.78), radius: 1.12, fill: light-orange, stroke: (paint: orange, thickness: 1.1pt))
  content((5.3, 3.02), text(size: 8.4pt, weight: "bold", fill: orange)[趋势排序得分])
  content((5.3, 2.45), text(size: 7.8pt, fill: luma(35))[$"Score" = sum(w_i f_i)$])
  ar(3.35, 4.3, 4.55, 3.55, blue)
  ar(7.25, 4.3, 6.05, 3.55, orange)
  ar(3.35, 1.25, 4.55, 2.0, green)
  ar(7.25, 1.25, 6.05, 2.0, purple)
  content((3.45, 4.0), text(size: 7.4pt, fill: blue)[$w_1$])
  content((7.15, 4.0), text(size: 7.4pt, fill: orange)[$w_2$])
  content((3.45, 1.48), text(size: 7.4pt, fill: green)[$w_3$])
  content((7.15, 1.48), text(size: 7.4pt, fill: purple)[$w_4$])
  content((5.3, 5.68), text(size: 8.2pt, weight: "bold", fill: luma(35))[热门内容排序：四项加权评分])
})

// ---------- 图 7.5 “你可能感兴趣”功能原型 ----------
#let cetz-fig7-5() = canvas({
  import draw: *
  // 页面外框
  rect((0.0, 0.0), (11.2, 5.7), fill: luma(250), stroke: (paint: luma(150), thickness: 0.7pt), radius: 0.1)
  // 顶栏
  rect((0.0, 5.1), (11.2, 5.7), fill: light-blue, stroke: none, radius: 0.1)
  content((1.2, 5.4), text(size: 8.0pt, weight: "bold", fill: luma(35))[资讯门户])
  // 左侧正文卡片
  rect((0.45, 0.55), (6.55, 4.8), fill: white, stroke: (paint: luma(190), thickness: 0.6pt), radius: 0.08)
  content((0.85, 4.35), text(size: 9.0pt, weight: "bold", fill: luma(25))[人工智能的政治影响], anchor: "west")
  content((0.85, 3.95), text(size: 6.8pt, fill: soft)[技术与治理 · 评论], anchor: "west")
  for i in range(5) {
    let y = 3.35 - i * 0.5
    rect((0.85, y), (6.15, y + 0.09), fill: luma(215), stroke: none)
    if i < 4 {
      rect((0.85, y - 0.2), (5.3 - i * 0.25, y - 0.11), fill: luma(228), stroke: none)
    }
  }
  // 右侧边栏
  rect((6.9, 0.55), (10.8, 4.8), fill: white, stroke: (paint: luma(190), thickness: 0.6pt), radius: 0.08)
  content((8.85, 4.35), text(size: 8.6pt, weight: "bold", fill: blue)[你可能感兴趣])
  let recs = (
    ("算法如何塑造日常选择", rgb("#d9e9d9")),
    ("平台经济中的劳动与时间", rgb("#d6e4f2")),
    ("数字公共生活的新图景", rgb("#f6ecc9")),
  )
  for (i, (lab, col)) in recs.enumerate() {
    let y = 3.45 - i * 1.18
    rect((7.15, y - 0.42), (10.45, y + 0.22), fill: col, stroke: none, radius: 0.06)
    content((7.28, y - 0.10), text(size: 7.1pt, fill: luma(30))[#lab], anchor: "west")
  }
  // 箭头标注
  line((5.8, 5.38), (7.2, 4.72), stroke: (paint: orange, thickness: 0.8pt), mark: (end: "stealth", scale: 0.5, fill: orange))
  content((6.5, 5.5), text(size: 6.9pt, fill: orange)[推荐位原型])
})
