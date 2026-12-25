// CeTZ 重绘示意图与中文标注
#import "@preview/cetz:0.5.0": canvas, draw
#import draw: *
#import "template.typ": *

#let ink = rgb("#242424")
#let blue = rgb("#2f5597")
#let red = rgb("#a83a2c")
#let green = rgb("#2e7d32")
#let orange = rgb("#b26a00")
#let purple = rgb("#6a3d8a")
#let gray = luma(120)
#let light = luma(242)
#let pale-blue = rgb("#eaf0f7")
#let pale-red = rgb("#f8ecea")
#let pale-green = rgb("#eaf4ec")
#let pale-amber = rgb("#fbf3e2")

#let t(x, y, body, size: 8.8pt, fill: ink, anchor: "center", weight: "regular") = content(
  (x, y),
  anchor: anchor,
  text(size: size, fill: fill, weight: weight, body),
)

#let arr(a, b, col: ink, thick: 0.9pt, sym: ">") = line(
  a, b,
  stroke: (paint: col, thickness: thick),
  mark: (end: (symbol: sym, fill: col)),
)

#let boxr(x0, y0, x1, y1, body, fill: light, stroke: luma(140), size: 8.6pt, radius: 2pt, strong: false) = {
  rect((x0, y0), (x1, y1), fill: fill, stroke: 0.8pt + stroke, radius: radius)
  if body != [] and body != none {
    content(((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center",
      box(width: (x1 - x0) * 1cm - 0.18cm, align(center, text(size: size, fill: ink, weight: if strong { "bold" } else { "regular" }, body))))
  }
}

#let polyline(pts, col: ink, thick: 1.1pt, dash: none) = {
  let st = if dash == none { (paint: col, thickness: thick) } else { (paint: col, thickness: thick, dash: dash) }
  line(..pts, stroke: st)
}

// ============================================================
// 图 1.17 正常传导与 WPW 综合征的旁路
// ============================================================
#let fig-1-17() = canvas({
  import draw: *
  let heart(x, title, wpw) = {
    boxr(x, 1.0, x + 5.0, 6.3, [], fill: luma(250), stroke: luma(160))
    t(x + 2.5, 5.85, title, size: 9.8pt, fill: accent, weight: "bold")
    // 心房
    rect((x + 1.0, 3.55), (x + 4.0, 4.9), fill: pale-red, stroke: red, radius: 4pt)
    t(x + 1.55, 4.22, [心房], size: 8.4pt)
    // 心室
    rect((x + 1.0, 1.45), (x + 4.0, 3.05), fill: pale-blue, stroke: blue, radius: 4pt)
    t(x + 1.55, 2.25, [心室], size: 8.4pt)
    // AV 结
    if wpw {
      circle((x + 3.3, 3.3), radius: 0.24, fill: orange, stroke: orange)
      t(x + 4.05, 3.32, [房室结], size: 6.8pt, anchor: "west")
      // 旁路
      line((x + 1.55, 3.55), (x + 1.55, 3.05), stroke: (paint: purple, thickness: 2.2pt), dash: "dashed")
      t(x + 0.55, 3.35, [旁路], size: 6.8pt, anchor: "east", fill: purple)
    } else {
      circle((x + 3.3, 3.3), radius: 0.24, fill: orange, stroke: orange)
      t(x + 4.05, 3.32, [房室结], size: 6.8pt, anchor: "west")
    }
    // 箭头：心房到心室
    arr((x + 2.5, 4.35), (x + 2.5, 3.25), col: red, thick: 1.1pt)
    if not wpw {
      arr((x + 3.3, 3.1), (x + 3.3, 1.55), col: blue, thick: 1.1pt)
    } else {
      arr((x + 3.3, 3.05), (x + 3.3, 1.55), col: blue, thick: 1.1pt)
      arr((x + 1.55, 3.02), (x + 1.55, 1.52), col: purple, thick: 1.1pt)
    }
  }
  heart(0.2, [正常传导：经房室结], false)
  heart(6.0, [WPW：存在附加旁路], true)
  t(5.6, 0.35, [WPW 时冲动经旁路提前激动心室，P-R 间期缩短，QRS 起始部出现 δ 波], size: 8.2pt, fill: luma(60))
})

// ============================================================
// 图 1.19 高钙血症与低钙血症对 QT 间期的影响
// ============================================================
#let fig-1-19() = canvas({
  import draw: *
  let trace(x0, y0, label, st) = {
          t(x0 + 3.2, y0 + 1.2, label, size: 8.4pt, fill: accent, weight: "bold")
    // 基线
    line((x0, y0), (x0 + 6.2, y0), stroke: 0.45pt + luma(185))
    // P 波
    line(..((x0 + 0.25, y0), (x0 + 0.45, y0 + 0.22), (x0 + 0.65, y0), (x0 + 0.9, y0)),
         stroke: (paint: ink, thickness: 1.1pt))
    // QRS
    line(..((x0 + 1.0, y0), (x0 + 1.12, y0 - 0.15), (x0 + 1.24, y0 + 0.95), (x0 + 1.38, y0 - 0.32), (x0 + 1.55, y0)),
         stroke: (paint: ink, thickness: 1.1pt))
    let st-end = if st == "short" { x0 + 1.85 } else if st == "long" { x0 + 3.95 } else { x0 + 2.85 }
    let t-peak = if st == "short" { x0 + 2.55 } else if st == "long" { x0 + 4.55 } else { x0 + 3.55 }
    // ST 段
    line((x0 + 1.55, y0), (st-end, y0), stroke: 1.1pt + red)
    // T 波
    line(..((st-end, y0), (t-peak, y0 + 0.85), (t-peak + 0.5, y0), (x0 + 5.8, y0)),
         stroke: (paint: ink, thickness: 1.1pt))
    // QT 标记
    let yy = y0 - 0.7
    line((x0 + 1.0, yy), (x0 + 1.0, yy - 0.16), stroke: 0.7pt + gray)
    line((t-peak + 0.5, yy), (t-peak + 0.5, yy - 0.16), stroke: 0.7pt + gray)
    line((x0 + 1.0, yy), (t-peak + 0.5, yy), stroke: 0.9pt + blue, mark: (end: (symbol: ">", fill: blue)))
    t((x0 + 1.0 + t-peak + 0.5) / 2, yy + 0.2, [QT], size: 7.4pt, fill: blue)
  }
  trace(0.4, 4.8, [高钙血症：ST 段与 QT 间期缩短], "short")
  trace(0.4, 2.4, [正常血钙], "normal")
  trace(0.4, 0.0, [低钙血症：ST 段与 QT 间期延长], "long")
})

