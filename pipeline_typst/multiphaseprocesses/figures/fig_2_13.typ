// =====================================================================
// 图 2.13 —— 多相反应-膜分离-产品提纯的工艺流程图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_2_13.png（915×359 px）
//
// 流程：烯烃 + CO/H₂ 进入反应炉（黄色连续相中分散蓝色催化剂液滴）
//   → 绿色管线送入“薄膜分离”单元 → 催化剂/水/颗粒物经顶部绿色管线回收至反应炉
//   → 分离所得产物（醛香调）进入右侧分离/处理框 → 向右输出产品
//   分离框底部另有橙色回流线与进料管线汇合。
//
// 绘制约定：
//   * 全部为 CeTZ 纯矢量图形，配色逐项取自原图；
//   * 坐标直接沿用原图像素值（左上原点，y 向下），由 P(x, y) 统一换算；
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 915×359，宽 18 cm
#let u = 18 / 915
#set page(width: 18cm, height: 359 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-yellow = rgb("#FDBD29") // 反应炉 / 薄膜单元中的黄色连续相
#let c-blue   = rgb("#0EAEE5") // 分散的蓝色催化剂液滴
#let c-green  = rgb("#89C763") // 顶部回收管线（绿色）
#let c-orange = rgb("#FDBA31") // 进料 / 产品 / 回流管线（橙黄）
#let c-ink    = rgb("#222222") // 轮廓线与文字近黑
#let c-bg     = rgb("#F0F0F0") // 分离框内浅灰底（原图 (240,240,240)）

// 文字样式
#let txt(body)      = text(size: 10.5pt, fill: c-ink, body)
#let txt-bold(body) = text(size: 12pt, fill: c-ink, weight: "bold", body)
#let txt-small(body) = text(size: 8pt, fill: c-ink, body)
#let txt-big(body)  = text(size: 11pt, fill: c-ink, body)

// ---------------------------------------------------------------------
// 基础图形：管线箭头（折线 + 开放 V 形箭头）
//   pts：折线顶点（像素坐标）；col：颜色；w：线宽；
//   hl / hw：箭头长度 / 半张宽度（像素）
// ---------------------------------------------------------------------
#let arrow(pts, col, w: 3, hl: 14, hw: 8) = {
  // 折线主体
  for i in range(pts.len() - 1) {
    draw.line(
      P(pts.at(i).at(0), pts.at(i).at(1)),
      P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)),
      stroke: stroke(paint: col, thickness: w * 1pt),
    )
  }
  // 末端箭头：沿最后一段方向的开放 V 形（两翼各一条斜线）；hl=0 表示不画箭头
  if hl <= 0 { return }
  let (x0, y0) = pts.at(pts.len() - 2)
  let (x1, y1) = pts.at(pts.len() - 1)
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  // 单位方向向量（原图坐标系 y 向下）
  let ux = dx / len
  let uy = dy / len
  // 左翼与右翼端点 = 箭头尖点沿反方向退 hl，再向法向两侧偏 hw
  let bx = x1 - ux * hl
  let by = y1 - uy * hl
  draw.line(P(x1, y1), P(bx + uy * hw, by - ux * hw), stroke: stroke(paint: col, thickness: w * 1pt))
  draw.line(P(x1, y1), P(bx - uy * hw, by + ux * hw), stroke: stroke(paint: col, thickness: w * 1pt))
}

// ---------------------------------------------------------------------
// 基础图形：带黑点花纹的催化剂液滴（蓝色圆 + 中心及周围 8 个黑点）
//   cx, cy：圆心；r：圆半径（px）
// ---------------------------------------------------------------------
#let droplet(cx, cy, r: 6.5) = {
  draw.circle(P(cx, cy), radius: r * u, fill: c-blue, stroke: none)
  // 中心黑点
  draw.circle(P(cx, cy), radius: 0.9 * u, fill: c-ink, stroke: none)
  // 周围 8 个黑点（均布在半径 0.62r 的圆周上）
  let rr = r * 0.62
  for k in range(8) {
    let th = k * 45deg
    draw.circle(
      P(cx + rr * calc.cos(th), cy + rr * calc.sin(th)),
      radius: 0.9 * u,
      fill: c-ink,
      stroke: none,
    )
  }
}

