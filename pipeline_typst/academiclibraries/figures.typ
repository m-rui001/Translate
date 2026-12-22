// ============================================================
//  《非洲高校图书馆》插图（CeTZ 中文重绘）
//  所有图号、数据与图例均与原书一致；英文标签译为中文。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "template.typ": *

// ---------------- 配色 ----------------
#let c-blue = rgb("#4472c4")
#let c-orange = rgb("#ed7d31")
#let c-gray = rgb("#a5a5a5")
#let c-yellow = rgb("#ffc000")
#let c-green = rgb("#70ad47")
#let c-purple = rgb("#7030a0")
#let c-red = rgb("#c00000")
#let c-lblue = rgb("#5b9bd5")
#let c-box = rgb("#d9d9d9")

// ---------------- 通用：圆角框 + 居中文字 ----------------
#let box-node(cx, cy, w, h, label, fill: c-box, fs: 7.6pt, stroke: luma(120)) = {
  draw.rect((cx - w / 2, cy - h / 2), (cx + w / 2, cy + h / 2),
    fill: fill, stroke: 0.6pt + stroke, radius: 0.04)
  draw.content((cx, cy), anchor: "center",
    text(size: fs, fill: luma(20), font: ("Times New Roman", "Noto Sans SC"), label))
}

// ---------------- 通用：饼图 + 图例 ----------------
// slices: ((数值, 颜色, 图例名, 标签), ...)
#let pie-fig(title, slices, radius: 1.55, cx: -2.5, legend-x: 0.75, legend-y: 1.15, fs: 7.2pt) = {
  canvas({
    import draw: *
    let cy = 0.0
    if title != none {
      content((cx, radius + 0.52), anchor: "center",
        text(size: 9pt, weight: "bold", fill: luma(35), title))
    }
    let total = slices.map(s => s.at(0)).sum()
    // 扇区
    let ang = 90deg
    let small-n = 0
    for s in slices {
      let v = s.at(0)
      if v > 0 {
        let frac = v / total
        let a0 = ang
        let a1 = ang - frac * 360deg
        let n = calc.max(2, calc.ceil(frac * 72))
        let pts = range(n + 1).map(i => {
          let a = a0 + (a1 - a0) * i / n
          (cx + radius * calc.cos(a), cy + radius * calc.sin(a))
        })
        if frac > 0.999 {
          circle((cx, cy), radius: radius, fill: s.at(1), stroke: 0.8pt + white)
        } else {
          line((cx, cy), ..pts, close: true, fill: s.at(1), stroke: 0.8pt + white)
        }
        // 标签
        let mid = (a0 + a1) / 2
        if frac >= 0.055 {
          content((cx + radius * 0.58 * calc.cos(mid), cy + radius * 0.58 * calc.sin(mid)), anchor: "center",
            text(size: if frac >= 0.15 { 7.8pt } else { 6.6pt }, weight: "bold", fill: white, s.at(3)))
        } else {
          // 小扇区：向外引出标签；相邻小扇区交替使用两种引出半径，避免标签重叠
          let rf = if calc.rem(small-n, 2) == 0 { 1.26 } else { 1.48 }
          small-n += 1
          let ox = cx + radius * rf * calc.cos(mid)
          let oy = cy + radius * rf * calc.sin(mid)
          line((cx + radius * 0.9 * calc.cos(mid), cy + radius * 0.9 * calc.sin(mid)), (ox, oy), stroke: 0.5pt + luma(90))
          content((ox + (if calc.cos(mid) >= 0 { 0.08 } else { -0.08 }), oy), anchor: if calc.cos(mid) >= 0 { "west" } else { "east" },
            text(size: 6.8pt, fill: luma(35), s.at(3)))
        }
        ang = a1
      }
    }
    // 图例
    for (i, s) in slices.enumerate() {
      let y = legend-y - i * 0.42
      circle((legend-x, y), radius: 0.085, fill: s.at(1), stroke: none)
      content((legend-x + 0.2, y), anchor: "west",
        text(size: fs, fill: luma(35), s.at(2)))
    }
  })
}

