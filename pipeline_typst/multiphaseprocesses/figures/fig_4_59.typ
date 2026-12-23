// =====================================================================
// 图 4.59 —— 多相反应过程开发的方法学流程图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_59.png（919×1062 px）
//
// 自上而下四个层次：
//   1. 流程概念：多相反应器 → 换热器 → 沉降分离器 → 膜/过滤单元（含循环线）；
//   2. 识别运营挑战 - 系统性系统分析：化学基质 / 相行为 / 反应动力学
//      →（分析）实验室设备规模 ↔ 简缩植物 → 挑战 C1…Cn；
//   3. 解决方案策略：为C衍生和实施定制方法：
//      工艺设计（反应堆单元 / 分离 / 循环）↔ 过程操作与控制
//      （全系统建模：分析-软传感器、模拟-学业、动态-优化）；
//   4. 概念验证：工厂装置剪影。
// 所有框、箭头与文字坐标均取自原图像素，由 P(x, y) 换算为 cm（y 向上）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：16 cm 宽，按原图比例 919 : 1062
#let W = 16
#let u = W / 919
#set page(width: W * 1cm, height: 1062 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn", cjk-latin-spacing: none)

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-ink   = rgb("#1A1A1A")
#let c-grey  = rgb("#B5B5B3") // 大面板底色
#let c-pill  = rgb("#D9D9D7") // 浅灰胶囊条
#let c-blue  = rgb("#0EAEE5") // 反应器/分离器中的水相
#let c-yellow = rgb("#FDBD29") // 有机相 / 过滤单元

// 文字样式
#let title-text(body) = text(size: 13.5pt, fill: c-ink, body)
#let head-text(body) = text(size: 13pt, fill: c-ink, body)
#let label-text(body) = text(size: 11.5pt, fill: c-ink, body)
#let small-text(body) = text(size: 10pt, fill: c-ink, body)
#let big-text(body) = text(size: 16pt, fill: c-ink, body)

// 基本样式
#let box-stroke = stroke(paint: c-ink, thickness: 1pt)
#let arrow-stroke = stroke(paint: c-ink, thickness: 1.1pt)

// 直线箭头：从 (x1,y1) 指向 (x2,y2)，自动在终点画 V 形箭头
#let arrow(x1, y1, x2, y2, size: 9) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: arrow-stroke)
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  // 箭头两翼：从终点沿反方向退回 size，再向两侧偏移 size*0.55
  let bx = x2 - ux * size
  let by = y2 - uy * size
  let nx = -uy * size * 0.55
  let ny = ux * size * 0.55
  draw.line(P(bx + nx, by + ny), P(x2, y2), P(bx - nx, by - ny), stroke: arrow-stroke)
}

// 胶囊形白色条（两端半圆）
#let pill(x0, y0, x1, y1, fill: white, title: none, fs: 11.5pt) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: ((y1 - y0) / 2) * u,
    fill: fill, stroke: none)
  if title != none {
    draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: fs, fill: c-ink, title), anchor: "center")
  }
}