// ============================================================
// 图 1.22 低钾血症时的早期后除极
// ============================================================
#let fig-1-22() = canvas({
  import draw: *
  line((0.7, 1.0), (11.2, 1.0), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  line((0.7, 1.0), (0.7, 5.0), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  t(0.25, 3.0, [膜电位 V#sub[m]], size: 8.2pt, anchor: "east")
  t(10.7, 0.55, [时间], size: 8.2pt)
  // 正常动作电位
  let norm = ((0.9, 1.6), (1.3, 4.2), (1.75, 4.3), (2.05, 3.55), (3.25, 3.4), (3.75, 2.0), (4.35, 1.6))
  polyline(norm, col: blue, thick: 1.5pt)
  t(2.5, 4.65, [正常复极], size: 8pt, fill: blue)
  // 低钾动作电位，平台延长并出现 EAD
  let ead = ((5.2, 1.6), (5.6, 4.2), (6.05, 4.3), (6.35, 3.55), (7.0, 3.45),
             (7.35, 3.95), (7.65, 3.2), (8.0, 3.9), (8.35, 3.15), (8.75, 3.3),
             (9.4, 3.15), (9.9, 2.0), (10.5, 1.6))
  polyline(ead, col: red, thick: 1.5pt)
  t(8.0, 4.55, [低钾：K⁺ 电导降低，出现早期后除极], size: 8pt, fill: red)
  arr((7.45, 4.15), (7.55, 3.85), col: red, thick: 1pt)
  t(7.75, 2.65, [EAD], size: 7.8pt, fill: red, weight: "bold")
})

// ============================================================
// 图 2.1 心力衰竭的简化示意
// ============================================================
#let fig-2-1() = canvas({
  import draw: *
  boxr(0.3, 2.7, 5.7, 6.2, [], fill: pale-red, stroke: red)
  t(3.0, 5.55, [收缩性心力衰竭], size: 10pt, fill: red, weight: "bold")
  t(3.0, 4.65, [心肌收缩力下降或后负荷过高], size: 8.6pt)
  t(3.0, 3.55, [不能把血液泵出心脏], size: 9pt, fill: red)
  boxr(6.5, 2.7, 11.9, 6.2, [], fill: pale-blue, stroke: blue)
  t(9.2, 5.55, [舒张性心力衰竭], size: 10pt, fill: blue, weight: "bold")
  t(9.2, 4.65, [心室舒张/充盈受限], size: 8.6pt)
  t(9.2, 3.55, [不能把血液接收进心脏], size: 9pt, fill: blue)
  arr((3.0, 2.4), (5.5, 1.0), col: red, thick: 1.2pt)
  arr((9.2, 2.4), (6.7, 1.0), col: blue, thick: 1.2pt)
  boxr(3.7, 0.15, 8.5, 1.15, [心输出量降低 ＋ 心脏前方淤血], fill: pale-amber, stroke: orange, size: 8.8pt, strong: true)
})

// ============================================================
// 图 2.2 射血分数的计算
// ============================================================
#let fig-2-2() = canvas({
  import draw: *
  let cham(x, fillh, strokeh, label, vol) = {
    rect((x, 0.9), (x + 2.4, 5.1), fill: luma(250), stroke: luma(120), radius: 3pt)
    rect((x, 0.9), (x + 2.4, 0.9 + fillh), fill: pale-red, stroke: none)
    line((x, 0.9 + fillh), (x + 2.4, 0.9 + fillh), stroke: strokeh)
    t(x + 1.2, 5.45, label, size: 8.8pt, weight: "bold")
    t(x + 1.2, 0.5, vol, size: 8.2pt, fill: luma(55))
  }
  cham(0.6, 3.5, red, [舒张末期], [EDV：舒张末容积])
  cham(3.9, 1.35, blue, [收缩末期], [ESV：收缩末容积])
  arr((3.35, 3.0), (3.85, 3.0), col: gray, thick: 1pt)
  boxr(7.1, 1.7, 12.0, 4.4, [], fill: pale-blue, stroke: blue)
  t(9.55, 3.75, [射血分数 EF], size: 9.6pt, fill: blue, weight: "bold")
  t(9.55, 2.85, [EF = (EDV − ESV) ÷ EDV × 100%], size: 8.8pt)
  t(9.55, 2.05, [即每次心搏泵出的血量\ 占 EDV 的百分比], size: 7.6pt, fill: luma(55))
})

// ============================================================
// 图 2.3 左心衰竭的病理生理序列
// ============================================================
#let fig-2-3() = canvas({
  import draw: *
  let col(x, title, fillc, strokec, items) = {
    boxr(x, 1.55, x + 4.55, 6.2, [], fill: fillc, stroke: strokec)
    t(x + 2.275, 5.72, title, size: 9.2pt, fill: strokec, weight: "bold")
    let y = 4.82
    for (i, it) in items.enumerate() {
      t(x + 2.275, y, it, size: 8.1pt)
      if i < items.len() - 1 { arr((x + 2.275, y - 0.3), (x + 2.275, y - 0.68), col: gray, thick: 0.8pt) }
      y -= 1.02
    }
  }
  col(0.25, [HFREF（收缩性心力衰竭）], pale-red, red, (
    [心肌收缩力↓ / 后负荷↑],
    [每搏输出量↓、EDV↑],
    [心室舒张末压↑],
    [左房压↑、肺静脉淤血],
  ))
  col(5.75, [HFNEF（舒张性心力衰竭）], pale-blue, blue, (
    [心室舒张/顺应性↓],
    [充盈受限、EDV 不高],
    [左室舒张末压↑],
    [左房压↑、肺静脉淤血],
  ))
  arr((2.5, 1.45), (5.1, 1.10), col: red, thick: 1pt)
  arr((8.0, 1.45), (5.5, 1.10), col: blue, thick: 1pt)
  boxr(4.2, 0.18, 9.8, 1.08, [共同的终点：肺淤血], fill: pale-amber, stroke: orange, size: 8.5pt, strong: true)
})

// ============================================================
// 图 2.4 心输出量降低时的代偿反应
// ============================================================
#let fig-2-4() = canvas({
  import draw: *
  circle((6.0, 4.0), radius: 1.15, fill: pale-red, stroke: red, stroke-width: 1.1pt)
  t(6.0, 4.35, [心输出量↓], size: 9pt, fill: red, weight: "bold")
  t(6.0, 3.65, [血压↓、血流↓], size: 7.6pt)
  let item(x, y, w, label, detail, colr) = {
    boxr(x, y, x + w, y + 0.95, [], fill: luma(250), stroke: colr)
    t(x + w / 2, y + 0.63, label, size: 8.2pt, fill: colr, weight: "bold")
    t(x + w / 2, y + 0.25, detail, size: 7.4pt)
  }
  item(0.2, 5.5, 3.8, [牵张 → Frank–Starling], [收缩力↑], red)
  item(8.5, 5.5, 3.8, [心房牵张 → ANP/BNP], [排钠排水], green)
  item(0.2, 2.55, 3.8, [肾血流↓ → RAAS], [保钠保水、血管收缩], orange)
  item(8.5, 2.55, 3.8, [压力感受器反射], [交感张力↑、心率↑], blue)
  item(3.5, 0.25, 5.5, [抗利尿激素（ADH）↑、内皮素-1↑], [水潴留、血管收缩], purple)
  arr((4.85, 4.45), (3.6, 5.55), col: red, thick: 0.8pt)
  arr((7.15, 4.45), (8.6, 5.55), col: green, thick: 0.8pt)
  arr((4.9, 3.55), (3.6, 3.05), col: orange, thick: 0.8pt)
  arr((7.1, 3.55), (8.65, 3.05), col: blue, thick: 0.8pt)
  arr((6.0, 2.8), (6.0, 1.2), col: purple, thick: 0.8pt)
  t(6.0, 6.85, [短期代偿总体使心脏做功增加；长期多数变为适应不良], size: 8pt, fill: luma(55))
})

