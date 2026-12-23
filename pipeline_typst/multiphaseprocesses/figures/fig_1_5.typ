// =====================================================================
// 图 1.5 —— 固体颗粒在油水界面的接触角与颗粒稳定乳液（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_1_5.png（864×546 px）
//
// 画面构成（按原图分区）：
//   A. 左侧主讲区（带边框的示意框 + 下方钟形曲线坐标轴）
//      - 上排三幅：颗粒在油/水界面的三种接触角（θ<90°、θ=90°、θ>90°）；
//      - 下排两幅：o/w PE（水包油）与 w/o PE（油包水）乳液滴的界面颗粒排布；
//      - 底部：接触角 0°~180° 的钟形曲线（峰值约在 90°，对应最佳稳定区）；
//   B. 右上黄色面板：颗粒稳定的液滴阵列（蓝色核 + 灰色颗粒壳层）
//      虚线以下为“薄膜”，箭头向下说明“产品包含渗透物”；
//   C. 右下：样品瓶照片的矢量示意 + 显微照片（灰底圆环状颗粒）与 200 μm 标尺。
//
// 绘制约定：坐标沿用原图像素（左上原点、y 向下），由 P(x, y) 换算为
// 画布坐标（cm，y 向上）；颜色取自原图。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布比例：864 : 546，宽 24 cm
#let u = 24 / 864
#set page(width: 24cm, height: 546 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-yellow = rgb("#FDBD29") // 油相（黄色）
#let c-blue   = rgb("#0EAEE5") // 水相（蓝色）
#let c-gray   = rgb("#939597") // 颗粒 / 壳层圆点
#let c-ink    = rgb("#1A1A1A") // 文字与轮廓
#let c-curve  = rgb("#808080") // 曲线线色（中灰）

// 常用线宽
#let lw-thin   = 0.7pt   // 颗粒轮廓
#let lw-normal = 1.1pt   // 面板界线
#let lw-bold   = 1.6pt   // 外框

// ---------------------------------------------------------------------
// 基础图元
// ---------------------------------------------------------------------

// 灰色颗粒球：灰色填充 + 黑色描边
#let particle(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: c-gray, stroke: stroke(paint: c-ink, thickness: lw-thin))
}

// 界面示意：在矩形区 x0..x1 内画“上油下水”的两相层，
// 界面线在 ymid 处（原图为一条黑色细横线）
#let two-phase(x0, x1, y0, ymid, y1) = {
  draw.rect(P(x0, y0), P(x1, ymid), fill: c-yellow, stroke: none)
  draw.rect(P(x0, ymid), P(x1, y1), fill: c-blue, stroke: none)
}

// 接触角圆弧：以 (cx, cy) 为圆心、半径 r，从 a0 到 a1（角度为屏幕坐标下的数学角，
// 即 0° 向右、90° 向上）；用于标记界面线与颗粒表面切线之间的夹角 θ
#let angle-arc(cx, cy, r, a0, a1) = {
  draw.arc(
    P(cx + r * calc.cos(a0), cy - r * calc.sin(a0)),
    start: a0,
    stop: a1,
    radius: (r * u, r * u),
    stroke: stroke(paint: c-ink, thickness: 0.9pt),
  )
}

// 颗粒稳定液滴：蓝色核（半径 r-core）+ 环绕一圈灰色小颗粒（壳层）
//   n 为壳层颗粒数，r-ring 为壳层颗粒中心到液滴中心的距离，r-dot 为颗粒半径
#let droplet(cx, cy, r-core: 10, r-ring: 14.5, r-dot: 3.4, n: 12) = {
  draw.circle(P(cx, cy), radius: r-core * u, fill: c-blue, stroke: none)
  for i in range(n) {
    let a = (i + 0.5) * 360deg / n
    particle(cx + r-ring * calc.cos(a), cy - r-ring * calc.sin(a), r-dot)
  }
}

// 向下的细线箭头（原图为细杆 + 两条斜线箭头翼，不填充）
//   cx：箭头中心 x；y0：箭尾；y1：箭头尖端；half：箭头半宽
#let down-arrow(cx, y0, y1, half: 8) = {
  let s = stroke(paint: c-ink, thickness: 1.2pt, join: "miter")
  draw.line(P(cx, y0), P(cx, y1), stroke: s)
  draw.line(P(cx - half, y1 - 9), P(cx, y1), P(cx + half, y1 - 9), stroke: s, fill: none)
}

// ---------------------------------------------------------------------
// A. 左侧主讲区
// ---------------------------------------------------------------------

