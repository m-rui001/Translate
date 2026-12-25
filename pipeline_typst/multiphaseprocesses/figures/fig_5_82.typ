// =====================================================================
// 图 5.82 —— 反应-分离循环过程的动态响应曲线（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_82.png（899×749 px）
//
// 上图：循环物流流量 Recycle^Rec（g/h）随操作时间（h）的变化，
//       三条曲线：Oil（黄）、Mix（灰）、Water（蓝）；
// 下图：温度（°C）随操作时间的变化：Settler（黑实线）、Reactor（红虚线）；
// 两幅图中均以竖直虚线标出两个时刻：
//       "开始回收"（t ≈ 1.9 h）与 "开始连续运行"（t ≈ 14.0 h）。
// 数据从原图逐段量取，用折线（阶跃 + 水平段）还原。
// 所有坐标均为原图像素值（左上原点，y 向下），由 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图比例 899 : 749，宽 15 cm
#let u = 15 / 899
#set page(width: 15cm, height: 749 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 配色（取自原图）
#let c-ink = rgb("#111111")
#let c-oil = rgb("#FDBD29") // Oil 黄
#let c-mix = rgb("#A0A0A0") // Mix 灰
#let c-wat = rgb("#0EAEE5") // Water 蓝
#let c-red = rgb("#ED1C24") // Reactor 红
#let frame-stroke = stroke(paint: c-ink, thickness: 1pt)
#let curve-stroke(col) = stroke(paint: col, thickness: 1.5pt, join: "round", cap: "round")
#let dash-v = stroke(paint: c-ink, thickness: 1.1pt, dash: (5pt, 3pt))
#let dash-red = stroke(paint: c-red, thickness: 1.5pt, dash: (6pt, 3pt))
#let grid-stroke = stroke(paint: rgb("#C5C7CA"), thickness: 0.9pt)

// 坐标换算：时间（h）→ 像素 x；上图流量（g/h）→ 像素 y；下图温度（°C）→ 像素 y
#let X(t) = 111 + t / 70 * 760
#let Y1(v) = 281 - v / 400 * 260
#let Y2(v) = 663 - (v - 65) / 45 * 260

// 由 (t, v) 断点列表绘制折线
#let curve(pts, y-of, st) = {
  let ps = pts.map(p => P(X(p.at(0)), y-of(p.at(1))))
  draw.line(..ps, stroke: st)
}

// 文字辅助
#let txt(x, y, body, size: 9pt, anchor: "center", rot: 0deg) = {
  let t = box(text(size: size, fill: c-ink, body))
  if rot == 0deg {
    draw.content(P(x, y), t, anchor: anchor)
  } else {
    draw.content(P(x, y), rotate(rot, origin: center, reflow: true, t), anchor: "center")
  }
}

// 刻度标签
#let tick-label(x, y, body, anchor: "center") = txt(x, y, body, size: 9pt, anchor: anchor)

// 图例框：圆角框 + 若干（颜色, 线型, 标签）项
#let legend(x0, y0, x1, y1, items) = {
  draw.rect(
    P(x0, y0),
    P(x1, y1),
    radius: 8 * u * 1cm,
    fill: white,
    stroke: frame-stroke,
  )
  for (sx0, sx1, col, body, dashed) in items {
    let yy = (y0 + y1) / 2
    draw.line(
      P(sx0, yy),
      P(sx1, yy),
      stroke: if dashed { stroke(paint: col, thickness: 1.6pt, dash: (6pt, 3pt)) } else { stroke(paint: col, thickness: 1.4pt, cap: "round") },
    )
    draw.content(P(sx1 + 10, yy), text(size: 10pt, fill: c-ink, body), anchor: "west")
  }
}

