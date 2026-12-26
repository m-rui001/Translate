// 重点示意图的 CeTZ 重绘（中文标注）
#import "@preview/cetz:0.5.3": canvas, draw

#let _lab(pos, body, size: 7.6pt, col: luma(25), weight: "regular") = {
  import draw: *
  content(pos, anchor: "center", text(font: ("Noto Sans SC", "Times New Roman"), size: size, fill: col, weight: weight, body))
}

// 图 2.4 土壤有机碳对扰动的响应（a 瞬时 SOC；b 平均 SOC）
#let fig-2-4() = canvas(length: 1cm, {
  import draw: *
  // 左图坐标轴
  line((0.6, 0.9), (0.6, 4.7), stroke: 1.0pt + black)
  line((0.6, 0.9), (6.2, 0.9), stroke: 1.0pt + black)
  _lab((0.15, 2.8), [瞬时 SOC], size: 7.6pt)
  _lab((0.25, 4.95), [(a)], size: 8.4pt)
  _lab((3.4, 0.4), [时间], size: 7.6pt)
  // 基线（情景 1）
  line((0.6, 4.2), (6.2, 4.2), stroke: 1.1pt + luma(20))
  _lab((3.1, 4.5), [1], size: 10pt, weight: "bold")
  // 扰动箭头
  line((1.9, 1.3), (1.9, 3.35), mark: (end: "stealth"), stroke: 1.0pt + luma(20))
  _lab((2.55, 1.45), [扰动], size: 7.8pt)
  // 情景 2（紫色）：下降后恢复
  bezier((0.6, 4.2), (1.25, 4.35), (1.55, 4.3), (1.75, 4.18), stroke: 1.2pt + rgb("#5b3a8c"))
  bezier((1.75, 4.18), (2.05, 3.4), (2.25, 2.4), (2.75, 2.35), stroke: 1.2pt + rgb("#5b3a8c"))
  bezier((2.75, 2.35), (3.3, 2.3), (3.55, 4.1), (4.2, 4.2), stroke: 1.2pt + rgb("#5b3a8c"))
  bezier((4.2, 4.2), (4.8, 4.2), (5.6, 4.2), (6.2, 4.2), stroke: 1.2pt + rgb("#5b3a8c"))
  _lab((2.85, 2.9), [2], size: 10pt, col: rgb("#5b3a8c"), weight: "bold")
  // 情景 3（红色）：下降后不恢复
  bezier((0.6, 4.2), (1.25, 4.35), (1.55, 4.3), (1.75, 4.18), stroke: 1.2pt + rgb("#c0281f"))
  bezier((1.75, 4.18), (2.1, 3.2), (2.4, 2.3), (3.0, 2.25), stroke: 1.2pt + rgb("#c0281f"))
  bezier((3.0, 2.25), (4.0, 2.15), (5.2, 2.2), (6.2, 2.15), stroke: 1.2pt + rgb("#c0281f"))
  _lab((4.3, 2.55), [3], size: 10pt, col: rgb("#c0281f"), weight: "bold")
  // 右图柱状
  line((6.9, 1.0), (6.9, 4.7), stroke: 1.0pt + black)
  line((6.9, 1.0), (10.4, 1.0), stroke: 1.0pt + black)
  _lab((6.55, 2.8), [平均 SOC], size: 7.6pt)
  _lab((6.55, 4.95), [(b)], size: 8.4pt)
  rect((7.25, 1.0), (8.05, 4.15), fill: luma(15), stroke: 1.0pt + luma(20))
  rect((8.45, 1.0), (9.25, 3.35), fill: rgb("#5b3a8c"), stroke: 1.0pt + luma(20))
  rect((9.65, 1.0), (10.45, 2.25), fill: rgb("#c0281f"), stroke: 1.0pt + luma(20))
  _lab((7.65, 0.65), [1], size: 9pt, weight: "bold")
  _lab((8.85, 0.65), [2], size: 9pt, col: rgb("#5b3a8c"), weight: "bold")
  _lab((10.05, 0.65), [3], size: 9pt, col: rgb("#c0281f"), weight: "bold")
})

