// 插图与图示
// 关键示意图（图 1.1、图 1.2、图 5.1）以 CeTZ 重绘并中文化；
// 电影截图与历史文献、键盘等图像数据图保留原书嵌入位图（已紧边界裁切，不含英文图注）。
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1b1b1b")
#let blue = rgb("#1a4f7a")
#let gray = rgb("#5b6670")
#let pale = rgb("#eef3f7")

// CeTZ 绘图辅助：带描边的椭圆、文字、双向箭头
#let ell(cx, cy, rx, ry, fill: white, stroke-color: ink, thick: 1.0pt) = {
  draw.circle((cx, cy), radius: (rx, ry), fill: fill, stroke: (paint: stroke-color, thickness: thick))
}
#let ctext(x, y, body, sz: 8.5pt, anchor: "center", fill: ink, weight: "regular", style: "normal") = {
  draw.content((x, y), anchor: anchor, text(size: sz, fill: fill, weight: weight, style: style, body))
}
#let darr(a, b, stroke-color: ink, thick: 0.9pt, dashed: false, both: false) = {
  let st = if dashed {
    (paint: stroke-color, thickness: thick, dash: "dashed")
  } else {
    (paint: stroke-color, thickness: thick)
  }
  let mk = if both { (start: "stealth", end: "stealth") } else { (end: "stealth") }
  draw.line(a, b, stroke: st, mark: mk)
}

// ---------- 图 1.1：以媒介为中心的传播模型 ----------
// 三个圆：生产者心智（含“认知输入”内圆）、媒介产品、感知者心智（含“认知输入”内圆）；
// 上方双箭头为“生产行为”与“感知行为”；下方带虚线断点的实线箭头为“传递”。
#let fig-1-1() = canvas(length: 1cm, {
  let R = 1.5      // 外圆半径
  let r = 0.95     // 内圆半径
  let cy = 0.08    // 外圆圆心纵坐标
  let icy = -0.45  // 内圆圆心纵坐标
  // 左：生产者心智
  ell(-6.05, cy, R, R)
  ell(-6.05, icy, r, r)
  ctext(-6.05, cy + 0.86, [生产者的心智], sz: 9pt)
  ctext(-6.05, icy, [认知输入], sz: 9pt)
  // 中：媒介产品
  ell(0, cy, R, R)
  ctext(0, cy + 0.18, [媒介产品], sz: 9.5pt)
  // 右：感知者心智
  ell(6.05, cy, R, R)
  ell(6.05, icy, r, r)
  ctext(6.05, cy + 0.86, [感知者的心智], sz: 9pt)
  ctext(6.05, icy, [认知输入], sz: 9pt)
  // 生产行为 / 感知行为（双向箭头）
  darr((-4.5, 0.78), (-1.55, 0.78), both: true, thick: 1.0pt)
  ctext(-3.02, 0.38, [生产行为], sz: 8.6pt)
  darr((1.55, 0.78), (4.5, 0.78), both: true, thick: 1.0pt)
  ctext(3.02, 0.38, [感知行为], sz: 8.6pt)
  // 传递：由内圆右缘出发的横线，途经三处点状“噪声”断点，终点带箭头
  let y = icy
  let dot = (paint: ink, thickness: 0.9pt, dash: (1pt, 1.8pt))
  let solid = (paint: ink, thickness: 1.0pt)
  draw.line((-5.1, y), (-2.75, y), stroke: solid)
  draw.line((-2.75, y), (-2.35, y), stroke: dot)
  draw.line((-2.35, y), (-0.52, y), stroke: solid)
  draw.line((-0.52, y), (-0.12, y), stroke: dot)
  draw.line((-0.12, y), (1.08, y), stroke: solid)
  draw.line((1.08, y), (1.48, y), stroke: dot)
  draw.line((1.48, y), (5.1, y), stroke: solid, mark: (end: "stealth"))
  // 三处“传递”标注
  ctext(-3.35, y - 0.42, [传递], sz: 8.6pt)
  ctext(0.0, y - 0.42, [传递], sz: 8.6pt)
  ctext(3.35, y - 0.42, [传递], sz: 8.6pt)
})

