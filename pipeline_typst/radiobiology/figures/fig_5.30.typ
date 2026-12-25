// =====================================================================
// 图 5.30 —— 影像组学（Radiomics）工作流程：数据选择→分割→特征提取→建模→报告
// 原图：fig_5.30.png（1248×472 px）
// 纯 CeTZ 手绘：五个纵向步骤卡片（前两步青绿、后三步橙色），
// 顶部图标与底部条目，卡片间用 ">" 连接。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 472
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let teal = rgb("#5f918c")
#let orange = rgb("#f0a45e")
#let linec = rgb("#8a6a4a")

// 一步卡片
#let step(x, w, color, title, lines, icon) = {
  // 顶部图标白框
  draw.rect(P(x, 10), P(x + w, 156), fill: white, stroke: (paint: color, thickness: 1pt))
  // 标题条
  draw.rect(P(x, 162), P(x + w, 214), fill: color, stroke: none)
  T(x + w / 2, 188, title, size: 9.5pt, fill: white, weight: "bold")
  // 底部色块
  draw.rect(P(x, 214), P(x + w, 430), fill: color.lighten(25%), stroke: none)
  icon(x, 10, w, 146)
  let yy = 240
  for ln in lines {
    if ln == "" { yy += 8 } else {
      T(x + 14, yy, ln, size: 8pt, anchor: "west")
      yy += 20
    }
  }
}