// ============================================================
// 图 2.5 容量负荷与压力负荷导致的心肌重构
// ============================================================
#let fig-2-5() = canvas({
  import draw: *
  let panel(x, title, subtitle, cells, chamberw, wall) = {
    boxr(x, 0.65, x + 5.6, 6.25, [], fill: luma(250), stroke: luma(160))
    t(x + 2.8, 5.82, title, size: 9.3pt, fill: accent, weight: "bold")
    t(x + 2.8, 5.28, subtitle, size: 7.8pt, fill: luma(55))
    // 心室壁与心腔
    let top = 4.55
    rect((x + 1.1, top - wall), (x + 4.5, top), fill: pale-red, stroke: red)
    rect((x + 1.1 + wall, top - wall - 0.4), (x + 4.5 - wall, top - wall - 1.5), fill: pale-blue, stroke: blue, radius: 3pt)
    if chamberw > 2.5 {
      rect((x + 1.45, top - wall - 0.4), (x + 4.15, top - wall - 1.92), fill: pale-blue, stroke: blue, radius: 3pt)
    }
    // 心肌细胞
    let ycell = 2.0
    if cells == "series" {
      for i in range(3) {
        rect((x + 0.55 + i * 1.55, ycell - 0.25), (x + 1.95 + i * 1.55, ycell + 0.25), fill: pale-red, stroke: red, radius: 2pt)
      }
      t(x + 2.6, 1.15, [肌节串联增加 → 细胞拉长、心腔扩张], size: 7.6pt)
    } else {
      for i in range(4) {
        rect((x + 0.55 + i * 1.15, ycell - 0.43), (x + 1.5 + i * 1.15, ycell + 0.43), fill: pale-red, stroke: red, radius: 2pt)
      }
      t(x + 2.6, 1.15, [肌节并联增加 → 壁增厚、心腔不扩大], size: 7.6pt)
    }
  }
  panel(0.25, [容量负荷过重], [前负荷↑ → 离心性肥大], "series", 3.2, 0.25)
  panel(6.15, [压力负荷过重], [后负荷↑ → 向心性肥大], "parallel", 2.2, 0.55)
  t(6.0, 0.35, [拉普拉斯定律：室壁张力 ∝ 压力 × 半径 ÷ 壁厚], size: 8pt, fill: luma(55))
})

// ============================================================
// 图 2.7 右心衰竭与左心衰竭的后果
// ============================================================
#let fig-2-7() = canvas({
  import draw: *
  let panel(x, title, colr, fillc, items) = {
    boxr(x, 0.6, x + 5.55, 6.2, [], fill: fillc, stroke: colr)
    t(x + 2.775, 5.75, title, size: 9.2pt, fill: colr, weight: "bold")
    let y = 4.95
    for it in items {
      t(x + 2.775, y, it, size: 8.2pt)
      y -= 0.85
    }
  }
  panel(0.25, [右心衰竭：体循环淤血], blue, pale-blue, (
    [体循环静脉压↑],
    [外周水肿],
    [肝淤血 → 腹部不适],
    [胃肠道水肿 → 食欲下降、恶心],
  ))
  panel(6.1, [左心衰竭：肺循环淤血], red, pale-red, (
    [肺静脉压↑],
    [肺水肿、呼吸困难],
    [端坐呼吸（平卧加重）],
    [心输出量↓ → 少尿、脑灌注不足],
  ))
  t(6.0, 0.25, [右心衰竭以体循环淤血为主；左心衰竭以肺淤血为主], size: 8pt, fill: luma(55))
})

// ============================================================
// 图 3.1 原发性高血压的潜在来源
// ============================================================
#let fig-3-1() = canvas({
  import draw: *
  // 中央人体轮廓
  circle((4.2, 5.7), radius: 0.55, fill: luma(245), stroke: luma(120))
  line((4.2, 5.15), (4.2, 3.25), stroke: 1.4pt + luma(110))
  line((4.2, 4.55), (3.35, 3.85), stroke: 1.2pt + luma(110))
  line((4.2, 4.55), (5.05, 3.85), stroke: 1.2pt + luma(110))
  line((4.2, 3.25), (3.6, 2.05), stroke: 1.2pt + luma(110))
  line((4.2, 3.25), (4.8, 2.05), stroke: 1.2pt + luma(110))
  // 心脏
  circle((4.2, 4.35), radius: 0.22, fill: pale-red, stroke: red)
  // 肾脏
  circle((5.0, 3.65), radius: 0.22, fill: pale-amber, stroke: orange)
  boxr(0.1, 4.35, 3.1, 5.55, [交感神经张力↑\ 心率、收缩力↑], fill: pale-red, stroke: red, size: 7.2pt)
  boxr(0.1, 2.85, 3.1, 4.05, [RAAS 激活\ 保钠保水], fill: pale-amber, stroke: orange, size: 7.2pt)
  boxr(0.1, 1.35, 3.1, 2.55, [肾排钠障碍\ 血容量↑], fill: pale-green, stroke: green, size: 7.2pt)
  boxr(5.5, 4.35, 8.5, 5.55, [血管平滑肌收缩\ 外周阻力↑], fill: pale-blue, stroke: blue, size: 7.2pt)
  boxr(5.5, 2.85, 8.5, 4.05, [胰岛素抵抗/肥胖\ 血管重塑], fill: pale-blue, stroke: blue, size: 7.2pt)
  boxr(5.5, 1.35, 8.5, 2.55, [遗传与环境因素\ 多基因易感], fill: luma(245), stroke: luma(130), size: 7.2pt)
  arr((3.15, 4.95), (3.7, 4.45), col: red, thick: 0.9pt)
  arr((3.7, 3.75), (3.15, 3.5), col: orange, thick: 0.9pt)
  arr((3.7, 3.1), (3.15, 2.0), col: green, thick: 0.9pt)
  arr((4.7, 4.3), (5.45, 4.95), col: blue, thick: 0.9pt)
  arr((5.2, 3.85), (5.45, 3.45), col: blue, thick: 0.9pt)
  arr((4.9, 3.55), (5.45, 2.0), col: gray, thick: 0.9pt)
  t(4.4, 0.55, [血压 ＝ 心输出量 × 外周阻力；高血压的持续需要肾脏参与], size: 8pt, fill: luma(55))
})

