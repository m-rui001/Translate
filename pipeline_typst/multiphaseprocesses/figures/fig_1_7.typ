// =====================================================================
// 图 1.7 —— InPROMPT 核心区工艺流程图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_1_7.png（935×468 px）
//
// 绘制约定：
//   * 全部图形由 CeTZ 代码显式绘制，语义、配色、文字与原图一致；
//   * 坐标沿用原图像素坐标（左上为原点，y 向下），由 P(x, y) 换算到画布坐标
//     （单位 cm，y 向上），便于逐点对照原图核对；
//   * 颜色取自原图：灰底 #C6C8CA、蓝 #0EAEE5、黄 #FDBD29、绿 #89C763、墨黑 #221F20。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：935 : 468，宽 20 cm
#let u = 20 / 935
#set page(width: 20cm, height: 468 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 原图像素长度 → Typst 长度（用于字号、线宽、圆角）
#let L(px) = px * u * 1cm

// ---------------------------------------------------------------------
// 调色板（逐项取自原图）
// ---------------------------------------------------------------------
#let c-gray   = rgb("#C6C8CA") // 核心区灰底
#let c-gline  = rgb("#6D6E70") // 灰底边框
#let c-blue   = rgb("#0EAEE5") // 极性相 / 产品流
#let c-yellow = rgb("#FDBD29") // 非极性相 / 回收流
#let c-green  = rgb("#89C763") // 绿色工艺箭头
#let c-ink    = rgb("#221F20") // 文字与轮廓线

// ---------------------------------------------------------------------
// 通用小工具
// ---------------------------------------------------------------------
// 实心三角形箭头：tip 为箭尖（像素坐标），dx,dy 为单位方向，
// len 为箭头长度（px），hw 为半宽（px），col 为填充色
#let arrow-head(tip-x, tip-y, dx, dy, len, hw, col) = {
  // 底边中点
  let bx = tip-x - dx * len
  let by = tip-y - dy * len
  // 底边两端（垂直于方向）
  let px = -dy
  let py = dx
  draw.line(
    P(tip-x, tip-y),
    P(bx + px * hw, by + py * hw),
    P(bx - px * hw, by - py * hw),
    close: true,
    fill: col,
    stroke: none,
  )
}

// 粗箭头（原图中的“短粗箭头”）：自 (x0, yc) 水平指向右，总长 total，
// 头部长度 head-len，头部半宽 hw，箭杆半厚 sw-half
#let bold-arrow(x0, yc, total, head-len, hw, sw-half, col) = {
  let tip-x = x0 + total
  let bx = tip-x - head-len
  // 箭杆
  draw.line(
    P(x0, yc),
    P(bx + 1, yc),
    stroke: stroke(paint: col, thickness: L(sw-half * 2)),
  )
  // 箭头
  arrow-head(tip-x, yc, 1, 0, head-len, hw, col)
}

// 连接线 + 小箭头：自 (x0, y0) 先画折线，再在折线终点接一个小三角箭头。
//   pts：折线顶点（像素坐标数组，最后一点为箭尖位置）
//   dx, dy：末端箭头方向（单位向量）
#let poly-arrow(pts, dx, dy, col, thick, len: 9, hw: 8) = {
  // 折线：最后一段在箭头底边处收住，避免线头穿过箭尖
  if len > 1 {
    for i in range(pts.len() - 1) {
      let (ax, ay) = pts.at(i)
      let (bx, by) = pts.at(i + 1)
      if i == pts.len() - 2 {
        bx -= dx * (len - 1)
        by -= dy * (len - 1)
      }
      draw.line(P(ax, ay), P(bx, by), stroke: stroke(paint: col, thickness: L(thick)))
    }
  } else {
    // len == 0：只画折线、不画箭头
    for i in range(pts.len() - 1) {
      let (ax, ay) = pts.at(i)
      let (bx, by) = pts.at(i + 1)
      draw.line(P(ax, ay), P(bx, by), stroke: stroke(paint: col, thickness: L(thick)))
    }
  }
  if len > 0 {
    let (tx, ty) = pts.last()
    arrow-head(tx, ty, dx, dy, len, hw, col)
  }
}