// 图 2.5 SOC 库的输入与输出调控示意
#let fig-2-5() = canvas(length: 1cm, {
  import draw: *
  // 输入箭头
  line((0.1, 1.35), (3.65, 1.35), mark: (end: "stealth"), stroke: 1.4pt + luma(20))
  // 输入阀（沙漏）
  line((2.0, 1.12), (2.35, 1.58), (2.0, 1.58), close: true, fill: white, stroke: 0.9pt + black)
  line((2.0, 1.58), (2.35, 1.12), (2.0, 1.12), close: true, fill: white, stroke: 0.9pt + black)
  _lab((2.18, 2.6), [输入数量与质量控制], size: 7.8pt)
  // SOC 库方框
  rect((3.65, 0.65), (5.95, 2.15), fill: rgb("#cfe0f0"), stroke: 0.9pt + luma(25))
  _lab((4.8, 1.4), [SOC 库], size: 9.5pt)
  // 输出箭头
  line((5.95, 1.35), (9.35, 1.35), mark: (end: "stealth"), stroke: 1.4pt + luma(20))
  // 输出阀
  line((7.65, 1.12), (8.0, 1.58), (7.65, 1.58), close: true, fill: white, stroke: 0.9pt + black)
  line((7.65, 1.58), (8.0, 1.12), (7.65, 1.12), close: true, fill: white, stroke: 0.9pt + black)
  _lab((7.85, 2.55), [微生物可及性与活性控制], size: 7.8pt)
  // 两侧说明
  _lab((1.1, 1.85), [来自初级生产的输入], size: 8.2pt)
  _lab((11.1, 1.7), [异养呼吸的输出], size: 8.2pt)
})

// 图 3.1 土壤—水循环相互作用
#let fig-3-1() = canvas(length: 1cm, {
  import draw: *
  let blue = rgb("#2f7fb5")
  let box-blue = rgb("#1f5fa8")
  let green = rgb("#2e8b57")
  let brown = rgb("#8a6a1f")
  let arrow-stroke = 2.4pt + blue
  // 大气框
  rect((1.8, 7.0), (8.2, 8.1), fill: white, stroke: 1.1pt + box-blue)
  _lab((5.0, 7.55), [大气/气候], size: 9pt)
  // 植被框
  rect((3.1, 4.9), (6.2, 6.0), fill: white, stroke: 1.1pt + green)
  _lab((4.65, 5.45), [植被], size: 9pt)
  // 土壤框
  rect((0.3, 2.1), (9.3, 3.9), fill: white, stroke: 1.1pt + brown)
  _lab((4.6, 3.0), [土壤], size: 9pt)
  // 深层基岩框
  rect((0.3, 0.3), (9.3, 1.85), fill: white, stroke: 1.1pt + brown)
  _lab((3.0, 1.05), [深层地下基岩], size: 9pt)
  // 降水
  line((4.65, 6.85), (4.65, 6.15), mark: (end: "stealth"), stroke: arrow-stroke)
  _lab((5.75, 6.55), [降水], size: 7.8pt)
  // 蒸腾
  line((3.1, 5.3), (2.1, 5.3), (2.1, 6.3), mark: (end: "stealth"), stroke: arrow-stroke)
  _lab((1.85, 6.65), [蒸腾], size: 7.8pt)
  // 蒸发/升华（植被右侧）
  line((6.2, 5.0), (7.4, 5.0), (7.4, 5.9), mark: (end: "stealth"), stroke: arrow-stroke)
  _lab((8.75, 5.55), [蒸发/升华], size: 7.8pt)
  // 地表蒸发（土壤左侧向上）
  line((0.75, 3.9), (0.75, 5.2), mark: (end: "stealth"), stroke: arrow-stroke)
  _lab((1.75, 4.35), [蒸发], size: 7.8pt)
  // 吸收
  line((3.9, 3.9), (3.9, 4.85), mark: (end: "stealth"), stroke: arrow-stroke)
  _lab((3.25, 4.25), [吸收], size: 7.8pt)
  // 穿透雨
  line((5.4, 4.9), (5.4, 3.95), mark: (end: "stealth"), stroke: arrow-stroke)
  _lab((6.6, 4.55), [穿透雨], size: 7.8pt)
  // 入渗
  line((8.5, 4.35), (8.5, 3.92), mark: (end: "stealth"), stroke: arrow-stroke)
  _lab((7.55, 4.15), [入渗], size: 7.8pt)
  // 渗漏
  line((6.5, 3.55), (6.5, 1.4), mark: (end: "stealth"), stroke: arrow-stroke)
  _lab((7.55, 2.55), [渗漏], size: 7.8pt)
  // 地表径流
  line((9.4, 4.3), (10.4, 4.3), (10.4, 3.75), (11.5, 3.75), mark: (end: "stealth"), stroke: arrow-stroke)
  _lab((10.8, 4.55), [地表径流], size: 7.8pt)
  // 地下径流（土壤）
  line((9.4, 2.75), (11.3, 2.75), mark: (end: "stealth"), stroke: arrow-stroke)
  _lab((10.6, 2.05), [地下径流], size: 7.8pt)
  // 地下径流（基岩）
  line((9.4, 1.25), (10.4, 1.25), (10.4, 1.75), (11.4, 1.75), mark: (end: "stealth"), stroke: arrow-stroke)
  // 河川径流大箭头
  line((12.7, 4.85), (12.7, 0.45), mark: (end: "stealth"), stroke: 4.0pt + blue)
  _lab((12.7, 5.15), [河川径流], size: 8.2pt)
})

