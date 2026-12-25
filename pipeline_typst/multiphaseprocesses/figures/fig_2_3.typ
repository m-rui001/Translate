// =====================================================================
// 图 2.3 —— 常规提取与热变形多相系统的流程对比（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_2_3.png（1057×380 px）
//
// 画面结构：
//   左右两个并列子图：
//     (a) 常规提取：带夹套搅拌的提取釜（蓝色基体材料）→ 萃取柱（绿色点阵两相区）
//         → 分层槽（黄色萃取相 / 蓝色萃余相）→ “抽取”输出；底部“溶剂+催化剂”回流；
//     (b) 热变形多相系统：结构相同，但第一釜为绿色热变形溶剂（无黄色萃取剂层），
//         其余流程一致。
// 坐标：原图像素（左上原点、y 向下）经 P(x, y) 换算；颜色取自原图。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 24 / 1057
#set page(width: 24cm, height: 388 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-red    = rgb("#EE544E") // 加热夹套（红）
#let c-blue   = rgb("#0EAEE5") // 基体材料 / 萃余相（蓝）
#let c-yellow = rgb("#FDCA45") // 萃取相（黄）
#let c-green  = rgb("#89C763") // 热变形溶剂（绿）
#let c-ink    = rgb("#1A1A1A") // 轮廓与文字
#let c-hatch  = rgb("#FFFFFF") // 夹套网格与点阵的白色纹理

#let lw = 1.2pt // 设备轮廓线宽

// ---------------------------------------------------------------------
// 基础图元
// ---------------------------------------------------------------------

// 半椭圆弧采样（角度 y 向上为正；0..180 为上半弧，180..360 为下半弧）
#let half-arc(cx, cy, rx, ry, from, to, n: 36) = {
  range(n + 1).map(i => {
    let a = (from + (to - from) * i / n) * 1deg
    (cx + rx * calc.cos(a), cy - ry * calc.sin(a))
  })
}
#let to-pts(pts) = pts.map(p => P(p.at(0), p.at(1)))

// 搅拌桨（“蝴蝶”双叶片）：中心 (cx, cy)，每片叶片长 L、外缘半高 h
#let impeller(cx, cy, L: 21, h: 10) = {
  let blade(sign) = {
    let pts = ()
    for i in range(0, 9) {
      let th = (-90 + i * 22.5) * 1deg
      pts.push(P(cx + sign * (L + 2 * calc.cos(th)), cy + h * calc.sin(th)))
    }
    draw.line(P(cx, cy), ..pts, close: true, fill: white, stroke: stroke(paint: c-ink, thickness: 1.1pt))
  }
  blade(-1)
  blade(1)
  draw.circle(P(cx, cy), radius: 1.2 * u, fill: c-ink, stroke: none)
}

// 顶部加料漏斗/轴封符号：位于 (x0..x0+24, 83..116)，三条横向法兰线
#let funnel(x0) = {
  let s = stroke(paint: c-ink, thickness: 1.1pt)
  draw.rect(P(x0, 83), P(x0 + 24, 116), fill: white, stroke: s)
  draw.line(P(x0 - 4, 83), P(x0 + 28, 83), stroke: s)
  draw.line(P(x0 - 4, 100), P(x0 + 28, 100), stroke: s)
  draw.line(P(x0 - 4, 116), P(x0 + 28, 116), stroke: s)
}

// 向下的小箭头（进料箭头）：尖端在 (x, y)
#let down-tip(x, y, len: 12) = {
  draw.line(P(x - 5, y - 9), P(x, y), P(x + 5, y - 9), stroke: stroke(paint: c-ink, thickness: 1.2pt))
}

// 向右箭头（流程箭头）：从 (x0, y) 到 (x1, y)
#let right-arrow(x0, x1, y) = {
  let s = stroke(paint: c-ink, thickness: 1.2pt)
  draw.line(P(x0, y), P(x1, y), stroke: s)
  draw.line(P(x1 - 9, y - 6), P(x1, y), P(x1 - 9, y + 6), stroke: s)
}

// 液位/溢流标记（釜右侧内壁的倒三角 + 两条短横线）
#let level-mark(x, y) = {
  let s = stroke(paint: c-ink, thickness: 0.9pt)
  draw.line(P(x - 5, y - 7), P(x + 5, y - 7), P(x, y), close: true, fill: white, stroke: s)
  draw.line(P(x - 4, y + 4), P(x + 4, y + 4), stroke: s)
  draw.line(P(x - 4, y + 10), P(x + 4, y + 10), stroke: s)
}

