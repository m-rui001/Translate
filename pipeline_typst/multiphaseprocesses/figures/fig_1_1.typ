// =====================================================================
// 图 1.1 —— SFB/TR 63：多相液体系统集成化学过程的研究框架（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_1_1.png（524×434 px）
//
// 画面是一座“神庙”式结构：三角山花（项目标题 SFB/TR 63）+ 横梁（研究主题）
// + 三根立柱（三个研究领域，中部被领域名称文字“截断”为上下两截）
// + 基座（化学物理基础、工艺和系统技术）。
//
// 绘制约定：
//   * 全部为 CeTZ 纯矢量线条，颜色、文字、布局与原图一致；
//   * 坐标直接沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算为画布坐标；
//   * 线条为中性灰 #6D6E70，文字为近黑 #222222（均取自原图）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 524×434，宽 13 cm（缩放回原图宽时正文约 9–11 pt，清晰可读）
#let u = 13 / 524
#set page(width: 13cm, height: 434 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 4.85pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型（取自原图）
// ---------------------------------------------------------------------
#let c-line = rgb("#6D6E70") // 建筑轮廓线的中性灰
#let c-ink  = rgb("#222222") // 文字近黑色
#let c-white = white

// 轮廓线：约 1.6 px 宽（原图线条约 2 px）
#let lw = 1.25pt
#let line-stroke = stroke(paint: c-line, thickness: lw)

// 文字样式
#let title-text(body) = text(weight: "bold", size: 10.18pt, fill: c-ink, font: ("Arial", "Noto Sans SC"), body)
#let body-text(body)  = text(size: 7.27pt, fill: c-ink, body)
#let label-text(body) = text(size: 6.78pt, fill: c-ink, body)

// ---------------------------------------------------------------------
// 几何常量（原图像素）
// ---------------------------------------------------------------------
#let cx      = 254      // 全图中轴对称轴
#let apex-y  = 13       // 山花外檐顶点高度
#let eave-y  = 84       // 山花外檐左右端点高度
#let slab-y  = 88.5     // 檐口底板横线高度
// 横梁（研究主题框）
#let beam-x0 = 38
#let beam-x1 = 472
#let beam-y0 = 107
#let beam-y1 = 177
#let beam-r  = 7        // 圆角半径
// 三根立柱的轴线 x（等距分布：65 / 253.5 / 445.5）
#let col-xs = (64.5, 253.5, 445.5)
// 立柱上截（柱头 + 柱身）的 y 范围
#let cap-y0 = 183       // 柱头（柱顶板）上沿
#let cap-y1 = 193       // 柱头下沿 / 柱身起点
#let shaft-top-y = 222  // 上截柱身终点（下方被文字让位）
// 立柱下截（柱身，从文字下方到基座）
#let low-y0 = 304
#let low-y1 = 349
// 基座
#let base-x0 = 21
#let base-x1 = 490
#let base-y0 = 349
#let base-y1 = 421
#let base-r  = 6

// ---------------------------------------------------------------------
// 基础图形：圆角矩形（仅描边）
// ---------------------------------------------------------------------
#let round-rect(x0, y0, x1, y1, r) = draw.rect(
  P(x0, y0),
  P(x1, y1),
  radius: r * u,
  stroke: line-stroke,
)

// ---------------------------------------------------------------------
// 基础图形：山花（双线人字檐 + 檐口底板）
// ---------------------------------------------------------------------
#let pediment() = {
  let left = 17.5
  let right = 490.5
  // 外檐人字线：左檐脚 → 顶点 → 右檐脚（檐脚落在端面斜切线上）
  draw.line(P(left, 86.5), P(cx, apex-y), P(right, 86.5), stroke: line-stroke)
  // 内檐人字线：与外檐平行、内缩约 7 px（顶点 y=20.5）
  draw.line(P(24, 78.5), P(cx, 20.5), P(484, 78.5), stroke: line-stroke)
  // 左檐端：外挑小平檐 + 斜切端面
  draw.line(P(13, 78.5), P(24, 78.5), stroke: line-stroke)
  draw.line(P(24, 78.5), P(left, slab-y), stroke: line-stroke)
  // 右檐端：对称
  draw.line(P(491, 78.5), P(480, 78.5), stroke: line-stroke)
  draw.line(P(480, 78.5), P(right, slab-y), stroke: line-stroke)
  // 檐口底板横线
  draw.line(P(left, slab-y), P(right, slab-y), stroke: line-stroke)
}