// 连接符 >
#let chevron(x, y) = {
  draw.line(P(x - 8, y - 10), P(x + 4, y), P(x - 8, y + 10), stroke: (paint: rgb("#8a9a9a"), thickness: 2.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 1. DATA SELECTION ----------
  step(10, 206, teal, [数据选择], ([报告所用], [成像方案]), (x, y, w, h) => {
    // CT 机：环形机架 + 检查床
    draw.rect(P(x + 48, y + 16), P(x + 170, y + 74), fill: white, stroke: (paint: rgb("#5a6a8a"), thickness: 1.4pt), radius: 4pt)
    draw.circle(P(x + 118, y + 90), radius: 44 * u, fill: rgb("#e8eef4"), stroke: (paint: rgb("#5a6a8a"), thickness: 1.4pt))
    draw.circle(P(x + 118, y + 90), radius: 23 * u, fill: white, stroke: (paint: rgb("#5a6a8a"), thickness: 1.4pt))
    draw.rect(P(x + 88, y + 78), P(x + 148, y + 102), fill: rgb("#d8e2ec"), stroke: rgb("#5a6a8a"))
    draw.line(P(x + 24, y + 104), P(x + 100, y + 104), stroke: (paint: rgb("#5a6a8a"), thickness: 8pt))
  })

  // ---------- 2. IMAGING & SEGMENTATION ----------
  step(238, 206, rgb("#66a6a0"), [成像与分割], ([多种分割], [体模研究], [多时间点]), (x, y, w, h) => {
    draw.rect(P(x + 30, y + 8), P(x + 176, y + 138), fill: white, stroke: (paint: rgb("#6a8a9a"), thickness: 1.2pt), radius: 10pt)
    // 屏幕内脑横断面（椭圆 + 脑回）
    draw.circle(P(x + 103, y + 74), radius: 44 * u, fill: rgb("#f6e6d8"), stroke: (paint: rgb("#6a8a9a"), thickness: 1.6pt))
    draw.line(P(x + 103, y + 32), P(x + 103, y + 116), stroke: (paint: rgb("#8a9aaa"), thickness: 1pt))
    for k in range(7) {
      let a = k * 51deg
      draw.circle(P(x + 103 + 26 * calc.cos(a), y + 74 + 26 * calc.sin(a)), radius: 9 * u, fill: none, stroke: (paint: rgb("#6a8a9a"), thickness: 1pt))
    }
    draw.circle(P(x + 118, y + 66), radius: 8 * u, fill: rgb("#7fb0a0"), stroke: none)
  })

  // ---------- 3. FEATURE EXTRACTION & SELECTION ----------
  step(466, 214, orange, [特征提取], ([特征降维], [- 特征相关性], [- 基于筛选的选择], [- LASSO], [- 等]), (x, y, w, h) => {
    // 左侧：多种形状（未筛选）
    draw.rect(P(x + 20, y + 16), P(x + 52, y + 48), fill: none, stroke: (paint: rgb("#c9a07a"), thickness: 1.4pt))
    // 星形
    let star(cx, cy, r) = {
      let pts = ()
      for i in range(10) {
        let a = i / 10 * 360deg - 90deg
        let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.45 }
        pts.push(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
      }
      draw.line(..pts, close: true, fill: none, stroke: (paint: rgb("#c9a07a"), thickness: 1.4pt))
    }
    star(x + 112, y + 26, 17)
    draw.circle(P(x + 26, y + 84), radius: 13 * u, fill: none, stroke: (paint: rgb("#c9a07a"), thickness: 1.4pt))
    // 六边形
    let hex(cx, cy, r) = {
      let pts = ()
      for i in range(6) {
        let a = i / 6 * 360deg
        pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
      }
      draw.line(..pts, close: true, fill: none, stroke: (paint: rgb("#c9a07a"), thickness: 1.4pt))
    }
    hex(x + 36, y + 58, 15)
    draw.rect(P(x + 56, y + 92), P(x + 88, y + 112), fill: none, stroke: (paint: rgb("#c9a07a"), thickness: 1.4pt))
    // 箭头与筛选后形状
    draw.line(P(x + 104, y + 62), P(x + 128, y + 62), stroke: (paint: rgb("#c9a07a"), thickness: 2pt))
    draw.line(P(x + 128, y + 62), P(x + 120, y + 55), stroke: (paint: rgb("#c9a07a"), thickness: 2pt))
    draw.line(P(x + 128, y + 62), P(x + 120, y + 69), stroke: (paint: rgb("#c9a07a"), thickness: 2pt))
    star(x + 166, y + 34, 17)
    draw.circle(P(x + 184, y + 70), radius: 14 * u, fill: none, stroke: (paint: rgb("#c9a07a"), thickness: 1.4pt))
    hex(x + 152, y + 84, 16)
  })

  // ---------- 4. MODELING ----------
  step(702, 214, orange, [建模], ([联合非影像组学], [特征分析], [- 临床特征], [- 语义特征], [- 深度特征], [- 等], [], [报告生物学关联], [外部/内部验证], [阈值分析]), (x, y, w, h) => {
    // 树状图
    let node(cx, cy, r: 10) = draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: (paint: rgb("#c9c9c9"), thickness: 1.4pt))
    draw.line(P(x + 104, y + 58), P(x + 104, y + 74), stroke: (paint: rgb("#c9c9c9"), thickness: 1.4pt))
    draw.line(P(x + 52, y + 74), P(x + 156, y + 74), stroke: (paint: rgb("#c9c9c9"), thickness: 1.4pt))
    node(x + 104, y + 42)
    node(x + 52, y + 96)
    node(x + 156, y + 96)
    draw.line(P(x + 52, y + 74), P(x + 52, y + 84), stroke: (paint: rgb("#c9c9c9"), thickness: 1.4pt))
    draw.line(P(x + 156, y + 74), P(x + 156, y + 84), stroke: (paint: rgb("#c9c9c9"), thickness: 1.4pt))
    draw.line(P(x + 52, y + 106), P(x + 26, y + 116), stroke: (paint: rgb("#c9c9c9"), thickness: 1.4pt))
    draw.line(P(x + 52, y + 106), P(x + 78, y + 116), stroke: (paint: rgb("#c9c9c9"), thickness: 1.4pt))
    draw.line(P(x + 156, y + 106), P(x + 130, y + 116), stroke: (paint: rgb("#c9c9c9"), thickness: 1.4pt))
    draw.line(P(x + 156, y + 106), P(x + 182, y + 116), stroke: (paint: rgb("#c9c9c9"), thickness: 1.4pt))
    node(x + 103, y + 134, r: 8)
    node(x + 24, y + 130, r: 8)
    node(x + 78, y + 130, r: 8)
    node(x + 128, y + 130, r: 8)
    node(x + 182, y + 130, r: 8)
  })

  // ---------- 5. REPORTING RESULTS ----------
  step(946, 292, orange, [结果报告], ([区分度], [校准], [前瞻性研究], [与金标准比较], [], [分析成本-效果、], [临床实用性等]), (x, y, w, h) => {
    // 折线图
    draw.line(P(x + 42, y + 18), P(x + 42, y + 128), stroke: (paint: rgb("#c9a07a"), thickness: 1.6pt))
    draw.line(P(x + 42, y + 128), P(x + 250, y + 128), stroke: (paint: rgb("#c9a07a"), thickness: 1.6pt))
    // 阶梯线（实线）
    let pts = ((52, 110), (90, 102), (92, 96), (130, 96), (132, 82), (170, 82), (172, 66), (210, 66), (212, 50), (248, 50), (250, 30))
    for i in range(pts.len() - 1) {
      draw.line(P(x + pts.at(i).at(0), y + pts.at(i).at(1)), P(x + pts.at(i + 1).at(0), y + pts.at(i + 1).at(1)), stroke: (paint: rgb("#c9a07a"), thickness: 1.8pt))
    }
    // 虚线
    draw.line(P(x + 52, y + 118), P(x + 248, y + 24), stroke: (paint: rgb("#c9a07a"), thickness: 1.4pt, dash: (4pt, 4pt)))
  })

  // 连接符
  chevron(222, 188)
  chevron(450, 188)
  chevron(686, 188)
  chevron(922, 188)
})
