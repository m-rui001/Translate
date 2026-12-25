// =====================================================================
// 图 2.2 —— 温度开关型双相反应体系示意（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_2_2.png（688×332 px）
//
// 画面内容：
//   * 左侧：T0 温度下的夹套搅拌釜，上层黄色相（油相）、下层蓝色相（水相）；
//   * 中间：交替排列的蓝/红圆点与左蓝、右红箭头，标注“温度开关”；
//   * 右侧：升温至 T1>T0 后的同一搅拌釜，两相变为均一绿色单相，
//           夹套以红色表示加热。
// 坐标沿用原图像素值（左上原点，y 向下），经 P(x,y) 换算为画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：按原图 688:332 比例，宽 18 cm
#let u = 18 / 688
#set page(width: 18cm, height: 332 * u * 1cm, margin: 0pt, background: rect(width: 100%, height: 100%, fill: white))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 4.83pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// 椭圆弧采样点（原图像素坐标）：中心 (cx,cy)、半径 (rx,ry)、
// 角度自 a0 到 a1（度，数学正向，y 向上为正；-90° 对应釜底最低点）。
// 说明：CeTZ 0.5 的 draw.arc 对非圆椭圆弧的定位不稳定，
// 故统一用折线逼近，保证位置准确、SVG 稳定。
#let arc-pts(cx, cy, rx, ry, a0, a1, n: 48) = {
  range(n + 1).map(i => {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    (cx + rx * calc.cos(a), cy - ry * calc.sin(a))
  })
}
#let to-pts(pts) = pts.map(p => P(p.at(0), p.at(1)))

// 调色板（取自原图）
#let c-yellow = rgb("#F8B828") // 上层油相（黄色）
#let c-blue   = rgb("#08A8E0") // 下层水相 / 冷夹套（蓝色）
#let c-green  = rgb("#88C060") // 均一单相（绿色）
#let c-red    = rgb("#E81820") // 加热夹套 / 右箭头（红色）
#let c-ink    = rgb("#1A1A1A") // 轮廓与文字（近黑）

// 线宽与文字样式
#let wall = stroke(paint: c-ink, thickness: 1.2pt)
#let thin = stroke(paint: c-ink, thickness: 0.9pt)

// ---------------------------------------------------------------------
// 通用搅拌釜几何参数（以釜中心 x = cx 定位）
// ---------------------------------------------------------------------
#let half-w   = 68   // 釜体内半宽（原图左右壁 x≈22/158、527/664 → 半宽约 68）
#let dome-top = 82    // 拱顶顶点 y（原图约 80）
#let side-top = 122   // 直壁与拱顶的连接处 y
#let side-bot = 232   // 直壁下端 y（以下为半椭圆釜底）
#let bot-ry   = 39    // 釜底半椭圆垂直半径 → 釜底最低点 y = 271（原图约 272）
#let jacket-w = 10    // 夹套厚度（px，原图带内宽约 10 px）
#let jacket-y = 178   // 夹套上端 y（原图约 178）

// 釜体轮廓：拱顶半椭圆 + 半椭圆釜底
#let tank-body(cx) = {
  // 拱顶（右端 → 顶点 → 左端）
  draw.line(
    ..to-pts(arc-pts(cx, side-top, half-w, side-top - dome-top, 0, 180)),
    stroke: wall, fill: none,
  )
  // 左右两条直壁
  draw.line(P(cx - half-w, side-top), P(cx - half-w, side-bot), stroke: wall)
  draw.line(P(cx + half-w, side-top), P(cx + half-w, side-bot), stroke: wall)
  // 釜底（左端 → 最低点 → 右端）
  draw.line(
    ..to-pts(arc-pts(cx, side-bot, half-w, bot-ry, 180, 360)),
    stroke: wall, fill: none,
  )
}

// 夹套：彩色实心环带 + 黑色外轮廓 + 带内浅色点状纹理（原图左右两釜的夹套均如此）
#let jacket(cx, col) = {
  let hw = half-w + jacket-w
  let ry = bot-ry + jacket-w
  let jstroke = stroke(paint: c-ink, thickness: 2.2pt)
  // 1) 环带填充：外轮廓多边形（含顶部横边），再把釜体内部涂白
  let outer = ((cx - hw, jacket-y),) + arc-pts(cx, side-bot, hw, ry, 180, 360) + ((cx + hw, jacket-y),)
  draw.line(..to-pts(outer), close: true, fill: col, stroke: none)
  let inner = ((cx - half-w, jacket-y),) + arc-pts(cx, side-bot, half-w, bot-ry, 180, 360) + ((cx + half-w, jacket-y),)
  draw.line(..to-pts(inner), close: true, fill: white, stroke: none)
  // 2) 黑色外轮廓：两条侧壁 + 底部半椭圆 + 顶部左右短封口
  draw.line(
    P(cx - hw, jacket-y), P(cx - hw, side-bot),
    stroke: stroke(paint: c-ink, thickness: 2.2pt),
  )
  draw.line(
    P(cx + hw, jacket-y), P(cx + hw, side-bot),
    stroke: stroke(paint: c-ink, thickness: 2.2pt),
  )
  draw.line(..to-pts(arc-pts(cx, side-bot, hw, ry, 180, 360)), stroke: jstroke, fill: none)
  draw.line(P(cx - hw, jacket-y), P(cx - half-w, jacket-y), stroke: jstroke)
  draw.line(P(cx + hw, jacket-y), P(cx + half-w, jacket-y), stroke: jstroke)
  // 3) 带内浅色点状纹理（原图为夹套介质点充填）
  let dot-col = if col == c-blue { rgb("#BFE9F7") } else { rgb("#F9B9BD") }
  let rx = hw - jacket-w / 2
  let ryy = ry - jacket-w / 2
  let n = 56
  for i in range(n) {
    let ang = (180 + (i / (n - 1)) * 180) * 1deg
    let px = cx + rx * calc.cos(ang)
    let py = side-bot - ryy * calc.sin(ang)
    draw.circle(P(px, py), radius: 1.3 * u, fill: dot-col, stroke: none)
  }
  for k in range(9) {
    let py = jacket-y + 5 + k * 6
    draw.circle(P(cx - hw + jacket-w / 2, py), radius: 1.3 * u, fill: dot-col, stroke: none)
    draw.circle(P(cx + hw - jacket-w / 2, py), radius: 1.3 * u, fill: dot-col, stroke: none)
  }
}