// 上排三幅界面接触角示意
#let top-row() = {
  // --- 左幅：θ < 90°，颗粒偏向水相，斜面切线自左下到右上 ---
  {
    two-phase(96, 229, 27, 69.5, 112)
    // 切线：过颗粒左侧，从左下 (119, 91) 指向右上 (152, 48)
    draw.line(P(119, 91), P(152, 48), stroke: stroke(paint: c-ink, thickness: 1pt))
    particle(157, 68, 20)
    // 界面与切线（向左下延伸）之间的夹角圆弧（θ < 90°）
    angle-arc(135.5, 69.5, 12, 180deg, 232deg)
    draw.content(P(200, 48), text(size: 9.5pt, fill: c-ink)[油相], anchor: "center")
    draw.content(P(180, 94), text(size: 9.5pt, fill: c-ink)[水], anchor: "center")
    draw.content(P(114, 75), text(size: 9.5pt, fill: c-ink)[#sym.theta], anchor: "center")
  }
  // --- 中幅：θ = 90°，切线竖直、颗粒对称跨在界面上 ---
  {
    two-phase(255, 388, 27, 69.5, 112)
    draw.line(P(298, 42), P(298, 93), stroke: stroke(paint: c-ink, thickness: 1pt))
    particle(320, 68, 20)
    // 界面与竖直切线成 90°：界面下方、竖线右侧的小四分之一弧
    angle-arc(298, 69.5, 10, 270deg, 360deg)
  }
  // --- 右幅：θ > 90°，颗粒偏向油相，斜面切线自左上到右下 ---
  {
    two-phase(416, 549, 27, 69.5, 112)
    draw.line(P(437, 47), P(470, 93), stroke: stroke(paint: c-ink, thickness: 1pt))
    particle(481, 58, 22)
    // 界面与切线（向右下延伸）之间的夹角圆弧（θ > 90°）
    angle-arc(455.5, 69.5, 12, 180deg, 307deg)
  }
}

// 下排：o/w PE 与 w/o PE 乳液滴
#let bottom-row() = {
  // --- 左：o/w PE（水包油）—— 黄色油相在上并向下弯成弯月面，颗粒沿弯月面排列 ---
  {
    // 蓝色水相背景（整块），油相以带下凹弯月面的黄色区域覆于上部
    draw.rect(P(96, 141), P(229, 193), fill: c-blue, stroke: none)
    // 油相：上边为矩形顶，下边为下凹弧线（用密集折线近似圆弧）
    let pts = (P(96, 141),)
    for i in range(0, 21) {
      let t = i / 20
      let x = 96 + 133 * t
      // 弯月面：两端 y=141，中点 y=157（下凹）
      let y = 141 + 16 * calc.sin(calc.pi * t)
      pts.push(P(x, y))
    }
    pts.push(P(229, 141))
    draw.line(..pts, close: true, fill: c-yellow, stroke: none)
    // 弯月面黑线
    let arc-pts = ()
    for i in range(0, 21) {
      let t = i / 20
      arc-pts.push(P(96 + 133 * t, 141 + 16 * calc.sin(calc.pi * t)))
    }
    draw.line(..arc-pts, stroke: stroke(paint: c-ink, thickness: 1pt))
    // 沿弯月面的 5 颗颗粒
    for (x, y) in ((110, 154), (137, 162), (162, 164), (188, 162), (213, 151)) {
      particle(x, y, 10)
    }
    down-arrow(162, 116, 137)
    draw.content(P(163, 213), text(size: 12pt, fill: c-ink)[o/w PE], anchor: "center")
  }
  // --- 右：w/o PE（油包水）—— 蓝色水相被黄色油相包围，形成上凸水滴 ---
  {
    draw.rect(P(416, 141), P(549, 193), fill: c-yellow, stroke: none)
    // 蓝色水相：贴底、上凸的浅穹顶（顶端 y≈175，两端落到底边 y=193）
    let pts = (P(416, 193),)
    for i in range(0, 21) {
      let t = i / 20
      pts.push(P(416 + 133 * t, 193 - 18 * calc.sin(calc.pi * t)))
    }
    pts.push(P(549, 193))
    draw.line(..pts, close: true, fill: c-blue, stroke: none)
    let arc-pts = ()
    for i in range(0, 21) {
      let t = i / 20
      arc-pts.push(P(416 + 133 * t, 193 - 18 * calc.sin(calc.pi * t)))
    }
    draw.line(..arc-pts, stroke: stroke(paint: c-ink, thickness: 1pt))
    // 沿弧面的 5 颗颗粒
    for (x, y) in ((432, 183), (457, 172), (483, 170), (508, 172), (535, 180)) {
      particle(x, y, 10)
    }
    down-arrow(480, 116, 137)
    draw.content(P(480, 213), text(size: 12pt, fill: c-ink)[w/o PE], anchor: "center")
  }
}