// 反应炉液滴床：在矩形内按六角交错网格铺满液滴（确定性伪抖动，避免机械感）
#let droplet-bed(x0, y0, x1, y1, dia: 13, dx: 19.8, dy: 16.4) = {
  let r = dia / 2
  let rows = int((y1 - y0) / dy)
  for row in range(rows + 1) {
    let cy = y0 + row * dy
    let off = if calc.odd(row) { dx / 2 } else { 0 }
    let cols = int((x1 - x0 - off) / dx)
    for col in range(cols + 1) {
      let cx = x0 + off + col * dx
      // 轻微、可复现的水平/垂直抖动（与原图“随机分散”观感一致）
      let jx = 2.2 * calc.sin(row * 2.3 + col * 1.7)
      let jy = 1.6 * calc.cos(row * 1.9 + col * 2.7)
      droplet(cx + jx, cy + jy, r: r)
    }
  }
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布为原图范围 (0,0)~(915,359)
  draw.rect(P(0, 0), P(915, 359), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 1. 管线（先画线，再压上设备，使线端被设备遮挡干净）
  // -------------------------------------------------------------------
  // 1a. 橙色进料主箭头（烯烃）：粗箭头 + 细线接至反应炉左侧
  arrow(((91, 205), (124, 205)), c-orange, w: 5.2, hl: 15, hw: 9)
  arrow(((130, 205), (183, 205)), c-orange, w: 2.2, hl: 14, hw: 8)
  // 1b. 黑色进料箭头（CO, H₂）：粗箭头 → 细线水平到 x=280 → 向上进反应炉底部
  arrow(((91, 300), (124, 300)), c-ink, w: 5.2, hl: 15, hw: 9)
  arrow(((130, 300), (280, 300), (280, 268)), c-ink, w: 2.2, hl: 14, hw: 8)
  // 1c. 橙色回流线：x=148 自底部管线上升到进料细线（箭头向上）
  arrow(((148, 345), (148, 212)), c-orange, w: 2.2, hl: 14, hw: 8)
  // 1d. 橙色底部回流：分离框底 (694,267) → 下到 y=345 → 左到 x=148
  arrow(((694, 268), (694, 345), (148, 345)), c-orange, w: 2.2, hl: 0, hw: 0)
  // 1e. 绿色顶部回收管线：薄膜单元顶 (526,173) → 上到 y=74 → 左到 x=276 → 下进反应炉顶
  arrow(((526, 173), (526, 74), (276, 74), (276, 139)), c-green, w: 3, hl: 14, hw: 8)
  // 1f. 绿色主流程：反应炉右壁 → 混合/换热图标 → 薄膜分离单元
  arrow(((368, 205), (405, 205)), c-green, w: 3.2, hl: 14, hw: 8)
  arrow(((443, 205), (481, 205)), c-green, w: 3.2, hl: 14, hw: 8)
  // 1g. 橙色产品箭头：分离框右侧(x=782) → 右缘
  arrow(((782, 205), (902, 205)), c-orange, w: 2.6, hl: 15, hw: 8)

  // -------------------------------------------------------------------
  // 2. 反应炉（圆角矩形，黄色连续相 + 蓝色催化剂液滴床）
  // -------------------------------------------------------------------
  draw.rect(
    P(186, 140),
    P(369, 266),
    radius: 12 * u,
    fill: c-yellow,
    stroke: stroke(paint: c-ink, thickness: 1.9pt),
  )
  // 液滴床：原图液滴直径约 11 px，约 8 行 × 8 列（共 60+ 个），左/右留边 ~9 px
  droplet-bed(200, 152, 355, 256, dia: 11, dx: 20.8, dy: 13.8)

  // -------------------------------------------------------------------
  // 3. 混合/换热图标（圆 + 内部折线“W” + 两根竖直导管）
  // -------------------------------------------------------------------
  {
    let cx = 424
    let cy = 204
    let r = 18.5
    draw.circle(
      P(cx, cy),
      radius: r * u,
      fill: white,
      stroke: stroke(paint: c-ink, thickness: 2pt),
    )
    // 内部 W 形折线：左竖线 → 下尖 → 中上尖 → 下尖 → 右竖线
    draw.line(
      P(cx - 9, 184),
      P(cx - 9, 213),
      P(cx, 197),
      P(cx + 9, 213),
      P(cx + 9, 184),
      stroke: stroke(paint: c-ink, thickness: 1.7pt),
    )
  }

  // -------------------------------------------------------------------
  // 4. 薄膜分离单元（黄色圆角小矩形 + 4 个液滴 + 斜向虚线分隔面）
  // -------------------------------------------------------------------
  draw.rect(
    P(481, 173),
    P(571, 234),
    radius: 8 * u,
    fill: c-yellow,
    stroke: stroke(paint: c-ink, thickness: 1.9pt),
  )
  // 膜面上的 4 个液滴（位置取自原图，直径约 11 px）
  droplet(494.5, 185.5, r: 6)
  droplet(524.5, 184, r: 6)
  droplet(509.5, 199.5, r: 6)
  droplet(492.5, 207.5, r: 6)
  // 斜向虚线：从左下到右上，表示薄膜分离界面（4 段短划）
  let (mx0, my0) = (488, 229)
  let (mx1, my1) = (564, 178)
  let n = 4
  for k in range(n) {
    let t0 = k / n + 0.02
    let t1 = (k + 0.62) / n
    draw.line(
      P(mx0 + (mx1 - mx0) * t0, my0 + (my1 - my0) * t0),
      P(mx0 + (mx1 - mx0) * t1, my0 + (my1 - my0) * t1),
      stroke: stroke(paint: c-ink, thickness: 2pt),
    )
  }

  // -------------------------------------------------------------------
  // 5. 右侧分离/处理框（白底黑框圆角矩形 + 四行左对齐文字）
  // -------------------------------------------------------------------
  // 原图分离框右边界在 x=782（原稿 799 过宽，会压到右侧“产品”文字）
  draw.rect(
    P(613, 138),
    P(782, 267),
    radius: 13 * u,
    fill: white,
    stroke: stroke(paint: c-ink, thickness: 2.2pt),
  )
  draw.content(P(629, 166), text(size: 12.5pt, fill: c-ink)[分离], anchor: "west")
  draw.content(P(629, 190), text(size: 14pt, fill: c-ink)[零部件], anchor: "west")
  draw.content(P(636, 218), txt-small[国际贸易标准分类与产品], anchor: "west")
  draw.content(P(640, 250), text(size: 12.5pt, fill: c-ink)[正在处理], anchor: "west")

  // -------------------------------------------------------------------
  // 6. 流程标注文字（位置与原图逐项对齐）
  // -------------------------------------------------------------------
  // 左侧进料名
  draw.content(P(37, 205), txt[烯烃], anchor: "center")
  draw.content(P(44, 300), txt-bold[CO, H#sub[2]], anchor: "center")
  // 反应炉名（位于绿色回收竖管右侧）
  draw.content(P(322, 129), text(size: 13pt, fill: c-ink)[反应炉], anchor: "center")
  // 顶部回收说明（两行，居中于 x≈370）
  draw.content(P(370, 28), text(size: 12.5pt, fill: c-ink)[颗粒物、水和], anchor: "center")
  draw.content(P(370, 55), text(size: 12.5pt, fill: c-ink)[催化剂回收], anchor: "center")
  // 薄膜单元名（位于其下方偏左）
  draw.content(P(488, 252), text(size: 10pt, fill: c-ink)[薄膜], anchor: "center")
  draw.content(P(488, 278), text(size: 10pt, fill: c-ink)[分离], anchor: "center")
  // 右侧产品名（两行，位于分离框外右侧，原图中心 x≈820）
  draw.content(P(820, 157), text(size: 10pt, fill: c-ink)[产品], anchor: "center")
  draw.content(P(820, 186), text(size: 10pt, fill: c-ink)[醛香调], anchor: "center")
  // 底部橙色回流线说明
  draw.content(P(362, 328), text(size: 9.5pt, fill: c-ink)[未转化烯烃], anchor: "center")
})