// 判断点 (x, y) 是否位于圆角矩形内（用于把斜剖面线裁剪在反应炉圆角框内）
#let in-rrect(x, y, x0, y0, x1, y1, r) = {
  let cx = calc.clamp(x, x0 + r, x1 - r)
  let cy = calc.clamp(y, y0 + r, y1 - r)
  calc.sqrt((x - cx) * (x - cx) + (y - cy) * (y - cy)) <= r
}

// ---------------------------------------------------------------------
// 各部分几何常量（原图像素）
// ---------------------------------------------------------------------
#let gray-box = (191, 60, 672, 399)   // 核心区灰底圆角矩形 (x0, y0, x1, y1)
#let white-box = (684, 144, 835, 271)  // “正在处理”白底圆角矩形
#let reac-box = (203, 153, 356, 262)   // 反应炉（斜纹填充）圆角矩形
#let box1 = (452, 181, 530, 234)       // 阶段分离箱（上黄下蓝 + 倒三角）
#let box2 = (562, 181, 640, 234)       // 添加剂/催化剂分离箱（黄）
#let box3 = (452, 284, 530, 335)       // 副产品分离箱（蓝）
#let split-y = 216                     // box1 黄/蓝分界线

// ---------------------------------------------------------------------
// 基础构件
// ---------------------------------------------------------------------
// 圆角矩形：坐标与线宽均以原图像素给出
#let rrect(box, fill, stroke-col: none, stroke-w: 0, radius: 0) = {
  let (x0, y0, x1, y1) = box
  draw.rect(
    P(x0, y0),
    P(x1, y1),
    radius: radius * u,
    fill: fill,
    stroke: if stroke-w > 0 { stroke(paint: stroke-col, thickness: L(stroke-w)) } else { none },
  )
}

// 反应炉：圆角矩形内铺 45° 附近的黄/蓝斜条纹（斜率 dx/dy = 0.3，水平周期 13 px）
#let reactor() = {
  let (x0, y0, x1, y1) = reac-box
  let r = 9
  // 先铺蓝色底
  rrect(reac-box, c-blue, radius: r)
  // 再逐条画黄色斜线：直线方程 x = b + 0.3 y，相邻条纹 b 相差 13
  let k = 0.3
  let b = 118.5
  while b <= 320 {
    // 在 y0..y1 范围内扫描出直线落在圆角矩形内的首末 y
    let ymin = none
    let ymax = none
    let y = y0 + 0.5
    while y <= y1 - 0.5 {
      if in-rrect(b + k * y, y, x0, y0, x1, y1, r) {
        if ymin == none { ymin = y }
        ymax = y
      }
      y += 0.5
    }
    if ymin != none and ymax - ymin > 1 {
      draw.line(
        P(b + k * ymin, ymin),
        P(b + k * ymax, ymax),
        // 原图黄色条纹水平宽约 4.5 px（垂直于线方向 6.3 px 偏粗），改细以匹配原图
        stroke: stroke(paint: c-yellow, thickness: L(4.4)),
      )
    }
    b += 13
  }
  // 黑色圆角外框
  rrect(reac-box, none, stroke-col: c-ink, stroke-w: 3, radius: r)
}

// 换热/混合器符号（绿色箭头之间的圆 + 内部“M”形折线）
#let mixer() = {
  let (cx, cy, r) = (405, 208, 19)
  draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: stroke(paint: c-ink, thickness: L(3)))
  // 两根竖管（原图上端高出圆顶约 11 px，止于 y≈176）+ 中间倒 V 形折流
  draw.line(P(396, 176), P(396, 214), stroke: stroke(paint: c-ink, thickness: L(3)))
  draw.line(P(414, 176), P(414, 214), stroke: stroke(paint: c-ink, thickness: L(3)))
  draw.line(P(396, 214), P(405, 202), P(414, 214), stroke: stroke(paint: c-ink, thickness: L(3)))
}

