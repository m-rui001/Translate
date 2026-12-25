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

// 换热器/再沸器圆符号：圆内折线 “Σ”（原图三处圆符号——塔顶/塔底换热器、
// 倾析器左侧盘管、釜底加热盘管——均为同一 Σ 形符号，尺寸按半径缩放）
#let hx(cx, cy, r: 12) = {
  let s = r * 0.62   // Σ 半宽
  let h = r * 0.52   // Σ 半高
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: lw)
  draw.line(P(cx - s, cy - h), P(cx + s, cy - h), P(cx, cy), P(cx + s, cy + h), P(cx - s, cy + h), stroke: lw)
}

// 输送泵圆符号：圆内 “>” 形（指向右，三角形顶点贴近圆周）
#let pump(cx, cy, r: 14) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: lw)
  draw.line(P(cx - r * 0.55, cy - r * 0.62), P(cx + r * 0.66, cy), P(cx - r * 0.55, cy + r * 0.62),
    close: true, fill: none, stroke: lw)
}

// 倒三角形液位/出料符号（小三角 + 竖线），仅用于局部细节可省略

// ---------------------------------------------------------------------
// 顶部：反应器（立式搅拌釜）工具
// body-x：釜体中心 x；y0：釜顶 y；y1：釜底 y
// ---------------------------------------------------------------------
#let vessel(cx, y0, y1, rx: 52, ry: 32, rbot: 50) = {
  // 顶部椭圆拱（圆心 (cx+rx, y0)，自右端经顶部到左端）
  draw.arc(P(cx + rx, y0), start: 0deg, stop: 180deg, radius: (rx * u, ry * u), fill: none, stroke: lw)
  // 两侧直壁
  draw.line(P(cx - rx, y0), P(cx - rx, y1), stroke: lw)
  draw.line(P(cx + rx, y0), P(cx + rx, y1), stroke: lw)
  // 底部半椭圆（半径 rx × rbot）
  draw.arc(P(cx - rx, y1), start: 180deg, stop: 360deg, radius: (rx * u, rbot * u), fill: none, stroke: lw)
  // 液面横线（原图为长横线 + 下方短横线两道）
  draw.line(P(cx - rx + 2, 222), P(cx + rx - 2, 222), stroke: lw)
  draw.line(P(cx - 24, 226), P(cx + 31, 226), stroke: lw)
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

  // 前层中的搅拌釜（按原图量取：中心 x=394，直壁 y=195..285，顶拱 ry=32，底弧 rbot=50）
  vessel(394, 195, 285, rx: 52, ry: 32, rbot: 50)
  // 夹套（U 形）：两侧竖线 + 底部弧
  draw.line(P(335, 245), P(335, 300), stroke: lw)
  draw.line(P(453, 245), P(453, 300), stroke: lw)
  draw.arc(P(334, 300), start: 180deg, stop: 360deg, radius: (60 * u, 38 * u), stroke: lw)
  // 搅拌轴与桨
  draw.line(P(394, 116), P(394, 265), stroke: lw)
  // 电机：小矩形 + 两条横线
  draw.rect(P(380, 84), P(410, 116), radius: 3 * u, fill: white, stroke: lw)
  draw.line(P(372, 92), P(418, 92), stroke: lw)
  draw.line(P(372, 108), P(418, 108), stroke: lw)
  // 桨叶：原图为白色对顶双三角（领结形），非两个椭圆
  draw.line(P(376, 251), P(394, 265), P(376, 279), close: true, fill: white, stroke: lw)
  draw.line(P(412, 251), P(394, 265), P(412, 279), close: true, fill: white, stroke: lw)
  // 釜底加热盘管小圆（Σ 符号 + 两条竖管接回釜底）
  draw.line(P(341, 311), P(341, 282), stroke: lw)
  draw.line(P(353, 311), P(353, 282), stroke: lw)
  hx(347, 325, r: 14)

  // 三层名称
  draw.content(P(400, 361), text(size: 10pt)[CSTR], anchor: "center")
  draw.content(P(400, 386), text(size: 10pt)[SBR + CSTR], anchor: "center")
  draw.content(P(400, 407), text(size: 10pt)[PFR + CSTR], anchor: "center")

  // -------------------------------------------------------------------
  // 2. 左侧进料：箭头形标签框 + 泵/阀 + 汇合管
  // -------------------------------------------------------------------
  // 箭头标签框：右端尖头，左端燕尾凹口（原图字高约 20px ≈ 10pt）
  let feed(x0, x1, yt, yb, ym, txt) = {
    draw.line(
      P(x0, yt), P(x1 - 12, yt), P(x1, ym), P(x1 - 12, yb),
      P(x0, yb), P(x0 + 13, ym), close: true,
      fill: white, stroke: lw,
    )
    draw.content(P((x0 + x1) / 2, ym), text(size: 10pt, txt), anchor: "center")
  }
  feed(14, 132, 137, 168, 152, [CO/H#sub[2]])
  feed(14, 132, 176, 205, 190, [溶剂A])
  feed(14, 132, 211, 239, 225, [化学试剂])
  // 第四支：原图此箭头框明显加高（y≈246..284），上下容纳“溶剂B”“产品”两行
  feed(14, 132, 246, 284, 262, [溶剂B])
  draw.content(P(72, 275), text(size: 10pt)[产品], anchor: "center")

  // CO/H2 管线：截止阀 → 右行至反应器顶拱正上方 → 向下箭头进入釜顶
  oarrow(132, 152, 140, 152, len: 6, half: 4)
  // 阀门（两个对顶小三角 + 上方执行机构小方块）
  draw.line(P(142, 146), P(142, 158), P(153, 152), close: true, fill: white, stroke: lw)
  draw.line(P(164, 146), P(164, 158), P(153, 152), close: true, fill: white, stroke: lw)
  draw.rect(P(150, 138), P(157, 145), fill: white, stroke: lw)
  draw.line(P(164, 152), P(365, 152), P(365, 166), stroke: lw)
  oarrow(365, 155, 365, 170, len: 9, half: 5)

  // 其余三股进料：各经一台泵，再汇入总管
  for (y, cy) in ((190, 188), (225, 223), (264, 257)) {
    oarrow(132, y, 150, cy, len: 7, half: 4)
    // 泵（圆 + 右指三角）
    draw.circle(P(163, cy), radius: 13 * u, fill: white, stroke: lw)
    draw.line(P(157, cy - 8), P(169, cy), P(157, cy + 8), close: true, fill: none, stroke: lw)
  }
  // 汇合管：三股进料折向 x=250 的短竖管，汇合后进入反应器左侧
  draw.line(P(176, 188), P(230, 188), P(230, 212), P(250, 212), stroke: lw)
  draw.line(P(176, 223), P(250, 223), stroke: lw)
  draw.line(P(176, 257), P(230, 257), P(230, 238), P(250, 238), stroke: lw)
  draw.line(P(250, 212), P(250, 238), stroke: lw)
  draw.line(P(250, 225), P(338, 225), stroke: lw)
  oarrow(322, 225, 340, 225, len: 9, half: 5)
  // 汇合点 X 形标记（原图为两短斜线交叉），主线 x=290 处另有带竖线的 X 标记
  let xmark(cx, cy, s: 8) = {
    draw.line(P(cx - s, cy - s), P(cx + s, cy + s), stroke: lw)
    draw.line(P(cx - s, cy + s), P(cx + s, cy - s), stroke: lw)
  }
  xmark(250, 212)
  xmark(250, 238)
  xmark(290, 225)
  draw.line(P(290, 215), P(290, 235), stroke: lw)

  // -------------------------------------------------------------------
  // 3. 顶部回收线（反应物/副产物回收）与左侧长竖管
  // -------------------------------------------------------------------
  // 原图：顶部横管自 x=258 的竖管顶端起，经泵至 x=990，再向下接柱顶换热器
  draw.line(P(258, 36), P(635, 36), stroke: lw)
  pump(648, 36, r: 12)
  draw.line(P(662, 36), P(990, 36), stroke: lw)
  draw.content(P(790, 20), text(size: 11pt)[反应物/副产物回收], anchor: "center")
  // 回收线接至精馏柱顶部换热器
  draw.line(P(990, 36), P(990, 127), stroke: lw)
  // 左侧长竖管（x=258）：从顶部横管一直延伸到底部催化剂循环管，
  // 中途在 y=225 与进料汇合管相交（原图如此）
  draw.line(P(258, 36), P(258, 441), stroke: lw)

  // -------------------------------------------------------------------
  // 4. 底部催化剂循环线
  // -------------------------------------------------------------------
  // 釜底出口（x=394）向下接底部横管，经泵右行，再沿 x=605 竖管上接倾析器底部
  draw.line(P(394, 335), P(394, 441), stroke: lw)
  draw.line(P(258, 441), P(398, 441), stroke: lw)
  pump(410, 441, r: 12)
  draw.line(P(422, 441), P(605, 441), P(605, 300), stroke: lw)
  draw.content(P(502, 461), text(size: 11pt)[催化剂循环], anchor: "center")

  // -------------------------------------------------------------------
  // 5. 倾析器（三级分层）
  // -------------------------------------------------------------------
  draw.rect(P(580, 212), P(700, 305), fill: white, stroke: lw)
  // 原图内部由两条水平界面线（y≈241、267）分成三层：
  // 中层与下层各画三条居中的水平短线（上长下短，示意液相分层）
  for y in (241, 267) {
    draw.line(P(582, y), P(698, y), stroke: lw)
  }
  for (yc, lens) in ((245, (70, 50, 28)), (274, (70, 50, 28))) {
    for (j, len) in lens.enumerate() {
      let y = yc + j * 3
      draw.line(P(640 - len / 2, y), P(640 + len / 2, y), stroke: stroke(paint: c-line, thickness: 0.9pt))
    }
  }
  // 倾析器入口（自反应器上部右侧引出，水平右行至 x=605 后向下箭头入顶）
  draw.line(P(446, 182), P(605, 182), P(605, 206), stroke: lw)
  oarrow(605, 192, 605, 212, len: 9, half: 5)
  // 倾析器左侧盘管符号（Σ 圆 + 两条水平短管接入倾析器）
  hx(548, 278, r: 13)
  draw.line(P(561, 270), P(580, 270), stroke: lw)
  draw.line(P(561, 286), P(580, 286), stroke: lw)
  draw.content(P(643, 328), text(size: 11pt)[倾析器], anchor: "center")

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

  // 柱顶管线 → 冷凝器（圆内 Σ，圆右侧两根水平管接至 x=1000 竖管）
  draw.line(P(871, 141), P(871, 127), P(934, 127), stroke: lw)
  hx(947, 127, r: 12)
  draw.line(P(959, 119), P(1000, 119), P(1000, 160), P(912, 160), stroke: lw)
  draw.line(P(959, 135), P(1000, 135), stroke: lw)
  oarrow(922, 160, 908, 160, len: 8, half: 4)

  // 柱底再沸器（圆左侧两根水平管接入塔体，右侧两根短管）
  hx(947, 340, r: 12)
  draw.line(P(935, 332), P(912, 332), stroke: lw)
  draw.line(P(935, 348), P(912, 348), stroke: lw)
  oarrow(923, 340, 908, 340, len: 8, half: 4)
  draw.line(P(959, 332), P(978, 332), stroke: lw)
  draw.line(P(959, 348), P(978, 348), stroke: lw)

  // 塔底产物管线与再沸器底部支管
  draw.line(P(871, 367), P(871, 378), P(1000, 378), stroke: lw)
  oarrow(990, 378, 1004, 378, len: 9, half: 5)
  draw.line(P(947, 378), P(947, 352), stroke: lw)
  oarrow(947, 366, 947, 352, len: 7, half: 4)
  draw.content(P(985, 406), text(size: 11pt)[产物], anchor: "center")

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
  diamond(551, 828, c-yellow, r: 8) // 最优 CSTR 工艺（原图 (551,828)）
  // 原图右端两个最优菱形几乎重叠：绿菱形略偏左下、青菱形压在其右上
  diamond(1002, 610, c-green, r: 8) // 最优 PFR+CSTR 工艺
  diamond(1005, 605, c-cyan, r: 8) // 最优 SBR+CSTR 工艺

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
  // 小反应釜通用画法（原图线稿：浅碟形顶/底 + 两根短液面线 + U 形搅拌桨 +
  // U 形夹套 + 顶部电机；yt=顶拱起拱线 y，yb=直壁底端 y）
  let mini-vessel(cx, yt, yb, rx: 28, ry: 16, rbot: 16, liq: 0, mot: 0, jacket: true) = {
    // 顶拱、直壁、底封头
    draw.arc(P(cx + rx, yt), start: 0deg, stop: 180deg, radius: (rx * u, ry * u), fill: white, stroke: lw)
    draw.line(P(cx - rx, yt), P(cx - rx, yb), stroke: lw)
    draw.line(P(cx + rx, yt), P(cx + rx, yb), stroke: lw)
    draw.arc(P(cx - rx, yb), start: 180deg, stop: 360deg, radius: (rx * u, rbot * u), fill: white, stroke: lw)
    // 夹套（外圈 U 形）
    if jacket {
      draw.line(P(cx - rx - 6, liq - 2), P(cx - rx - 6, yb), stroke: lw)
      draw.line(P(cx + rx + 6, liq - 2), P(cx + rx + 6, yb), stroke: lw)
      draw.arc(P(cx - rx - 6, yb), start: 180deg, stop: 360deg, radius: ((rx + 6) * u, (rbot + 4) * u), stroke: lw)
    }
    // 两根短液面线
    draw.line(P(cx - rx * 0.55, liq), P(cx + rx * 0.55, liq), stroke: lw)
    draw.line(P(cx - rx * 0.4, liq + 4), P(cx + rx * 0.4, liq + 4), stroke: lw)
    // U 形搅拌桨（左右竖边 + 斜底）
    draw.line(
      P(cx - rx * 0.46, liq + 10), P(cx - rx * 0.46, yb - 2), P(cx, yb + 6),
      P(cx + rx * 0.46, yb - 2), P(cx + rx * 0.46, liq + 10), stroke: lw,
    )
    // 搅拌轴 + 电机（mot 为电机矩形顶边 y）
    draw.line(P(cx, mot + 22), P(cx, yb + 2), stroke: lw)
    draw.rect(P(cx - 8, mot), P(cx + 8, mot + 22), radius: 2 * u, fill: white, stroke: lw)
    draw.line(P(cx - 16, mot + 5), P(cx + 16, mot + 5), stroke: lw)
    draw.line(P(cx - 16, mot + 16), P(cx + 16, mot + 16), stroke: lw)
  }
  // 小胶囊罐（原图串联小罐：圆角胶囊 + 短液面线）
  let mini-capsule(x0, x1, y0, y1) = {
    let r = (x1 - x0) / 2
    draw.rect(P(x0, y0 + r), P(x1, y1 - r), fill: white, stroke: lw)
    draw.arc(P(x0 + r, y0 + r), start: 0deg, stop: 180deg, radius: (r * u, r * u), fill: white, stroke: lw)
    draw.arc(P(x0 + r, y1 - r), start: 180deg, stop: 360deg, radius: (r * u, r * u), fill: white, stroke: lw)
    // 盖住直壁与圆弧接缝
    draw.line(P(x0, y0 + r + 1.5), P(x0, y1 - r - 1.5), stroke: lw)
    draw.line(P(x1, y0 + r + 1.5), P(x1, y1 - r - 1.5), stroke: lw)
    draw.line(P(x0 + 3, (y0 + y1) / 2), P(x1 - 3, (y0 + y1) / 2), stroke: lw)
    draw.line(P(x0 + 3, (y0 + y1) / 2 + 4), P(x1 - 3, (y0 + y1) / 2 + 4), stroke: lw)
  }

  // (1) 持续：左侧单釜（原图 x≈390..455，y≈775..852）
  mini-vessel(422, 793, 835, rx: 32, ry: 18, rbot: 17, liq: 801, mot: 717)
  // 顶部回流折线：自 (397,745) 左折至 x=373 再下落，箭头向右入釜
  draw.line(P(397, 745), P(373, 745), P(373, 801), stroke: lw)
  oarrow(373, 807, 389, 807, len: 8, half: 4)
  // 釜顶向下进料箭头（x=397）
  draw.line(P(397, 758), P(397, 768), stroke: lw)
  oarrow(397, 760, 397, 777, len: 8, half: 4)
  // 釜底盘管：Σ 圆 + 两条水平短管
  hx(365, 838, r: 9)
  draw.line(P(374, 832), P(390, 832), stroke: lw)
  draw.line(P(374, 843), P(390, 843), stroke: lw)
  // 出料
  draw.line(P(454, 807), P(492, 807), stroke: lw)
  oarrow(478, 807, 494, 807, len: 9, half: 4)
  draw.content(P(390, 881), text(size: 8.5pt)[持续], anchor: "center")

  // (2) 分批-连续：胶囊 + 大釜 + 胶囊 + 大釜（x≈624..948，y≈660..797）
  mini-capsule(648, 668, 740, 778)
  mini-capsule(793, 813, 740, 778)
  mini-vessel(731, 735, 770, rx: 28, ry: 16, rbot: 27, liq: 751, mot: 660)
  mini-vessel(875, 735, 770, rx: 28, ry: 16, rbot: 27, liq: 751, mot: 660)
  // 第一个胶囊顶部折线接第一台大釜的向下进料箭头；第二台大釜仅一根向下箭头
  draw.line(P(658, 740), P(658, 698), P(707, 698), P(707, 716), stroke: lw)
  oarrow(707, 706, 707, 733, len: 10, half: 4)
  draw.line(P(858, 716), P(858, 724), stroke: lw)
  oarrow(858, 706, 858, 733, len: 10, half: 4)
  // 主流程线 y=757：实线/虚线交替（原图胶囊前后为虚线段）
  draw.line(P(624, 757), P(642, 757), stroke: lw)
  oarrow(632, 757, 648, 757, len: 8, half: 4)
  draw.line(P(668, 757), P(700, 757), stroke: dash)
  oarrow(692, 757, 704, 757, len: 7, half: 3, st: lw)
  draw.line(P(759, 757), P(786, 757), stroke: lw)
  oarrow(779, 757, 793, 757, len: 8, half: 4)
  draw.line(P(813, 757), P(844, 757), stroke: dash)
  oarrow(838, 757, 849, 757, len: 7, half: 3, st: lw)
  draw.line(P(903, 757), P(940, 757), stroke: lw)
  oarrow(932, 757, 948, 757, len: 9, half: 4)
  // 大釜底部 Σ 盘管 + 两条水平短管
  hx(675, 783, r: 12)
  draw.line(P(687, 776), P(703, 776), stroke: lw)
  draw.line(P(687, 790), P(703, 790), stroke: lw)
  hx(828, 783, r: 12)
  draw.line(P(840, 776), P(846, 776), stroke: lw)
  draw.line(P(840, 790), P(846, 790), stroke: lw)
  draw.content(P(782, 698), text(size: 8pt)[分批-连续], anchor: "center")

  // (3) 持续：盘管 + 单釜（原图 x≈777..1012）
  // 盘管：竖直往复折线（约 10 个峰，x=786..820，y=856..952）
  let coil-pts = ()
  for i in range(0, 11) {
    let yy = 856 + i * 9.6
    coil-pts.push((if calc.odd(i) { 820 } else { 786 }, yy))
  }
  draw.line(..coil-pts.map(q => P(q.at(0), q.at(1))), stroke: lw)
  // 盘管上端 → 右行 → 下折 → 右箭头进入反应釜左侧
  draw.line(P(820, 856), P(873, 856), P(873, 908), stroke: lw)
  oarrow(873, 908, 916, 908, len: 9, half: 4)
  // 左上进料：自 (827,833) 左折至 x=777，向下（箭头）再右行（箭头）入盘管下端
  draw.line(P(827, 833), P(777, 833), P(777, 940), stroke: lw)
  oarrow(777, 936, 777, 952, len: 8, half: 4)
  draw.line(P(777, 948), P(798, 948), stroke: lw)
  oarrow(791, 948, 806, 948, len: 8, half: 4)
  // 盘管出口侧 Σ 小泵（x=888，y=933）与两条水平短管
  hx(888, 933, r: 11)
  draw.line(P(899, 927), P(918, 927), stroke: lw)
  draw.line(P(899, 940), P(918, 940), stroke: lw)
  // 反应釜
  mini-vessel(947, 892, 940, rx: 26, ry: 14, rbot: 16, liq: 903, mot: 818)
  // 釜顶向下进料箭头
  draw.line(P(923, 862), P(923, 868), stroke: lw)
  oarrow(923, 860, 923, 879, len: 8, half: 4)
  // 出料
  draw.line(P(973, 908), P(1006, 908), stroke: lw)
  oarrow(998, 908, 1014, 908, len: 9, half: 4)
  draw.content(P(856, 982), text(size: 8.5pt)[持续], anchor: "center")

  // -------------------------------------------------------------------
  // 虚线与反应器示意图、曲线之间的指向关系
  // -------------------------------------------------------------------
  // 黄点 ↔ 左侧持续单釜（两条虚线分别指向釜顶回流管与釜左侧）
  draw.line(P(551, 828), P(480, 800), stroke: dash)
  draw.line(P(551, 828), P(520, 745), stroke: dash)
  // 分批-连续 ↔ 右端重叠的最优菱形（绿/青两工艺）
  draw.line(P(900, 700), P(994, 616), stroke: dash)
  draw.line(P(875, 700), P(990, 628), stroke: dash)
  // 右端最优点 ↔ 右下持续（盘管+釜）示意顶部
  draw.line(P(1000, 618), P(980, 848), stroke: dash)
})
