// 图 2.8 —— 表面活性剂在不同体相浓度下于油/水界面的吸附状态（CeTZ 重绘，无有机结构式）
// 说明：本图为胶束/界面吸附的卡通示意（黑点头基 + 波浪尾链），不含具体有机
// 化合物结构式，故无以 SMILES 描述的分子；全部图形用 CeTZ 0.5.3 绘制。
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_2_8.png（986×308 px）
//
// 画面结构（自上而下）：
//   * 顶部：左 σ0 框、右 σ=const. 框；两段“→ σ↓”箭头；中部“60% surface coverage”
//     标注与“cmc”标注；
//   * 中部：圆角矩形槽，上半白色为疏水相（Hydrophobic phase），
//     下半蓝色为亲水相（Hydrophilic phase），界面在 y=151；
//   * 两条竖直虚线 x=327、x=689 把界面分成三个浓度区：
//     左区 c_i≪c_cmc（稀疏吸附）、中区 c_i<c_cmc（界面饱和但体相无胶束）、
//     右区 c_i>c_cmc（界面饱和且体相生成胶束）；
//   * 右端标注两相名称；底部四个圆角框标注 c0 与三个浓度条件。
//
// 分子画法：黑色圆点为亲水头基，波浪线为疏水尾链；
//   界面分子头基在蓝色界面线上、尾链朝上伸入疏水相；
//   体相分子头基在下、尾链斜向上方。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布宽 20 cm，按原图比例 986:308
#let u = 20 / 986
#set page(width: 20cm, height: 308 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 线宽换算：1 px ≈ 0.575 pt
#let lw(px) = px * u * 28.346 * 1pt

// ---------------------------------------------------------------------
// 调色板
// ---------------------------------------------------------------------
#let ink  = rgb("#1A1A1A")
// 上/下标排印 helper（保持无衬线正体，避免数学斜体与原图不符）
#let sb(b) = text(size: 0.65em, baseline: -0.22em, b)
#let sp(b) = text(size: 0.65em, baseline: 0.35em, b) // 轮廓与文字
#let blue = rgb("#0EAEE5") // 亲水相（水相）蓝色
#let wavc = rgb("#222222") // 尾链波浪线

// 关键几何常量（原图像素）
#let px0 = 18    // 槽体左边界
#let px1 = 830   // 槽体右边界
#let py0 = 63    // 槽体上边界
#let py1 = 238   // 槽体下边界
#let iy  = 151   // 油/水界面高度（蓝色起始）
#let head-y = 156 // 界面头基圆心高度
#let r-head = 5.5 // 头基圆半径
#let dash1 = 327 // 第一条竖直虚线 x
#let dash2 = 689 // 第二条竖直虚线 x

#let border-stroke = stroke(paint: ink, thickness: lw(1.6))

// ---------------------------------------------------------------------
// 基础图形 helper
// ---------------------------------------------------------------------

// 圆角框 + 居中文字（top-left 像素坐标、宽高、内文）
#let box(x, y, w, h, body) = {
  draw.rect(
    P(x, y), P(x + w, y + h),
    radius: 7 * u,
    fill: white,
    stroke: stroke(paint: ink, thickness: lw(1.5)),
  )
  draw.content(P(x + w / 2, y + h / 2 + 1), body, anchor: "center")
}

// 波浪尾链：自 (x0,y0) 到 (x1,y1)，沿法线方向正弦摆动 amp 像素，共 waves 个周期
#let wiggle(x0, y0, x1, y1, amp: 2.6, waves: 2.4, w: 1.4) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len
  let ny = dx / len
  let n = int(waves * 8)
  let pts = ()
  for k in range(0, n + 1) {
    let t = k / n
    let s = calc.sin(t * waves * 360deg) * amp
    pts.push(P(x0 + dx * t + nx * s, y0 + dy * t + ny * s))
  }
  draw.line(..pts, stroke: stroke(paint: wavc, thickness: lw(w)))
}

// 界面吸附分子：头基在 (x, head-y)，尾链垂直向上伸到 y_top
#let surf-up(x, y_top: 126, waves: 2.4) = {
  draw.circle(P(x, head-y), radius: r-head * u, fill: ink, stroke: none)
  wiggle(x, head-y - 4, x, y_top, amp: 2.6, waves: waves)
}

// 体相分子：头基在 (hx,hy)，尾链朝 (tx,ty) 方向
#let bulk-mol(hx, hy, tx, ty) = {
  draw.circle(P(hx, hy), radius: r-head * u, fill: ink, stroke: none)
  wiggle(hx, hy, tx, ty, amp: 2.2, waves: 2.2)
}

// 竖直向下箭头（顶部“σ↓”中的 ↓）：箭杆 + 开口箭头
#let down-arrow(x, y0, y1, w: 1.4) = {
  draw.line(P(x, y0), P(x, y1), stroke: stroke(paint: ink, thickness: lw(w)))
  draw.line(P(x - 7, y1 - 10), P(x, y1), P(x + 7, y1 - 10),
    stroke: stroke(paint: ink, thickness: lw(w)))
}

