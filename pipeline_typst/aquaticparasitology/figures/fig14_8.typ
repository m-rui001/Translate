// 图 14.8 在常规监测中实施基于 eDNA 寄生虫检测的路径（3×3 流程框图）
// 原图 1670 × 1390 px。坐标沿用原图像素（左上原点、y 向下），由 P(x, y) 换算为 CeTZ 坐标。
// 全部方框边线、文字行位置均按原图逐像素量取（框线检测 + 文字行带检测），不引用位图。
#set page(width: 15.0cm, height: 12.485cm, margin: 0pt)
#set text(font: ("Segoe UI", "Arial"), size: 7.85pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1390
#let u = 15.0cm / W
#let P(x, y) = (x * u, -(y * u))

// 字号（pt）：1pt ≈ 3.93 px（15cm/1670px 画布）
#let FS-TITLE = 13.5pt
#let FS-HEAD = 7.7pt
#let FS-BODY = 7.45pt

#let LINE = rgb("#111111")

// 文字助手：x 为左缘，bt 为原图文字行带顶（ny 为行带中 y），默认左对齐
#let L(x, bt, body, size: FS-BODY, bold: false) = draw.content(
  P(x, bt),
  text(size: size, weight: if bold { "bold" } else { "regular" }, fill: LINE, body),
  anchor: "north-west",
)

// 居中文字（用于中央列方框内的居中标题）
#let C(xc, bt, body, size: FS-BODY, bold: false) = draw.content(
  P(xc, bt - 5),
  text(size: size, weight: if bold { "bold" } else { "regular" }, fill: LINE, body),
  anchor: "north",
)

// 矩形框：四边黑色实线，线宽约 5px ≈ 1.27pt
#let boxb(x0, y0, x1, y1) = draw.rect(
  P(x0, y0), P(x1, y1),
  fill: none,
  stroke: (paint: LINE, thickness: 1.5pt),
)

// 水平箭头：a→b（a 为尾端，b 为尖端）；空心三角箭头（原图为开叉三角轮廓）
#let arrow-h(xa, xb, y, dir: 1) = {
  // dir = 1：箭头向右（尖在 xb）；dir = -1：箭头向左（尖在 xb）
  let head-w = 33   // 三角底宽（px）
  let head-l = 36   // 三角长（px）
  let tip = xb
  let base = xb - dir * head-l
  draw.line(P(xa, y), P(base, y), stroke: (paint: LINE, thickness: 1.5pt))
  draw.line(
    P(base, y - head-w / 2), P(tip, y), P(base, y + head-w / 2),
    close: true, fill: none, stroke: (paint: LINE, thickness: 1.5pt),
  )
}

// 竖直箭头（自上而下）：顶部为 T 形横杆，底部为空心三角箭头
#let arrow-v(x, yt, yb) = {
  let head-w = 34
  let head-l = 36
  let base = yb - head-l
  draw.line(P(x - 26, yt), P(x + 26, yt), stroke: (paint: LINE, thickness: 1.5pt)) // 顶部横杆
  draw.line(P(x, yt), P(x, base), stroke: (paint: LINE, thickness: 1.5pt))
  draw.line(
    P(x - head-w / 2, base), P(x, yb), P(x + head-w / 2, base),
    close: true, fill: none, stroke: (paint: LINE, thickness: 1.5pt),
  )
}

