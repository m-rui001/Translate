// =====================================================================
// 图 5.58 —— 两级气液分离 + 换热/精馏循环的工艺流程简图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_58.png（620×360 px）
//
// 流程（按原图连线）：
//   * 原料自左侧箭头进入左卧式分离罐；
//   * 左罐顶流经上方管线（中间以三个方点表示省略段）进入右卧式分离罐；
//   * 右罐底流经下方管线（同样以三个方点表示省略段）返回左罐；
//   * 右罐顶流向右排出；右罐底部循环液经右侧竖管、右侧列管式换热器
//     （圆内折线）、精馏塔顶出口管返回右罐底部；
//   * 左罐底液经左侧竖管、左侧换热器送入精馏塔中部，塔底液向右排出；
//   * 精馏塔：上下椭圆封头，中间填料段用两条水平线与交叉对角线表示；
//   * 两个卧式罐内各有两条相界面线，界面右端标注液位符号（倒三角 + 双横线）。
//
// 约定：坐标沿用原图像素值（y 向下），由 P(x, y) 换算为画布 cm 坐标。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：620 : 360，宽 24 cm
#let u = 24 / 620
#set page(width: 24cm, height: 360 * u * 1cm, margin: 0pt)

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 线型
// ---------------------------------------------------------------------
#let c-ink = rgb("#221F20")
// 原图主轮廓线约 2 px → 2.1 pt
#let main-stroke = (paint: c-ink, thickness: 2.1pt, cap: "round", join: "round")
// 液位符号等细部线宽约 1.6 px → 1.6 pt
#let mark-stroke = (paint: c-ink, thickness: 1.6pt, cap: "butt", join: "miter")

// ---------------------------------------------------------------------
// 开口箭头头部：尖端在 tip，两翼沿 45° 方向后退 arm（px）
// ---------------------------------------------------------------------
#let chevron(tip, arm: 12) = {
  let (x, y) = tip
  draw.line(P(x - arm, y - arm), P(x, y), P(x - arm, y + arm), stroke: main-stroke)
}

// ---------------------------------------------------------------------
// 卧式分离罐（胶囊形）：x0、x1 为左右极端，上下边 y = 12.5 / 115.5
//   两端为半椭圆封头（rx = 12, ry = 51.5），中部为矩形直筒
// ---------------------------------------------------------------------
#let vessel(x0, x1) = {
  let rx = 12
  let ry = 51.5
  let yt = 12.5
  let yb = 115.5
  // 顶边、底边直线段
  draw.line(P(x0 + rx, yt), P(x1 - rx, yt), stroke: main-stroke)
  draw.line(P(x0 + rx, yb), P(x1 - rx, yb), stroke: main-stroke)
  // 左封头：自顶点 (x0+rx, yt) 经最左点 (x0, 64) 到底点 (x0+rx, yb)
  draw.arc(P(x0 + rx, yt), start: 90deg, stop: 270deg, radius: (rx * u, ry * u), stroke: main-stroke)
  // 右封头：自底点 (x1-rx, yb) 经最右点 (x1, 64) 到顶点 (x1-rx, yt)
  // 注意 CeTZ 的 arc 要求 stop > start（否则自动交换），故用 -90° → 90°
  draw.arc(P(x1 - rx, yb), start: -90deg, stop: 90deg, radius: (rx * u, ry * u), stroke: main-stroke)
  // 两条相界面线（y = 31.5 与 74.5）：端点取封头椭圆在该高度处的 x
  for yl in (31.5, 74.5) {
    let t = (64 - yl) / ry
    let dx = rx * calc.sqrt(1 - t * t)
    draw.line(P(x0 + rx - dx, yl), P(x1 - rx + dx, yl), stroke: main-stroke)
  }
}

// 液位符号：位于界面线右端上方/下方的倒三角 + 两条短横线
//   mx：符号中心 x；ytri：倒三角顶边 y；ybar：第一条短横线 y
#let level-sign(mx, ytri, ybar) = {
  // 倒三角（底边在上，尖角朝下）
  draw.line(P(mx - 5.5, ytri), P(mx + 5.5, ytri), P(mx, ytri + 9), close: true, stroke: mark-stroke)
  // 上长下短两条短横线
  draw.line(P(mx - 7, ybar), P(mx + 7, ybar), stroke: mark-stroke)
  draw.line(P(mx - 5.5, ybar + 5), P(mx + 5.5, ybar + 5), stroke: mark-stroke)
}