// 图 3.6 践踏对土壤与水资源的影响
#let fig-3-6() = canvas(length: 1cm, {
  import draw: *
  let st = 2.2pt + rgb("#2f7fb5")
  _lab((6.4, 7.4), [践踏], size: 8.6pt)
  line((6.4, 7.05), (6.4, 6.15), mark: (end: "stealth"), stroke: st)
  _lab((6.2, 5.6), [吹蚀/磨蚀凋落物层], size: 7.8pt)
  line((6.4, 4.75), (10.0, 5.3), mark: (end: "stealth"), stroke: st)
  _lab((11.65, 5.25), [有机质损失], size: 7.8pt)
  line((12.1, 4.75), (12.1, 3.45), mark: (end: "stealth"), stroke: st)
  _lab((11.95, 2.8), [土壤大孔隙度降低], size: 7.8pt)
  line((11.7, 2.35), (10.35, 1.35), mark: (end: "stealth"), stroke: st)
  _lab((9.1, 0.75), [空气与水分渗透性降低], size: 7.8pt)
  line((7.85, 0.65), (5.85, 0.65), mark: (end: "stealth"), stroke: st)
  _lab((4.0, 0.65), [水分入渗减少], size: 7.8pt)
  line((2.65, 1.0), (1.4, 2.15), mark: (end: "stealth"), stroke: st)
  _lab((1.55, 2.85), [地表径流增加], size: 7.8pt)
  line((1.4, 3.35), (1.4, 4.55), mark: (end: "stealth"), stroke: st)
  _lab((1.55, 5.15), [土壤侵蚀加剧], size: 7.8pt)
  line((2.9, 5.55), (4.65, 6.15), mark: (end: "stealth"), stroke: st)
})

