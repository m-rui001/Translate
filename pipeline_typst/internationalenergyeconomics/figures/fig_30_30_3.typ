// =====================================================================
// 图 30.3 —— 数字化在电力价值链各环节的应用与收益（信息图）
// 原图：fig_30_30_3.png（884×299 px）
// 四栏：Generation / Trading / Transmission & distribution / Retail；
// 上部深蓝表头 + 项目符号文字，底部为简化电力系统全景示意（烟囱、风机、
// 光伏、铁塔、卡车、建筑、居民房、电动汽车）。插画为矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 884
#let H0 = 299
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

#let c-navy = rgb("#26346B")
#let c-grey = rgb("#BFC3CE")
#let c-orange = rgb("#E8892B")

// 项目符号文字块辅助：逐行按原图摆放
#let lines(x, y0, lh, rows, size: 6.4pt) = {
  for (i, r) in rows.enumerate() {
    txt(x, y0 + i * lh, r, size: size, anchor: "west")
  }
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // ============ 四个表头 ============
  let heads = (("发电", 6, 222), ("交易", 234, 434), ("输电与配电", 446, 649), ("零售", 661, 879))
  for (name, x0, x1) in heads {
    draw.rect(P(x0, 4), P(x1, 42), fill: c-navy, stroke: none)
    txt((x0 + x1) / 2, 23, name, size: 9pt, fill: white, weight: "bold")
  }

  // ============ 四栏项目文字 ============
  lines(8, 54, 15, (
    "• 优化燃料与备件", "采购与库存管理",
  ))
  lines(8, 96, 15, (
    "• 预防性与状态监测", "维护，并与未来", "市场状况挂钩",
  ))

  lines(238, 54, 15, (
    "• 通过大数据与", "风险管理模型", "改进决策",
  ))
  lines(238, 96, 15, (
    "• 后台办公自动化",
  ))

  lines(450, 54, 15, (
    "• 实时远程监测以", "提高效率",
  ))
  lines(450, 96, 15, (
    "• 为一线员工配备", "增强现实工具以", "修复现场硬件",
  ))

  lines(664, 54, 15, (
    "• 揭示客户真实需求", "的新产品与服务",
  ))
  lines(664, 96, 15, (
    "• 平台业务", "连接大量供应商", "与消费者",
  ))

  // 橙色细连接线（表头文字指向下方插画）
  draw.line(P(160, 128), P(196, 168), stroke: (paint: c-orange, thickness: 0.7pt))
  draw.line(P(322, 132), P(360, 142), stroke: (paint: c-orange, thickness: 0.7pt))
  draw.line(P(505, 132), P(545, 146), stroke: (paint: c-orange, thickness: 0.7pt))
  draw.line(P(700, 132), P(688, 172), stroke: (paint: c-orange, thickness: 0.7pt))

  // ============ 底部插画（简化） ============
  // 地面基座
  draw.rect(P(26, 262), P(868, 269), fill: c-navy, stroke: none)

  // 工厂与烟囱
  draw.rect(P(26, 228), P(58, 262), fill: c-navy, stroke: none)
  draw.rect(P(58, 205), P(122, 262), fill: c-grey, stroke: (paint: c-navy, thickness: 0.8pt))
  draw.line(P(58, 225), P(66, 205), P(74, 225), P(82, 205), P(90, 225), P(98, 205), P(106, 225), P(114, 205), P(122, 225), stroke: (paint: c-navy, thickness: 0.8pt))
  for k in range(4) {
    draw.rect(P(64 + k * 14, 236), P(74 + k * 14, 254), fill: c-navy, stroke: none)
  }
  // 太阳能板
  draw.line(P(100, 235), P(145, 225), P(155, 245), P(110, 255), close: true, fill: c-navy, stroke: none)
  draw.line(P(104, 240), P(150, 230), stroke: (paint: c-grey, thickness: 0.7pt))
  draw.line(P(120, 236), P(128, 252), stroke: (paint: c-grey, thickness: 0.7pt))
  draw.line(P(134, 232), P(142, 248), stroke: (paint: c-grey, thickness: 0.7pt))

  // 风力发电机（两座）
  let turbine(cx, cy, h: 75, r: 26) = {
    draw.line(P(cx, cy), P(cx, cy + h), stroke: (paint: c-navy, thickness: 2pt))
    draw.line(P(cx, cy), P(cx, cy - r), stroke: (paint: c-navy, thickness: 1.6pt))
    draw.line(P(cx, cy), P(cx + r * 0.85, cy + r * 0.55), stroke: (paint: c-navy, thickness: 1.6pt))
    draw.line(P(cx, cy), P(cx - r * 0.85, cy + r * 0.55), stroke: (paint: c-navy, thickness: 1.6pt))
    draw.circle(P(cx, cy), radius: 3 * u * 1cm, fill: c-navy, stroke: none)
  }
  turbine(210, 158, h: 55, r: 22)
  turbine(245, 142, h: 70, r: 26)

  // 输电铁塔（三座，简化格构）
  let pylon(cx, top, bot, w) = {
    draw.line(P(cx - w, bot), P(cx, top), P(cx + w, bot), stroke: (paint: c-navy, thickness: 1.2pt))
    draw.line(P(cx - w, bot), P(cx + w, bot), stroke: (paint: c-navy, thickness: 1.2pt))
    for k in range(1, 5) {
      let y = top + (bot - top) * k / 5
      let wx = w * k / 5
      draw.line(P(cx - wx, y), P(cx + wx, y), stroke: (paint: c-navy, thickness: 0.8pt))
    }
    draw.line(P(cx - w * 0.7, top + 10), P(cx + w * 0.7, top + 10), stroke: (paint: c-navy, thickness: 1.2pt))
    draw.line(P(cx - w, top + 4), P(cx + w, top + 4), stroke: (paint: c-navy, thickness: 1.2pt))
  }
  pylon(196, 185, 245, 12)
  pylon(278, 180, 245, 12)
  pylon(334, 155, 250, 18)

  // 中景建筑
  draw.rect(P(350, 218), P(392, 262), fill: c-grey, stroke: (paint: c-navy, thickness: 0.8pt))
  for k in range(3) {
    draw.rect(P(356 + k * 11, 226), P(363 + k * 11, 240), fill: c-navy, stroke: none)
  }

  // 电动卡车（橙色驾驶室）
  draw.rect(P(398, 238), P(432, 262), fill: c-orange, stroke: none)
  draw.rect(P(432, 246), P(448, 262), fill: c-orange, stroke: none)
  draw.circle(P(410, 262), radius: 5 * u * 1cm, fill: c-navy, stroke: none)
  draw.circle(P(440, 262), radius: 5 * u * 1cm, fill: c-navy, stroke: none)

  // 充电桩
  draw.line(P(456, 238), P(456, 262), stroke: (paint: c-navy, thickness: 2pt))
  draw.line(P(456, 238), P(463, 238), P(463, 248), stroke: (paint: c-navy, thickness: 1.6pt))

  // 树木/云团（灰色团块）+ 住宅区
  let cloud(cx, cy, r) = draw.circle(P(cx, cy), radius: r * u * 1cm, fill: rgb("#D9DCE2"), stroke: none)
  cloud(510, 222, 24); cloud(535, 214, 26); cloud(562, 222, 22); cloud(645, 225, 20); cloud(670, 220, 22)

  // 居民房屋
  let house(x, y, w, h) = {
    draw.rect(P(x, y), P(x + w, y + h), fill: c-navy, stroke: none)
    draw.line(P(x - 4, y), P(x + w / 2, y - 14), P(x + w + 4, y), close: true, fill: c-navy, stroke: none)
    draw.rect(P(x + w * 0.35, y + h * 0.4), P(x + w * 0.65, y + h * 0.65), fill: rgb("#F2D7A0"), stroke: none)
  }
  house(525, 238, 34, 24)
  house(566, 240, 32, 22)
  house(604, 238, 34, 24)
  // 高层公寓
  draw.rect(P(590, 188), P(630, 262), fill: c-navy, stroke: none)
  for r in range(4) {
    for c in range(2) {
      draw.rect(P(598 + c * 14, 198 + r * 15), P(606 + c * 14, 208 + r * 15), fill: rgb("#F2D7A0"), stroke: none)
    }
  }

  // 电动汽车 + 充电云
  draw.line(P(648, 244), P(700, 244), P(694, 230), P(662, 230), close: true, fill: c-navy, stroke: none)
  draw.circle(P(662, 250), radius: 6 * u * 1cm, fill: c-navy, stroke: none)
  draw.circle(P(688, 250), radius: 6 * u * 1cm, fill: c-navy, stroke: none)
  draw.circle(P(700, 222), radius: 10 * u * 1cm, fill: c-orange, stroke: none)
})