// ---------------------------------------------------------------------
// 换热器：圆 + 圆内折线（两端接水平工艺管线）
//   cx, cy, r：圆心与半径；pts：折线顶点（像素坐标）
// ---------------------------------------------------------------------
#let exchanger(cx, cy, r, pts) = {
  draw.circle(P(cx, cy), radius: r * u, stroke: main-stroke)
  draw.line(..pts.map(p => P(..p)), stroke: main-stroke)
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：铺满原图范围并固定画布边界
  draw.rect(P(0, 0), P(620, 360), fill: white, stroke: none)

  // --- 两个卧式分离罐 ---
  vessel(73.5, 241.5)
  vessel(381.5, 549.5)

  // --- 液位符号（两罐各两个界面） ---
  level-sign(219.5, 20.5, 35.5)
  level-sign(219.5, 62.5, 77.5)
  level-sign(527.5, 20.5, 35.5)
  level-sign(527.5, 62.5, 77.5)

  // --- 精馏塔 ---
  {
    let xl = 305.5 // 塔身左壁
    let xr = 393.5 // 塔身右壁
    let xc = (xl + xr) / 2
    // 塔身两条竖直壁（自上封头赤道到塔底封头赤道）
    draw.line(P(xl, 164), P(xl, 322), stroke: main-stroke)
    draw.line(P(xr, 164), P(xr, 322), stroke: main-stroke)
    // 上封头：半椭圆（中心 (xc,164)，rx=44，ry=22），自右端点经顶到左端点（0° → 180°）
    draw.arc(P(xr, 164), start: 0deg, stop: 180deg, radius: (44 * u, 22 * u), stroke: main-stroke)
    // 下封头：半椭圆（中心 (xc,322)，rx=44，ry=25），自左端点经底到右端点（180° → 360°）
    draw.arc(P(xl, 322), start: 180deg, stop: 360deg, radius: (44 * u, 25 * u), stroke: main-stroke)
    // 填料段上下边界
    draw.line(P(xl, 184.5), P(xr, 184.5), stroke: main-stroke)
    draw.line(P(xl, 304), P(xr, 304), stroke: main-stroke)
    // 填料段交叉对角线（X 形）
    draw.line(P(xl, 184.5), P(xr, 304), stroke: main-stroke)
    draw.line(P(xr, 184.5), P(xl, 304), stroke: main-stroke)
  }

  // --- 两台换热器（圆 + 折线） ---
  // 左侧换热器：入口折线自左向右，出口接精馏塔中部
  exchanger(233.5, 243, 31, ((208, 244), (220.5, 226), (244.5, 259.5), (256, 244)))
  // 右侧换热器：入口折线自塔顶来，出口接右侧竖管
  exchanger(467, 167, 31, ((443, 166.5), (453.5, 150), (478, 182.5), (491, 166.5)))

  // --- 工艺管线与箭头 ---
  // 1) 左侧原料入口
  draw.line(P(12, 64), P(70, 64), stroke: main-stroke)
  chevron((70, 64))
  // 2) 左罐顶流 → 右侧（中间断开，以三个方点表示省略段）
  draw.line(P(241.5, 47), P(298, 47), stroke: main-stroke)
  chevron((298, 47))
  for dx in (291.5, 311.5, 330.5) {
    draw.rect(P(dx - 2, 62), P(dx + 2, 66), fill: c-ink, stroke: none)
  }
  // 3) 省略段之后 → 右罐顶
  draw.line(P(322, 47), P(381.5, 47), stroke: main-stroke)
  chevron((380, 47))
  // 4) 右罐底流 → 左侧（同样三个方点）
  draw.line(P(381.5, 80.5), P(323, 80.5), stroke: main-stroke)
  chevron((323, 80.5), arm: 9)
  // 5) 省略段之后 → 左罐底
  draw.line(P(300, 80.5), P(243, 80.5), stroke: main-stroke)
  chevron((243, 80.5), arm: 9)
  // 6) 右罐顶流向右侧排出
  draw.line(P(549.5, 46.5), P(606.5, 46.5), stroke: main-stroke)
  chevron((606.5, 46.5))
  // 7) 右罐底部循环液：右侧竖管 → 右换热器 → 精馏塔顶出口管 → 返回右罐底
  draw.line(P(590.5, 80.5), P(590.5, 166.5), stroke: main-stroke)
  draw.line(P(491, 166.5), P(590.5, 166.5), stroke: main-stroke)
  draw.line(P(549.5, 80.5), P(590.5, 80.5), stroke: main-stroke)
  chevron((549.5, 80.5), arm: 9)
  // 8) 精馏塔顶出口 → 右换热器（箭头头部位于圆内折线起点处）
  draw.line(P(393.5, 166.5), P(443, 166.5), stroke: main-stroke)
  chevron((433.5, 166.5), arm: 11.5)
  // 9) 左罐底液 → 竖管 → 左换热器
  draw.line(P(158.5, 115.5), P(158.5, 244), stroke: main-stroke)
  draw.line(P(158.5, 244), P(208, 244), stroke: main-stroke)
  // 10) 左换热器出口 → 精馏塔中部
  draw.line(P(256, 244), P(305, 244), stroke: main-stroke)
  chevron((305, 244))
  // 11) 精馏塔底液向右排出
  draw.line(P(393.5, 320.5), P(434, 320.5), stroke: main-stroke)
  chevron((434, 320.5))
})