// ============================================================
// 图 3.2 高血压的后果
// ============================================================
#let fig-3-2() = canvas({
  import draw: *
  circle((6.25, 5.55), radius: 1.0, fill: pale-red, stroke: red, stroke-width: 1.1pt)
  t(6.25, 5.75, [高血压], size: 9.4pt, fill: red, weight: "bold")
  t(6.25, 5.25, [长期后负荷↑], size: 7.4pt)
  let box(x, title, detail, colr, fillc) = {
    boxr(x, 2.2, x + 2.2, 4.1, [], fill: fillc, stroke: colr)
    t(x + 1.1, 3.72, title, size: 8.1pt, fill: colr, weight: "bold")
    t(x + 1.1, 2.98, detail, size: 6.8pt)
  }
  box(0.1, [心脏], [左室肥厚\ 舒张性/收缩性心衰\ 心肌缺血], red, pale-red)
  box(2.6, [大血管], [动脉硬化\ 动脉瘤\ 主动脉夹层], orange, pale-amber)
  box(5.1, [脑血管], [血栓/栓塞性卒中\ 出血性卒中], purple, luma(246))
  box(7.6, [肾脏], [肾硬化\ 肾功能衰竭], green, pale-green)
  box(10.1, [视网膜], [血管破裂、渗出\ 动脉狭窄、硬化], blue, pale-blue)
  for (cx, colr) in ((1.2, red), (3.7, orange), (6.25, purple), (8.7, green), (11.2, blue)) {
    arr((6.25, 4.5), (cx, 4.15), col: colr, thick: 0.8pt)
  }
  t(6.2, 1.35, [长期高血压通过压力负荷与血管损伤累及多个靶器官], size: 7.8pt, fill: luma(55))
})

// ============================================================
// 图 4.2 二尖瓣脱垂
// ============================================================
#let fig-4-2() = canvas({
  import draw: *
  boxr(0.3, 1.0, 7.0, 6.2, [], fill: luma(250), stroke: luma(160))
  // 左房与左室
  rect((1.2, 4.1), (6.1, 5.65), fill: pale-red, stroke: red, radius: 6pt)
  t(2.0, 4.85, [左心房], size: 8.6pt)
  rect((1.2, 1.45), (6.1, 3.7), fill: pale-blue, stroke: blue, radius: 6pt)
  t(2.0, 2.55, [左心室], size: 8.6pt)
  // 二尖瓣叶向左房膨出
  let pts = ((1.8, 3.9), (2.7, 4.75), (3.65, 4.95), (4.6, 3.9), (3.65, 4.25), (2.7, 4.2), (1.8, 3.9))
  polyline(pts, col: orange, thick: 2pt)
  t(3.7, 5.75, [瓣叶收缩期向左房膨出], size: 8pt, fill: orange)
  arr((3.65, 4.96), (3.65, 5.45), col: orange, thick: 0.9pt)
  // 右侧说明
  t(9.8, 5.7, [临床要点], size: 9pt, fill: accent, weight: "bold")
  t(8.0, 4.9, [• 收缩中期喀喇音], size: 8.2pt, anchor: "west")
  t(8.0, 4.15, [• 收缩晚期杂音（合并反流）], size: 8.2pt, anchor: "west")
  t(8.0, 3.35, [• 多见于女性，可无症状], size: 8.2pt, anchor: "west")
  t(8.0, 2.5, [• 并发症：感染性心内膜炎、], size: 8.2pt, anchor: "west")
  t(8.0, 1.95, [  腱索断裂、卒中、心律失常], size: 8.2pt, anchor: "west")
})

// ============================================================
// 图 4.3 风湿性心脏病的病理生理
// ============================================================
#let fig-4-3() = canvas({
  import draw: *
  boxr(0.3, 5.0, 3.75, 6.35, [A 组链球菌咽炎], fill: pale-red, stroke: red, size: 8.6pt, strong: true)
  boxr(4.45, 5.0, 7.9, 6.35, [风湿热], fill: pale-amber, stroke: orange, size: 8.6pt, strong: true)
  boxr(8.6, 5.0, 12.2, 6.35, [分子模拟：抗 M 蛋白\ 抗体与 CD4⁺ T 细胞], fill: luma(246), stroke: purple, size: 8pt, strong: true)
  boxr(8.6, 3.05, 12.2, 4.45, [交叉反应攻击心瓣膜], fill: luma(246), stroke: purple, size: 8.6pt, strong: true)
  boxr(4.45, 3.05, 7.9, 4.45, [Aschoff 小体、Anitschkow 细胞], fill: luma(246), stroke: gray, size: 8pt, strong: true)
  boxr(0.3, 3.05, 3.75, 4.45, [瓣叶增厚、融合\ 腱索缩短增粗], fill: pale-blue, stroke: blue, size: 8pt, strong: true)
  boxr(0.3, 0.95, 5.7, 2.3, [二尖瓣狭窄（“鱼口状”）\ 可合并关闭不全与钙化], fill: pale-red, stroke: red, size: 8.4pt, strong: true)
  boxr(6.5, 0.95, 12.2, 2.3, [湍流进一步损伤瓣膜，形成纤维化恶性循环], fill: pale-amber, stroke: orange, size: 8.4pt, strong: true)
  arr((3.8, 5.65), (4.4, 5.65), col: gray, thick: 0.9pt)
  arr((7.95, 5.65), (8.55, 5.65), col: purple, thick: 0.9pt)
  arr((10.4, 4.95), (10.4, 4.5), col: purple, thick: 0.9pt)
  arr((8.55, 3.75), (7.95, 3.75), col: gray, thick: 0.9pt)
  arr((4.4, 3.75), (3.8, 3.75), col: blue, thick: 0.9pt)
  arr((2.0, 3.0), (2.0, 2.35), col: red, thick: 0.9pt)
  arr((5.75, 1.65), (6.45, 1.65), col: orange, thick: 0.9pt)
})