// ---------------------------------------------------------------------
// 基础图形：立柱柱身（矩形轮廓 + 竖向凹槽线）
//   xc：柱轴 x；y0..y1：柱身高度；half-w：柱身半宽
// ─────────────────────────────────────────────────────────────────────
// 原图每根柱身内有等距竖线（凹槽），数量随柱宽略有差异，这里统一画 5 条内线。
#let shaft(xc, y0, y1, half-w) = {
  // 左右两条外轮廓线
  draw.line(P(xc - half-w, y0), P(xc - half-w, y1), stroke: line-stroke)
  draw.line(P(xc + half-w, y0), P(xc + half-w, y1), stroke: line-stroke)
  // 内部 5 条凹槽竖线（细一些，均匀分布在柱身内）
  let n = 5
  let gap = 7 // 槽距（px）
  for i in range(n) {
    let x = xc - (n - 1) / 2 * gap + i * gap
    draw.line(P(x, y0 + 4), P(x, y1), stroke: stroke(paint: c-line, thickness: 0.8pt))
  }
}

// 立柱上截：梯形柱头（上宽 45 px、下宽 40 px）+ 柱身
#let upper-column(xc) = {
  let cap-half-top = 22.5 // 柱头顶半宽（原图 42..87）
  let cap-half-bot = 20   // 柱头底半宽（原图 45..84）
  draw.line(
    P(xc - cap-half-top, cap-y0),
    P(xc + cap-half-top, cap-y0),
    P(xc + cap-half-bot, cap-y1),
    P(xc - cap-half-bot, cap-y1),
    close: true,
    stroke: line-stroke,
  )
  shaft(xc, cap-y1, shaft-top-y, cap-half-bot)
}

// 立柱下截：与柱身同宽的竖向凹槽段（顶端与上截断开，底端接基座）
#let lower-column(xc) = {
  shaft(xc, low-y0, low-y1, 24)
  // 底端封口横线（柱脚）
  draw.line(P(xc - 24, low-y1), P(xc + 24, low-y1), stroke: line-stroke)
}

// 多行文字块：逐行居中/左对齐绘制
#let text-lines(x, ys, aligns, size, lines) = {
  for (i, body) in lines.enumerate() {
    draw.content(P(x, ys.at(i)), text(size: size, fill: c-ink, body), anchor: aligns.at(i))
  }
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布边界为原图范围 (0,0)~(524,434)，避免自动裁切导致坐标漂移
  draw.rect(P(0, 0), P(524, 434), fill: c-white, stroke: none)

  // --- 1. 山花（屋顶）---
  pediment()

  // --- 2. 项目标题（山花内部居中）---
  draw.content(P(cx, 67.5), title-text[SFB/TR 63], anchor: "center")

  // --- 3. 横梁：研究主题框（圆角矩形 + 左对齐两行文字）---
  round-rect(beam-x0, beam-y0, beam-x1, beam-y1, beam-r)
  // 文字左对齐，起点 x=102；两行中心高度 130 / 161
  draw.content(P(102, 130), body-text[高效的化学工艺], anchor: "west")
  draw.content(P(102, 161), body-text[在液体多相系统中], anchor: "west")

  // --- 4. 三根立柱：上截（柱头+柱身）与下截（文字下方柱身）---
  for xc in col-xs {
    upper-column(xc)
    lower-column(xc)
  }

  // --- 5. 三个研究领域名称（位于立柱中部的留白区）---
  // 左侧：高级 / 阶段 / 系统（原图三行并非同一轴线：阶段右移，逐行按原图中心 x 定位）
  draw.content(P(36, 243), label-text[高级], anchor: "center")
  draw.content(P(55, 268), label-text[阶段], anchor: "center")
  draw.content(P(44, 292), label-text[系统], anchor: "center")
  // 中间：……的催化作用 / 生物基 / 原材料（原图后两行明显偏左，逐行按原图中心 x 定位）
  draw.content(P(258, 243), label-text[……的催化作用], anchor: "center")
  draw.content(P(233, 268), label-text[生物基], anchor: "center")
  draw.content(P(213, 292), label-text[原材料], anchor: "center")
  // 右侧：高效过 / 过程 / 发育（原图逐行中心 x≈429 / 422 / 396）
  draw.content(P(429, 243), label-text[高效过], anchor: "center")
  draw.content(P(422, 268), label-text[过程], anchor: "center")
  draw.content(P(396, 292), label-text[发育], anchor: "center")

  // --- 6. 基座：化学物理基础与工艺系统技术（圆角矩形 + 左对齐两行文字）---
  round-rect(base-x0, base-y0, base-x1, base-y1, base-r)
  draw.content(P(90, 374), body-text[化学物理基础，], anchor: "west")
  draw.content(P(90, 401), body-text[工艺和系统技术], anchor: "west")
})
