// =====================================================================
// 图 5.32 —— 反应—换热—倾析（CSTR + 换热器 + 倾析器）流程图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_32.png（935×307 px）
//
// 流程走向：
//   动态流 ──▶ [反应器] ──▶ (炉次交换器) ──▶ [倾析器] ──▶ 非极性相（右侧出口）
//                  ▲                              │
//                  └──── 极性相回流（底部横管） ◀──┘
// 图线为黑色细线 + 开口 V 形箭头（与原图一致）；所有设备仅用轮廓线表示。
//
// 绘制约定：
//   * 坐标直接沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算为画布坐标；
//   * 文字、设备轮廓与管线全部为 CeTZ 矢量代码，不引用位图。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 935×307，宽 16 cm（保持原图宽高比）
#let u = 16 / 935
#set page(width: 16cm, height: 307 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型
// ---------------------------------------------------------------------
#let c-ink = rgb("#000000") // 全图为纯黑线条与文字

// 设备轮廓 / 管线：约 2 px 黑线
#let lw = 0.9pt
#let ln = stroke(paint: c-ink, thickness: lw)

// 开口 V 形箭头（原图采用未填充的“>”形箭头）
#let v-arrow(x0, y0, x1, y1, head: 14, gap: 7) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len // 单位方向
  let uy = dy / len
  let px = -uy // 单位法向
  let py = ux
  // 主线
  draw.line(P(x0, y0), P(x1, y1), stroke: ln)
  // 两条箭翼（自箭尖向后张开）
  let bx = x1 - ux * head
  let by = y1 - uy * head
  draw.line(P(bx + px * gap, by + py * gap), P(x1, y1), P(bx - px * gap, by - py * gap), stroke: ln)
}

// 居中文字标签
#let label(cx, cy, body) = draw.content(P(cx, cy), text(fill: c-ink, body), anchor: "center")

// ---------------------------------------------------------------------
// 设备几何常量（原图像素）
// ---------------------------------------------------------------------
// 反应器：直壁 x=196/352，直壁段 y=87~218，上下为椭圆封头
#let r-x0 = 196
#let r-x1 = 352
#let r-xc = 274      // 中心 x
#let r-top = 87      // 上封头起始高度
#let r-bot = 218     // 下封头起始高度
#let r-rx = 78       // 封头水平半径
#let r-ry-top = 39   // 上封头垂直半径（顶点 y≈48）
#let r-ry-bot = 21   // 下封头垂直半径（底部 y≈239）

// 炉次交换器：圆形符号 + 内部 M 形加热元件（两竖腿向下伸出圆外）
#let hx = 444        // 圆心 x
#let hy = 141        // 圆心 y
#let hr = 37         // 圆半径
#let m-x0 = 424      // M 左竖线 x
#let m-x1 = 463      // M 右竖线 x
#let m-top = 128     // M 竖线顶端 y
#let m-bot = 187     // M 竖线底端 y（伸出圆外）
#let m-vy = 160      // M 中间 V 形谷底 y

// 倾析器：水平六边形轮廓（左右为尖角，上下为平边）
#let d-l = (563, 147)   // 左尖角
#let d-tl = (574, 102)  // 左上角
#let d-tr = (728, 102)  // 右上角
#let d-r = (741, 147)   // 右尖角
#let d-br = (729, 191)  // 右下角
#let d-bl = (574, 191)  // 左下角
#let d-if = 155         // 两相界面横线高度

// 管线高度
#let y-main = 147   // 主流程水平管线高度（反应器—换热器—倾析器—出口）
#let y-recy = 174   // 回流进入反应器的水平管线高度
#let y-bot = 293    // 底部回流横管高度
#let x-recy = 101   // 回流竖管 x（左侧）
#let x-drain = 680  // 倾析器底部出料竖管 x

// ---------------------------------------------------------------------
// 画布绘制
// ---------------------------------------------------------------------
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(935, 307), fill: white, stroke: none)

  // ---------------- 反应器 ----------------
  // 左直壁、右直壁
  draw.line(P(r-x0, r-top), P(r-x0, r-bot), stroke: ln)
  draw.line(P(r-x1, r-top), P(r-x1, r-bot), stroke: ln)
  // 上封头（椭圆弧，自右端经顶点到左端）
  draw.arc(
    P(r-x1, r-top),
    start: 0deg,
    stop: 180deg,
    radius: (r-rx * u, r-ry-top * u),
    stroke: ln,
  )
  // 下封头（椭圆弧，自左端经最低点到右端）
  draw.arc(
    P(r-x0, r-bot),
    start: 180deg,
    stop: 360deg,
    radius: (r-rx * u, r-ry-bot * u),
    stroke: ln,
  )

  // ---------------- 炉次交换器 ----------------
  draw.circle(P(hx, hy), radius: hr * u, stroke: ln)
  // M 形加热元件：左右竖腿
  draw.line(P(m-x0, m-top), P(m-x0, m-bot), stroke: ln)
  draw.line(P(m-x1, m-top), P(m-x1, m-bot), stroke: ln)
  // M 形中间 V：左上 → 谷底 → 右上
  draw.line(P(m-x0, m-top), P((m-x0 + m-x1) / 2, m-vy), P(m-x1, m-top), stroke: ln)

  // ---------------- 倾析器 ----------------
  // 上下平边 + 左右向外鼓出的弧形封头（原图为卧式圆筒形容器）
  draw.line(P(..d-tl), P(..d-tr), stroke: ln)
  draw.line(P(..d-bl), P(..d-br), stroke: ln)
  draw.bezier(P(..d-tl), P(..d-bl), P(552, 147), stroke: ln)
  draw.bezier(P(..d-tr), P(..d-br), P(753, 147), stroke: ln)
  // 两相界面线
  draw.line(P(563, d-if), P(741, d-if), stroke: ln)
  // 界面上的倒三角标记
  draw.line(P(694, 135), P(709, 135), P(701.5, 150), close: true, stroke: ln)
  // 倒三角下方的两道短横线（上一长、下一短）
  draw.line(P(692, 161), P(713, 161), stroke: ln)
  draw.line(P(698, 169), P(705, 169), stroke: ln)

  // ---------------- 管线与箭头 ----------------
  // 动态流入口 → 反应器左侧
  v-arrow(14, y-main, r-x0, y-main)
  // 反应器右侧 → 炉次交换器左侧
  v-arrow(r-x1, y-main, hx - hr - 1, y-main)
  // 炉次交换器右侧 → 倾析器左尖角
  v-arrow(hx + hr + 1, y-main, d-l.at(0), y-main)
  // 倾析器右尖角 → 非极性相出口
  v-arrow(d-r.at(0), y-main, 864, y-main)

  // 极性相回流：倾析器底部 → 下 → 左 → 上 → 右进入反应器
  draw.line(P(x-drain, d-br.at(1)), P(x-drain, y-bot), stroke: ln)
  draw.line(P(x-drain, y-bot), P(x-recy, y-bot), stroke: ln)
  draw.line(P(x-recy, y-bot), P(x-recy, y-recy), stroke: ln)
  v-arrow(x-recy, y-recy, r-x0, y-recy)

  // ---------------- 文字标签 ----------------
  label(38, 125, [动态流])
  label(263, 27, [反应器])
  label(438, 59, [炉次])
  label(425, 82, [交换器])
  label(634, 87, [倾析器])
  label(791, 128, [非极性相])
  label(579, 277, [极性相])
})