// ============================================================
// 图 4.8 类癌心脏病：神经内分泌肿瘤释放介质
// ============================================================
#let fig-4-8() = canvas({
  import draw: *
  boxr(0.3, 3.9, 3.8, 5.9, [胃肠道或肺部\ 神经内分泌肿瘤], fill: pale-amber, stroke: orange, size: 8.4pt, strong: true)
  boxr(4.55, 4.1, 8.0, 5.7, [释放 5-HT、组胺、\ 缓激肽等介质], fill: luma(246), stroke: purple, size: 8.4pt, strong: true)
  boxr(8.75, 4.1, 12.2, 5.7, [肝转移负荷超过\ 肝脏清除能力], fill: luma(246), stroke: red, size: 8.4pt, strong: true)
  boxr(8.75, 1.85, 12.2, 3.45, [右心暴露于介质], fill: pale-red, stroke: red, size: 8.4pt, strong: true)
  boxr(4.55, 1.85, 8.0, 3.45, [心内膜白色增厚\ 平滑肌与胶原沉积], fill: pale-blue, stroke: blue, size: 8.2pt, strong: true)
  boxr(0.3, 1.85, 3.8, 3.45, [三尖瓣关闭不全\ 肺动脉瓣狭窄], fill: pale-red, stroke: red, size: 8.4pt, strong: true)
  arr((3.85, 4.9), (4.5, 4.9), col: orange, thick: 0.9pt)
  arr((8.05, 4.9), (8.7, 4.9), col: purple, thick: 0.9pt)
  arr((10.5, 4.05), (10.5, 3.5), col: red, thick: 0.9pt)
  arr((8.7, 2.65), (8.05, 2.65), col: blue, thick: 0.9pt)
  arr((4.5, 2.65), (3.85, 2.65), col: red, thick: 0.9pt)
  t(6.1, 0.65, [左心受肺循环降解一定保护；病变以右心瓣膜为主], size: 8pt, fill: luma(55))
})

// ============================================================
// 图 5.1 S1 分裂：正常、RBBB 与 LBBB
// ============================================================
#let fig-5-1() = canvas({
  import draw: *
  let row(y, label, m1x, t1x, note, colr) = {
    t(0.3, y + 0.35, label, size: 8.6pt, anchor: "west", weight: "bold")
    line((2.7, y), (7.8, y), stroke: 0.6pt + luma(150))
    if m1x == t1x {
      rect((m1x - 0.09, y), (m1x + 0.09, y + 0.85), fill: red, stroke: none)
      t(m1x, y - 0.3, [M1/T1], size: 7.0pt, fill: red)
    } else {
      rect((m1x - 0.08, y), (m1x + 0.08, y + 0.85), fill: red, stroke: none)
      rect((t1x - 0.08, y), (t1x + 0.08, y + 0.85), fill: blue, stroke: none)
      t(m1x, y - 0.28, [M1], size: 7.4pt, fill: red)
      t(t1x, y - 0.28, [T1], size: 7.4pt, fill: blue)
    }
    t(7.9, y + 0.45, note, size: 7.4pt, anchor: "west", fill: colr)
  }
  row(5.0, [正常], 3.0, 3.7, [分裂过短，听诊难以分辨], luma(55))
  row(3.3, [RBBB], 3.0, 4.15, [分裂明显，可闻及], blue)
  row(1.6, [LBBB], 3.5, 3.5, [M1 延迟，分裂消失], red)
  t(5.2, 0.55, [M1：二尖瓣关闭；T1：三尖瓣关闭；S1 位于等容收缩期开始处], size: 8pt, fill: luma(55))
})

// ============================================================
// 图 5.2 呼气与吸气时的 S2 分裂
// ============================================================
#let fig-5-2() = canvas({
  import draw: *
  let panel(x, title, p2x, note) = {
    boxr(x, 1.0, x + 4.3, 6.2, [], fill: luma(250), stroke: luma(160))
    t(x + 2.15, 5.75, title, size: 9pt, fill: accent, weight: "bold")
    let ax = x + 1.55
    let px = x + p2x
    rect((ax, 3.0), (ax + 0.16, 5.0), fill: blue, stroke: none)
    rect((px, 3.0), (px + 0.16, 5.0), fill: ink, stroke: none)
    t(ax, 5.25, [A2], size: 7.8pt, fill: blue)
    t(px + 0.08, 5.25, [P2], size: 7.8pt)
    line((ax + 0.16, 2.55), (px, 2.55), stroke: 0.8pt + gray, mark: (end: (symbol: ">", fill: gray)))
    t((ax + px) / 2, 2.2, [分裂间距], size: 7.2pt, fill: gray)
    t(x + 2.15, 1.55, note, size: 7.4pt, fill: luma(55))
  }
  panel(0.3, [呼气相], 2.3, [肺动脉压较高，P2 较早，分裂较窄])
  panel(5.1, [吸气相], 3.05, [肺动脉压下降，P2 延迟，分裂增宽])
  t(4.85, 0.35, [S2 由主动脉瓣关闭（A2）与肺动脉瓣关闭（P2）组成], size: 8pt, fill: luma(55))
})

// ============================================================
// 图 6.1 房间隔缺损（ASD）
// ============================================================
#let fig-6-1() = canvas({
  import draw: *
  boxr(0.2, 0.9, 6.2, 6.1, [], fill: luma(250), stroke: luma(160))
  // 心腔
  rect((1.0, 3.55), (2.8, 5.45), fill: pale-blue, stroke: blue, radius: 3pt) // RA
  t(1.9, 4.5, [右房], size: 8pt)
  rect((3.5, 3.55), (5.4, 5.45), fill: pale-red, stroke: red, radius: 3pt) // LA
  t(4.45, 4.5, [左房], size: 8pt)
  rect((1.0, 1.25), (2.8, 3.15), fill: pale-blue, stroke: blue, radius: 3pt)
  t(1.9, 2.2, [右室], size: 8pt)
  rect((3.5, 1.25), (5.4, 3.15), fill: pale-red, stroke: red, radius: 3pt)
  t(4.45, 2.2, [左室], size: 8pt)
  // 房间隔缺损
  line((3.15, 3.55), (3.15, 5.45), stroke: (paint: gray, thickness: 2pt), dash: "dashed")
  arr((4.0, 4.7), (2.3, 4.7), col: red, thick: 1.5pt)
  t(3.15, 5.9, [房间隔缺损：左→右分流], size: 8.4pt, fill: red, weight: "bold")
  // 右房右室增厚（容量负荷）
  line((0.98, 3.55), (0.98, 5.45), stroke: 3pt + blue)
  line((0.98, 1.25), (0.98, 3.15), stroke: 3pt + blue)
  // 说明
  t(9.0, 5.75, [血流方向], size: 8.8pt, fill: accent, weight: "bold")
  t(7.0, 5.0, [左房压 > 右房压], size: 8pt, anchor: "west")
  t(7.0, 4.25, [→ 左向右分流], size: 8pt, anchor: "west", fill: red)
  t(7.0, 3.4, [→ 右心容量负荷↑], size: 8pt, anchor: "west", fill: blue)
  t(7.0, 2.55, [→ 右室重构、顺应性↓], size: 8pt, anchor: "west")
  t(7.0, 1.7, [→ 分流可逐渐减少], size: 8pt, anchor: "west")
  t(4.1, 0.45, [粗线表示容量负荷增加；PFO 不是真正的 ASD], size: 7.8pt, fill: luma(55))
})