// 主讲区外框 + 内部分隔（外框 x 52..591、y 13..465）
#let frame-and-labels() = {
  draw.rect(P(52, 13), P(591, 465), stroke: stroke(paint: c-ink, thickness: lw-bold), fill: none)
  // 左侧竖排小字“超低的能量”（说明所需能量极低）
  draw.content(P(12, 251), text(weight: "bold", size: 4.8pt, fill: c-ink)[超低的能量], anchor: "west")
}

// 钟形曲线 + 横坐标轴（接触角）
#let curve-plot() = {
  // 横轴：y=490，x 从 0°（x=52）到 180°（x=588）
  draw.line(P(52, 490), P(588, 490), stroke: stroke(paint: c-ink, thickness: 1.4pt))
  // 钟形曲线：以 x=322（90°）为对称轴，峰顶 y=120，向两侧按指数衰减到 y≈488
  //   形状函数 drop(dx) = 368 * exp(-(|dx|/85)^1.15)，与逐点量取的曲线吻合
  let pts = ()
  for i in range(0, 91) {
    let x = 56 + (588 - 56) * i / 90
    let dx = calc.abs(x - 322)
    let y = 120 + 368 * (1 - calc.exp(-calc.pow(dx / 85, 1.15)))
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: stroke(paint: c-curve, thickness: 1.6pt))
  // 刻度与标签：0、90、180，以及轴标题“接触角”
  for (x, t) in ((52, "0"), (320, "90"), (588, "180")) {
    draw.line(P(x, 490), P(x, 496), stroke: stroke(paint: c-ink, thickness: 1.2pt))
    draw.content(P(x, 512), text(size: 12pt, fill: c-ink, t), anchor: "center")
  }
  draw.content(P(322, 534), text(size: 12pt, fill: c-ink)[接触角], anchor: "center")
}

// ---------------------------------------------------------------------
// B. 右上黄色面板：颗粒稳定液滴阵列
// ---------------------------------------------------------------------
#let droplet-panel() = {
  draw.rect(P(614, 14), P(843, 219), fill: c-yellow, stroke: none)
  // 10 个液滴，位置逐项量取自原图
  for (x, y) in (
    (635, 68), (671, 84), (710, 64), (743, 87), (787, 89), (822, 66),
    (650, 121), (714, 113), (766, 123), (820, 119),
  ) {
    droplet(x, y)
  }
  // 水平虚线（y≈145），把上方液滴区与下方“薄膜/渗透物”说明区分开
  for i in range(0, 14) {
    let x = 616 + i * 17
    draw.line(P(x, 145), P(x + 9, 145), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  }
  // 虚线下方左侧说明
  draw.content(P(616, 164), text(weight: "bold", size: 10pt, fill: c-ink)[薄膜], anchor: "west")
  // 竖直向下箭头（虚线下方，x≈730，y 151→211）
  draw.line(P(730, 151), P(730, 205), stroke: stroke(paint: c-ink, thickness: 1.5pt))
  draw.line(P(730, 211), P(723, 199), P(737, 199), close: true, fill: c-ink, stroke: none)
  // 箭头右侧三行文字（x≈749，行距按原图）
  draw.content(P(749, 164), text(weight: "bold", size: 10pt, fill: c-ink)[产品], anchor: "west")
  draw.content(P(749, 185), text(weight: "bold", size: 10pt, fill: c-ink)[包含], anchor: "west")
  draw.content(P(749, 207), text(weight: "bold", size: 10pt, fill: c-ink)[渗透物], anchor: "west")
}

// ---------------------------------------------------------------------
// C. 样品瓶（矢量示意）与显微照片
// ---------------------------------------------------------------------