// ============================================================
//  图 1.1  利用 Web 2.0 技术的框架（FEWT）
// ============================================================
#let fig-fewt = canvas({
  import draw: *
  let g = rgb("#d0d0d0")
  // 左侧竖条：中学生
  rect((-5.3, -1.85), (-4.65, 1.85), fill: g, stroke: 0.5pt + luma(120))
  content((-4.975, 0), anchor: "center", angle: 90deg,
    text(size: 7.3pt, fill: luma(25), weight: "bold")[中学生])
  // 中间顶部：Web 2.0 技术
  rect((-0.95, 2.15), (0.95, 2.62), fill: g, stroke: 0.5pt + luma(120))
  content((0, 2.385), anchor: "center", text(size: 7.3pt, fill: luma(25))[Web 2.0 技术])
  // 五个环节
  let labels = ("获取", "培训", "理解", "应用", "评价")
  let ys = (1.25, 0.35, -0.55, -1.45, -2.35)
  for i in range(5) {
    rect((-0.95, ys.at(i) - 0.27), (0.95, ys.at(i) + 0.27), fill: g, stroke: 0.5pt + luma(120), radius: 0.04)
    content((0, ys.at(i)), anchor: "center", text(size: 7.3pt, fill: luma(25), labels.at(i)))
  }
  // 竖向箭头
  line((0, 2.15), (0, 1.52), mark: (end: "stealth", fill: luma(40)), stroke: 0.7pt + luma(40))
  for i in range(4) {
    line((0, ys.at(i) - 0.27), (0, ys.at(i + 1) + 0.27), mark: (end: "stealth", fill: luma(40)), stroke: 0.7pt + luma(40))
  }
  // 左侧循环箭头：评价 → 获取
  line((-0.95, -2.35), (-1.35, -2.35), (-1.35, 1.25), (-0.95, 1.25),
    mark: (end: "stealth", fill: luma(40)), stroke: 0.7pt + luma(40))
  // 右侧循环箭头：评价 → 获取
  line((0.95, -2.35), (1.35, -2.35), (1.35, 1.25), (0.95, 1.25),
    mark: (end: "stealth", fill: luma(40)), stroke: 0.7pt + luma(40))
  // 左竖条 → 获取（两处箭头）
  line((-4.65, 1.25), (-0.95, 1.25), mark: (end: "stealth", fill: luma(40)), stroke: 0.7pt + luma(40))
  line((-4.65, 0.35), (-0.95, 0.35), mark: (end: "stealth", fill: luma(40)), stroke: 0.7pt + luma(40))
  // 获取 → 技术整合运用
  rect((2.75, -1.85), (3.4, 1.85), fill: g, stroke: 0.5pt + luma(120))
  content((3.075, 0), anchor: "center", angle: 90deg,
    text(size: 7.0pt, fill: luma(25), weight: "bold")[Web 2.0 技术整合运用])
  line((0.95, 1.25), (2.75, 1.25), mark: (end: "stealth", fill: luma(40)), stroke: 0.7pt + luma(40))
  // 技术整合运用 → 阅读材料
  rect((4.75, -1.85), (5.4, 1.85), fill: g, stroke: 0.5pt + luma(120))
  content((5.075, 0), anchor: "center", angle: 90deg,
    text(size: 7.0pt, fill: luma(25), weight: "bold")[阅读材料])
  line((3.4, 1.25), (4.75, 1.25), mark: (end: "stealth", fill: luma(40)), stroke: 0.7pt + luma(40))
  // 底部：中学生 → 阅读材料
  line((-4.975, -1.85), (-4.975, -3.05), (5.075, -3.05), (5.075, -1.85),
    mark: (end: "stealth", fill: luma(40)), stroke: 0.7pt + luma(40))
})

