// =====================================================================
// 图 3.42 —— 异构化/氢甲酰化反应示意（原图上缘局部，CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_42.png（509×82 px）
//
// 原图是一条被裁切的图带（下缘处文字/结构未显示完整），按可见内容逐项还原：
//   * 顶部灰线 + 红色块（Isomerization 侧，含 "n+m=6" 与部分 [Rh]）
//   * 中央灰色异形区域（矩形与圆形并集，下缘圆弧，露出两侧红/绿底色）
//   * 绿色块（Hydroformylation 侧，含部分 [Rh]、O 与双键）
//   * 被下边缘截断的零散笔画按原样保留
//
// 坐标沿用原图像素（左上为原点，y 向下），由 P(x, y) 换算到画布坐标（cm）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布尺寸按原图比例：509 : 82，宽 14 cm
#let u = 14 / 509
#set page(width: 14cm, height: 82 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 原图像素长度 → Typst 长度
#let L(px) = px * u * 1cm

// 调色板（取自原图）
#let c-red   = rgb("#ED1C24") // 红色反应块
#let c-green = rgb("#89C763") // 绿色反应块
#let c-panel = rgb("#EBEBEA") // 中央浅灰填充
#let c-gray  = rgb("#939597") // 分隔灰线 / 灰色描边
#let c-ink   = rgb("#221F20") // 文字与化学键

// 键线（原图下缘裁切处露出的有机骨架碎片，按原像素位置逐段还原）
#let bond(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y1), stroke: stroke(paint: c-ink, thickness: L(1.6)))

// ---------------------------------------------------------------------
// 几何常量（原图像素）
// ---------------------------------------------------------------------
#let bar-y0 = 38  // 顶部灰色分隔带
#let bar-y1 = 41.5

// =====================================================================
// 开始绘制
// =====================================================================
#context canvas({
  // 白色底板：铺满整张原图范围，固定画布边界
  draw.rect(P(0, 0), P(509, 82), fill: white, stroke: none)

  // --- 1. 红/绿反应块（中央灰区背后的底色向两侧延伸，供圆弧处露出） ---
  draw.rect(P(0, 41), P(190, 82), fill: c-red, stroke: none)
  draw.rect(P(282, 41), P(509, 82), fill: c-green, stroke: none)

  // --- 2. 中央灰色异形区域：矩形 (160,42)-(312,67) ∪ 圆（心 236.5,44，半径 55） ---
  // 填充多边形：矩形上部 + 下方圆弧鼓包（圆弧与两条竖边、底边短横段围合）
  let fill-pts = (P(160, 42), P(160, 67), P(187, 67))
  for k in range(0, 25) {
    let a = 24.7deg + k / 24 * (180deg - 2 * 24.7deg)
    fill-pts.push(P(236.5 + 55 * calc.cos(a), 44 + 55 * calc.sin(a)))
  }
  fill-pts.push(P(286, 67))
  fill-pts.push(P(312, 67))
  fill-pts.push(P(312, 42))
  draw.line(
    ..fill-pts,
    close: true,
    fill: c-panel,
    stroke: none,
  )
  // 描边：左右竖边
  let sw-edge = stroke(paint: c-gray, thickness: L(4))
  draw.line(P(162, 42), P(162, 67), stroke: sw-edge)
  draw.line(P(310, 42), P(310, 67), stroke: sw-edge)
  // 描边：底部短横边（矩形底边在圆弧两侧的残留段）
  draw.line(P(160, 67), P(187, 67), stroke: sw-edge)
  draw.line(P(286, 67), P(312, 67), stroke: sw-edge)
  // 描边：圆弧（从矩形底边交点沿圆周向下绕过底部；超出图幅的部分由页面裁切）
  let pts = ()
  let a0 = 24.7deg  // 圆周与 y=67 的交点对应的圆心角
  for k in range(0, 25) {
    let a = a0 + k / 24 * (180deg - 2 * a0)
    pts.push(P(236.5 + 55 * calc.cos(a), 44 + 55 * calc.sin(a)))
  }
  draw.line(..pts, stroke: sw-edge)

  // --- 3. 顶部灰色分隔带 ---
  draw.rect(P(0, bar-y0), P(509, bar-y1), fill: c-gray, stroke: none)
  draw.line(P(0, bar-y0), P(509, bar-y0), stroke: stroke(paint: rgb("#CCCCCD"), thickness: L(1.5)))

  // --- 4. 顶部两个反应名称 ---
  draw.content(P(15, 22), anchor: "west", text(size: L(20), fill: c-ink)[Isomerization])
  draw.content(P(342, 23), anchor: "west", text(size: L(20), fill: c-ink)[Hydroformylation])

  // --- 5. 红色块内文字 ---
  // 齐聚物链长条件 n+m=6
  draw.content(P(35, 59.5), anchor: "west", text(size: L(17), fill: c-ink)[n+m=6])
  // 底部被裁切的 [Rh] 催化剂标记（只露出上半部分）
  draw.content(P(138, 73), anchor: "north", text(size: L(22), fill: c-ink)[[Rh]])
  // 下缘露出的烯烃链顶部（被下边缘裁切，仅露出两段上升/下降的键）
  bond(81, 76.2, 77.8, 82.5)
  bond(92, 76.8, 94.8, 82.5)

  // --- 6. 绿色块内文字与结构 ---
  // 底部被裁切的 [Rh] 催化剂标记
  draw.content(P(318, 69), anchor: "north", text(size: L(22), fill: c-ink)[[Rh]])
  // 醛基 O=C 顶部（十一醛骨架被下边缘裁切，只露羰基 O 与双键上半段）
  draw.content(P(417.5, 68), anchor: "center", text(size: L(16.5), fill: c-ink)[O])
  bond(414.5, 77.8, 414.5, 82.6)
  bond(419.5, 77.8, 419.5, 82.6)

  // --- 7. 灰色区域内下缘露出的键顶（被裁切，仅见两个键尖） ---
  bond(244.5, 80.8, 244.5, 82.4)
  bond(257.5, 80.8, 257.5, 82.4)
})
