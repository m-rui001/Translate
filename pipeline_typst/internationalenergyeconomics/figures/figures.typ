// ============================================================
//  CeTZ 重绘的关键示意图（中文标注、中文注释）
// ============================================================
#import "../template.typ": fig-block
#import "@preview/cetz:0.5.3": canvas, draw

#let c-ink = rgb("#242424")
#let c-blue = rgb("#1f4e5f")
#let c-blue2 = rgb("#2f7183")
#let c-fill = rgb("#e8f1f4")
#let c-soft = luma(105)

#let bx(x, y, w, h, body, fill: c-fill, stroke-col: c-blue, size: 7.5pt, bold: false) = {
  draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), fill: fill, stroke: (paint: stroke-col, thickness: 0.75pt), radius: 0.04)
  draw.content((x, y), text(font: ("Noto Sans SC", "Times New Roman"), size: size, fill: c-ink, weight: if bold { "bold" } else { "regular" }, body), anchor: "center")
}

#let ar(a, b, col: c-blue, dash: false) = {
  draw.line(a, b, stroke: (paint: col, thickness: 0.8pt, dash: if dash { "dashed" } else { none }), mark: (end: "stealth", scale: 0.38, fill: col))
}

// ---------- 图 2.10：LNG 价值链简图 ----------
#let fig-2-10(num, title, note: "") = fig-block(num, title, [
  #canvas(length: 1cm, {
    // 左侧：液化终端
    draw.rect((-7.3, -1.35), (-2.2, 1.35), fill: rgb("#eef5f8"), stroke: (paint: c-blue, thickness: 0.8pt), radius: 0.08)
    draw.rect((-7.0, 0.85), (-2.5, 1.25), fill: c-blue, stroke: none, radius: 0.04)
    draw.content((-4.75, 1.05), text(font: ("Noto Sans SC", "Times New Roman"), size: 8pt, fill: white, weight: "bold")[液化终端], anchor: "center")
    bx(-6.05, 0.05, 1.55, 0.8, [预处理装置], fill: rgb("#d7e8ee"), size: 7.2pt)
    bx(-4.3, 0.05, 1.55, 0.8, [液化装置], fill: rgb("#d7e8ee"), size: 7.2pt)
    bx(-2.85, 0.05, 1.05, 0.8, [储罐], fill: rgb("#d7e8ee"), size: 7.2pt)
    // 中间：运输船
    draw.rect((-1.55, -1.35), (1.1, 1.35), fill: rgb("#eef5f8"), stroke: (paint: c-blue, thickness: 0.8pt), radius: 0.08)
    draw.rect((-1.35, 0.85), (0.9, 1.25), fill: c-blue, stroke: none, radius: 0.04)
    draw.content((-0.225, 1.05), text(font: ("Noto Sans SC", "Times New Roman"), size: 8pt, fill: white, weight: "bold")[运输船], anchor: "center")
    bx(-0.45, 0.42, 1.25, 0.58, [船上交货 FOB], fill: rgb("#d7e8ee"), size: 6.8pt)
    bx(-0.45, -0.35, 1.25, 0.58, [目的港交货 DES], fill: rgb("#d7e8ee"), size: 6.8pt)
    // 右侧：再气化终端
    draw.rect((1.65, -1.35), (7.3, 1.35), fill: rgb("#eef5f8"), stroke: (paint: c-blue, thickness: 0.8pt), radius: 0.08)
    draw.rect((1.9, 0.85), (7.05, 1.25), fill: c-blue, stroke: none, radius: 0.04)
    draw.content((4.475, 1.05), text(font: ("Noto Sans SC", "Times New Roman"), size: 8pt, fill: white, weight: "bold")[再气化终端], anchor: "center")
    bx(2.75, 0.05, 1.15, 0.8, [储罐], fill: rgb("#d7e8ee"), size: 7.2pt)
    bx(4.25, 0.05, 1.5, 0.8, [再气化过程], fill: rgb("#d7e8ee"), size: 7.0pt)
    bx(5.95, 0.05, 1.55, 0.8, [外输], fill: rgb("#d7e8ee"), size: 7.2pt)
    // 流程箭头与标注
    ar((-7.65, -0.65), (-5.3, -0.65), col: c-blue)
    draw.content((-7.95, -0.65), text(size: 6.8pt, fill: c-ink)[原料气], anchor: "east")
    ar((-5.5, -0.3), (-4.95, -0.3), col: c-blue2)
    ar((-3.65, -0.3), (-3.25, -0.3), col: c-blue2)
    ar((-2.2, -0.65), (-1.55, -0.65), col: c-blue)
    ar((1.1, -0.65), (2.15, -0.65), col: c-blue)
    ar((3.2, -0.3), (3.6, -0.3), col: c-blue2)
    ar((4.9, -0.3), (5.3, -0.3), col: c-blue2)
    ar((6.65, -0.65), (7.65, -0.65), col: c-blue)
    draw.content((7.6, -0.2), text(size: 6.8pt, fill: c-ink)[销售气], anchor: "west")
    // 中文注释
    draw.content((0, -1.85), text(font: ("Noto Sans SC", "Times New Roman"), size: 6.8pt, fill: c-soft)[注：液化天然气依次经液化、海运和再气化后进入天然气管网；FOB 与 DES 分别表示装运港交货与目的港交货。], anchor: "center")
  })
], note: note)