// ============================================================
//  图 3.1  大学知识库建立时间
// ============================================================
#let fig-repo-years = canvas({
  import draw: *
  let xs = ("UDSM", "SUA", "MUHAS", "MU", "OUT", "SAUT", "SUZA")
  let vals = (2016, 2015, 2012, 2016, 2012, 2015, 2014)
  let x0 = -3.3
  let dx = 1.08
  let ymin = 2010.0
  let ymax = 2017.5
  let yh = 3.3
  let ypos(y) = (y - ymin) / (ymax - ymin) * yh
  // 横向网格与刻度
  for yr in range(2010, 2018) {
    let yy = ypos(yr)
    line((-3.75, yy), (3.75, yy), stroke: 0.45pt + luma(200))
    content((-3.95, yy), anchor: "east", text(size: 6.8pt, fill: luma(45), str(yr)))
  }
  // 纵轴标签
  content((-4.45, yh / 2), anchor: "center", angle: 90deg, text(size: 7.6pt, weight: "bold", fill: luma(35))[年份])
  // 柱
  for (i, v) in vals.enumerate() {
    let x = x0 + i * dx
    rect((x - 0.3, 0), (x + 0.3, ypos(v)), fill: c-blue, stroke: none)
    content((x, ypos(v) + 0.22), anchor: "center", text(size: 6.6pt, weight: "bold", fill: c-blue, str(v)))
    content((x, -0.32), anchor: "center", angle: -35deg, text(size: 6.8pt, fill: luma(30), xs.at(i)))
  }
  // 横轴标题
  content((0, -1.02), anchor: "center", text(size: 7.8pt, weight: "bold", fill: luma(35))[大学知识库])
  line((-3.75, 0), (3.75, 0), stroke: 0.7pt + luma(40))
  line((-3.75, 0), (-3.75, yh), stroke: 0.7pt + luma(40))
})

// ============================================================
//  图 3.2  机构知识库的社区数与上传量
// ============================================================
#let fig-repo-uploads = canvas({
  import draw: *
  let orange-dark = rgb("#c55a11")
  let xs = ("UDSM", "SUA", "MUHAS", "MU", "OUT", "SAUT", "SUZA")
  let uploads = (6579, 5346, 3, 3309, 2058, 109, 38)
  let comms = (19, 9, 2, 13, 1, 5, 7)
  let x0 = -3.25
  let dx = 1.08
  let yh = 3.4
  let ymax = 7000.0
  let ypos(v) = v / ymax * yh
  for i in range(0, 8) {
    let yy = i * 1000 / ymax * yh
    line((-3.6, yy), (3.65, yy), stroke: 0.45pt + luma(205))
    content((-3.8, yy), anchor: "east", text(size: 6.6pt, fill: luma(45), str(i * 1000)))
  }
  line((-3.6, 0), (3.65, 0), stroke: 0.7pt + luma(40))
  // 蓝色柱：上传量
  for (i, v) in uploads.enumerate() {
    let x = x0 + i * dx
    rect((x - 0.24, 0), (x + 0.24, ypos(v)), fill: c-blue, stroke: none)
    content((x, ypos(v) + 0.16), anchor: "center", text(size: 6.3pt, weight: "bold", fill: c-blue, str(v)))
    content((x, -0.3), anchor: "center", text(size: 6.6pt, fill: luma(30), xs.at(i)))
  }
  // 橙色折线：社区数
  let pts = range(xs.len()).map(i => (x0 + i * dx, ypos(comms.at(i))))
  line(..pts, stroke: 1.0pt + c-orange)
  for (i, p) in pts.enumerate() {
    let (px, py) = p
    rect((px - 0.055, py - 0.055), (px + 0.055, py + 0.055), fill: c-orange, stroke: none)
    content((px + 0.2, py + 0.12), anchor: "west", text(size: 6.2pt, weight: "bold", fill: orange-dark, str(comms.at(i))))
  }
  content((0, -0.95), anchor: "center", text(size: 7.8pt, weight: "bold", fill: luma(35))[大学知识库])
})

// ============================================================
//  图 4.1  模块实施的模型
// ============================================================
#let fig-lecture-model = canvas({
  import draw: *
  // 顶部两个并排框
  box-node(-2.05, 2.6, 3.3, 0.5, text(size: 7.0pt)[讲义（第 1 天）])
  box-node(2.05, 2.6, 3.3, 0.5, text(size: 7.0pt)[录播讲座（30 分钟）（第 1 天）])
  // 其余纵向框
  let labels = (
    [练习单（第 2 天）],
    [论坛问题—— \
    “挑战问题”（第 3 天）],
    [虚拟办公时间（第 5 天）],
    [练习单答案（第 6 天）],
    [高阶论坛问题（第 6 天）],
  )
  let ys = (1.55, 0.65, -0.35, -1.35, -2.45)
  let ws = (2.3, 3.1, 2.7, 2.8, 3.0)
  for i in range(5) {
    box-node(0, ys.at(i), ws.at(i), if i == 1 { 0.68 } else { 0.48 }, text(size: 7.2pt, labels.at(i)))
  }
  // 连接线
  line((-0.4, 2.6), (0.4, 2.6), stroke: 0.8pt + luma(45))
  line((0, 2.6), (0, 2.35), stroke: 0.8pt + luma(45))
  line((0, 2.35), (0, 1.8), mark: (end: "stealth", fill: luma(45)), stroke: 0.8pt + luma(45))
  for i in range(3) {
    line((0, ys.at(i) - (if i == 0 { 0.24 } else { 0.24 })), (0, ys.at(i + 1) + (if i == 0 { 0.34 } else { 0.24 })),
      mark: (end: "stealth", fill: luma(45)), stroke: 0.8pt + luma(45))
  }
  line((0, ys.at(3) - 0.24), (0, ys.at(4) + 0.24), mark: (end: "stealth", fill: luma(45)), stroke: 0.8pt + luma(45))
})