// 水平向右箭头（顶部“→”）
#let right-arrow(x0, x1, y, w: 1.4) = {
  draw.line(P(x0, y), P(x1, y), stroke: stroke(paint: ink, thickness: lw(w)))
  draw.line(P(x1 - 12, y - 6), P(x1, y), P(x1 - 12, y + 6),
    stroke: stroke(paint: ink, thickness: lw(w)))
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板固定画布边界为原图 986×308
  draw.rect(P(0, 0), P(986, 308), fill: white, stroke: none)

  // --- 槽体：白色背景 + 蓝色亲水相 + 圆角边框 ---
  draw.rect(P(px0, py0), P(px1, py1), fill: white, stroke: none)
  draw.rect(P(px0, iy), P(px1, py1), fill: blue, stroke: none)
  draw.rect(
    P(px0, py0), P(px1, py1),
    radius: 8 * u,
    fill: none,
    stroke: border-stroke,
  )

  // --- 两条竖直分界虚线（cmc 分界）---
  for x in (dash1, dash2) {
    draw.line(
      P(x, py0), P(x, py1),
      stroke: stroke(paint: ink, thickness: lw(1.4), dash: (lw(7), lw(7))),
    )
  }

  // --- 界面吸附分子：左区 4 个稀疏分子 ---
  for x in (84, 146, 244, 303) {
    surf-up(x)
  }
  // 中区：界面饱和，头基间距 16 px（x = 338 … 666）
  for k in range(0, 21) {
    surf-up(338 + 16 * k)
  }
  // 右区：界面仍饱和（x = 682 … 830，间距约 16 px），尾链更卷曲
  for k in range(0, 10) {
    surf-up(686 + 16 * k, waves: 3.6)
  }

  // --- 体相（蓝区）游离分子：左区 2 个 ---
  bulk-mol(112, 211, 133, 196) // 头基在左下，尾链朝右上
  bulk-mol(240, 210, 227, 191) // 头基在右下，尾链朝左上
  // 中区 4 个（其中右上两个头基位置略高）
  bulk-mol(370, 211, 390, 196)
  bulk-mol(472, 210, 459, 191)
  bulk-mol(563, 196, 583, 181)
  bulk-mol(585, 227, 571, 209)
  // 右区：1 个游离分子 + 1 个胶束团
  bulk-mol(808, 198, 795, 179)

  // --- 右区胶束：白色内核 + 8 个放射状排列的头基与尾链 ---
  {
    let mx = 740
    let my = 207
    let rr = 16.5 // 头基环半径
    for k in range(0, 8) {
      let th = (90 - 45 * k) * 1deg
      let hx = mx + rr * calc.cos(th)
      let hy = my - rr * calc.sin(th) * 0.95
      // 尾链由头基向外放射（略超向外侧 12 px）
      let tx = mx + (rr + 12) * calc.cos(th)
      let ty = my - (rr + 12) * calc.sin(th) * 0.95
      wiggle(hx, hy, tx, ty, amp: 2.0, waves: 1.6)
      draw.circle(P(hx, hy), radius: r-head * u, fill: ink, stroke: none)
    }
    // 白色内核（覆盖尾链内端）
    draw.circle(P(mx, my), radius: 6.5 * u, fill: white, stroke: none)
  }

  // ===================================================================
  // 顶部说明区
  // ===================================================================
  // 左上角 σ0 框
  box(13, 13, 53, 38, text(size: 13pt)[σ#sb[0]])
  // 右上角 σ=const. 框
  box(735, 13, 100, 38, text(size: 11pt)[σ=const.])

  // 第一组：→ σ ↓
  right-arrow(116, 162, 30)
  draw.content(P(183, 30), text(size: 13pt)[σ], anchor: "center")
  down-arrow(210, 19, 47)
  // 中上部：60% surface coverage（两行）
  draw.content(P(313, 20), text(size: 9.5pt)[60% surface], anchor: "center")
  draw.content(P(326, 37), text(size: 9.5pt)[coverage], anchor: "center")
  // 第二组：→ σ ↓
  right-arrow(464, 510, 30)
  draw.content(P(530, 30), text(size: 13pt)[σ], anchor: "center")
  down-arrow(558, 19, 47)
  // cmc 标注（位于第二条竖直虚线上方）
  draw.content(P(686, 47), text(size: 10pt)[cmc], anchor: "center")

  // --- 右侧相名称（两行一组）---
  draw.content(P(854, 95), text(size: 11pt)[Hydrophobic], anchor: "west")
  draw.content(P(854, 120), text(size: 11pt)[phase], anchor: "west")
  draw.content(P(854, 174), text(size: 11pt)[Hydrophilic], anchor: "west")
  draw.content(P(854, 199), text(size: 11pt)[phase], anchor: "west")

  // ===================================================================
  // 底部：c0 与三个浓度条件框
  // ===================================================================
  box(12, 252, 54, 38, text(size: 13pt)[c#sb[0]])
  box(186, 250, 122, 40, text(size: 11.5pt)[c#sb[i]≪c#sb[cmc]])
  box(412, 250, 117, 40, text(size: 11.5pt)[c#sb[i]\<c#sb[cmc]])
  box(745, 250, 113, 40, text(size: 11.5pt)[c#sb[i]\>c#sb[cmc]])
})