// ---------- 图 2.8：基于距离的定价与进出口系统定价 ----------
#let fig-2-8(num, title, note: "") = fig-block(num, title, [
  #canvas(length: 1cm, {
    // 左栏：基于距离的定价
    draw.content((-4.8, 2.35), text(font: ("Noto Sans SC", "Times New Roman"), size: 8.2pt, fill: c-blue, weight: "bold")[基于距离的定价], anchor: "center")
    draw.circle((-7.2, 0.65), radius: 0.24, fill: c-blue, stroke: none)
    draw.content((-7.2, 0.65), text(fill: white, size: 7.5pt, weight: "bold")[A], anchor: "center")
    draw.circle((-4.6, -0.15), radius: 0.24, fill: c-blue, stroke: none)
    draw.content((-4.6, -0.15), text(fill: white, size: 7.5pt, weight: "bold")[B], anchor: "center")
    draw.circle((-2.35, 0.15), radius: 0.24, fill: c-blue, stroke: none)
    draw.content((-2.35, 0.15), text(fill: white, size: 7.5pt, weight: "bold")[C], anchor: "center")
    ar((-6.95, 0.52), (-4.85, -0.02), col: c-blue)
    ar((-4.35, -0.15), (-2.6, 0.12), col: c-blue)
    draw.content((-5.95, 0.55), text(size: 6.6pt)[100 km / €1/MWh], anchor: "center")
    draw.content((-3.45, 0.15), text(size: 6.6pt)[500 km / €7.5/MWh], anchor: "center")
    draw.content((-4.8, -1.15), text(font: ("Noto Sans SC", "Times New Roman"), size: 6.9pt, fill: c-soft)[按实际管输距离与流量计费；距离越远，单位运费越高。], anchor: "center")
    // 右栏：进出口系统
    draw.content((4.2, 2.35), text(font: ("Noto Sans SC", "Times New Roman"), size: 8.2pt, fill: c-blue, weight: "bold")[进出口系统定价], anchor: "center")
    draw.rect((0.7, -1.55), (7.7, 1.95), fill: rgb("#f2f7f9"), stroke: (paint: luma(150), thickness: 0.7pt, dash: "dashed"), radius: 0.06)
    draw.circle((4.15, 0.25), radius: 0.72, fill: c-blue, stroke: none)
    draw.content((4.15, 0.25), text(font: ("Noto Sans SC", "Times New Roman"), size: 7pt, fill: white, weight: "bold")[虚拟交易点], anchor: "center")
    // 入口点
    for (yy, lab, xx) in ((1.15, [入口点 A], 1.25), (-0.45, [入口点 B], 1.25)) {
      draw.circle((xx, yy), radius: 0.2, fill: white, stroke: (paint: c-blue, thickness: 0.8pt))
      draw.content((xx - 0.15, yy + 0.38), text(size: 6.6pt)[#lab], anchor: "center")
      ar((xx + 0.22, yy), (3.35, 0.25), col: c-blue2)
    }
    // 出口点
    for (yy, lab, xx) in ((1.2, [出口点 A], 7.0), (-0.5, [出口点 B], 7.0)) {
      draw.circle((xx, yy), radius: 0.2, fill: white, stroke: (paint: c-blue, thickness: 0.8pt))
      draw.content((xx + 0.28, yy + 0.38), text(size: 6.6pt)[#lab], anchor: "center")
      ar((4.95, 0.25), (xx - 0.22, yy), col: c-blue2)
    }
    // 注入口与平衡区
    draw.circle((4.15, -1.05), radius: 0.19, fill: white, stroke: (paint: c-blue, thickness: 0.8pt))
    draw.content((4.15, -1.34), text(size: 6.5pt)[注入口可灵活调整], anchor: "center")
    draw.line((4.15, -0.48), (4.15, -0.86), stroke: (paint: c-blue2, thickness: 0.7pt), mark: (end: "stealth", scale: 0.35, fill: c-blue2))
    draw.content((4.2, -1.75), text(font: ("Noto Sans SC", "Times New Roman"), size: 6.9pt, fill: c-soft)[平衡区（DNO）：入口与出口分别计费，交易在虚拟交易点集中完成。], anchor: "center")
  })
], note: note)

