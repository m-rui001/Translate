// =====================================================================
// 图 3.32 —— DMF + 癸烷双水相体系中的分配系数
//   上半部分：不同温度（95 / 105 / 115 °C）与料液质量比 w_n-decane : w_DMF 下
//             的 p_eq、K_f 以及 K_φ,PC-SAFT、K_x,PC-SAFT、K_x,exp 实验值表格；
//   下半部分：K_x 随组成变化的半对数图（T = 95 / 105 / 115 °C 三组数据：
//             蓝菱形、橙三角、灰方块为实验值，水平短线为 PC-SAFT 预测值）。
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_32.png（1062×920 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上为原点、y 向下），用 P(x, y) 换算到画布；
//   * 表格用手工排版的文本 + 三条横线绘制；折线图用对数纵轴（67.2 px/十倍程）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例 1062 : 920，宽 18 cm
#let u = 18 / 1062
#set page(width: 18cm, height: 920 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "en", region: "us")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 配色与样式
// ---------------------------------------------------------------------
#let c-ink  = rgb("#231F20")
#let c-blue = rgb("#0EAEE5")
#let c-orange = rgb("#FDBD29")
#let c-gray = rgb("#6D6E70")
#let rule-st = stroke(paint: c-ink, thickness: 1.6pt)
#let axis-st = stroke(paint: c-ink, thickness: 1.1pt)
#let tick-st = stroke(paint: c-ink, thickness: 1pt)

// 表头字体：加粗
#let HB(body) = text(weight: "bold", fill: c-ink, body)
// 数学变量：粗斜体
#let M(body) = text(style: "italic", weight: "bold", fill: c-ink, body)

// ---------------------------------------------------------------------
// 折线图标记
// ---------------------------------------------------------------------

// 菱形（蓝，实验值 T=95 °C），半对角线 10 px
#let diamond(cx, cy) = {
  draw.line(
    P(cx, cy - 10), P(cx + 10, cy), P(cx, cy + 10), P(cx - 10, cy),
    close: true, fill: c-blue, stroke: stroke(paint: c-ink, thickness: 1.2pt),
  )
}

// 正三角形（橙，实验值 T=105 °C），半宽 8.5 px、半高 8 px
#let tri(cx, cy) = {
  draw.line(
    P(cx, cy - 8), P(cx - 8.5, cy + 7), P(cx + 8.5, cy + 7),
    close: true, fill: c-orange, stroke: stroke(paint: c-ink, thickness: 1.2pt),
  )
}

