// =====================================================================
// 图 5.44 —— 连续/间歇反应-分离工艺流程与催化剂产率对比（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_44.png（1039×1173 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算到画布；
//   * 上半部分：进料（CO/H2、溶剂A、化学试剂、溶剂B 产品）→ 反应器
//     （CSTR / SBR+CSTR / PFR+CSTR 三层叠放）→ 倾析器 → 蜻蜓点水小罐 →
//     精馏柱（顶、底换热器）→ 产物；顶部为反应物/副产物回收线，
//     底部为催化剂循环线；
//   * 下半部分：S_nC13a 对 X_nC12en 产率曲线（CSTR、案例3.2、案例3.4）
//     及三个最优点，图中叠加四种反应器组合的小示意图与虚线指示。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 1039×1173，宽 18 cm
#let u = 18 / 1039
#set page(width: 18cm, height: 1173 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, fill: black, lang: "zh", region: "cn", cjk-latin-spacing: none)

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-yellow = rgb("#F5B324") // CSTR 曲线与最优点
#let c-green  = rgb("#8CC63F") // 案例 3.2 / PFR+CSTR 最优点
#let c-cyan   = rgb("#0EAEE5") // 案例 3.4 / SBR+CSTR 最优点
#let c-g1     = rgb("#BBBDC0") // 反应器叠层（前）
#let c-g2     = rgb("#939597") // 反应器叠层（中）
#let c-g3     = rgb("#6D6E70") // 反应器叠层（后）
#let c-ink    = rgb("#222222")
#let c-line   = rgb("#555555")
#let c-grid   = rgb("#C8C8C8")

#let lw  = stroke(paint: c-line, thickness: 1.0pt)
#let lw2 = stroke(paint: c-line, thickness: 1.3pt)
#let dash = stroke(paint: c-ink, thickness: 1.1pt, dash: (8pt, 5pt))

// ---------------------------------------------------------------------
// 基础符号工具
// ---------------------------------------------------------------------

// 开放式箭头（与图 5.34 同一写法）：从 (x0,y0) 指向 (x1,y1)
#let oarrow(x0, y0, x1, y1, len: 12, half: 6, st: lw) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let d = calc.sqrt(dx * dx + dy * dy)
  if d == 0 { return }
  let ux = dx / d
  let uy = dy / d
  draw.line(P(x0, y0), P(x1, y1), stroke: st)
  let bx = x1 - len * ux
  let by = y1 - len * uy
  draw.line(P(bx - half * uy, by + half * ux), P(x1, y1), P(bx + half * uy, by - half * ux), stroke: st)
}

// 换热器/再沸器圆符号：圆内折线 “Σ”
#let hx(cx, cy, r: 12) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: lw)
  draw.line(P(cx - 5, cy - 6), P(cx + 5, cy - 6), P(cx, cy), P(cx + 5, cy + 6), P(cx - 5, cy + 6), stroke: lw)
}

// 输送泵圆符号：圆内 “>” 形（指向右）
#let pump(cx, cy, r: 12.5) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: lw)
  draw.line(P(cx - 7, cy - 6), P(cx + 5, cy), P(cx - 7, cy + 6), close: true, fill: none, stroke: lw)
}

// 倒三角形液位/出料符号（小三角 + 竖线），仅用于局部细节可省略

// ---------------------------------------------------------------------
// 顶部：反应器（立式搅拌釜）工具
// body-x：釜体中心 x；y0：釜顶 y；y1：釜底 y
// ---------------------------------------------------------------------
#let vessel(cx, y0, y1, rx: 43, ry: 28) = {
  // 顶部椭圆拱
  draw.arc(P(cx + rx, y0), start: 0deg, stop: 180deg, radius: (rx * u, ry * u), fill: white, stroke: lw)
  // 两侧直壁
  draw.line(P(cx - rx, y0), P(cx - rx, y1), stroke: lw)
  draw.line(P(cx + rx, y0), P(cx + rx, y1), stroke: lw)
  // 底部半圆
  draw.arc(P(cx - rx, y1), start: 180deg, stop: 360deg, radius: (rx * u, rx * u), fill: white, stroke: lw)
  // 液面横线
  draw.line(P(cx - rx + 2, y0 + 50), P(cx + rx - 2, y0 + 50), stroke: lw)
}

