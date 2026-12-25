// =====================================================================
// 图 5.21 —— 扎格罗斯—胡齐斯坦环境横断面上的植物与动物资源
// 原图：figures/fig_5.21.jpg（856×441）
// 说明：自左（美索不达米亚平原）向右（高山区）依次为 11 个地理生态带，
//       下方色块为剖面地面，上方为各带可利用的野生植物与动物（竖排文字）。
//       坐标按原图像素量取，y 轴翻转。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 856
#let H = 441
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.6pt, lang: "zh", region: "cn")

// 各生态带：x 范围、地面填色、浅色背景、剖面顶线折点
#let zones = (
  (x0: 0, x1: 118, col: rgb("#e9e2d8"), pale: rgb("#ffffff"), top: ((0, 334), (118, 334)), label: ("美索不达米亚",)),
  (x0: 119, x1: 208, col: rgb("#76c397"), pale: rgb("#f2f8f1"), top: ((119, 360), (145, 350), (165, 342), (185, 338), (200, 348), (208, 350)), label: ("Jebel Hamrin",)),
  (x0: 209, x1: 266, col: rgb("#b2d0ac"), pale: rgb("#f3f6ef"), top: ((209, 352), (240, 355), (266, 350)), label: ("岩石质", "山坡")),
  (x0: 267, x1: 282, col: rgb("#8fa09c"), pale: rgb("#e8efee"), top: ((267, 336), (282, 336)), label: ("咸水河",)),
  (x0: 283, x1: 325, col: rgb("#e5d7ce"), pale: rgb("#f8f4f0"), top: ((283, 340), (325, 345)), label: ("盐渍", "plain")),
  (x0: 326, x1: 388, col: rgb("#d1d9b0"), pale: rgb("#f4f7ec"), top: ((326, 348), (388, 344)), label: ("浅", "沼泽")),
  (x0: 389, x1: 482, col: rgb("#9eae91"), pale: rgb("#f0f2ec"), top: ((389, 344), (420, 342), (450, 340), (482, 338)), label: ("开阔平原", "含 砂质", "soils")),
  (x0: 483, x1: 540, col: rgb("#bed28b"), pale: rgb("#f6f8e8"), top: ((483, 336), (510, 330), (540, 320)), label: ("岩石质", "山坡")),
  (x0: 544, x1: 654, col: rgb("#51c096"), pale: rgb("#eaf7f1"), top: ((544, 315), (560, 305), (580, 292), (600, 270), (615, 235), (628, 215), (640, 245), (654, 250)), label: ("First 卢里斯坦", "山地")),
  (x0: 655, x1: 735, col: rgb("#9ec0a5"), pale: rgb("#eef4ee"), top: ((655, 250), (680, 255), (710, 250), (735, 245)), label: ("Inter-", "montane", "山谷", "(夏季", "grazing 区)")),
  (x0: 736, x1: 851, col: rgb("#c0b49c"), pale: rgb("#f7f5f0"), top: ((736, 245), (750, 230), (765, 215), (785, 180), (800, 150), (820, 135), (840, 160), (851, 170)), label: ("更高", "山地")),
)