// ============================================================
//  图 4.2  学生看法回应汇总（RQ 1，归类后）
// ============================================================
#let fig-voh-perception = canvas({
  import draw: *
  let qs = ("问题 1", "问题 2", "问题 3", "问题 4", "问题 5")
  // 正值 / 负值百分比
  let pos = (93, 100, 93, 86, 86)
  let neg = (7, 0, 7, 14, 14)
  let x0 = -0.9
  let ytop = 2.5
  let dy = 0.62
  let sc = 0.36 // 每 10% 的宽度
  let xpos(v) = v * sc / 10
  for (i, q) in qs.enumerate() {
    let y = ytop - i * dy
    content((x0 - 0.15, y), anchor: "east", text(size: 7.2pt, fill: luma(30), q))
    rect((x0, y - 0.17), (x0 + xpos(pos.at(i)), y + 0.17), fill: c-blue, stroke: none)
    rect((x0 + xpos(pos.at(i)), y - 0.17), (x0 + xpos(100), y + 0.17), fill: c-orange, stroke: none)
    content((x0 + xpos(pos.at(i)) / 2, y), anchor: "center", text(size: 6.6pt, weight: "bold", fill: white, str(pos.at(i)) + "%"))
    if neg.at(i) > 0 {
      content((x0 + xpos(100) + 0.12, y), anchor: "west", text(size: 6.4pt, fill: luma(35), str(neg.at(i)) + "%"))
    }
  }
  // 图例
  rect((x0, -1.05), (x0 + 0.25, -0.88), fill: c-blue, stroke: none)
  content((x0 + 0.33, -0.965), anchor: "west", text(size: 7pt, fill: luma(35))[积极回应（非常同意＋同意）])
  rect((x0 + 4.25, -1.05), (x0 + 4.5, -0.88), fill: c-orange, stroke: none)
  content((x0 + 4.58, -0.965), anchor: "west", text(size: 7pt, fill: luma(35))[消极回应（中立＋不同意＋非常不同意）])
})