// 样品瓶：原图为灰度照片，这里用灰阶矩形色块 + 玻璃高光近似其外观
// 瓶体 x 437..535、y 245..435
#let vial() = {
  let x0 = 437
  let x1 = 535
  // 瓶盖（浅灰，带高光）
  draw.rect(P(444, 247), P(528, 293), fill: rgb("#E9E9E9"), stroke: stroke(paint: rgb("#C8C8C8"), thickness: 1pt))
  // 瓶颈（深灰）
  draw.rect(P(450, 293), P(522, 305), fill: rgb("#8A8A8A"), stroke: none)
  // 瓶肩与液面上方空间（中灰）
  draw.rect(P(x0, 305), P(x1, 353), fill: rgb("#B4B4B4"), stroke: none)
  // 瓶身标签区（深灰标签带）
  draw.rect(P(465, 312), P(505, 350), fill: rgb("#4A4A4A"), stroke: none)
  // 液体（浅灰，底部略深）
  draw.rect(P(x0, 353), P(x1, 400), fill: rgb("#DDDDDD"), stroke: none)
  draw.rect(P(x0, 400), P(x1, 435), fill: rgb("#C9C9C9"), stroke: none)
  // 瓶体左右深色玻璃壁
  draw.rect(P(x0, 300), P(x0 + 6, 435), fill: rgb("#2A2A2A"), stroke: none)
  draw.rect(P(x1 - 6, 300), P(x1, 435), fill: rgb("#2A2A2A"), stroke: none)
  // 瓶底
  draw.rect(P(x0, 431), P(x1, 437), fill: rgb("#2A2A2A"), stroke: none)
  // 整瓶外轮廓（深灰细框，使瓶形清晰）
  draw.rect(P(x0, 245), P(x1, 437), fill: none, stroke: stroke(paint: rgb("#333333"), thickness: 1.2pt))
}

// 显微照片：灰底上的圆环状颗粒（确定性伪随机布点，保证每次编译结果相同）
// 区域 x 560..851、y 237..457，左下角覆盖白色标尺盒
#let micrograph() = {
  let x0 = 560
  let x1 = 851
  let y0 = 237
  let y1 = 457
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#E6E7E8"), stroke: none)
  // 用线性同余发生器产生伪随机坐标，绘制约 150 个圆环（部分略实心）
  // 伪随机函数：正弦哈希，输出 [0,1) 内的确定值（保证每次编译布点一致）
  let rnd(k) = {
    let v = calc.sin(k * 12.9898) * 43758.5453
    v - calc.floor(v)
  }
  for i in range(0, 250) {
    let x = x0 + 8 + rnd(i * 4 + 1) * (x1 - x0 - 16)
    let y = y0 + 8 + rnd(i * 4 + 2) * (y1 - y0 - 16)
    let r = 2.0 + rnd(i * 4 + 3) * 1.8
    let kind = rnd(i * 4 + 4)
    let col = rgb("#6E7073")
    if kind < 0.7 {
      draw.circle(P(x, y), radius: r * u, fill: rgb("#D5D7D9"), stroke: stroke(paint: col, thickness: 0.55pt))
    } else if kind < 0.9 {
      draw.circle(P(x, y), radius: r * u, fill: rgb("#8E9093"), stroke: stroke(paint: col, thickness: 0.55pt))
    } else {
      draw.circle(P(x, y), radius: r * 0.6 * u, fill: rgb("#4A4C4F"), stroke: none)
    }
  }
  // 左下角白色标尺盒
  draw.rect(P(560, 425), P(650, 457), fill: white, stroke: none)
  draw.rect(P(568, 432), P(635, 439), fill: rgb("#1A1A1A"), stroke: none)
  draw.content(P(568, 449), text(font: "Times New Roman", size: 15pt, fill: c-ink)[200 μm], anchor: "west")
}

// 放大引线：从样品瓶高亮小框四角连向显微照片四角
#let zoom-lines() = {
  let r = (486, 400, 510, 420) // 瓶中小框 (x0, y0, x1, y1)
  let s = stroke(paint: c-ink, thickness: 0.9pt)
  // 小框上边两点 → 显微图左上、左下；下边两点 → 显微图右下附近
  draw.line(P(r.at(0), r.at(1)), P(560, 237), stroke: s)
  draw.line(P(r.at(2), r.at(3)), P(560, 457), stroke: s)
  draw.rect(P(r.at(0), r.at(1)), P(r.at(2), r.at(3)), fill: rgb("#EEEEEE"), stroke: stroke(paint: c-ink, thickness: 1.2pt))
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板固定画布边界（0,0）~(864,546)，防止 CeTZ 自动裁切
  draw.rect(P(0, 0), P(864, 546), fill: white, stroke: none)

  // A. 左侧主讲区
  frame-and-labels()
  top-row()
  bottom-row()
  curve-plot()

  // B. 右上黄色面板
  droplet-panel()

  // C. 右下：样品瓶 + 显微照片
  vial()
  micrograph()
  zoom-lines()
})