// ============================================================
// 图 6.2 室间隔缺损（VSD）
// ============================================================
#let fig-6-2() = canvas({
  import draw: *
  boxr(0.2, 0.9, 6.2, 6.15, [], fill: luma(250), stroke: luma(160))
  rect((1.0, 3.55), (2.8, 5.45), fill: pale-blue, stroke: blue, radius: 3pt)
  t(1.9, 4.5, [右房], size: 8pt)
  rect((3.5, 3.55), (5.4, 5.45), fill: pale-red, stroke: red, radius: 3pt)
  t(4.45, 4.5, [左房], size: 8pt)
  rect((1.0, 1.25), (2.8, 3.15), fill: pale-blue, stroke: blue, radius: 3pt)
  t(1.9, 2.2, [右室], size: 8pt)
  rect((3.5, 1.25), (5.4, 3.15), fill: pale-red, stroke: red, radius: 3pt)
  t(4.45, 2.2, [左室], size: 8pt)
  line((3.15, 1.25), (3.15, 3.15), stroke: (paint: gray, thickness: 2pt), dash: "dashed")
  arr((4.0, 2.2), (2.25, 2.2), col: red, thick: 1.6pt)
  arr((2.0, 3.2), (2.0, 5.35), col: red, thick: 1pt, sym: ">")
  t(3.15, 5.9, [室间隔缺损：左→右分流], size: 8.4pt, fill: red, weight: "bold")
  // 粗线：右室、肺循环、左房左室容量负荷
  line((0.98, 1.25), (0.98, 3.15), stroke: 3pt + blue)
  line((3.52, 1.25), (3.52, 3.15), stroke: 3pt + red)
  line((3.52, 3.55), (3.52, 5.45), stroke: 3pt + red)
  // 说明
  t(7.0, 5.75, [再循环回路], size: 8.8pt, fill: accent, weight: "bold")
  t(7.0, 5.0, [左室 → VSD → 右室], size: 8pt, anchor: "west")
  t(7.0, 4.25, [→ 肺循环 → 左房 → 左室], size: 8pt, anchor: "west")
  t(7.0, 3.45, [→ 肺循环与左心容量负荷↑], size: 8pt, anchor: "west", fill: red)
  t(7.0, 2.6, [→ 可致心腔扩大、心衰], size: 8pt, anchor: "west")
  t(7.0, 1.8, [→ 肺血管病变可早期出现], size: 8pt, anchor: "west")
  t(4.2, 0.5, [胎儿期肺循环阻力高，分流量可很小；出生后阻力下降，左向右分流建立], size: 7.8pt, fill: luma(55))
})

// ============================================================
// 图 6.5 大动脉转位
// ============================================================
#let fig-6-5() = canvas({
  import draw: *
  boxr(0.25, 0.35, 6.1, 6.25, [], fill: luma(250), stroke: luma(160))
  rect((1.0, 3.55), (2.8, 5.45), fill: pale-blue, stroke: blue, radius: 3pt)
  t(1.9, 4.5, [右房], size: 8pt)
  rect((3.5, 3.55), (5.4, 5.45), fill: pale-red, stroke: red, radius: 3pt)
  t(4.45, 4.5, [左房], size: 8pt)
  rect((1.0, 1.25), (2.8, 3.15), fill: pale-blue, stroke: blue, radius: 3pt)
  t(1.9, 2.2, [右室], size: 8pt)
  rect((3.5, 1.25), (5.4, 3.15), fill: pale-red, stroke: red, radius: 3pt)
  t(4.45, 2.2, [左室], size: 8pt)
  //  aorta from RV, PA from LV
  line((1.9, 3.15), (1.9, 0.95), stroke: 2pt + red)
  t(1.35, 0.65, [主动脉], size: 8pt, fill: red)
  line((4.45, 3.15), (4.45, 0.95), stroke: 2pt + blue)
  t(5.05, 0.65, [肺动脉], size: 8pt, fill: blue)
  t(3.15, 5.9, [大动脉转位：两大循环平行], size: 8.4pt, fill: accent, weight: "bold")
  // right panel loops
  t(9.1, 5.7, [两条彼此独立的循环], size: 8.6pt, fill: accent, weight: "bold")
  boxr(6.8, 3.9, 8.3, 5.0, [右心], fill: pale-blue, stroke: blue, size: 8pt)
  boxr(9.6, 3.9, 11.1, 5.0, [肺循环], fill: pale-green, stroke: green, size: 8pt)
  arr((8.35, 4.45), (9.55, 4.45), col: green, thick: 1pt)
  arr((9.6, 4.1), (8.35, 4.1), col: blue, thick: 1pt)
  boxr(6.8, 1.4, 8.3, 2.5, [左心], fill: pale-red, stroke: red, size: 8pt)
  boxr(9.6, 1.4, 11.1, 2.5, [体循环], fill: pale-amber, stroke: orange, size: 8pt)
  arr((8.35, 1.95), (9.55, 1.95), col: orange, thick: 1pt)
  arr((9.6, 1.6), (8.35, 1.6), col: red, thick: 1pt)
  t(9.1, 0.55, [需依赖动脉导管、卵圆孔或合并 VSD 混合血液], size: 7.8pt, fill: luma(55))
})

// ============================================================
// 图 6.6 动脉导管未闭（PDA）
// ============================================================
#let fig-6-6() = canvas({
  import draw: *
  boxr(0.25, 0.35, 6.2, 6.2, [], fill: luma(250), stroke: luma(160))
  rect((1.0, 3.55), (2.8, 5.45), fill: pale-blue, stroke: blue, radius: 3pt)
  t(1.9, 4.5, [右房], size: 8pt)
  rect((3.5, 3.55), (5.4, 5.45), fill: pale-red, stroke: red, radius: 3pt)
  t(4.45, 4.5, [左房], size: 8pt)
  rect((1.0, 1.25), (2.8, 3.15), fill: pale-blue, stroke: blue, radius: 3pt)
  t(1.9, 2.2, [右室], size: 8pt)
  rect((3.5, 1.25), (5.4, 3.15), fill: pale-red, stroke: red, radius: 3pt)
  t(4.45, 2.2, [左室], size: 8pt)
  // 主动脉与肺动脉
  line((1.9, 3.15), (1.9, 4.95), stroke: 2.4pt + red)
  line((1.9, 4.95), (5.7, 4.95), stroke: 2.4pt + red)
  t(1.25, 5.55, [主动脉], size: 8pt, fill: red)
  line((4.45, 3.15), (4.45, 0.9), stroke: 2.4pt + blue)
  t(5.0, 0.65, [肺动脉], size: 7.8pt, fill: blue)
  // PDA 连接
  line((2.6, 4.95), (4.45, 4.45), stroke: 1.2pt + purple, dash: "dashed")
  arr((3.05, 4.75), (4.3, 4.42), col: purple, thick: 1.2pt)
  t(3.4, 5.35, [PDA], size: 8pt, fill: purple, weight: "bold")
  line((5.38, 1.25), (5.38, 3.15), stroke: 3pt + red)
  line((3.52, 3.55), (3.52, 5.45), stroke: 3pt + red)
  t(9.1, 5.75, [出生后血流反转], size: 8.8pt, fill: accent, weight: "bold")
  t(7.0, 5.0, [肺阻力下降，主动脉压高于肺动脉], size: 8pt, anchor: "west")
  t(7.0, 4.25, [→ 主动脉→肺动脉左向右分流], size: 8pt, anchor: "west", fill: red)
  t(7.0, 3.4, [→ 肺循环及左心容量负荷↑], size: 8pt, anchor: "west")
  t(7.0, 2.55, [→ 晚期可逆转为右向左分流], size: 8pt, anchor: "west")
  t(7.0, 1.75, [（艾森曼格综合征：下肢发绀）], size: 8pt, anchor: "west", fill: purple)
  t(4.2, 0.35, [胎儿期导管使肺动脉血流绕过肺进入主动脉；出生后应闭合], size: 7.8pt, fill: luma(55))
})