// ---------- 图 13.1：自然垄断 ----------
#let fig-13-1(num, title, note: "") = fig-block(num, title, [
  #canvas(length: 1cm, {
    draw.line((-3.7, -2.0), (4.3, -2.0), stroke: (paint: c-ink, thickness: 0.75pt), mark: (end: "stealth", scale: 0.35))
    draw.line((-3.7, -2.0), (-3.7, 2.8), stroke: (paint: c-ink, thickness: 0.75pt), mark: (end: "stealth", scale: 0.35))
    draw.content((4.5, -2.2), text(size: 9pt)[产量 $Q$], anchor: "center")
    draw.content((-4.0, 2.75), text(size: 9pt)[价格 $P$], anchor: "center")
    // 平均成本 AC：随产量增加持续下降
    let pts = range(0, 31).map(i => {
      let x = -3.2 + i * 0.22
      let y = 0.15 + 3.9 / (x + 4.5)
      (x, y)
    })
    draw.line(..pts, stroke: (paint: c-blue, thickness: 1.5pt))
    draw.content((-1.45, 1.95), text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)[平均成本 $A C$], anchor: "center")
    // 边际成本 MC：水平线
    draw.line((-3.2, -0.55), (3.6, -0.55), stroke: (paint: c-blue2, thickness: 1.3pt))
    draw.content((-1.1, -0.85), text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)[边际成本 $M C$], anchor: "center")
    // 需求 D
    draw.line((-2.35, 2.35), (2.95, -1.05), stroke: (paint: c-ink, thickness: 0.9pt))
    draw.content((0.25, 1.72), text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)[需求 $D$], anchor: "center")
    // 注释
    draw.content((0, -2.35), text(font: ("Noto Sans SC", "Times New Roman"), size: 6.9pt, fill: c-soft)[注：在相关需求范围内，平均成本随产量增加而下降，由一家企业供应全部市场比多家竞争更有效率。], anchor: "center")
  })
], note: note)