// 正方形（灰，实验值 T=115 °C），半边长 7.5 px
#let sq(cx, cy) = {
  draw.rect(
    P(cx - 7.5, cy - 7.5), P(cx + 7.5, cy + 7.5),
    fill: c-gray, stroke: stroke(paint: c-ink, thickness: 1.2pt),
  )
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：铺满整页，固定画布边界
  draw.rect(P(0, 0), P(1062, 920), fill: white, stroke: none)

  // ===================================================================
  // 一、表格
  // ===================================================================
  // 三条横线（顶线 y=14、表头线 y=96、底线 y=400），横跨 x=12~1048
  for y in (14, 96, 400) {
    draw.line(P(12, y), P(1048, y), stroke: rule-st)
  }

  // --- 表头第一行（中心 y = 42） ---
  // 第 1 列：T（左对齐）
  draw.content(P(14, 42), anchor: "west", HB([#M([T])]))
  // 第 2 列：w_{n-decane} / w_{DMF}
  draw.content(P(190, 42), anchor: "center", HB([
    #M([w])#sub[#M([n − decane])] / #M([w])#sub[#M([DMF])]
  ]))
  // 第 3 列：p_eq
  draw.content(P(352, 42), anchor: "center", HB([#M([p])#sub[#M([eq])]]))
  // 第 4 列：K_f
  draw.content(P(446, 42), anchor: "center", HB([#M([K])#sub[#M([f])]]))
  // 第 5 列：K_{φ,PC-SAFT}
  draw.content(P(618, 42), anchor: "center", HB([#M([K])#sub[#M([φ, PC − SAFT])]]))
  // 第 6 列：K_{x,PC-SAFT}
  draw.content(P(781, 42), anchor: "center", HB([#M([K])#sub[#M([x, PC − SAFT])]]))
  // 第 7 列：K_{x,exp.}
  draw.content(P(921, 42), anchor: "center", HB([#M([K])#sub[#M([x, exp.])]]))

  // --- 表头第二行（中心 y = 71） ---
  draw.content(P(14, 71), anchor: "west", HB([/°C]))
  draw.content(P(190, 71), anchor: "center", HB([\/ (wt% wt%#super[−1])]))
  draw.content(P(352, 71), anchor: "center", HB([\/ bar]))
  draw.content(P(618, 71), anchor: "center", HB([\/ 10#super[8]]))
  draw.content(P(781, 71), anchor: "center", HB([\/ 10#super[−8]]))
  draw.content(P(921, 71), anchor: "center", HB([\/ 10#super[−8]]))

  // --- 表格数据（9 行，中心 y = 122 + i×31.4） ---
  //   每行数据依次为：T（仅每 3 行出现）、w 比、p_eq、K_f、K_φ、K_x,PC、K_x,exp
  let rows = (
    // [T, w, p, Kf, Kphi, KxPC, Kxexp]
    ("95",  "80/20", "0.4",  "848.85", "3.36",  "38.45",  "18.69 ± 4.4"),
    (none,        "60/40", "0.35", "848.85", "1.54",  "65.52",  "76.34 ± 18.7"),
    (none,        "0/100", "0.29", "848.85", "0.18",  "369.62", "441.52 ± 137.2"),
    ("105", "80/20", "0.74", "292.97", "13.81", "11.36",  "7.64 ± 1.6"),
    (none,        "60/40", "0.58", "292.97", "5.17",  "18.77",  "20.92 ± 1.7"),
    (none,        "0/100", "0.57", "292.97", "0.97",  "97.15",  "99.02 ± 12.0"),
    ("115", "80/20", "1.11", "106.65", "36.82", "3.50",   "2.18 ± 0.4"),
    (none,        "60/40", "0.98", "106.65", "17.49", "5.73",   "7.02 ± 0.6"),
    (none,        "0/100", "0.81", "106.65", "2.54",  "26.71",  "45.43 ± 11.2"),
  )
  for (i, r) in rows.enumerate() {
    let y = 122 + i * 31.4
    // 温度列（左对齐）
    if r.at(0) != none {
      draw.content(P(14, y), anchor: "west", text(fill: c-ink, [#r.at(0)]))
    }
    // 质量比列（居中；原图中 0/100 略偏右，这里按原图分别定位）
    let w-x = if r.at(1) == "0/100" { 239 } else { 226 }
    draw.content(P(w-x, y), anchor: "center", text(fill: c-ink, [#r.at(1)]))
    // p_eq 列（左对齐于 x=332）
    draw.content(P(332, y), anchor: "west", text(fill: c-ink, [#r.at(2)]))
    // K_f 列（右对齐于 x=508）
    draw.content(P(508, y), anchor: "east", text(fill: c-ink, [#r.at(3)]))
    // K_φ,PC-SAFT 列（右对齐于 x=672）
    draw.content(P(672, y), anchor: "east", text(fill: c-ink, [#r.at(4)]))
    // K_x,PC-SAFT 列（右对齐于 x=833）
    draw.content(P(833, y), anchor: "east", text(fill: c-ink, [#r.at(5)]))
    // K_x,exp. 列（居中于 x=970）
    draw.content(P(970, y), anchor: "center", text(fill: c-ink, [#r.at(6)]))
  }

  // ===================================================================
  // 二、折线图（坐标框 x=118~561，y=494~830；纵轴为对数刻度）
  // ===================================================================
  {
    let x0 = 118
    let x1 = 561
    let y0 = 494 // 10^12
    let y1 = 830 // 10^7（每十倍程 67.2 px）

    // 坐标框
    draw.rect(P(x0, y0), P(x1, y1), stroke: axis-st, fill: none)

    // 纵轴十倍程刻度（左右两侧向内）与标签 10^12 … 10^7
    for k in range(0, 6) {
      let y = y0 + k * 67.2
      // 左侧刻度长 17 px，右侧刻度长 12 px
      draw.line(P(x0, y), P(x0 + 17, y), stroke: tick-st)
      draw.line(P(x1, y), P(x1 - 12, y), stroke: tick-st)
      // 标签：10 的 (12−k) 次方
      draw.content(P(98, y), anchor: "east",
        text(fill: c-ink, size: 12pt)[10#super[#(12 - k)]])
    }

    // 横轴分类刻度（上下两侧向内，位于 80/20 与 60/40 之间及 60/40 与 0/100 之间）
    for x in (265, 413) {
      draw.line(P(x, y0), P(x, y0 + 12), stroke: tick-st)
      draw.line(P(x, y1), P(x, y1 - 12), stroke: tick-st)
    }

    // 横轴分类标签
    draw.content(P(191, 862), anchor: "center", text(fill: c-ink, size: 13.5pt)[80/20])
    draw.content(P(339, 862), anchor: "center", text(fill: c-ink, size: 13.5pt)[60/40])
    draw.content(P(487, 862), anchor: "center", text(fill: c-ink, size: 13.5pt)[0/100])

    // 轴名称
    // 纵轴：K_x（左上方，水平放置）
    draw.content(P(14, 527), anchor: "west", text(fill: c-ink, size: 13pt)[#text(style: "italic")[K]#sub[#text(style: "italic")[x]]])
    // 横轴：w_decane · w_DMF^{-1}
    draw.content(P(341, 888), anchor: "center", text(fill: c-ink, size: 13pt)[
      #text(style: "italic")[w]#sub[decane] · #text(style: "italic")[w]#sub[DMF]#super[−1]
    ])

    // --- 三组数据：实验值（标记）+ PC-SAFT 预测值（水平短线，半长 37 px） ---
    let comps = (191, 339, 487)
    // 实验值 K_x,exp（y 坐标由原图量取）
    let exp-y = (
      // T = 95 °C（蓝菱形）：18.69e8, 76.34e8, 441.52e8
      (95, (677.5, 636.5, 585.5)),
      // T = 105 °C（橙三角）：7.64e8, 20.92e8, 99.02e8
      (105, (704.1, 674.3, 629.1)),
      // T = 115 °C（灰方块）：2.18e8, 7.02e8, 45.43e8
      (115, (740.5, 706.5, 651.5)),
    )
    // PC-SAFT 预测值水平线（y 坐标由原图量取）
    let mod-y = (
      // T = 95 °C：38.45e8, 65.52e8, 369.62e8
      (656, 640, 589),
      // T = 105 °C：11.36e8, 18.77e8, 97.15e8
      (693, 678, 629),
      // T = 115 °C：3.50e8, 5.73e8, 26.71e8
      (728, 713, 668),
    )

    // 预测线（黑灰色细横线，画在标记下层）
    for (ti, ys) in mod-y.enumerate() {
      for (ci, y) in ys.enumerate() {
        draw.line(P(comps.at(ci) - 37, y), P(comps.at(ci) + 37, y),
          stroke: stroke(paint: c-ink, thickness: 1.3pt))
      }
    }
    // 实验值标记
    for (ti, (temp, ys)) in exp-y.enumerate() {
      for (ci, y) in ys.enumerate() {
        if ti == 0 { diamond(comps.at(ci), y) }
        else if ti == 1 { tri(comps.at(ci), y) }
        else { sq(comps.at(ci), y) }
      }
    }
  }
})