// ============================================================
// 图 6.8 永存动脉干
// ============================================================
#let fig-6-8() = canvas({
  import draw: *
  rect((1.0, 1.1), (3.0, 3.25), fill: pale-blue, stroke: blue, radius: 4pt)
  t(2.0, 2.2, [右室], size: 8.4pt)
  rect((3.7, 1.1), (5.7, 3.25), fill: pale-red, stroke: red, radius: 4pt)
  t(4.7, 2.2, [左室], size: 8.4pt)
  line((3.0, 1.1), (3.7, 1.1), stroke: 1pt + blue)
  // common trunk
  rect((3.0, 3.25), (4.0, 5.4), fill: pale-amber, stroke: orange)
  t(4.55, 4.9, [单一动脉干], size: 8.2pt, anchor: "west", fill: orange)
  // common valve
  circle((3.5, 3.35), radius: 0.28, fill: luma(250), stroke: orange)
  t(2.1, 3.85, [共同瓣膜], size: 7.8pt, anchor: "east")
  // branches
  line((3.2, 5.2), (2.0, 5.75), stroke: 2pt + blue)
  line((3.7, 5.2), (5.2, 5.7), stroke: 2pt + red)
  t(1.55, 5.95, [肺动脉], size: 8pt, fill: blue)
  t(5.5, 5.95, [主动脉], size: 8pt, fill: red)
  arr((3.9, 3.75), (3.9, 2.4), col: red, thick: 0.9pt)
  arr((4.2, 2.4), (4.2, 3.75), col: blue, thick: 0.9pt)
  t(8.2, 5.45, [胚胎学], size: 8.8pt, fill: accent, weight: "bold")
  t(6.5, 4.7, [动脉干圆锥隔未能分隔], size: 7.8pt, anchor: "west")
  t(6.5, 4.1, [主动脉与肺动脉], size: 7.8pt, anchor: "west")
  t(6.5, 3.3, [→ 单一动脉干骑跨于室间隔], size: 7.8pt, anchor: "west", fill: orange)
  t(6.5, 2.45, [→ 左右心血混合、共同瓣反流], size: 7.8pt, anchor: "west")
  t(6.5, 1.65, [→ 肺阻力下降后左向右分流], size: 7.8pt, anchor: "west")
  t(6.5, 0.95, [→ 容量负荷↑、心力衰竭], size: 7.8pt, anchor: "west", fill: red)
})

// ============================================================
// 图 7.1 动脉粥样硬化进展阶段
// ============================================================
#let fig-7-1() = canvas({
  import draw: *
  let stage(x, title, lines, colr) = {
    boxr(x, 1.55, x + 2.85, 6.25, [], fill: luma(250), stroke: colr)
    t(x + 1.425, 5.85, title, size: 8.4pt, fill: colr, weight: "bold")
    let y = 5.0
    for it in lines {
      t(x + 1.425, y, it, size: 7.3pt)
      y -= 0.78
    }
  }
  stage(0.15, [① 内皮损伤], ([吸烟、糖尿病、\ 血脂异常、高血压], [内皮屏障受损]), red)
  stage(3.2, [② 脂蛋白沉积], ([LDL 进入内膜并氧化], [单核细胞→巨噬细胞\ →泡沫细胞、脂纹]), orange)
  stage(6.25, [③ 炎症反应], ([T 淋巴细胞等募集], [细胞因子、黏附分子], [炎症持续放大]), purple)
  stage(9.3, [④ 纤维帽形成与削弱], ([平滑肌细胞迁移], [IL-1、IFN-γ、胶原降解], [斑块不稳定→破裂]), blue)
  arr((3.02, 3.9), (3.17, 3.9), col: gray, thick: 0.8pt)
  arr((6.07, 3.9), (6.22, 3.9), col: gray, thick: 0.8pt)
  arr((9.12, 3.9), (9.27, 3.9), col: gray, thick: 0.8pt)
  t(6.1, 0.7, [四个阶段相互衔接，最终形成易破裂的粥样斑块并诱发血栓], size: 8pt, fill: luma(55))
})

// ============================================================
// 图 7.2 T 淋巴细胞削弱粥样斑块
// ============================================================
#let fig-7-2() = canvas({
  import draw: *
  // 血管壁
  rect((0.3, 1.0), (7.2, 5.8), fill: luma(252), stroke: luma(150))
  rect((0.3, 4.35), (7.2, 5.8), fill: pale-red, stroke: red)
  t(1.0, 5.35, [血管壁与纤维帽], size: 8.2pt, fill: red, anchor: "west")
  // 斑块
  rect((1.4, 2.35), (6.4, 4.65), fill: pale-amber, stroke: orange, radius: 18pt)
  t(3.9, 3.65, [脂质核心], size: 8pt)
  // 纤维帽
  line((1.45, 3.95), (6.35, 3.95), stroke: 3pt + blue)
  t(2.15, 4.18, [纤维帽], size: 7.6pt, fill: blue)
  // 破裂处
  line((4.8, 3.85), (5.15, 4.45), stroke: (paint: red, thickness: 3pt), dash: "dashed")
  t(5.75, 4.45, [破裂], size: 7.8pt, fill: red)
  // T 细胞
  circle((2.7, 4.75), radius: 0.24, fill: pale-blue, stroke: purple)
  t(2.98, 4.75, [T 细胞], size: 7.4pt, fill: purple, anchor: "west")
  arr((2.85, 4.55), (3.55, 4.05), col: purple, thick: 0.9pt)
  arr((3.0, 4.4), (3.8, 3.65), col: purple, thick: 0.9pt)
  // 说明
  t(8.9, 5.55, [T 细胞释放细胞因子], size: 8.6pt, fill: purple, weight: "bold")
  t(7.75, 4.8, [• IFN-γ 抑制胶原合成], size: 7.9pt, anchor: "west")
  t(7.75, 4.1, [• 巨噬细胞降解帽内胶原], size: 7.9pt, anchor: "west")
  t(7.75, 3.35, [• 钙化降低斑块完整性], size: 7.9pt, anchor: "west")
  t(7.75, 2.5, [→ 肩部最易破裂], size: 7.9pt, anchor: "west", fill: red)
  t(7.75, 1.75, [→ 暴露组织因子、形成血栓], size: 7.9pt, anchor: "west", fill: red)
})

