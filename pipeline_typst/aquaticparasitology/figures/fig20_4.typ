// =====================================================================
// 图 20.4 —— 有毒物质（Toxic substance）在生物组织层次上的效应谱
// 原图：figures/fig20_4.png（1671 × 1323 px）
//   · 由上至下五层倒梯形：Ecosystem（灰蓝）→ Community（黄）→
//     Population（青绿）→ Individual/Host（青绿大梯形）→ Tissue/Cell
//     （白色内层与浅色核心）；
//   · 各层列出对应层次的指标：Resource distribution、Resilience、
//     Energy flow、Health；Structure、Composition、Function、Diversity；
//     Density、Composition、Dynamics；Reproduction、Metabolism、
//     Immune response、Hormonal response、Development、Fitness、Cancer；
//     内层列出组织/细胞/生化损伤（histopathological effects、pollutant
//     accumulation、physical damage、enzyme damage、oxidative stress 等）
//     与 Protective and repair mechanisms；
//   · 底部粉红粗箭头“Toxic substance”自下而上逐层传递（深蓝箭头连接各层）；
//   · 右侧寄生虫（Parasites）插图与三支左向箭头指示其对 Individual、
//     Tissue、Cell 层次的效应。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1671
#let H = 1323
#let u = 14.0 / W
#let S(x) = x * u * 1cm
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(30), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(30), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