#context canvas({
  // 白色满幅底板，固定包围盒
  draw.rect((0pt, 0pt), (15.0cm, -12.485cm), fill: white, stroke: none)

  // ───────────── 顶部两栏大标题 ─────────────
  L(20, 12, [服务提供者/], size: FS-TITLE, bold: true)
  L(20, 78, [研究者], size: FS-TITLE, bold: true)
  L(1189, 14, [政策制定者/], size: FS-TITLE, bold: true)
  L(1189, 80, [管理部门], size: FS-TITLE, bold: true)

  // ───────────── 左列：服务提供方 / 研究者（3 个方框） ─────────────
  boxb(3, 148, 505, 461)
  L(24, 164, [适当的检测方法验证：], bold: true, size: FS-HEAD)
  L(24, 233, [1. 明确的目的与])
  L(24, 267, [应用])
  L(24, 306, [2. 灵敏度与特异性测试])
  L(24, 345, [3. 野外测试])
  L(24, 384, [4. 检测限与])
  L(24, 418, [适用范围评估])

  boxb(3, 589, 505, 872)
  L(24, 608, [1. 制定并维护])
  L(24, 641, [规程，以尽量减少])
  L(24, 675, [eDNA 规程的 I 类和])
  L(24, 711, [II 类错误])
  L(24, 749, [2. 将方法和结果恰当])
  L(24, 783, [转化给最终用户并])
  L(24, 817, [用于决策])

  boxb(3, 1000, 505, 1245)
  L(24, 1016, [检测方法的], bold: true, size: FS-HEAD)
  L(24, 1050, [管理与维护：], bold: true, size: FS-HEAD)
  L(24, 1120, [1. 方法与检测审核])
  L(24, 1159, [2. 能力验证])
  L(24, 1198, [3. 认证认可])

  // ───────────── 中央列：共识与行动（3 个方框） ─────────────
  boxb(600, 283, 1075, 388)
  C(837, 302, [检测方法与])
  C(837, 336, [规程的开发])

  boxb(600, 589, 1075, 873)
  L(635, 605, [理解管理措施：], bold: true, size: FS-HEAD)
  L(621, 712, [1. I 类和 II 类错误])
  L(621, 749, [2. 合理的采样设计])
  L(621, 786, [3. 使用适当对照以尽量减少])
  L(621, 818, [交叉污染])

  boxb(600, 1000, 1075, 1387)
  L(635, 1017, [可实施的], bold: true, size: FS-HEAD)
  L(635, 1051, [行动措施：], bold: true, size: FS-HEAD)
  L(625, 1121, [1. 使 eDNA 结果能够])
  L(625, 1156, [付诸行动的框架])
  L(625, 1199, [2. 检测方法维护与])
  L(625, 1233, [能力验证])
  L(625, 1277, [3. eDNA 应用与用途的])
  L(625, 1311, [监管框架])

  // ───────────── 右列：政策制定者 / 管理部门（3 个方框） ─────────────
  boxb(1164, 148, 1666, 461)
  L(1188, 164, [在适当管理机构], bold: true, size: FS-HEAD)
  L(1188, 198, [或政策下对检测], bold: true, size: FS-HEAD)
  L(1188, 232, [方法和规程的认可：], bold: true, size: FS-HEAD)
  L(1188, 301, [认可 eDNA 管理])
  L(1188, 335, [机构])
  L(1188, 371, [认可 eDNA 组合的])
  L(1188, 403, [认证])

  boxb(1164, 586, 1666, 770)
  L(1188, 608, [评估使用 eDNA 方法支持])
  L(1188, 643, [决策时 I 类与 II 类错误])
  L(1188, 677, [增多的风险])
  L(1188, 711, [])

  boxb(1164, 1000, 1666, 1216)
  L(1187, 1017, [eDNA 应用风险分析], bold: true, size: FS-HEAD)
  L(1187, 1052, [以补充：], bold: true, size: FS-HEAD)
  L(1187, 1122, [1. 非监管应用])
  L(1187, 1161, [2. 监管应用])

  // ───────────── 箭头：左右两列汇入中央列 ─────────────
  arrow-h(510, 580, 339, dir: 1)     // 左上 → 中上
  arrow-h(1159, 1089, 339, dir: -1)  // 右上 → 中上（向左）
  arrow-h(510, 580, 697, dir: 1)     // 左中 → 中中
  arrow-h(1159, 1089, 669, dir: -1)  // 右中 → 中中（向左）
  arrow-h(510, 580, 1108, dir: 1)    // 左下 → 中下
  arrow-h(1159, 1089, 1108, dir: -1) // 右下 → 中下（向左）

  // ───────────── 中央列纵向递进箭头 ─────────────
  arrow-v(837, 410, 557)  // 开发 → 理解
  arrow-v(837, 887, 972)  // 理解 → 行动
})