// @@ 主体 @@
#canvas({
  // 白色底，固定画布边界
  draw.rect((0pt, 0pt), (15cm, -749 * u * 1cm), fill: white, stroke: none)

  // ===================================================================
  // 一、上图：Recycle^Rec / g / h  vs  Operation Time / h
  //     绘图区：x 111..871（0..70 h），y 21..281（0..400 g/h）
  // ===================================================================
  {
    // 外框
    draw.rect(P(111, 21), P(871, 281), stroke: frame-stroke, fill: none)
    // y 轴刻度（0, 100, 200, 300, 400）
    for i in range(5) {
      let v = i * 100
      let y = Y1(v)
      draw.line(P(104, y), P(111, y), stroke: frame-stroke)
      // 原图上面板纵轴刻度数字为竖排（自下而上），与下面板不同
      txt(86, y, str(v), size: 9pt, rot: -90deg)
    }
    // x 轴刻度（0..70，步长 10）
    for i in range(8) {
      let t = i * 10
      let x = X(t)
      draw.line(P(x, 281), P(x, 288), stroke: frame-stroke)
      tick-label(x, 299, str(t))
    }
    // 轴标题
    txt(30, 151, $upright("循环")^"Rec" \/ "g" \/ "h"$, size: 10pt, rot: -90deg)
    txt(491, 336, [运行时间/h], size: 10.5pt)

    // 浅灰网格线（原图内部网格）
    for i in range(1, 7) {
      let x = X(i * 10)
      draw.line(P(x, 21), P(x, 281), stroke: grid-stroke)
    }
    for v in (100, 200, 300) {
      let y = Y1(v)
      draw.line(P(111, y), P(871, y), stroke: grid-stroke)
    }
    // 两个时刻的竖直虚线
    draw.line(P(132, 21), P(132, 281), stroke: dash-v)
    draw.line(P(263, 21), P(263, 281), stroke: dash-v)
    // 标注文字
    txt(157, 103, [启动])
    txt(157, 126, [循环])
    txt(325, 103, [开始连续运行])
    txt(322, 126, [操作])

    // --- 曲线：Mix（灰，最上方） ---
    // 原图 Mix 在 t≈0.7 先冲到 325 的窄脉冲，随后回落至 260 保持到 t≈2.0，
    // 再于 2.0/3.0 两级台阶升至 315/335，之后缓慢升至 ~342 平台
    let mix-pts = (
      (0.6, 0), (0.6, 325), (0.8, 325), (0.8, 260), (1.95, 260), (1.95, 315),
      (2.95, 315), (2.95, 335), (4.0, 337), (5.5, 342), (8.0, 345), (12.0, 345),
      (13.8, 340), (14.0, 336), (20, 336), (55, 339), (62, 341), (64, 342), (70, 342),
    )
    curve(mix-pts, Y1, curve-stroke(c-mix))
    // --- 曲线：Water（蓝） ---
    let wat-pts = (
      (0.9, 0), (0.9, 155), (1.7, 156), (1.9, 159), (2.1, 184), (2.8, 184),
      (2.9, 181), (3.2, 178), (4.5, 178), (6, 180), (9, 183), (11, 185),
      (13.5, 186), (14.0, 183), (14.3, 182), (40, 181), (70, 179),
    )
    curve(wat-pts, Y1, curve-stroke(c-wat))
    // --- 曲线：Oil（黄） ---
    let oil-pts = (
      (1.1, 0), (1.1, 176), (1.7, 176), (1.9, 192), (2.1, 204), (2.8, 204),
      (3.0, 198), (3.2, 193), (6.0, 190), (7.0, 187), (12.5, 188),
      (13.2, 192), (14.0, 168), (14.2, 158), (16, 159), (20, 162), (70, 161),
    )
    curve(oil-pts, Y1, curve-stroke(c-oil))

    // 图例
    legend(262, 225, 716, 265, (
      (268, 349, c-oil, [油相], false),
      (406, 487, c-mix, [混合相], false),
      (554, 635, c-wat, [水], false),
    ))
  }

  // ===================================================================
  // 二、下图：Temperature / °C  vs  Operation Time / h
  //     绘图区：x 111..871（0..70 h），y 403..663（110..65 °C）
  // ===================================================================
  {
    draw.rect(P(111, 403), P(871, 663), stroke: frame-stroke, fill: none)
    // y 轴刻度（65, 80, 95, 110）
    for (v, y) in ((65, 663), (80, 576.3), (95, 489.7), (110, 403)) {
      draw.line(P(104, y), P(111, y), stroke: frame-stroke)
      tick-label(99, y, str(v), anchor: "east")
    }
    // x 轴刻度
    for i in range(8) {
      let t = i * 10
      let x = X(t)
      draw.line(P(x, 663), P(x, 670), stroke: frame-stroke)
      tick-label(x, 681, str(t))
    }
    txt(30, 533, [温度 / °C], size: 10pt, rot: -90deg)
    txt(491, 718, [运行时间/h], size: 10.5pt)

    // 浅灰网格线（原图内部网格）
    for i in range(1, 7) {
      let x = X(i * 10)
      draw.line(P(x, 403), P(x, 663), stroke: grid-stroke)
    }
    for v in (80, 95) {
      let y = Y2(v)
      draw.line(P(111, y), P(871, y), stroke: grid-stroke)
    }
    // 两个时刻的竖直虚线
    draw.line(P(133, 403), P(133, 663), stroke: dash-v)
    draw.line(P(264, 403), P(264, 663), stroke: dash-v)
    txt(157, 538, [启动])
    txt(157, 561, [循环])
    txt(325, 538, [开始连续运行])
    txt(322, 561, [操作])

    // --- Settler（黑实线）：阶跃式降温，最终稳定在 72.4 °C ---
    let set-pts = (
      (0, 78.24), (1.2, 78.24), (1.2, 77.2), (2.1, 77.2), (2.1, 76.16),
      (3.0, 75.99), (3.5, 75.73), (4.1, 75.12), (4.6, 74.61), (6.4, 74.61),
      (6.5, 72.96), (7.3, 72.7), (8.2, 72.44), (70, 72.44),
    )
    curve(set-pts, Y2, curve-stroke(c-ink))

    // --- Reactor（红虚线）：恒定 95 °C，在 Start Recycle 处有微小下凹 ---
    let rea-pts = (
      (0, 95), (1.2, 95), (1.2, 94.6), (2.2, 94.6), (2.2, 95), (70, 95),
    )
    curve(rea-pts, Y2, dash-red)

    // 图例
    legend(311, 419, 673, 459, (
      (318, 399, c-ink, [沉降器], false),
      (476, 557, c-red, [反应器], true),
    ))
  }
})