// ---------- 图 1.2：虚拟界、其他虚拟界与被感知的现实界 ----------
// 同心嵌套椭圆：外层“人所知的世界”，内含“传播外领域”与内层“传播内领域”（虚拟界）。
#let fig-1-2() = canvas(length: 1cm, {
  // 顶部标题与说明
  ctext(0, 5.45, [未知者], sz: 9.5pt)
  // 外椭圆：人所知的世界
  ell(0, -0.2, 7.7, 4.85, thick: 1.1pt)
  ctext(0, 4.28, [人所知的世界], sz: 9.5pt)
  // 上层两栏：被感知的现实界 / 其他虚拟界
  draw.content((-3.3, 2.95), anchor: "mid-west", text(size: 7.8pt, [
    #set par(first-line-indent: 0pt, leading: 0.62em, justify: false)
    #text(weight: "bold")[被感知的现实界] \
    由传播外、当下且被呈现的\
    物质与精神对象构成
  ]))
  draw.content((1.35, 2.95), anchor: "mid-west", text(size: 7.8pt, [
    #set par(first-line-indent: 0pt, leading: 0.62em, justify: false)
    #text(weight: "bold")[其他虚拟界] \
    由传播外、已被中介且\
    被表征的物质与精神对象构成
  ]))
  // 领域标注
  ctext(0, 1.42, [传播外领域], sz: 8.6pt)
  // 内椭圆：传播内领域
  ell(0, -1.55, 6.05, 2.48, thick: 1.1pt)
  ctext(0, 0.55, [传播内领域], sz: 8.6pt)
  // 虚拟界说明（左对齐块）
  draw.content((-2.9, -1.35), anchor: "mid-west", text(size: 7.7pt, [
    #set par(first-line-indent: 0pt, leading: 0.64em, justify: false)
    #text(weight: "bold")[虚拟界] 由下列对象构成： \
    – 来自被感知的现实界的传播外、\
    　当下且被呈现的物质与精神对象 \
    – 来自其他虚拟界的传播外、已被中介且\
    　被表征的物质与精神对象 \
    – 在虚拟界内部生成的传播内、被中介且\
    　被表征的物质与精神对象
  ]))
  // 底部注释
  ctext(0, -5.42, [物质与精神对象（m&m 对象）＝物质对象与精神对象], sz: 8pt)
})

// ---------- 图 5.1：电影分析中的叙事功能层次 ----------
#let fig-5-1() = canvas(length: 1cm, {
  // 标题
  ctext(0, 3.35, text(style: "italic")[分析层次], sz: 9pt)
  // 左侧三个层次
  draw.content((-5.5, 2.55), anchor: "mid-west", text(size: 8.2pt)[
    #set par(first-line-indent: 0pt, leading: 0.62em, justify: false)
    社会—文化阐释（如体裁、风格）
  ])
  draw.content((-5.5, 0.65), anchor: "mid-west", text(size: 8.2pt)[
    #set par(first-line-indent: 0pt, leading: 0.62em, justify: false)
    叙事语义\
    （如叙事空间、行动）
  ])
  draw.content((-5.5, -1.45), anchor: "mid-west", text(size: 8.2pt)[
    #set par(first-line-indent: 0pt, leading: 0.62em, justify: false)
    媒介属性\
    （如数字中介画框、视点镜头）
  ])
  // 右侧符号学标注
  ctext(5.1, 0.65, text(style: "italic")[符号的], sz: 8.6pt)
  ctext(5.1, -1.45, text(style: "italic")[前符号的], sz: 8.6pt)
  // 分界线
  draw.line((-6.0, -0.75), (6.0, -0.75), stroke: (paint: ink, thickness: 0.9pt))
  // 向上的虚线箭头：媒介属性 → 叙事语义 → 社会—文化阐释
  darr((-3.05, -1.25), (-3.05, 0.0), dashed: true, thick: 0.8pt)
  darr((-3.05, 1.25), (-3.05, 2.05), dashed: true, thick: 0.8pt)
})