// ============================================================
//  图 7.1  变革理论示意图
// ============================================================
#let fig-theory-change = canvas({
  import draw: *
  // 外圈四象限圆
  let r = 2.45
  let cx = 0.0
  let cy = 0.0
  let quad(a0, a1, fill) = {
    let n = 30
    let pts = range(n + 1).map(i => {
      let a = (a0 + (a1 - a0) * i / n) * 1deg
      (cx + r * calc.cos(a), cy + r * calc.sin(a))
    })
    line((cx, cy), ..pts, close: true, fill: fill, stroke: none)
  }
  quad(0, 90, rgb("#5b9bd5"))
  quad(90, 180, rgb("#9dc3e6"))
  quad(180, 270, rgb("#bdd7ee"))
  quad(270, 360, rgb("#2e75b6"))
  // 白色十字分隔与弧线
  line((cx - r, 0), (cx + r, 0), stroke: 1.6pt + white)
  line((cx, -r), (cx, r), stroke: 1.6pt + white)
  // 中心两条循环箭头
  line((-0.55, 0.28), (0.0, 0.62), (0.55, 0.28), mark: (end: "stealth", fill: rgb("#ed7d31")), stroke: 2.2pt + rgb("#ed7d31"))
  line((0.55, -0.28), (0.0, -0.62), (-0.55, -0.28), mark: (end: "stealth", fill: rgb("#ed7d31")), stroke: 2.2pt + rgb("#ed7d31"))
  // 圆内四象限文字
  content((-1.15, 1.3), anchor: "center",
    text(size: 5.7pt, fill: luma(20), align(center)[利益相关者提供资金，\ 帮助为幼儿提供图书，\ 培养阅读习惯]))
  content((1.2, 1.3), anchor: "center",
    text(size: 5.7pt, fill: luma(20), align(center)[提高社区对儿童\ 教育事务的参与]))
  content((-1.15, -1.35), anchor: "center",
    text(size: 5.7pt, fill: luma(15), align(center)[影响：\ 普遍识字]))
  content((1.2, -1.35), anchor: "center",
    text(size: 5.7pt, fill: white, align(center)[结果：\ 识字水平提高]))
  // 左上框：投入
  let frame(x0, y0, x1, y1, title, body, col) = {
    rect((x0, y0), (x1, y1), fill: white, stroke: 1.0pt + col, radius: 0.08)
    content(((x0 + x1) / 2, y1 - 0.24), anchor: "center", text(size: 7.4pt, weight: "bold", fill: col, title))
    content((x0 + 0.18, y1 - 0.52), anchor: "north-west", text(size: 5.9pt, fill: luma(30), body))
  }
  frame(-5.55, 2.15, -2.25, 4.0, [投入], [• 支持公共图书馆，促进普遍教育；\ • 提高小学儿童入学率], rgb("#c00000"))
  frame(2.25, 2.15, 5.25, 4.0, [产出], [• 提高社区成员的阅读技能], rgb("#548235"))
  frame(-5.65, -4.05, -2.25, -2.2, [成果], [• 减少贫困；\ • 提高环境意识；\ • 公平的经济增长], rgb("#1f4e79"))
  frame(2.25, -3.4, 5.25, -1.55, [影响], [• 对经济机会的认识], rgb("#bf8f00"))
})

// ============================================================
//  图 8.1  图书馆使用的数字媒体平台
// ============================================================
#let hbar-fig(title, items, maxv: 15, bar-color: c-blue, unit: "") = {
  // items: ((标签, 数值), ...)
  canvas({
    import draw: *
    let n = items.len()
    let dy = 0.52
    let ytop = (n - 1) * dy / 2
    let x0 = -2.0
    let sw = 5.0 / maxv
    if title != none {
      content((x0 + 2.5, ytop + 0.62), anchor: "center", text(size: 9pt, weight: "bold", fill: luma(35), title))
    }
    for (i, it) in items.enumerate() {
      let (lab, v) = it
      let y = ytop - i * dy
      content((x0 - 0.12, y), anchor: "east", text(size: 7.0pt, fill: luma(30), lab))
      rect((x0, y - 0.16), (x0 + v * sw, y + 0.16), fill: bar-color, stroke: none)
      content((x0 + v * sw + 0.1, y), anchor: "west", text(size: 6.8pt, weight: "bold", fill: luma(35), str(v) + unit))
    }
    line((x0, ytop + 0.32), (x0, -ytop - 0.32), stroke: 0.7pt + luma(50))
    line((x0, -ytop - 0.32), (x0 + maxv * sw, -ytop - 0.32), stroke: 0.7pt + luma(50))
    for k in range(0, maxv + 1) {
      if calc.rem(k, 5) == 0 {
        line((x0 + k * sw, -ytop - 0.32), (x0 + k * sw, -ytop - 0.27), stroke: 0.6pt + luma(50))
        content((x0 + k * sw, -ytop - 0.5), anchor: "center", text(size: 6.4pt, fill: luma(45), str(k)))
      }
    }
  })
}

#let fig-dmp-use = hbar-fig(none, (
  ([Facebook], 14),
  ([图书馆网站], 13),
  ([Twitter], 10),
  ([在线学习门户], 1),
), maxv: 15)

#let fig-content-types = hbar-fig(none, (
  ([新购置], 6),
  ([新数据库与新购置], 5),
  ([推广新服务], 4),
  ([电子资源推广], 4),
  ([公告], 4),
  ([图书馆产品与服务], 3),
  ([图书馆活动], 2),
  ([开放时间信息], 2),
  ([学术信息], 1),
  ([教程], 1),
  ([图书馆新发展], 1),
  ([培训日历], 1),
), maxv: 6)