// 液相填充：顶部矩形 + 贴合釜底的半椭圆，合并为一个闭合多边形
#let liquid(cx, y0, col) = {
  let pts = ((cx - half-w, y0), (cx + half-w, y0)) + arc-pts(cx, side-bot, half-w, bot-ry, 0, -180)
  draw.line(..to-pts(pts), close: true, fill: col, stroke: none)
}

// 搅拌电机 + 搅拌轴 + 蝴蝶桨
#let agitator(cx) = {
  // 电机外壳及两条横向固定线
  draw.rect(P(cx - 22, 8), P(cx + 22, 55), stroke: thin, fill: white)
  draw.line(P(cx - 28, 19), P(cx + 28, 19), stroke: thin)
  draw.line(P(cx - 28, 42), P(cx + 28, 42), stroke: thin)
  // 搅拌轴
  draw.line(P(cx, 55), P(cx, 202), stroke: wall)
  // 桨叶：左右两片三角形（蝴蝶桨）
  draw.line(P(cx - 16, 193), P(cx, 202), P(cx - 16, 211), close: true, stroke: thin, fill: none)
  draw.line(P(cx + 16, 193), P(cx, 202), P(cx + 16, 211), close: true, stroke: thin, fill: none)
  // 桨叶外端的弧形边（左右各一段半圆弧）
  draw.line(..to-pts(arc-pts(cx - 12, 202, 5, 9, 90, 270, n: 16)), stroke: thin, fill: none)
  draw.line(..to-pts(arc-pts(cx + 12, 202, 5, 9, 270, 450, n: 16)), stroke: thin, fill: none)
}

// 液位标记：倒三角 + 两条短横线
#let level-mark(cx, y) = {
  let x = cx + half-w - 9
  draw.line(P(x - 6, y - 7), P(x + 6, y - 7), P(x, y + 2), close: true, stroke: thin, fill: white)
  draw.line(P(x - 6, y + 9), P(x + 6, y + 9), stroke: thin)
  draw.line(P(x - 6, y + 15), P(x + 6, y + 15), stroke: thin)
}

#canvas({
  // 铺满整页的白色矩形，固定画布边界（避免自动裁剪造成坐标漂移）
  draw.rect(P(0, 0), P(688, 332), fill: white, stroke: none)
  // -------------------------------------------------------------------
  // 左侧釜：T0，黄色油相 / 蓝色水相分层，蓝色冷夹套
  // -------------------------------------------------------------------
  let cxL = 90
  jacket(cxL, c-blue)
  liquid(cxL, 222, c-blue) // 下层蓝色水相（液面 y≈222）
  draw.rect(P(cxL - half-w, 177), P(cxL + half-w, 222), fill: c-yellow, stroke: none) // 上层黄色油相
  tank-body(cxL)
  agitator(cxL)
  level-mark(cxL, 169)
  // 温度标签 T0（原图中心 y≈304）
  draw.content(P(91, 304), box(inset: 0pt, text(weight: "bold", size: 8.05pt, fill: c-ink, [T#sub[0]])))

  // -------------------------------------------------------------------
  // 中段：温度开关符号
  // -------------------------------------------------------------------
  // 左侧蓝色“<”形粗箭头
  draw.line(
    P(229, 165), P(247, 141), P(257, 149), P(243, 165),
    P(257, 181), P(247, 189), close: true,
    fill: c-blue, stroke: none,
  )
  // 右侧红色“>”形粗箭头
  draw.line(
    P(464, 165), P(446, 141), P(436, 149), P(450, 165),
    P(436, 181), P(446, 189), close: true,
    fill: c-red, stroke: none,
  )
  // 中间交替排列的蓝/红圆点（共 8 个）
  let dot-xs = (266, 288, 310, 332, 354, 376, 398, 420)
  for (i, x) in dot-xs.enumerate() {
    draw.circle(
      P(x, 165),
      radius: 6.2 * u,
      fill: if calc.rem(i, 2) == 0 { c-blue } else { c-red },
      stroke: none,
    )
  }
  // 中文标注“温度开关”
  draw.content(P(252, 220), box(inset: 0pt, text(weight: "bold", size: 8.05pt, fill: c-ink, [温度开关])))

  // -------------------------------------------------------------------
  // 右侧釜：T1 > T0，加热后均一绿色单相，红色热夹套
  // -------------------------------------------------------------------
  let cxR = 595
  // 夹套先画（内含白色内腔），再画绿色液相，避免被夹套填充覆盖
  jacket(cxR, c-red)
  liquid(cxR, 177, c-green) // 绿色单相自 y=177 至釜底（液面与左釜齐平）
  tank-body(cxR)
  agitator(cxR)
  level-mark(cxR, 169)
  // 温度标签 T1>T0（原图中心 x≈601、y≈304）
  draw.content(P(601, 304), box(inset: 0pt, text(weight: "bold", size: 8.05pt, fill: c-ink, [T#sub[1]>T#sub[0]])))
})