// 图 6.4 高地、湿地与水体景观剖面
#let fig-6-4() = canvas(length: 1cm, {
  import draw: *
  let soil = rgb("#8b6f5a")
  let soil2 = rgb("#6e5746")
  let green = rgb("#4c9a3f")
  let blue = rgb("#4fa3d1")
  let peat = rgb("#6aa84f")
  // 背景地表
  rect((0.2, 0.4), (15.2, 4.9), fill: soil, stroke: none)
  // 右侧泥炭地
  line((8.3, 4.35), (8.3, 3.6), (9.0, 3.05), (9.8, 2.35), (10.9, 1.75), (12.4, 1.55), (13.3, 1.25), (14.0, 1.6), (15.2, 1.75), (15.2, 4.35), close: true, fill: peat, stroke: none)
  // 地表植被/水面
  rect((0.2, 4.9), (7.7, 5.05), fill: rgb("#4a7c3c"), stroke: none)
  rect((7.7, 4.3), (15.2, 4.45), fill: blue.lighten(15%), stroke: none)
  rect((8.0, 4.5), (15.2, 4.62), fill: rgb("#5f8f4a"), stroke: none)
  // 地下水位
  line((0.2, 3.35), (7.8, 3.35), stroke: 1.4pt + blue)
  line((8.0, 4.0), (15.2, 4.0), stroke: 1.4pt + blue)
  // 树木（左侧高地与右侧）
  let tree(x, y, s) = {
    line((x, y), (x, y + 0.55 * s), stroke: 1.6pt + rgb("#5a3d22"))
    line((x - 0.35 * s, y + 0.45 * s), (x, y + 1.15 * s), (x + 0.35 * s, y + 0.45 * s), close: true, fill: green, stroke: 0.4pt + rgb("#2d5a25"))
    line((x - 0.28 * s, y + 0.78 * s), (x, y + 1.38 * s), (x + 0.28 * s, y + 0.78 * s), close: true, fill: green.lighten(6%), stroke: 0.4pt + rgb("#2d5a25"))
  }
  for i in range(0, 6) { tree(0.65 + i * 0.75, 5.04, 1.0) }
  for i in range(0, 5) { tree(11.0 + i * 0.82, 4.62, 1.0) }
  // 草本（中部）
  for i in range(0, 10) {
    let x = 4.9 + i * 0.28
    line((x, 5.05), (x - 0.06, 5.35), stroke: 0.8pt + rgb("#2f7a2a"))
    line((x + 0.05, 5.05), (x + 0.12, 5.38), stroke: 0.8pt + rgb("#2f7a2a"))
  }
  // 垂直虚线分界
  line((7.85, 5.05), (7.85, 2.8), stroke: (paint: luma(30), thickness: 0.6pt, dash: "dashed"))
  // 向上箭头：温室气体
  line((6.55, 5.7), (6.55, 7.3), mark: (end: "stealth"), stroke: 0.9pt + luma(30))
  _lab((6.55, 7.75), [温室气体], size: 7.8pt)
  // 向下箭头：养分与污染物
  line((9.55, 7.35), (9.55, 5.75), mark: (end: "stealth"), stroke: 0.9pt + luma(30))
  _lab((10.35, 7.75), [养分与污染物], size: 7.8pt)
  // 弯曲箭头：养分与有机质
  line((5.6, 5.15), (6.0, 5.2), (6.0, 4.65), (5.5, 4.75), mark: (end: "stealth"), stroke: 1.6pt + rgb("#a8791f"))
  _lab((6.0, 4.1), [养分与有机质], size: 7.4pt)
  line((10.6, 5.15), (10.2, 5.2), (10.2, 4.7), (10.7, 4.75), mark: (end: "stealth"), stroke: 1.6pt + rgb("#a8791f"))
  // 地下水位标注
  _lab((3.2, 3.95), [地下水位], size: 7.8pt)
  // 向下输出箭头
  line((6.4, 3.0), (7.3, 1.1), mark: (end: "stealth"), stroke: 2.2pt + blue)
  line((8.6, 3.0), (7.8, 1.1), mark: (end: "stealth"), stroke: 2.2pt + blue)
  _lab((7.5, 2.3), [养分与有机质输出], size: 7.4pt)
  // 区域标注
  _lab((1.65, 6.75), [高地森林], size: 8.4pt)
  _lab((2.9, 0.85), [矿质土壤湿地], size: 8.4pt, col: white)
  _lab((12.4, 0.85), [泥炭地], size: 8.4pt, col: white)
  _lab((13.15, 3.05), [泥炭], size: 8.0pt, col: white)
  // 右侧水体
  _lab((14.3, 4.75), [水体], size: 7.6pt)
  // 外框
  rect((0.2, 0.4), (15.2, 7.9), stroke: 0.6pt + luma(120))
})

#let cetz-fig(id) = {
  let orig = ("2.4", "2.5", "3.1", "3.6", "6.4")
  if id in orig { "figures/fig_" + id.replace(".", "_") + ".png" }
  else if id == "2.4" { fig-2-4() }
  else if id == "2.5" { fig-2-5() }
  else if id == "3.1" { fig-3-1() }
  else if id == "3.6" { fig-3-6() }
  else if id == "6.4" { fig-6-4() }
  else { none }
}