#canvas({
  // 白色背景，固定画布边界
  draw.rect(P(0, 0), P(919, 1062), fill: white, stroke: none)

  // =================================================================
  // 1. 顶层圆角框：流程概念
  // =================================================================
  draw.rect(P(240, 12), P(650, 208), radius: 18 * u, stroke: box-stroke)
  draw.content(P(445, 46), title-text[流程概念], anchor: "center")

  // 反应器（蓝色多相釜，底部半圆）
  draw.rect(P(296, 76), P(368, 150), fill: c-blue, stroke: box-stroke)
  draw.arc(P(296, 150), start: 180deg, stop: 360deg, radius: (36 * u, 22 * u),
    fill: c-blue, stroke: stroke(paint: c-ink, thickness: 1pt))
  // 反应器内：黄色分散相小点 + 白色六边形（气相/颗粒）
  for (dx, dy) in ((304, 86), (322, 92), (350, 88), (360, 102), (340, 104),
      (308, 112), (312, 140), (352, 136), (356, 156), (338, 162), (306, 166), (324, 168)) {
    draw.circle(P(dx, dy), radius: 2.2 * u, fill: c-yellow, stroke: none)
  }
  for cy in (96, 124, 152) {
    let pts = (0, 1, 2, 3, 4, 5).map(k => {
      let a = k * 60deg
      P(332 + 12 * calc.cos(a), cy + 9 * calc.sin(a))
    })
    draw.line(..pts, close: true, fill: white, stroke: stroke(paint: c-ink, thickness: 0.8pt))
  }
  // 三条进料箭头
  for y in (100, 124, 148) {
    arrow(248, y, 292, y)
  }
  // 反应器 → 换热器
  arrow(370, 124, 392, 124)
  // 换热器：圆形 + 内部折线
  draw.circle(P(412, 124), radius: 19 * u, fill: white, stroke: box-stroke)
  {
    let pts = range(0, 9).map(k => P(398 + k * 3.4, 124 + (if calc.even(k) { -8 } else { 8 })))
    draw.line(..pts, stroke: stroke(paint: c-ink, thickness: 0.9pt))
  }
  draw.line(P(398, 100), P(398, 108), stroke: arrow-stroke)
  draw.line(P(426, 100), P(426, 108), stroke: arrow-stroke)
  // 换热器 → 沉降分离器
  arrow(432, 124, 452, 124)
  // 沉降分离器：上层黄色有机相、下层蓝色水相（带分散点）
  draw.rect(P(455, 94), P(520, 124), fill: c-yellow, stroke: none)
  draw.rect(P(455, 124), P(520, 152), fill: c-blue, stroke: none)
  draw.rect(P(455, 94), P(520, 152), stroke: box-stroke)
  for (dx, dy) in ((464, 140), (472, 146), (488, 143), (506, 145), (458, 116), (474, 113), (502, 114)) {
    draw.circle(P(dx, dy), radius: 2.2 * u, fill: c-yellow, stroke: none)
  }
  for (dx, dy) in ((480, 140), (496, 137), (510, 147)) {
    draw.circle(P(dx, dy), radius: 3 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 0.6pt))
  }
  // 分离器 → 过滤单元
  arrow(522, 124, 547, 124)
  // 过滤/膜单元：黄色方块 + 对角线
  draw.rect(P(548, 88), P(600, 140), fill: c-yellow, stroke: box-stroke)
  draw.line(P(548, 140), P(600, 88), stroke: box-stroke)
  // 产物出口
  arrow(602, 110, 640, 110)
  // 回流线 1：过滤单元底 → 右 → 上 → 分离器底
  draw.line(P(574, 140), P(574, 168), P(536, 168), P(536, 152), stroke: arrow-stroke)
  draw.line(P(536, 158), P(536, 152), P(531, 158), stroke: arrow-stroke)
  // 回流线 2：分离器底 → 下 → 左 → 反应器底
  draw.line(P(488, 152), P(488, 190), P(332, 190), P(332, 178), stroke: arrow-stroke)
  draw.line(P(328, 182), P(332, 176), P(336, 182), stroke: arrow-stroke)

  // 顶部框 → 下方大容器
  arrow(443, 226, 443, 250)

  // =================================================================
  // 2. 大圆角容器（包含第 2、3 部分）
  // =================================================================
  draw.rect(P(13, 253), P(903, 752), radius: 20 * u, stroke: box-stroke)

  // ---------------- 灰色面板 1：识别运营挑战 ----------------
  draw.rect(P(35, 277), P(885, 465), radius: 8 * u, fill: c-grey, stroke: none)
  draw.content(P(43, 302), head-text[识别运营挑战 - 系统性系统分析], anchor: "west")
  // 左侧三条白色胶囊
  pill(48, 327, 246, 351, fill: white)
  draw.content(P(60, 339), label-text[化学基质], anchor: "west")
  pill(48, 373, 246, 397, fill: rgb("#E9E9E7"))
  draw.content(P(60, 385), label-text[相行为], anchor: "west")
  pill(48, 419, 246, 443, fill: white)
  draw.content(P(60, 431), label-text[反应动力学], anchor: "west")
  // 三条胶囊 → 汇总箭头
  draw.line(P(250, 339), P(270, 339), P(270, 431), P(250, 431), stroke: arrow-stroke)
  draw.line(P(270, 385), P(290, 385), stroke: arrow-stroke)
  arrow(280, 385, 300, 385)
  // 中央白色圆角框（实验室 ↔ 简缩植物）
  draw.rect(P(321, 299), P(599, 455), radius: 16 * u, fill: white, stroke: none)
  // 两个灰色小底块
  draw.rect(P(334, 362), P(432, 438), radius: 12 * u, fill: c-grey, stroke: none)
  draw.rect(P(500, 344), P(582, 452), radius: 12 * u, fill: c-grey, stroke: none)
  draw.content(P(352, 378), label-text[实验室], anchor: "west")
  draw.content(P(352, 406), label-text[设备规模], anchor: "west")
  draw.content(P(541, 364), big-text[简缩], anchor: "center")
  draw.content(P(541, 404), big-text[植物], anchor: "center")
  // “分析”与两框之间的双向箭头
  draw.content(P(442, 316), label-text[分析], anchor: "center")
  draw.line(P(390, 334), P(390, 362), stroke: arrow-stroke)
  draw.line(P(382, 352), P(390, 364), P(398, 352), stroke: arrow-stroke)
  draw.line(P(390, 334), P(530, 334), stroke: arrow-stroke)
  draw.line(P(530, 334), P(530, 344), stroke: arrow-stroke)
  draw.line(P(522, 338), P(530, 346), P(538, 338), stroke: arrow-stroke)
  // 底部的回路箭头（简缩植物 → 实验室）
  draw.line(P(530, 448), P(530, 448), stroke: arrow-stroke)
  draw.line(P(540, 448), P(390, 448), stroke: arrow-stroke)
  draw.line(P(390, 448), P(390, 440), stroke: arrow-stroke)
  draw.line(P(382, 442), P(390, 434), P(398, 442), stroke: arrow-stroke)
  // 中央框 → 右侧三个挑战
  draw.line(P(599, 398), P(660, 398), stroke: arrow-stroke)
  draw.line(P(660, 348), P(660, 440), stroke: arrow-stroke)
  for y in (348, 394, 440) {
    arrow(658, y, 682, y)
  }
  // 三个挑战胶囊
  pill(686, 336, 880, 360, fill: white)
  draw.content(P(700, 348), label-text[挑战 Ci], anchor: "west")
  pill(686, 382, 880, 406, fill: rgb("#E9E9E7"))
  draw.content(P(700, 394), label-text[挑战 C2], anchor: "west")
  pill(686, 428, 880, 452, fill: white)
  draw.content(P(700, 440), label-text[挑战 Cn], anchor: "west")

  // 标题重新压在白色分析框之上（原图中标题位于最上层）
  draw.content(P(43, 302), head-text[识别运营挑战 - 系统性系统分析], anchor: "west")

  // 面板 1 → 面板 2 的向下箭头
  arrow(443, 478, 443, 505)

  // ---------------- 灰色面板 2：解决方案策略 ----------------
  draw.rect(P(35, 530), P(885, 723), radius: 8 * u, fill: c-grey, stroke: none)
  draw.content(P(43, 548), head-text[解决方案策略：为C衍生和实施定制方法。], anchor: "west")

  // 左侧白框：工艺设计
  draw.rect(P(42, 569), P(261, 723), radius: 14 * u, fill: white, stroke: none)
  draw.content(P(76, 584), label-text[工艺设计], anchor: "west")
  pill(72, 597, 230, 621, fill: c-grey)
  draw.content(P(84, 609), label-text[反应堆单元], anchor: "west")
  pill(72, 627, 230, 651, fill: white)
  draw.content(P(84, 639), label-text[分离], anchor: "west")
  pill(72, 657, 230, 681, fill: c-grey)
  draw.content(P(84, 669), label-text[循环], anchor: "west")

  // 左右两框之间的双向箭头
  arrow(268, 597, 332, 597)
  arrow(332, 636, 268, 636)

  // 右侧白框：过程操作与控制
  draw.rect(P(345, 569), P(880, 723), radius: 14 * u, fill: white, stroke: none)
  draw.content(P(620, 584), label-text[过程操作与控制], anchor: "center")
  // 大灰胶囊：全系统建模
  pill(478, 600, 740, 640, fill: c-grey)
  draw.content(P(609, 620), big-text[全系统建模], anchor: "center")
  // 从“全系统建模”向下分出的连接线
  draw.line(P(465, 652), P(795, 652), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(609, 640), P(609, 652), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  for x in (575, 745) {
    draw.line(P(x, 646), P(x, 658), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  }
  // 三个子项（灰色小底块 + 上下两行文字）
  draw.rect(P(353, 654), P(425, 688), radius: 10 * u, fill: c-grey, stroke: none)
  draw.content(P(365, 660), small-text[分析], anchor: "west")
  draw.content(P(365, 681), small-text[软传感器], anchor: "west")
  draw.rect(P(528, 654), P(600, 688), radius: 10 * u, fill: c-grey, stroke: none)
  draw.content(P(540, 660), small-text[模拟], anchor: "west")
  draw.content(P(540, 681), small-text[学业], anchor: "west")
  draw.rect(P(710, 646), P(822, 688), radius: 10 * u, fill: c-grey, stroke: none)
  draw.content(P(722, 654), small-text[动态], anchor: "west")
  draw.content(P(722, 681), small-text[优化], anchor: "west")

  // 大容器 → 下方装置
  arrow(443, 766, 443, 800)

  // =================================================================
  // 3. 工厂装置剪影（概念验证）
  // =================================================================
  // 地面基线
  draw.rect(P(255, 987), P(630, 992), fill: c-ink, stroke: none)
  // 左侧小罐
  draw.rect(P(263, 900), P(305, 987), fill: c-ink, stroke: none)
  draw.rect(P(263, 894), P(305, 900), fill: c-ink, stroke: none)
  // 三座立式塔器（圆顶 + 圆弧底）
  let vessel(xc, top, w, bot) = {
    let hw = w / 2
    draw.rect(P(xc - hw, top + 10), P(xc + hw, bot - 6), fill: c-ink, stroke: none)
    draw.arc(P(xc + hw, top + 10), start: 0deg, stop: 180deg, radius: (hw * u, 10 * u),
      fill: c-ink, stroke: none)
    draw.arc(P(xc - hw, bot - 6), start: 180deg, stop: 360deg, radius: (hw * u, 8 * u),
      fill: c-ink, stroke: none)
    // 内部液位/塔板横线（留白）
    for k in (0.35, 0.5, 0.65) {
      let y = top + (bot - top) * k
      draw.rect(P(xc - hw + 6, y), P(xc + hw - 6, y + 2.5), fill: white, stroke: none)
    }
  }
  vessel(345, 832, 46, 982)
  vessel(401, 840, 46, 982)
  vessel(459, 820, 46, 982)
  // 卧式储罐（右侧）
  draw.rect(P(470, 890), P(548, 978), radius: 20 * u, fill: c-ink, stroke: none)
  draw.rect(P(470, 912), P(548, 926), fill: white, stroke: none)
  // 最右小方罐
  draw.rect(P(578, 886), P(620, 958), fill: c-ink, stroke: none)
  // 连接管道（黑色粗线）
  draw.line(P(340, 824), P(340, 812), P(388, 812), P(388, 832), stroke: stroke(paint: c-ink, thickness: 2.2pt))
  draw.line(P(395, 830), P(395, 806), P(450, 806), P(450, 812), stroke: stroke(paint: c-ink, thickness: 2.2pt))
  draw.line(P(462, 810), P(462, 796), P(560, 796), P(560, 890), stroke: stroke(paint: c-ink, thickness: 2.2pt))
  draw.line(P(548, 900), P(572, 900), P(572, 886), stroke: stroke(paint: c-ink, thickness: 2.2pt))
  draw.line(P(600, 958), P(600, 976), P(560, 976), stroke: stroke(paint: c-ink, thickness: 2.2pt))
  // 支腿
  for x in (325, 365, 385, 425, 443, 483, 520) {
    draw.line(P(x, 975), P(x - 5, 990), stroke: stroke(paint: c-ink, thickness: 2pt))
  }

  // 底部文字：概念验证
  draw.content(P(443, 1030), text(size: 16pt, fill: c-ink)[概念验证], anchor: "center")
})