#let fig-content-policies = pie-fig(none, (
  (14, c-yellow, [机构知识库政策], [14]),
  (11, c-gray, [大学 ICT 政策], [11]),
  (9, c-orange, [图书馆 ICT 政策], [9]),
  (4, c-blue, [社交媒体政策], [4]),
), radius: 1.5, cx: -2.4, legend-x: 0.55)

#let fig-content-challenges = hbar-fig(none, (
  ([缺乏政策], 7),
  ([缺乏熟练人员], 7),
  ([没有挑战], 4),
  ([官僚主义过多], 3),
  ([技术术语过多], 2),
), maxv: 8)

// ============================================================
//  第 11 章饼图（图 11.1—11.8）
// ============================================================
// 第 11 章统一配色：同意=蓝，非常同意=绿，中立=紫，不同意=红，非常不同意=橙
#let fig-pie-11-1 = pie-fig(none, (
  (48.6, c-green, [非常同意], [48.6%]),
  (42.9, c-blue, [同意], [42.9%]),
  (5.7, c-orange, [非常不同意], [5.7%]),
  (2.9, c-purple, [中立], [2.9%]),
))
#let fig-pie-11-2 = pie-fig(none, (
  (42.9, c-purple, [非常同意], [42.9%]),
  (31.4, c-green, [同意], [31.4%]),
  (22.9, c-yellow, [中立], [22.9%]),
  (2.8, c-blue, [非常不同意], [2.8%]),
  (0, c-orange, [不同意], [0%]),
))
#let fig-pie-11-3 = pie-fig(none, (
  (48.6, c-green, [非常同意], [48.6%]),
  (34.3, c-blue, [同意], [34.3%]),
  (17.1, c-purple, [中立], [17.1%]),
))
#let fig-bar-11-4 = canvas({
  import draw: *
  let vals = (2.9, 2.9, 0.0, 5.7, 8.6, 14.3, 14.3, 22.9, 8.6, 20.0)
  let x0 = -3.4
  let sw = 0.62
  let yh = 2.6
  let ypos(v) = v / 25 * yh
  for k in range(0, 26) {
    if calc.rem(k, 5) == 0 {
      let yy = k / 25 * yh
      line((x0 - 0.35, yy), (x0 + 10 * sw - 0.1, yy), stroke: 0.45pt + luma(205))
      content((x0 - 0.5, yy), anchor: "east", text(size: 6.4pt, fill: luma(45), str(k) + "%"))
    }
  }
  for (i, v) in vals.enumerate() {
    let x = x0 + i * sw
    rect((x, 0), (x + 0.42, ypos(v)), fill: c-blue, stroke: none)
    if v > 0 {
      content((x + 0.21, ypos(v) + 0.16), anchor: "center", text(size: 5.8pt, fill: luma(35), str(v) + "%"))
    }
    content((x + 0.21, -0.25), anchor: "center", text(size: 6.6pt, fill: luma(30), str(i + 1)))
  }
  line((x0 - 0.35, 0), (x0 + 10 * sw - 0.1, 0), stroke: 0.7pt + luma(45))
  line((x0 - 0.35, 0), (x0 - 0.35, yh + 0.1), stroke: 0.7pt + luma(45))
  content((0, -0.65), anchor: "center", text(size: 7.6pt, weight: "bold", fill: luma(35))[评分（1—10）])
})
#let fig-pie-11-5 = pie-fig(none, (
  (40.0, c-green, [非常同意], [40%]),
  (37.1, c-blue, [同意], [37.1%]),
  (20.0, c-purple, [中立], [20%]),
  (2.9, c-blue, [非常不同意], [2.9%]),
))
#let fig-pie-11-6 = pie-fig(none, (
  (45.7, c-blue, [同意], [45.7%]),
  (22.9, c-green, [非常同意], [22.9%]),
  (14.3, c-purple, [中立], [14.3%]),
  (8.6, c-orange, [不同意], [8.6%]),
  (8.6, c-red, [非常不同意], [8.6%]),
))
#let fig-pie-11-7 = pie-fig(none, (
  (25.7, c-blue, [同意], [25.7%]),
  (28.6, c-purple, [中立], [28.6%]),
  (22.9, c-orange, [不同意], [22.9%]),
  (20.0, c-red, [非常不同意], [20%]),
  (2.9, c-green, [非常同意], [2.9%]),
))
#let fig-pie-11-8 = pie-fig(none, (
  (73.5, c-green, [非常同意], [73.5%]),
  (23.5, c-blue, [同意], [23.5%]),
  (2.9, c-orange, [非常不同意], [2.9%]),
))