// ---------- 图 22.1：电力部门价值链 ----------
#let fig-22-1(num, title, note: "") = fig-block(num, title, [
  #canvas(length: 1cm, {
    let items = (
      (-5.4, -1.5, [生产], [由一次能源发电]),
      (-1.8, -1.5, [输电], [远距离输送电力]),
      (1.8, -1.5, [配电], [将电力分配给终端用户]),
      (5.4, -1.5, [消费], [终端用电：照明、工业等]),
    )
    for (cx, cy, head, sub) in items {
      bx(cx, cy, 3.05, 1.55, [
        #text(font: ("Noto Sans SC", "Times New Roman"), size: 8.1pt, weight: "bold", fill: c-blue)[#head]
        \ #text(font: ("Noto Sans SC", "Times New Roman"), size: 6.7pt, fill: luma(55))[#sub]
      ], fill: rgb("#eef5f8"), stroke-col: c-blue, size: 7.2pt)
    }
    ar((-3.85, -1.5), (-3.38, -1.5), col: c-blue2)
    ar((-0.25, -1.5), (0.25, -1.5), col: c-blue2)
    ar((3.35, -1.5), (3.85, -1.5), col: c-blue2)
    draw.content((0, -0.15), text(font: ("Noto Sans SC", "Times New Roman"), size: 6.9pt, fill: c-soft)[注：电力从生产到消费依次经过输电网与配电网；各环节的市场结构与监管方式各不相同。], anchor: "center")
  })
], note: note)

// ---------- 图 27.1：能源补贴分类的“俄罗斯套娃” ----------
#let fig-27-1(num, title, note: "") = fig-block(num, title, [
  #canvas(length: 1cm, {
    // 左侧：嵌套的补贴定义层级
    let cols = (rgb("#1f4e5f"), rgb("#2f7183"), rgb("#5c9bb0"), rgb("#9cc5d2"))
    // 自外向内依次对应第 4、3、2、1 类（外层最宽泛，最内层最窄）
    for i in range(0, 4) {
      let r = 2.55 - i * 0.55
      let cx = -4.6
      let cy = 0.35
      draw.circle((cx, cy), radius: (r * 0.62, r), fill: cols.at(i), stroke: (paint: white, thickness: 0.8pt))
      // 编号放在本层顶部环带中央，避免被内层椭圆覆盖
      let ty = if i < 3 { cy + r - 0.27 } else { cy + 0.52 }
      draw.content((cx, ty), text(size: 8.5pt, fill: white, weight: "bold")[#str(4 - i)], anchor: "center")
    }
    draw.content((-4.6, 0.35), text(font: ("Noto Sans SC", "Times New Roman"), size: 6.6pt, fill: white)[核心], anchor: "center")
    // 右侧：四层定义要素
    let texts = (
      [1. 直接预算转移与政府让渡收入（税收减免）],
      [2. 市场价格支持与市场转移（采购义务、关税与强制规定）],
      [3. 以低于市场价提供商品与服务（土地、水、基础设施、许可等）],
      [4. 社会与环境外部性定价不足（CO₂ 排放成本、空气污染等）],
    )
    for (k, tx) in texts.enumerate() {
      let yy = 1.95 - k * 1.05
      draw.rect((-1.55, yy - 0.36), (7.3, yy + 0.36), fill: if calc.even(k) { rgb("#e9f2f5") } else { rgb("#f5f9fa") }, stroke: (paint: luma(175), thickness: 0.5pt), radius: 0.03)
      draw.content((-1.35, yy), text(font: ("Noto Sans SC", "Times New Roman"), size: 6.65pt, fill: c-ink)[#tx], anchor: "west")
    }
    draw.content((0.2, -2.45), text(font: ("Noto Sans SC", "Times New Roman"), size: 6.9pt, fill: c-soft)[注：外层数字表示更宽泛的补贴定义；第 1 类最窄，第 4 类把外部性定价不足也纳入补贴范畴。], anchor: "center")
  })
], note: note)