// 立式搅拌釜（带圆顶、圆底、加热夹套）
//   xc：中心 x；hw：半宽；yt：直壁顶（圆顶起点）；yb：直壁底（圆底起点）；ry：圆顶/圆底半径
//   liquid：液体列表，每项 (颜色, 上边界 y)（自上而下），最底层贴合圆底；
//   jacket：是否画红色夹套；stir-y：搅拌桨中心高度
#let vessel(xc, hw, yt, yb, ry, liquid, jacket: false, stir-y: 252, stir: true) = {
  let ryb = 26 // 圆底垂直半径（原图釜底最低点约 y=298）
  // --- 红色加热夹套（画在釜体之下，露出釜底与下半段侧壁外侧） ---
  if jacket {
    let jh = 10 // 夹套壁厚
    // 夹套外形：左壁 (xc-hw-jh, 232) 向下绕过釜底到右壁，再回到 232
    let out-pts = ()
    out-pts.push(P(xc - hw - jh, 227))
    // 左下四分之一椭圆（外扩 jh）
    for i in range(0, 19) {
      let th = (180 + i * 5) * 1deg
      out-pts.push(P(xc + (hw + jh) * calc.cos(th), yb + (ryb + jh) * (-calc.sin(th))))
    }
    for i in range(0, 19) {
      let th = (-90 + i * 5) * 1deg
      out-pts.push(P(xc + (hw + jh) * calc.cos(th), yb + (ryb + jh) * (-calc.sin(th))))
    }
    out-pts.push(P(xc + hw + jh, 227))
    draw.line(..out-pts, close: true, fill: c-red, stroke: stroke(paint: c-ink, thickness: 1pt))
    // 夹套上的白色交叉网格（示意换热夹套的盘管/格栅）
    let n = 0
    let x = xc - hw - jh + 6
    while x < xc + hw + jh {
      // 仅在夹套区域内画竖线（粗略限制在釜体轮廓外侧）
      draw.line(P(x, 228), P(x, yb + ryb + jh - 2), stroke: stroke(paint: c-hatch, thickness: 0.5pt))
      x += 7
      n += 1
    }
    // 水平网格线
    let y = 231
    while y < yb + ryb + jh {
      draw.line(P(xc - hw - jh + 1, y), P(xc + hw + jh - 1, y), stroke: stroke(paint: c-hatch, thickness: 0.5pt))
      y += 7
    }
    // 用釜体白色底盖住夹套内缘的网格（下面会再绘液体覆盖）
    draw.rect(P(xc - hw, yt), P(xc + hw, yb), fill: white, stroke: none)
    draw.line(..to-pts(half-arc(xc, yt, hw, ry, 0, 180)), fill: white, stroke: none, close: true)
    draw.line(..to-pts(half-arc(xc, yb, hw, ryb, 180, 360)), fill: white, stroke: none, close: true)
  }
  // --- 釜内各液层（自上而下） ---
  // 最上层以上的空间保持白色
  for (i, (col, ytop)) in liquid.enumerate() {
    let ybot = if i + 1 < liquid.len() { liquid.at(i + 1).at(1) } else { yb }
    draw.rect(P(xc - hw, ytop), P(xc + hw, ybot), fill: col, stroke: none)
    if i + 1 == liquid.len() {
      // 最底层接圆底半椭圆
      draw.line(..to-pts(half-arc(xc, yb, hw, ryb, 180, 360)), fill: col, stroke: none, close: true)
    }
  }
  // --- 釜体轮廓：顶圆顶 + 两侧直壁 + 底圆底（用椭圆采样，避免 CeTZ arc 起点/半径造成的压扁） ---
  let s = stroke(paint: c-ink, thickness: lw)
  draw.line(..to-pts(half-arc(xc, yt, hw, ry, 0, 180)), stroke: s)
  draw.line(P(xc - hw, yt), P(xc - hw, yb), stroke: s)
  draw.line(P(xc + hw, yt), P(xc + hw, yb), stroke: s)
  draw.line(..to-pts(half-arc(xc, yb, hw, ryb, 180, 360)), stroke: s)
  // --- 搅拌轴 + 桨叶（分层槽原图无搅拌器，用 stir: false 关闭） ---
  if stir {
    draw.line(P(xc, 113), P(xc, stir-y), stroke: stroke(paint: c-ink, thickness: 1.1pt))
    impeller(xc, stir-y)
  }
}