// ============================================================
//  第 12 章图（图 12.1—12.8）
// ============================================================
#let fig-pie-12-1 = pie-fig(none, (
  (61.5, c-blue, [公立机构], [61.5%]),
  (38.5, c-orange, [私立机构], [38.5%]),
))
#let fig-pie-12-2 = pie-fig(none, (
  (74.3, c-blue, [大学], [74.3%]),
  (20.2, c-orange, [理工学院], [20.2%]),
  (5.5, c-gray, [教育学院], [5.5%]),
))
#let fig-pie-12-3 = pie-fig(none, (
  (63.3, c-blue, [20 年以上], [63.3%]),
  (19.3, c-orange, [0—5 年], [19.3%]),
  (9.2, c-gray, [11—15 年], [9.2%]),
  (4.6, c-yellow, [6—10 年], [4.6%]),
  (3.7, c-green, [16—20 年], [3.7%]),
))
#let fig-pie-12-4 = pie-fig(none, (
  (79.8, c-blue, [本科生], [79.8%]),
  (20.2, c-orange, [研究生], [20.2%]),
))
#let fig-pie-12-5 = pie-fig(none, (
  (46.8, c-purple, [至少拥有下列两种设备], [46.8%]),
  (36.7, c-orange, [智能手机], [36.7%]),
  (11.0, c-red, [笔记本电脑], [11%]),
  (3.7, c-blue, [台式计算机], [3.7%]),
  (0, c-green, [平板电脑], [0%]),
), radius: 1.5)
#let fig-pie-12-7 = pie-fig(none, (
  (46.8, c-purple, [至少拥有下列两种设备], [46.8%]),
  (36.7, c-orange, [智能手机], [36.7%]),
  (11.0, c-red, [笔记本电脑], [11%]),
  (3.7, c-blue, [台式计算机], [3.7%]),
  (0, c-green, [平板电脑], [0%]),
), radius: 1.5)
#let fig-pie-12-8 = pie-fig(none, (
  (56.9, c-orange, [通过个人手机热点], [56.9%]),
  (26.6, c-purple, [至少使用下列两种方式], [26.6%]),
  (14.7, c-blue, [家中可接入 Wi-Fi], [14.7%]),
  (2.0, c-green, [通过机构 Wi-Fi], [2%]),
  (0, c-red, [使用公共 Wi-Fi], [0%]),
), radius: 1.5)
#let fig-bar-12-6 = canvas({
  import draw: *
  let items = (
    ("WhatsApp", 28), ("电子邮件", 0), ("Zoom", 16), ("Google Classroom", 6),
    ("Google Meet", 3), ("短信", 0), ("Microsoft Teams", 2),
    ("上述两种或以上", 22), ("无（不适用）", 29), ("其他", 6),
  )
  let n = items.len()
  let x0 = -4.1
  let sw = 0.78
  let yh = 2.5
  let ypos(v) = v / 30 * yh
  for k in range(0, 31) {
    if calc.rem(k, 5) == 0 {
      let yy = k / 30 * yh
      line((x0 - 0.25, yy), (x0 + n * sw - 0.05, yy), stroke: 0.45pt + luma(205))
      content((x0 - 0.36, yy), anchor: "east", text(size: 6.3pt, fill: luma(45), str(k)))
    }
  }
  for (i, it) in items.enumerate() {
    let (lab, v) = it
    let x = x0 + i * sw
    rect((x, 0), (x + 0.48, ypos(v)), fill: c-lblue, stroke: none)
    content((x + 0.24, ypos(v) + 0.14), anchor: "center", text(size: 6.0pt, weight: "bold", fill: luma(35), str(v)))
    content((x + 0.24, -0.42), anchor: "center", angle: -55deg, text(size: 5.6pt, fill: luma(30), lab))
  }
  line((x0 - 0.25, 0), (x0 + n * sw - 0.05, 0), stroke: 0.7pt + luma(45))
  line((x0 - 0.25, 0), (x0 - 0.25, yh + 0.1), stroke: 0.7pt + luma(45))
})