// ============================================================
// 图 7.3 心肌梗死后的心脏生物标志物时间曲线
// ============================================================
#let fig-7-3() = canvas({
  import draw: *
  line((0.8, 0.9), (12.0, 0.9), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  line((0.8, 0.9), (0.8, 5.8), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))
  t(11.28, 0.28, [时间（天）], size: 7.8pt)
  t(0.3, 3.7, [血浓度], size: 8pt, anchor: "east")
  for i in range(1, 8) {
    line((0.8 + i * 1.45, 0.9), (0.8 + i * 1.45, 1.0), stroke: 0.5pt + gray)
    t(0.8 + i * 1.45, 0.5, [#i], size: 7pt)
  }
  // myoglobin
  polyline(((1.0, 0.95), (1.45, 3.3), (1.95, 2.4), (2.7, 1.25), (3.7, 1.0)), col: orange, thick: 1.7pt)
  t(1.45, 3.72, [肌红蛋白], size: 7.2pt, fill: orange)
  // CK-MB
  polyline(((1.2, 0.95), (2.0, 2.7), (2.8, 3.2), (3.8, 2.3), (5.2, 1.25), (6.5, 1.0)), col: blue, thick: 1.7pt)
  t(2.85, 3.55, [CK-MB], size: 7.6pt, fill: blue)
  // troponin
  polyline(((1.6, 0.95), (2.5, 1.6), (3.2, 3.2), (4.0, 4.4), (5.3, 4.1), (7.0, 3.1), (9.0, 1.9), (12.0, 1.35)), col: red, thick: 1.9pt)
  t(8.85, 2.42, [肌钙蛋白 I], size: 7.8pt, fill: red)
  line((0.8, 5.3), (11.8, 5.3), stroke: 0.5pt + luma(170))
  t(6.2, 5.55, [肌钙蛋白 3–4 小时升高，持续约 10 天], size: 7.4pt, fill: luma(55))
})

// ============================================================
// 图 7.4 可闻及与不可闻及的 S4
// ============================================================
#let fig-7-4() = canvas({
  import draw: *
  let panel(x, title, s4show, note) = {
    boxr(x, 1.05, x + 5.35, 5.85, [], fill: luma(250), stroke: luma(160))
    t(x + 2.675, 5.45, title, size: 8.8pt, fill: accent, weight: "bold")
    line((x + 0.55, 3.1), (x + 4.85, 3.1), stroke: 0.5pt + luma(160))
    // 心音 S1 S2
    rect((x + 0.9, 2.6), (x + 1.04, 4.0), fill: red, stroke: none)
    t(x + 0.97, 4.3, [S1], size: 7.2pt, fill: red)
    rect((x + 3.2, 2.6), (x + 3.34, 4.0), fill: blue, stroke: none)
    t(x + 3.27, 4.3, [S2], size: 7.2pt, fill: blue)
    if s4show {
      polyline(((x + 0.35, 3.1), (x + 0.5, 3.75), (x + 0.65, 3.1)), col: purple, thick: 1.8pt)
      t(x + 0.55, 2.35, [S4], size: 7.4pt, fill: purple)
    } else {
      line((x + 0.35, 3.1), (x + 0.7, 3.1), stroke: 0.6pt + luma(180))
    }
    t(x + 2.675, 1.65, note, size: 7.2pt, fill: luma(55))
  }
  panel(0.25, [可闻及的 S4：心室顺应性↓], true, [心房收缩充盈僵硬心室时振动，\ 呈“心房奔马律”])
  panel(6.5, [不可闻及的 S4：正常或肥胖/肺气肿时], false, [频率低、距胸壁远，\ 常不能闻及])
  t(6.0, 0.45, [S4 位于 S1 之前、舒张晚期，与心房收缩同步], size: 7.8pt, fill: luma(55))
})

// ============================================================
// 图 7.6 冠脉供血区与相应导联
// ============================================================
#let fig-7-6() = canvas({
  import draw: *
  // 心脏示意
  circle((4.2, 3.4), radius: 2.35, fill: pale-red, stroke: red, stroke-width: 1.1pt)
  t(4.2, 5.15, [前壁：LAD], size: 8pt, fill: red, weight: "bold")
  t(4.2, 4.45, [V3、V4], size: 7.8pt)
  t(2.05, 3.75, [侧壁：LCx], size: 7.6pt, anchor: "east", fill: blue)
  t(2.05, 3.15, [I、aVL、V5、V6], size: 7.3pt, anchor: "east", fill: blue)
  t(6.35, 2.8, [下壁：RCA], size: 7.8pt, anchor: "west", fill: orange)
  t(6.35, 2.2, [II、III、aVF], size: 7.5pt, anchor: "west", fill: orange)
  t(4.2, 1.65, [后壁：后降支], size: 7.8pt, fill: purple)
  t(4.2, 1.1, [V7–V9（后壁导联），V1–V4 镜像压低], size: 7.2pt, fill: purple)
  // 小血管
  line((4.2, 4.05), (4.2, 3.0), stroke: 2pt + red)
  line((4.2, 3.0), (3.0, 4.0), stroke: 1.4pt + blue)
  line((4.2, 3.0), (5.5, 2.2), stroke: 1.4pt + orange)
  arr((3.05, 5.15), (4.2, 4.65), col: red, thick: 0.8pt)
  arr((6.25, 2.8), (5.65, 2.6), col: orange, thick: 0.8pt)
  arr((2.1, 3.7), (2.8, 3.65), col: blue, thick: 0.8pt)
})

// ============================================================
// 图 1.7 双面板图版说明（供章节调用）
// ============================================================
#let fig17body() = [
  #align(center)[
    #image("figures/fig1.7a.svg", width: 90%)
    #v(-0.25em)
    #text(size: 8.4pt, fill: luma(55))[A　单形性室性心动过速]
  ]
  #v(0.35em)
  #align(center)[
    #image("figures/fig1.7b.svg", width: 90%)
    #v(-0.25em)
    #text(size: 8.4pt, fill: luma(55))[B　多形性室性心动过速]
  ]
]

// ============================================================
// 图 4.5 感染性心内膜炎体征（已本地化标注）
// ============================================================
#let fig45body() = [
  #image("figures/fig4.5.jpg", width: 92%)
]