// 点阵两相区：在矩形内画细密的“黄色底 + 绿色十字点”纹理，表示分散的两相区
#let checker(x0, x1, y0, y1) = {
  // 原图两相区为黄底上密排青绿色点阵（平均色偏青绿，非纯黄）
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#F5C63C"), stroke: none)
  let dx = 4
  let dy = 4
  let row = 0
  let y = y0 + 1
  while y < y1 {
    let x = x0 + 1 + (if calc.odd(row) { dx / 2 } else { 0 })
    while x < x1 {
      draw.circle(P(x, y), radius: 1.75 * u, fill: rgb("#4CAFC0"), stroke: none)
      x += dx
    }
    y += dy
    row += 1
  }
}

// 底部回流管线 + 文字“溶剂+催化剂”
//   x-from：来自分层槽底部；x-to：进入第一釜夹套底部；y：底管线高度
//   文字置于管线下方（与原图一致），避免压住釜底与搅拌桨
#let recycle-line(x-from, x-to, y, label-x) = {
  let s = stroke(paint: c-ink, thickness: 1.2pt)
  draw.line(P(x-from, 300), P(x-from, y), stroke: s)
  draw.line(P(x-from, y), P(x-to, y), stroke: s)
  draw.line(P(x-to, y), P(x-to, 303), stroke: s)
  // 向上的箭头（指向夹套底部）
  draw.line(P(x-to - 5, 312), P(x-to, 303), P(x-to + 5, 312), stroke: s)
  draw.content(P(label-x, y + 30), text(size: 11pt, fill: c-ink)[溶剂+催化剂], anchor: "center")
}

// ---------------------------------------------------------------------
// 子图 (a)：常规提取
// ---------------------------------------------------------------------
#let panel-a() = {
  // 标题：圆圈 a + “常规提取”
  draw.circle(P(54, 35), radius: 16 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.content(P(54, 35), text(font: "Times New Roman", style: "italic", weight: "bold", size: 14pt)[a], anchor: "center")
  draw.content(P(81, 35), text(size: 13pt, fill: c-ink)[常规提取], anchor: "west")

  // --- 左：第一釜（基体材料 + 萃取剂加入） ---
  {
    let xc = 172.75
    vessel(xc, 59.25, 174, 272, 30, ((c-blue, 199),), jacket: true)
    // 液位标记
    level-mark(219, 196)
    // 加料漏斗与搅拌轴（轴自漏斗底部向下）
    funnel(161)
    // 基体材料管线：文字 → 横线 → 向下箭头
    draw.line(P(46, 113), P(142, 113), stroke: stroke(paint: c-ink, thickness: 1.1pt))
    draw.line(P(142, 113), P(142, 128), stroke: stroke(paint: c-ink, thickness: 1.1pt))
    down-tip(142, 137)
    draw.content(P(26, 95), text(size: 10.5pt, fill: c-ink)[基体材料], anchor: "west")
    // 萃取剂虚线：自文字右侧经虚线管道、向下折到第二釜上方
    let ds = stroke(paint: c-ink, thickness: 1.1pt, dash: "dashed")
    draw.line(P(225, 100), P(270, 100), stroke: ds)
    draw.line(P(270, 100), P(295, 100), stroke: ds)
    draw.line(P(295, 100), P(295, 128), stroke: ds)
    down-tip(295, 137)
    draw.content(P(214, 90), text(size: 10.5pt, fill: c-ink)[萃取剂], anchor: "west")
  }
  // --- 中：第二釜（萃取柱，绿色点阵两相区） ---
  {
    let xc = 329
    vessel(xc, 39.5, 174, 272, 30, (), stir-y: 254)
    // 点阵两相区（y 197..272 矩形 + 圆底部分用近似矩形截断到圆弧）
    checker(290, 368.5, 197, 272)
    draw.line(..to-pts(half-arc(329.25, 272, 39.5, 26, 180, 360)), fill: rgb("#F5C63C"), stroke: none, close: true)
    // 圆底内的点阵
    let row = 0
    let y = 273
    while y < 296 {
      let t = (y - 272) / 26
      let hw = 39.5 * calc.sqrt(calc.max(0, 1 - t * t))
      let x = 329.5 - hw + 1 + (if calc.odd(row) { 2 } else { 0 })
      while x < 329.5 + hw - 1 {
        draw.circle(P(x, y), radius: 1.75 * u, fill: rgb("#4CAFC0"), stroke: none)
        x += 4
      }
      y += 4
      row += 1
    }
    // 釜体轮廓重绘（覆盖点阵边缘）
    let xc2 = 329
    let s = stroke(paint: c-ink, thickness: lw)
    draw.line(..to-pts(half-arc(xc2, 174, 39.5, 30, 0, 180)), stroke: s)
    draw.line(P(xc2 - 39.5, 174), P(xc2 - 39.5, 272), stroke: s)
    draw.line(P(xc2 + 39.5, 174), P(xc2 + 39.5, 272), stroke: s)
    draw.line(..to-pts(half-arc(xc2, 272, 39.5, 26, 180, 360)), stroke: s)
    // 搅拌轴与桨叶
    draw.line(P(xc, 113), P(xc, 254), stroke: stroke(paint: c-ink, thickness: 1.1pt))
    impeller(xc, 254)
    level-mark(357, 195)
  }
  // 釜一 → 釜二 的折线箭头（出口在釜一右侧液面处）
  {
    let s = stroke(paint: c-ink, thickness: 1.2pt)
    draw.line(P(232, 232), P(253, 232), stroke: s)
    draw.line(P(253, 232), P(253, 212), stroke: s)
    right-arrow(253, 283, 212)
  }
  // 釜二 → 分层槽 的水平箭头
  right-arrow(369, 427, 196)
  // --- 右：第三容器（分层槽：上黄下蓝） ---
  {
    let xc = 467
    // 分层槽无搅拌器（原图仅两液相与液位标记）
    vessel(xc, 39.5, 174, 272, 30, ((c-yellow, 197), (c-blue, 255)), stir: false)
    level-mark(495, 195)
    level-mark(495, 254)
    // 输出箭头与“抽取”（原图箭头止于 x≈560，文字 y 中心≈223）
    right-arrow(507, 560, 197)
    draw.content(P(515, 223), text(size: 10.5pt, fill: c-ink)[抽取], anchor: "west")
  }
  // 底部回流线
  recycle-line(467, 173, 337, 310)
}