// 竖排说明文字：x 为列位置，cy 为文字块中心 y，s 为文本
#let vtext(x, cy, s, sz: 7.6pt) = draw.content(
  P(x, cy),
  text(size: sz, rotate(-90deg, reflow: true)[#s]),
  anchor: "center",
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 各带浅色背景与剖面色块 ----------------
  for z in zones {
    // 上方浅色背景
    draw.rect(P(z.x0, 0), P(z.x1, 430), fill: z.pale, stroke: none)
  }
  for z in zones {
    // 剖面地面：顶线折点 + 底部闭合（y=430）
    let pts = z.top.map(p => P(p.at(0), p.at(1)))
    let botR = P(z.x1, 430)
    let botL = P(z.x0, 430)
    draw.line(..(pts + (botR, botL)), close: true, fill: z.col, stroke: none)
  }

  // ---------------- 树木与灌木剪影 ----------------
  // 简单树形：树干 + 椭圆树冠
  let tree(x, y, s: 1.0) = {
    draw.line(P(x, y), P(x, y - 12 * s), stroke: (paint: rgb("#4e4e4e"), thickness: 0.8pt))
    draw.circle(P(x - 5 * s, y - 17 * s), radius: 5.2 * s * u, fill: rgb("#7c8b79"), stroke: none)
    draw.circle(P(x + 4 * s, y - 18 * s), radius: 4.6 * s * u, fill: rgb("#7c8b79"), stroke: none)
  }
  for (tx, ty, ts) in ((150, 345, 1.0), (170, 339, 1.1), (192, 338, 0.9), (214, 351, 0.8), (232, 353, 1.0),
                       (350, 346, 0.6), (375, 344, 0.7), (520, 327, 0.9), (536, 320, 1.0),
                       (553, 311, 0.8), (566, 303, 0.9), (578, 294, 0.8), (595, 276, 1.1), (608, 258, 1.2),
                       (620, 228, 1.0), (634, 224, 1.2), (646, 246, 1.0), (660, 252, 0.9), (680, 253, 0.8),
                       (700, 250, 0.9), (752, 226, 1.1), (770, 210, 1.0), (786, 178, 1.2), (802, 148, 1.1),
                       (818, 136, 1.3), (832, 152, 1.1), (844, 165, 1.0)) {
    tree(tx, ty, s: ts * 0.62)
  }
  // 两株高树（左侧山峰上的深色树与中段孤树）
  tree(160, 340, s: 1.0)
  tree(588, 290, s: 0.9)

  // 开放平原上的小土丘（史前村落位置）
  draw.line(P(462, 338), P(478, 322), P(494, 338), close: true, fill: rgb("#7d7d7a"), stroke: none)

  // ---------------- 各带底部名称 ----------------
  for (zi, z) in zones.enumerate() {
    let cx = (z.x0 + z.x1) / 2
    let n = z.label.len()
    // 盐河为竖排窄条，单独处理
    if zi == 3 {
      draw.content(P(cx, 386), text(size: 7.2pt, rotate(-90deg, reflow: true)[咸水河]), anchor: "center")
    } else if zi == 10 {
      // 高山带标签位于剖面内偏下
      draw.content(P(cx, 322), text(size: 8.0pt, rotate(-90deg, reflow: true)[较高山地]), anchor: "center")
    } else if zi == 9 {
      for (li, line) in z.label.enumerate() {
        draw.content(P(cx, 358 + li * 10 - (n - 1) * 5), text(size: 7.4pt)[#line], anchor: "center")
      }
    } else if zi == 8 {
      for (li, line) in z.label.enumerate() {
        draw.content(P(cx, 376 + li * 11), text(size: 7.8pt)[#line], anchor: "center")
      }
    } else {
      for (li, line) in z.label.enumerate() {
        draw.content(P(cx, 402 + li * 11 - (n - 1) * 5), text(size: 7.8pt)[#line], anchor: "center")
      }
    }
  }

  // ---------------- 竖排动植物资源说明 ----------------
  // 杰贝勒哈姆林
  vtext(143, 250, "- Joint 冷杉, milk vetch")
  vtext(161, 260, "- 野山羊")
  // 岩石山坡
  vtext(228, 245, "- 枣树 树, 野生 caper")
  vtext(246, 280, "- 狐")
  // 盐碱平原
  vtext(300, 235, "- 柽柳, 野生 licorice, 杨树")
  vtext(317, 235, "- 野猪、野猫")
  vtext(334, 225, "- Seablite, various phenopods")
  vtext(352, 280, "- & saltworts")
  // 浅沼泽
  vtext(372, 230, "- 海三棱藨草, 芦苇")
  vtext(389, 210, "- Crabs, catfish, carp, 水龟,")
  vtext(405, 255, "蚌, ducks, geese, cranes, herons")
  // 开阔平原
  vtext(443, 105, "- PREHISTORIC 村庄", sz: 8.2pt)
  vtext(459, 200, "- 枣树 树, Prosopis, canary & Bermuda grass,")
  vtext(476, 195, "spiny milk vetch, Trigonella, 野生 alfalfa")
  vtext(493, 215, "- 野驴、瞪羚、原牛、赤狐、沙鼠")
  // 岩石山坡（第二段）
  vtext(511, 200, "- 枣树 树, caper, clovers, 禾草")
  vtext(528, 245, "- 石鸡、赤狐、豺")
  // 第一卢里斯坦山
  vtext(596, 175, "- Pistachios, almonds, oaks")
  vtext(614, 180, "- 石鸡、野山羊、马鹿")
  // 山间谷地
  vtext(680, 180, "- 禾草, clovers & 其他 野生 legumes")
  vtext(698, 200, "- 瞪羚、野驴、原牛、野猪")
  // 高山
  vtext(766, 150, "- Pistachios, almonds, oaks")
  vtext(783, 175, "野生小麦与大麦")
  vtext(800, 150, "- 野山羊、豹、马鹿")
})