#canvas({
  // 白色画布底板：固定边界
  draw.rect(P(0, 0), P(1039, 1173), fill: white, stroke: none)

  // ===================================================================
  // 第一部分：工艺流程图
  // ===================================================================

  // -------------------------------------------------------------------
  // 1. 反应器三层叠放（CSTR / SBR+CSTR / PFR+CSTR）
  // -------------------------------------------------------------------
  // 后层（PFR+CSTR，深灰）
  draw.rect(P(332, 86), P(504, 417), radius: 10 * u, fill: c-g3, stroke: none)
  // 中层（SBR+CSTR，中灰）
  draw.rect(P(316, 72), P(489, 397), radius: 10 * u, fill: c-g2, stroke: none)
  // 前层（CSTR，浅灰）
  draw.rect(P(300, 58), P(478, 375), radius: 10 * u, fill: c-g1, stroke: none)

  // 前层中的搅拌釜
  vessel(398, 190, 290, rx: 55, ry: 36)
  // 夹套（U 形）：两侧竖线 + 底部浅弧
  draw.line(P(336, 245), P(336, 300), stroke: lw)
  draw.line(P(460, 245), P(460, 300), stroke: lw)
  draw.arc(P(336, 300), start: 180deg, stop: 360deg, radius: (62 * u, 28 * u), stroke: lw)
  // 搅拌轴与桨
  draw.line(P(398, 120), P(398, 300), stroke: lw)
  // 电机：小矩形 + 两条横线
  draw.rect(P(384, 76), P(412, 122), radius: 4 * u, fill: white, stroke: lw)
  draw.line(P(376, 86), P(420, 86), stroke: lw)
  draw.line(P(376, 112), P(420, 112), stroke: lw)
  // 桨叶（两个小椭圆）
  draw.circle(P(386, 292), radius: (9 * u, 5 * u), fill: white, stroke: lw)
  draw.circle(P(410, 292), radius: (9 * u, 5 * u), fill: white, stroke: lw)
  // 釜底排料小圆（内部，带折线）
  draw.circle(P(364, 322), radius: 10 * u, fill: white, stroke: lw)
  draw.line(P(360, 317), P(366, 322), P(360, 327), stroke: lw)
  // 釜内斜管（右侧出口）
  draw.line(P(452, 225), P(478, 225), stroke: lw)

  // 三层名称
  draw.content(P(400, 361), text(size: 10pt)[CSTR], anchor: "center")
  draw.content(P(400, 386), text(size: 10pt)[SBR + CSTR], anchor: "center")
  draw.content(P(400, 407), text(size: 10pt)[PFR + CSTR], anchor: "center")

  // -------------------------------------------------------------------
  // 2. 左侧进料：箭头形标签框 + 泵/阀 + 汇合管
  // -------------------------------------------------------------------
  // 箭头标签框：右端尖头，左端燕尾凹口
  let feed(x0, x1, yt, yb, ym, txt, two: false) = {
    draw.line(
      P(x0, yt), P(x1 - 12, yt), P(x1, ym), P(x1 - 12, yb),
      P(x0, yb), P(x0 + 13, ym), close: true,
      fill: white, stroke: lw,
    )
    draw.content(P((x0 + x1) / 2, ym), text(size: 12pt, txt), anchor: "center")
  }
  feed(14, 132, 137, 168, 152, [CO/H#sub[2]])
  feed(14, 132, 176, 205, 190, [溶剂A])
  feed(14, 132, 211, 239, 225, [化学试剂])
  draw.line(P(14, 246), P(120, 246), P(132, 264), P(120, 283), P(14, 283), P(27, 264), close: true, fill: white, stroke: lw)
  draw.content(P(72, 256), text(size: 12pt)[溶剂B], anchor: "center")
  draw.content(P(72, 276), text(size: 12pt)[产品], anchor: "center")

  // CO/H2 管线：截止阀 + 直接进入反应器
  oarrow(132, 152, 140, 152, len: 6, half: 4)
  // 阀门（两个对顶小三角 + 上方执行机构小方块）
  draw.line(P(142, 146), P(142, 158), P(153, 152), close: true, fill: white, stroke: lw)
  draw.line(P(164, 146), P(164, 158), P(153, 152), close: true, fill: white, stroke: lw)
  draw.rect(P(150, 138), P(157, 145), fill: white, stroke: lw)
  draw.line(P(164, 152), P(340, 152), stroke: lw)
  oarrow(328, 152, 342, 152, len: 9, half: 5)

  // 其余三股进料：各经一台泵，再汇入总管
  for (y, cy) in ((190, 188), (225, 223), (264, 257)) {
    oarrow(132, y, 150, cy, len: 7, half: 4)
    // 泵（圆 + 右指三角）
    draw.circle(P(163, cy), radius: 13 * u, fill: white, stroke: lw)
    draw.line(P(157, cy - 8), P(169, cy), P(157, cy + 8), close: true, fill: none, stroke: lw)
  }
  // 汇合总管：三条管线折向 x=250 的竖直总管，再进入反应器
  draw.line(P(176, 188), P(230, 188), P(230, 212), P(250, 212), stroke: lw)
  draw.line(P(176, 223), P(250, 223), stroke: lw)
  draw.line(P(176, 257), P(230, 257), P(230, 238), P(250, 238), stroke: lw)
  draw.line(P(250, 150), P(250, 260), stroke: lw)
  draw.line(P(250, 225), P(300, 225), stroke: lw)
  oarrow(288, 225, 302, 225, len: 9, half: 5)
  // 总管上的小 V 形标记（原图的汇合点符号）
  draw.line(P(242, 208), P(250, 216), P(258, 208), stroke: lw)
  draw.line(P(242, 242), P(250, 234), P(258, 242), stroke: lw)
  draw.line(P(269, 218), P(277, 225), P(269, 232), stroke: lw)

  // -------------------------------------------------------------------
  // 3. 顶部回收线（反应物/副产物回收）
  // -------------------------------------------------------------------
  draw.line(P(398, 58), P(398, 36), P(635, 36), stroke: lw)
  pump(648, 36, r: 12)
  draw.line(P(661, 36), P(990, 36), stroke: lw)
  draw.content(P(790, 22), text(size: 12pt)[反应物/副产物回收], anchor: "center")
  // 回收线接至精馏柱顶部换热器
  draw.line(P(990, 36), P(990, 127), stroke: lw)

  // -------------------------------------------------------------------
  // 4. 底部催化剂循环线
  // -------------------------------------------------------------------
  draw.line(P(364, 332), P(364, 440), P(398, 440), stroke: lw)
  draw.line(P(398, 332), P(398, 428), stroke: lw)
  pump(410, 440, r: 12)
  draw.line(P(423, 440), P(606, 440), P(606, 392), stroke: lw)
  draw.content(P(502, 458), text(size: 12pt)[催化剂循环], anchor: "center")
  // 循环线回到反应器左侧管（原图为一条回路）
  draw.line(P(264, 440), P(258, 440), P(258, 290), stroke: lw)
  draw.line(P(258, 440), P(398, 440), stroke: lw)

  // -------------------------------------------------------------------
  // 5. 倾析器（三级分层）
  // -------------------------------------------------------------------
  draw.rect(P(580, 212), P(700, 305), fill: white, stroke: lw)
  // 内部三层界面与斜线填充（示意）
  for y in (232, 262) {
    draw.line(P(582, y), P(698, y), stroke: lw)
  }
  // 每层内的短斜线（表示液相）
  for (y, n) in ((228, 9), (255, 10), (288, 9)) {
    for i in range(0, n) {
      let x = 592 + i * 11
      draw.line(P(x, y), P(x + 8, y + 3), stroke: stroke(paint: c-line, thickness: 0.7pt))
    }
  }
  // 倾析器入口（自反应器侧引出）
  draw.line(P(478, 188), P(580, 188), P(580, 230), stroke: lw)
  // 倾析器左侧小换热/循环符号
  draw.circle(P(548, 280), radius: 11 * u, fill: white, stroke: lw)
  draw.line(P(543, 280), P(553, 280), stroke: lw)
  draw.line(P(548, 275), P(548, 285), stroke: lw)
  draw.line(P(559, 280), P(580, 280), stroke: lw)
  draw.content(P(648, 318), text(size: 11.5pt)[倾析器], anchor: "center")

  // 倾析器出口 → 蜻蜓点水小罐
  draw.line(P(700, 255), P(734, 255), stroke: lw)
  oarrow(722, 255, 736, 255, len: 8, half: 4)

  // -------------------------------------------------------------------
  // 6. 蜻蜓点水小罐、泵与精馏柱
  // -------------------------------------------------------------------
  // 小罐：竖直圆角胶囊
  draw.rect(P(734, 227), P(761, 283), radius: 13 * u, fill: white, stroke: lw)
  oarrow(748, 227, 748, 202, len: 9, half: 5)
  draw.content(P(748, 297), text(size: 11.5pt)[蜻蜓点水], anchor: "center")
  // 出料 → 泵 → 柱
  draw.line(P(761, 254), P(781, 254), stroke: lw)
  pump(794, 254, r: 12.5)
  draw.line(P(807, 254), P(834, 254), stroke: lw)
  oarrow(823, 254, 835, 254, len: 8, half: 4)

  // 精馏柱：x 834~908，y 141~367（上下封头，中部填料段带 X 交叉线）
  draw.arc(P(908, 165), start: 0deg, stop: 180deg, radius: (37 * u, 24 * u), fill: white, stroke: lw)
  draw.line(P(834, 165), P(834, 343), stroke: lw)
  draw.line(P(908, 165), P(908, 343), stroke: lw)
  draw.arc(P(834, 343), start: 180deg, stop: 360deg, radius: (37 * u, 24 * u), fill: white, stroke: lw)
  // 填料段界面
  draw.line(P(834, 200), P(908, 200), stroke: lw)
  draw.line(P(834, 312), P(908, 312), stroke: lw)
  // 交叉线
  draw.line(P(834, 200), P(908, 312), stroke: lw)
  draw.line(P(908, 200), P(834, 312), stroke: lw)
  draw.content(P(858, 122), text(size: 12pt)[柱], anchor: "center")

  // 柱顶管线 → 冷凝器（圆内 Σ）
  draw.line(P(871, 141), P(871, 127), P(934, 127), stroke: lw)
  hx(947, 127, r: 12)
  draw.line(P(959, 127), P(1000, 127), P(1000, 160), P(912, 160), stroke: lw)
  oarrow(922, 160, 908, 160, len: 8, half: 4)

  // 柱底再沸器
  hx(947, 340, r: 12)
  draw.line(P(935, 340), P(912, 340), stroke: lw)
  oarrow(923, 340, 908, 340, len: 8, half: 4)
  draw.line(P(959, 336), P(978, 336), stroke: lw)
  draw.line(P(959, 344), P(978, 344), stroke: lw)

  // 塔底产物管线与再沸器底部支管
  draw.line(P(871, 367), P(871, 378), P(1000, 378), stroke: lw)
  oarrow(990, 378, 1004, 378, len: 9, half: 5)
  draw.line(P(947, 378), P(947, 352), stroke: lw)
  oarrow(947, 366, 947, 352, len: 7, half: 4)
  draw.content(P(985, 406), text(size: 13pt)[产物], anchor: "center")

  // ===================================================================
  // 第二部分：产率曲线图
  // ===================================================================
  // 坐标映射：x 0.2~1.0 → 108~1022；y 0.4~1.0 → 1109~561
  let DX(v) = 108 + (v - 0.2) / 0.8 * (1022 - 108)
  let DY(v) = 1109 - (v - 0.4) / 0.6 * (1109 - 561)

  // 网格线（水平，0.5~0.9）与坐标框
  for v in (0.5, 0.6, 0.7, 0.8, 0.9) {
    draw.line(P(108, DY(v)), P(1022, DY(v)), stroke: stroke(paint: c-grid, thickness: 0.7pt))
  }
  draw.rect(P(108, 561), P(1022, 1109), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  // 刻度线（朝内）
  for v in (0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9) {
    draw.line(P(DX(v), 561), P(DX(v), 569), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.line(P(DX(v), 1109), P(DX(v), 1101), stroke: stroke(paint: c-ink, thickness: 1pt))
  }
  for v in (0.5, 0.6, 0.7, 0.8, 0.9, 1.0) {
    draw.line(P(108, DY(v)), P(117, DY(v)), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.line(P(1022, DY(v)), P(1013, DY(v)), stroke: stroke(paint: c-ink, thickness: 1pt))
  }
  // 刻度数字
  for (i, txt) in ("0.2", "0.3", "0.4", "0.5", "0.6", "0.7", "0.8", "0.9", "1").enumerate() {
    draw.content(P(DX(0.2 + i * 0.1), 1128), text(size: 11pt, txt), anchor: "center")
  }
  for (i, txt) in ("0.4", "0.5", "0.6", "0.7", "0.8", "0.9", "1").enumerate() {
    draw.content(P(94, DY(0.4 + i * 0.1)), text(size: 11pt, txt), anchor: "east")
  }
  // 轴名
  draw.content(P(60, 835), text(size: 12pt)[S#sub[nC13a]], anchor: "center", angle: 90deg)
  draw.content(P(565, 1158), text(size: 12pt)[X#sub[nC12en]], anchor: "center")

  // -------------------------------------------------------------------
  // 三条曲线（数据点取自原图像素，换算为数据坐标后按像素直接折线连接）
  // -------------------------------------------------------------------
  let X(v) = DX(v)
  let Y(v) = DY(v)
  // CSTR（黄）：自 (0.35,0.90) 平缓下降至 (0.79,0.50)
  draw.line(
    P(X(0.35), Y(0.899)), P(X(0.375), Y(0.898)), P(X(0.42), Y(0.889)), P(X(0.46), Y(0.875)),
    P(X(0.51), Y(0.848)), P(X(0.55), Y(0.821)), P(X(0.60), Y(0.778)), P(X(0.65), Y(0.711)),
    P(X(0.70), Y(0.643)), P(X(0.75), Y(0.556)), P(X(0.79), Y(0.502)),
    stroke: stroke(paint: c-yellow, thickness: 2.2pt),
  )
  // 案例 3.2（绿）
  draw.line(
    P(X(0.35), Y(0.899)), P(X(0.40), Y(0.904)), P(X(0.50), Y(0.905)), P(X(0.60), Y(0.903)),
    P(X(0.70), Y(0.900)), P(X(0.80), Y(0.899)), P(X(0.85), Y(0.902)), P(X(0.87), Y(0.907)),
    P(X(0.90), Y(0.922)), P(X(0.92), Y(0.936)), P(X(0.94), Y(0.950)), P(X(0.96), Y(0.972)),
    P(X(0.975), Y(0.992)), P(X(0.985), Y(0.997)), P(X(0.99), Y(0.965)), P(X(0.995), Y(0.873)),
    P(X(0.997), Y(0.62)), P(X(0.998), Y(0.52)),
    stroke: stroke(paint: c-green, thickness: 2.2pt),
  )
  // 案例 3.4（青）
  draw.line(
    P(X(0.2), Y(0.878)), P(X(0.25), Y(0.889)), P(X(0.30), Y(0.896)), P(X(0.35), Y(0.900)),
    P(X(0.40), Y(0.903)), P(X(0.50), Y(0.908)), P(X(0.60), Y(0.909)), P(X(0.70), Y(0.908)),
    P(X(0.80), Y(0.906)), P(X(0.85), Y(0.909)), P(X(0.88), Y(0.918)), P(X(0.90), Y(0.926)),
    P(X(0.92), Y(0.939)), P(X(0.94), Y(0.951)), P(X(0.96), Y(0.971)), P(X(0.975), Y(0.993)),
    P(X(0.985), Y(0.999)), P(X(0.995), Y(0.93)), P(X(1.0), Y(0.90)),
    stroke: stroke(paint: c-cyan, thickness: 2.2pt),
  )

  // -------------------------------------------------------------------
  // 最优点（菱形标记）
  // -------------------------------------------------------------------
  let diamond(cx, cy, col, r: 8) = draw.line(
    P(cx, cy - r), P(cx + r, cy), P(cx, cy + r), P(cx - r, cy),
    close: true, fill: col, stroke: none,
  )
  diamond(551, 828, c-yellow, r: 8) // 最优 CSTR 工艺
  diamond(1012, 587, c-green, r: 8) // 最优 PFR+CSTR 工艺
  diamond(1003, 607, c-cyan, r: 8) // 最优 SBR+CSTR 工艺

  // -------------------------------------------------------------------
  // 图例（左下角）
  // -------------------------------------------------------------------
  let lx0 = 123
  let lx1 = 156
  let tx = 163
  // 行距按原图约 28 px（5.5 行位），避免文字互相压住
  let ly = (852, 881, 910, 939, 968, 997)
  draw.line(P(lx0, ly.at(0)), P(lx1, ly.at(0)), stroke: stroke(paint: c-yellow, thickness: 2.2pt))
  draw.content(P(tx, ly.at(0)), text(size: 9.5pt)[CSTR], anchor: "west")
  draw.line(P(lx0, ly.at(1)), P(lx1, ly.at(1)), stroke: stroke(paint: c-green, thickness: 2.2pt))
  draw.content(P(tx, ly.at(1)), text(size: 9.5pt)[案例3.2], anchor: "west")
  draw.line(P(lx0, ly.at(2)), P(lx1, ly.at(2)), stroke: stroke(paint: c-cyan, thickness: 2.2pt))
  draw.content(P(tx, ly.at(2)), text(size: 9.5pt)[案例3.4], anchor: "west")
  diamond(138, ly.at(3), c-yellow, r: 8)
  draw.content(P(tx, ly.at(3)), text(size: 9.5pt)[最优CSTR工艺], anchor: "west")
  diamond(138, ly.at(4), c-green, r: 8)
  draw.content(P(tx, ly.at(4)), text(size: 9.5pt)[最优PFR+CSTR工艺], anchor: "west")
  diamond(138, ly.at(5), c-cyan, r: 8)
  draw.content(P(tx, ly.at(5)), text(size: 9.5pt)[最优SBR+CSTR工艺], anchor: "west")

  // -------------------------------------------------------------------
  // 图内四个反应器组合小示意图（线稿，简化绘制）
  // -------------------------------------------------------------------
  // 小反应釜通用画法（cx 中心，yt 釜顶，yb 釜底，半宽 rx）
  let mini-vessel(cx, yt, yb, rx: 24, motor: true) = {
    let ry = rx * 0.5
    draw.arc(P(cx + rx, yt + ry), start: 0deg, stop: 180deg, radius: (rx * u, ry * u), fill: white, stroke: lw)
    draw.line(P(cx - rx, yt + ry), P(cx - rx, yb), stroke: lw)
    draw.line(P(cx + rx, yt + ry), P(cx + rx, yb), stroke: lw)
    draw.arc(P(cx - rx, yb), start: 180deg, stop: 360deg, radius: (rx * u, rx * u), fill: white, stroke: lw)
    // 液面线
    draw.line(P(cx - rx + 2, yt + 24), P(cx + rx - 2, yt + 24), stroke: lw)
    // 夹套
    draw.line(P(cx - rx - 5, yb - 26), P(cx - rx - 5, yb + 3), stroke: lw)
    draw.line(P(cx + rx + 5, yb - 26), P(cx + rx + 5, yb + 3), stroke: lw)
    draw.line(P(cx - rx - 5, yb + 3), P(cx - rx, yb + 3), stroke: lw)
    draw.line(P(cx + rx + 5, yb + 3), P(cx + rx, yb + 3), stroke: lw)
    // 搅拌轴
    if motor {
      draw.line(P(cx, yt - 18), P(cx, yb + 8), stroke: lw)
      draw.rect(P(cx - 8, yt - 48), P(cx + 8, yt - 14), radius: 2 * u, fill: white, stroke: lw)
      draw.line(P(cx - 14, yt - 42), P(cx + 14, yt - 42), stroke: lw)
      draw.line(P(cx - 14, yt - 22), P(cx + 14, yt - 22), stroke: lw)
    }
    // 桨
    draw.line(P(cx - 10, yb - 2), P(cx + 10, yb - 2), stroke: lw)
    draw.line(P(cx - 8, yb - 8), P(cx + 8, yb + 4), stroke: lw)
  }

  // (1) 持续（单釜，位置按原图：x≈393..457，y≈773..850）
  mini-vessel(425, 775, 822, rx: 30)
  // 顶部进料与左侧回流折线
  draw.line(P(390, 745), P(390, 812), stroke: lw)
  oarrow(380, 812, 395, 812, len: 7, half: 4)
  draw.line(P(400, 748), P(400, 772), stroke: lw)
  oarrow(400, 748, 400, 774, len: 7, half: 4)
  // 底部小泵与出料
  draw.circle(P(363, 830), radius: 10 * u, fill: white, stroke: lw)
  draw.line(P(358, 826), P(365, 830), P(358, 834), stroke: lw)
  draw.line(P(373, 830), P(395, 830), stroke: lw)
  draw.line(P(455, 815), P(510, 815), stroke: lw)
  oarrow(500, 815, 514, 815, len: 8, half: 4)
  draw.content(P(395, 880), text(size: 11pt)[持续], anchor: "center")

  // (2) 分批-连续（小釜 + 大釜 + 小釜 + 大釜，x≈647..910，y≈705..795）
  mini-vessel(660, 732, 762, rx: 13, motor: false)
  mini-vessel(733, 705, 765, rx: 33)
  mini-vessel(803, 732, 762, rx: 13, motor: false)
  mini-vessel(878, 705, 765, rx: 33)
  // 顶部进料箭头
  draw.line(P(720, 690), P(720, 703), stroke: lw)
  oarrow(720, 690, 720, 704, len: 6, half: 3)
  draw.line(P(868, 690), P(868, 703), stroke: lw)
  oarrow(868, 690, 868, 704, len: 6, half: 3)
  // 串联连接
  draw.line(P(632, 745), P(646, 745), stroke: lw)
  oarrow(636, 745, 647, 745, len: 6, half: 3)
  oarrow(673, 745, 700, 745, len: 6, half: 3)
  oarrow(766, 745, 790, 745, len: 6, half: 3)
  oarrow(816, 745, 845, 745, len: 6, half: 3)
  oarrow(911, 745, 930, 745, len: 6, half: 3)
  // 大釜底部小泵
  for (pxp, pxe) in ((676, 700), (827, 845)) {
    draw.circle(P(pxp, 790), radius: 9 * u, fill: white, stroke: lw)
    draw.line(P(pxp - 4, 786), P(pxp + 2, 790), P(pxp - 4, 794), stroke: lw)
    draw.line(P(pxp + 9, 790), P(pxe, 790), stroke: lw)
    oarrow(pxe - 8, 790, pxe + 2, 790, len: 6, half: 3)
  }
  draw.content(P(790, 692), text(size: 11pt)[分批-连续], anchor: "center")

  // (3) 持续（盘管 + 单釜，原图 x≈782..990）
  // 盘管：竖直往复折线
  draw.line(
    P(782, 850), P(822, 862), P(782, 874), P(822, 886), P(782, 898), P(822, 910),
    P(782, 922), P(822, 934), P(782, 946), P(822, 958),
    stroke: lw,
  )
  draw.line(P(744, 838), P(782, 838), stroke: lw)
  draw.line(P(782, 838), P(782, 850), stroke: lw)
  // 盘管出口上升接入反应釜左侧
  draw.line(P(822, 850), P(890, 850), P(890, 895), stroke: lw)
  oarrow(890, 895, 920, 895, len: 7, half: 4)
  draw.line(P(822, 958), P(860, 958), stroke: lw)
  oarrow(850, 958, 862, 958, len: 7, half: 4)
  // 底部小泵
  draw.circle(P(880, 970), radius: 9 * u, fill: white, stroke: lw)
  draw.line(P(876, 966), P(882, 970), P(876, 974), stroke: lw)
  draw.line(P(889, 970), P(920, 970), stroke: lw)
  // 反应釜
  mini-vessel(955, 860, 918, rx: 34)
  draw.line(P(989, 900), P(1010, 900), stroke: lw)
  oarrow(1000, 900, 1014, 900, len: 8, half: 4)
  draw.content(P(860, 988), text(size: 11pt)[持续], anchor: "center")

  // -------------------------------------------------------------------
  // 虚线与反应器示意图、曲线之间的指向关系
  // -------------------------------------------------------------------
  // 黄点 ↔ 左侧持续单釜 / 分批-连续示意
  draw.line(P(551, 828), P(480, 800), stroke: dash)
  draw.line(P(551, 828), P(520, 745), stroke: dash)
  // 分批-连续 ↔ 曲线高位最优点
  draw.line(P(900, 712), P(969, 601), stroke: dash)
  draw.line(P(880, 700), P(1012, 587), stroke: dash)
  // 右端最优点 ↔ 右下持续反应器示意
  draw.line(P(1000, 800), P(970, 850), stroke: dash)
  draw.line(P(970, 850), P(930, 890), stroke: dash)
  draw.line(P(1017, 900), P(990, 920), stroke: dash)
})