// ---------------------------------------------------------------------
// 子图 (b)：热变形多相系统
// ---------------------------------------------------------------------
#let panel-b() = {
  draw.circle(P(633, 35), radius: 16 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.content(P(633, 35), text(font: "Times New Roman", style: "italic", weight: "bold", size: 14pt)[b], anchor: "center")
  draw.content(P(660, 35), text(size: 13pt, fill: c-ink)[热变形多相系统], anchor: "west")

  // --- 第一釜：绿色热变形溶剂 ---
  {
    let xc = 750.25
    vessel(xc, 59.75, 174, 272, 30, ((c-green, 199),), jacket: true)
    level-mark(794, 196)
    funnel(738)
    draw.line(P(605, 113), P(719, 113), stroke: stroke(paint: c-ink, thickness: 1.1pt))
    draw.line(P(719, 113), P(719, 128), stroke: stroke(paint: c-ink, thickness: 1.1pt))
    down-tip(719, 137)
    draw.content(P(605, 95), text(size: 10.5pt, fill: c-ink)[基体材料], anchor: "west")
    // 萃取剂虚线（文字在漏斗右侧）
    let ds = stroke(paint: c-ink, thickness: 1.1pt, dash: "dashed")
    draw.line(P(800, 100), P(870, 100), stroke: ds)
    draw.line(P(782, 100), P(782, 128), stroke: ds)
    down-tip(782, 137)
    draw.content(P(800, 90), text(size: 10.5pt, fill: c-ink)[萃取剂], anchor: "west")
  }
  // --- 第三容器（分层槽） ---
  {
    let xc = 907.5
    // 分层槽无搅拌器（原图仅两液相与液位标记）
    vessel(xc, 39.5, 174, 272, 30, ((c-yellow, 197), (c-blue, 255)), stir: false)
    level-mark(934, 195)
    level-mark(934, 254)
    right-arrow(947, 1001, 197)
    draw.content(P(956, 223), text(size: 10.5pt, fill: c-ink)[抽取], anchor: "west")
  }
  // 釜一 → 分层槽 的折线箭头
  {
    let s = stroke(paint: c-ink, thickness: 1.2pt)
    draw.line(P(810, 232), P(834, 232), stroke: s)
    draw.line(P(834, 232), P(834, 212), stroke: s)
    right-arrow(834, 866, 212)
  }
  recycle-line(907.5, 750.5, 337, 868)
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  draw.rect(P(0, 0), P(1057, 388), fill: white, stroke: none)
  panel-a()
  panel-b()
})