#let navy = rgb("#3a4570")
// 上向粗箭头
#let uparrow(x, y0, y1, w: 14, hl: 30, hw: 20, col: navy) = {
  draw.line(P(x, y0), P(x, y1 + hl), stroke: (paint: col, thickness: S(w)))
  draw.line(P(x, y1), P(x - hw, y1 + hl), P(x + hw, y1 + hl), close: true, fill: col, stroke: none)
}
// 左向粗箭头
#let leftarrow(x0, y0, x1, col: navy, w: 16, hl: 34, hw: 22) = {
  draw.line(P(x0, y0), P(x1 + hl, y0), stroke: (paint: col, thickness: S(w)))
  draw.line(P(x1, y0), P(x1 + hl, y0 - hw), P(x1 + hl, y0 + hw), close: true, fill: col, stroke: none)
}
// 梯形
#let trap(yt, yb, xtl, xtr, xbl, xbr, fill) = {
  draw.line(P(xtl, yt), P(xtr, yt), P(xbr, yb), P(xbl, yb), close: true, fill: fill, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 五层倒梯形 =====================
  trap(0, 132, 0, 1671, 48, 1620, rgb("#8995ae"))
  trap(172, 322, 84, 1590, 167, 1518, rgb("#f7cf7a"))
  trap(361, 501, 220, 1560, 311, 1440, rgb("#6fd0c6"))
  trap(529, 1154, 410, 1466, 486, 1306, rgb("#6fd0c6"))
  // 内层浅色
  trap(683, 1040, 334, 1329, 430, 1235, rgb("#eaf6f5"))
  trap(745, 975, 552, 1090, 580, 1062, rgb("#f7fbfb"))
  // 外层浅青边带（白区与外层之间的过渡）
  trap(683, 1040, 334, 1329, 430, 1235, rgb("#eaf6f5"))

  // ===================== Ecosystem 层文字 =====================
  T(170, 80, [资源分布], size: S(31))
  T(590, 72, [恢复力], size: S(31))
  T(835, 45, [能量流动], size: S(28))
  T(1060, 68, [健康], size: S(31))
  T(1470, 72, [生态系统], size: S(40), weight: "bold")

  // ===================== Community 层文字 =====================
  T(240, 255, [结构], size: S(32), weight: "bold")
  T(610, 245, [组成], size: S(30))
  T(835, 205, [功能], size: S(28))
  T(1060, 228, [多样性], size: S(30), weight: "bold")
  T(1420, 245, [群落], size: S(40), weight: "bold")

  // ===================== Population 层文字 =====================
  T(285, 455, [密度], size: S(30), weight: "bold")
  T(620, 442, [组成], size: S(30), weight: "bold")
  T(1060, 432, [动态], size: S(30), weight: "bold")
  T(1360, 432, [种群], size: S(40), weight: "bold")

  // ===================== Individual 层文字 =====================
  T(1250, 555, [个体], size: S(38), weight: "bold")
  T(1250, 600, [（宿主）], size: S(38), weight: "bold")
  T(610, 560, [繁殖], size: S(30), weight: "bold")
  T(1000, 555, [代谢], size: S(30), weight: "bold")
  T(390, 600, [免疫应答], size: S(30), weight: "bold")
  T(820, 598, [激素应答], size: S(30), weight: "bold")
  T(1250, 650, [发育], size: S(30), weight: "bold")
  T(580, 668, [适合度], size: S(30), weight: "bold")
  T(1010, 670, [肿瘤], size: S(30), weight: "bold")

  // ===================== 内层（Tissue/Cell/生化）文字 =====================
  T(477, 700, [- 组织病理学效应], size: S(25), anchor: "start")
  T(477, 727, [- 污染物累积], size: S(25), anchor: "start")
  T(970, 714, [- 物理损伤], size: S(25), anchor: "start")
  T(500, 756, [不良效应：], size: S(22), weight: "bold", anchor: "start")
  let adv = (
    "- 酶损伤",
    "- 能量代谢失衡",
    "- Ca²⁺、Na⁺、K⁺ 稳态紊乱",
    "- 受体介导毒性",
    "- 氧化应激",
    "- 外源物生物转化",
    "- 基因与蛋白表达",
    "- 溶酶体：释放降解酶",
    "- 细胞核：DNA 损伤与突变",
  )
  for i in range(0, adv.len()) {
    T(500, 782 + i * 19, adv.at(i), size: S(18), anchor: "start")
  }
  T(585, 956, [保护与修复机制], size: S(25), weight: "bold", anchor: "start")

  // ===================== 层间深蓝上向箭头 =====================
  for x in (510, 1128) {
    uparrow(x, 342, 274)
    uparrow(x, 562, 502)
    uparrow(x, 158, 92)
  }
  uparrow(827, 858, 786)
  uparrow(827, 762, 706)

  // ===================== 底部 Toxic substance =====================
  uparrow(835, 1260, 1120, w: 20, hl: 40, hw: 28, col: rgb("#ee7a7a"))
  T(835, 1290, [毒性物质], size: S(48), fill: rgb("#ee7a7a"), weight: "bold")

  // ===================== 右侧寄生虫插图 =====================
  let ang4 = -8 * 1deg
  let ca4 = calc.cos(ang4); let sa4 = calc.sin(ang4)
  let R4(x, y) = (1580 + x * ca4 - y * sa4, 660 + x * sa4 + y * ca4)
  let RP4(pts) = pts.map(p => P(R4(p.at(0), p.at(1)).at(0), R4(p.at(0), p.at(1)).at(1)))
  draw.line(..RP4(((-38, -140), (-10, -158), (30, -150), (52, -110), (58, -40), (50, 40), (38, 120), (10, 160), (-14, 150), (-20, 100), (-10, 20), (-24, -60), (-40, -110))),
            close: true, fill: rgb("#f2a6a0"), stroke: (paint: black, thickness: S(4)))
  draw.line(..RP4(((-20, -110), (10, -120), (32, -80), (36, -10), (28, 60), (16, 120), (-4, 120), (-8, 70), (2, 10), (-12, -50), (-22, -90))),
            close: true, fill: rgb("#e88f88"), stroke: (paint: rgb("#b5504a"), thickness: S(2.4)))
  for s in ((-18, -95), (6, -80), (18, -40), (12, 10), (20, 60), (2, 50), (-8, -10), (10, 90)) {
    let c = R4(s.at(0), s.at(1))
    draw.circle(P(c.at(0), c.at(1)), radius: S(5), fill: rgb("#8a3a36"), stroke: none)
  }
  draw.line(..RP4(((-32, -146), (-54, -166), (-64, -152), (-48, -136))),
            close: true, fill: rgb("#e0d2c2"), stroke: (paint: black, thickness: S(3)))
  T(1600, 892, [寄生虫], size: S(32), weight: "bold")

  // 三支左向箭头
  leftarrow(1527, 574, 1375)
  leftarrow(1527, 758, 1360)
  leftarrow(1527, 852, 1352)
  T(1175, 758, [组织], size: S(36), weight: "bold")
  T(1130, 852, [细胞], size: S(36), weight: "bold")
})