// 带标签的圆角箱：box1（上黄下蓝 + 白色倒三角）、box2（黄）、box3（蓝）
#let split-box() = {
  let (x0, y0, x1, y1) = box1
  // 整体蓝底（自带圆角）
  rrect(box1, c-blue, radius: 7)
  // 上半部黄色（略微内缩，四角由外框遮住）
  draw.rect(P(x0 + 2, y0 + 1), P(x1 - 2, split-y), fill: c-yellow, stroke: none)
  // 白色倒三角（尖端落在分界线上）
  draw.line(
    P(460, 203), P(476, 203), P(468, 215),
    close: true,
    fill: white,
    stroke: stroke(paint: c-ink, thickness: L(2)),
  )
  // 外框
  rrect(box1, none, stroke-col: c-ink, stroke-w: 2.5, radius: 7)
}
#let plain-box(box, fill) = rrect(box, fill, stroke-col: c-ink, stroke-w: 2.5, radius: 7)

// 文字：px 为原图字号（像素高度）
#let label(x, y, px, body, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(size: L(px), fill: c-ink, weight: weight, body))
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：铺满整张原图范围，既作背景也固定画布边界，避免坐标漂移
  draw.rect(P(0, 0), P(935, 468), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 1. 核心区灰底圆角矩形
  // -------------------------------------------------------------------
  rrect(gray-box, c-gray, stroke-col: c-gline, stroke-w: 2.5, radius: 10)

  // -------------------------------------------------------------------
  // 2. 工艺管线（先画线，再在上面压箱体/反应炉，保证遮挡关系）
  // -------------------------------------------------------------------
  // 2.1 顶部蓝色进料线：白箱顶(755,144) → 上 → 左 → 下 → 反应炉顶，箭头朝下
  draw.line(P(755, 144), P(755, 44), P(219, 44), stroke: stroke(paint: c-blue, thickness: L(3)))
  poly-arrow(((219, 44), (219, 146)), 0, 1, c-blue, 3, len: 9, hw: 5.5)

  // 2.2 黄色“添加剂/催化剂回收 II”循环线：box2 顶(603,181) → 上 → 左 → 下 → 反应炉顶
  poly-arrow(((603, 181), (603, 102.5), (245, 102.5), (245, 146)), 0, 1, c-yellow, 2.5, len: 9, hw: 8)

  // 2.3 黄色“未转化非极性反应物B”底部循环线：白箱底(755,271) → 下 → 左 → 上 → 进料线上方
  poly-arrow(((755, 271), (755, 424.5), (175.5, 424.5), (175.5, 246)), 0, -1, c-yellow, 2.5, len: 9, hw: 8)

  // 2.4 蓝色产品线：自反应炉下方分支(245.5,271) → 下 → 沿 y=311.5 向右至 x=868
  arrow-head(245.5, 271, 0, -1, 9, 8, c-blue)
  draw.line(P(245.5, 280), P(245.5, 311.5), P(868, 311.5), stroke: stroke(paint: c-blue, thickness: L(2.5)))
  // 末端粗箭头（指向“副产品”一侧）
  bold-arrow(874, 311.5, 32, 12, 9, 2.5, c-blue)

  // 2.5 黄色产品线：白箱右侧(836,207.5) → 右，末端粗箭头（指向“有机产品”）
  draw.line(P(836, 207.5), P(877, 207.5), stroke: stroke(paint: c-yellow, thickness: L(2.5)))
  bold-arrow(882, 207.5, 32, 12, 9, 2.5, c-yellow)

  // 2.6 左侧三路进料（粗箭头 + 细连接线 + 小箭头）
  //   (a) 蓝色“反应物A + 极性”
  bold-arrow(123, 162.5, 32, 12, 8, 2.5, c-blue)
  poly-arrow(((161, 162.5), (196, 162.5)), 1, 0, c-blue, 2.5, len: 9, hw: 8)
  //   (b) 黄色“反应物B”
  bold-arrow(123, 238.5, 32, 12, 8, 2.5, c-yellow)
  poly-arrow(((161, 238.5), (196, 238.5)), 1, 0, c-yellow, 2.5, len: 9, hw: 8)
  //   (c) 黑色“气体 + 反应物C”：水平进入后折向上，箭头朝上指入反应炉底部
  bold-arrow(123, 311.5, 32, 12, 8, 2.5, c-ink)
  poly-arrow(((161, 311.5), (225, 311.5), (225, 271)), 0, -1, c-ink, 2.5, len: 9, hw: 8)

  // 2.7 箱体之间的连接箭头
  //   box1 → box2（黄）
  draw.line(P(530, 207.5), P(548, 207.5), stroke: stroke(paint: c-yellow, thickness: L(4.5)))
  arrow-head(557, 207.5, 1, 0, 9, 8, c-yellow)
  //   box2 → 白箱（黄）
  draw.line(P(640, 207.5), P(670, 207.5), stroke: stroke(paint: c-yellow, thickness: L(2.5)))
  arrow-head(679, 207.5, 1, 0, 9, 8, c-yellow)
  //   box1 → box3（蓝，向下）
  draw.line(P(490.5, 234), P(490.5, 269), stroke: stroke(paint: c-blue, thickness: L(2.5)))
  arrow-head(490.5, 278, 0, 1, 9, 8, c-blue)

  // 2.8 反应炉与 box1 之间的绿色箭头 + 换热器符号
  //   左段：反应炉右壁 → 换热器
  draw.line(P(358, 207.5), P(374, 207.5), stroke: stroke(paint: c-green, thickness: L(2.5)))
  arrow-head(382, 207.5, 1, 0, 8, 8, c-green)
  //   右段：换热器 → box1 左壁
  draw.line(P(424, 207.5), P(443, 207.5), stroke: stroke(paint: c-green, thickness: L(2.5)))
  arrow-head(451, 207.5, 1, 0, 8, 8, c-green)

  // -------------------------------------------------------------------
  // 3. 反应炉、换热器符号、三只分离箱、白箱
  // -------------------------------------------------------------------
  reactor()
  mixer()
  split-box()
  plain-box(box2, c-yellow)
  plain-box(box3, c-blue)
  rrect(white-box, white, stroke-col: c-ink, stroke-w: 2.5, radius: 10)

  // -------------------------------------------------------------------
  // 4. 文字标注（位置、字号均对照原图）
  // -------------------------------------------------------------------
  // 顶部总标题
  label(470, 28, 22, [极性添加剂])

  // 灰底内上方标题
  label(386, 89, 20, [添加剂/催化剂回收 II])
  label(301, 140, 16, [反应炉])
  label(481, 140, 16, [阶段])
  label(469, 162, 28, [分离])

  // 箱体下方说明（原图左对齐于 x≈540）
  label(592, 254, 16, [添加剂/催化剂])
  label(566, 284, 21, [分离])
  label(474, 355, 22, [副产品])
  label(456, 383, 21, [分离])
  // 蓝色分支线下方的小标签
  label(299, 331, 21, [粗略加工], anchor: "west")

  // 核心区底部标识
  label(209, 362, 13, [核心区], anchor: "west")
  label(202, 383, 20, [InPROMPT], anchor: "west", weight: "bold")

  // 白箱内部文字（左对齐）
  label(693, 178, 20, [分离], anchor: "west")
  label(697, 201, 17, [零部件], anchor: "west")
  label(699, 224, 12.5, [国际贸易标准分类与产品], anchor: "west")
  label(702, 251, 22, [正在处理], anchor: "west")

  // 左侧进料标签
  label(58, 150, 9, [极地数据集标签], anchor: "west")
  label(18, 178, 19, [反应物A], anchor: "west")
  label(13, 224, 19, [极性], anchor: "west")
  label(14, 254, 19, [反应物B], anchor: "west")
  label(24, 300, 19, [气体], anchor: "west")
  label(14, 323, 19, [反应物C], anchor: "west")

  // 右侧产品标签
  label(868, 153, 20, [有机])
  label(868, 179, 20, [产品])
  label(838, 366, 22, [副产品])
  label(865, 342, 9, [极地数据集标签], anchor: "west")

  // 底部回收物流标签
  label(297, 448, 19, [未转化非极性反应物B], anchor: "west")
})
