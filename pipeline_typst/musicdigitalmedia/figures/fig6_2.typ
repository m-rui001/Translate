// 图 6-2　阿尔复制进其 patch 的 gen~ karplus-strong 示例抽象内部 Max 代码的两个视图（CeTZ 重绘）
// 原图：fig6_2.png（1227×580 px）
// 左：Max patch 外框、数码键盘、gen~ 对象、参数与矩阵显示；右：gen~ 内部抽象代码的注释视图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 580 / 1227 * 14cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Noto Sans SC"), size: 4.7pt, lang: "zh", region: "cn")
#let W = 1227
#let H = 580
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let green = rgb("#6cc832")
#let panel = rgb("#bbbdbf")
#let wirec = luma(105)

// 通用：矩形框
#let rect(x, y, w, h, fill: white, stroke: 1.1pt + ink, r: 0.02) = draw.rect(P(x, y), P(x + w, y + h), radius: r, fill: fill, stroke: stroke)
// 通用：文字（居中/左对齐）
#let txt(x, y, body, size: 4.8pt, anchor: "center", fill: ink, weight: "regular") = draw.content(P(x, y), anchor: anchor, text(size: size, fill: fill, weight: weight, body))
// 细导线
#let wire(pts) = {
  for i in range(pts.len() - 1) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: 1.0pt + wirec)
  }
}
// 圆滑的导线近似：多段折线
#let curve(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.0pt + wirec, smooth: true)

#context canvas({
  // 白色底 + 右侧灰色代码面板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(664, 0), P(W, H), fill: panel, stroke: none)

  // ================= 左侧：Max patch =================
  // 细导线（先画线，再画框，避免压住文字）
  wire(((192, 226), (192, 253)))
  wire(((238, 284), (238, 323), (208, 323), (208, 339)))
  // p impulse 输出到 gen~ 顶部
  wire(((208, 371), (208, 403)))
  // metro 分支到 60. 数值框
  wire(((238, 323), (334, 323), (334, 311), (349, 311)))
  // 两个参数框向下弯入 gen~
  curve(((36, 325), (36, 376), (150, 396), (188, 403)))
  curve(((124, 325), (124, 380), (165, 400), (185, 411)))
  // gen~ 到矩阵/输出的信号线（虚线为音频/参数）与到 -inf dB
  draw.line(P(238, 446), P(238, 466), stroke: 1.2pt + wirec)
  wire(((208, 451), (208, 501)))
  // 矩阵边框
  draw.rect(P(339, 456), P(557, 566), fill: white, stroke: 1.2pt + ink)

  // --- 控件框 ---
  // auto-pluck toggle
  rect(177, 195, 31, 31, fill: white, stroke: 1.2pt + ink, r: 0.03)
  txt(219, 211, [auto-pluck], size: 4.7pt, anchor: "west")
  // metro 250
  rect(199, 253, 79, 31, fill: white, stroke: 1.1pt + green)
  txt(238.5, 268.5, [metro 250], size: 4.8pt)
  // 数值参数 0.25 / 0.97
  rect(7, 298, 58, 27, fill: white, stroke: 1.1pt + ink)
  txt(36, 311.5, [0.25], size: 4.8pt)
  rect(95, 298, 59, 27, fill: white, stroke: 1.1pt + ink)
  txt(124.5, 311.5, [0.97], size: 4.8pt)
  txt(50, 345, [dampen \$1], size: 4.7pt)
  txt(134, 345, [decay \$1], size: 4.7pt)
  // p impulse
  rect(199, 339, 75, 32, fill: white, stroke: 1.1pt + green)
  txt(236.5, 355, [p impulse], size: 4.8pt)
  // set string length 标题与 60.
  txt(340, 211, [set string length], size: 4.7pt, anchor: "west")
  rect(349, 298, 39, 27, fill: white, stroke: 1.1pt + ink)
  txt(368.5, 311.5, [60.], size: 4.8pt)
  // 小圆 outlet（metro 下方）
  draw.circle(P(190, 323), radius: 4.5 * u, fill: white, stroke: 1pt + ink)

  // --- 键盘：白键 21 个、黑键按 2/3 分组 ---
  let kx0 = 338
  let kx1 = 653
  let ky0 = 228
  let ky1 = 285
  let nwhite = 22
  let kw = (kx1 - kx0) / nwhite
  for i in range(nwhite) {
    draw.rect(P(kx0 + i * kw, ky0), P(kx0 + (i + 1) * kw, ky1), fill: white, stroke: 1.1pt + ink)
  }
  // 黑键：每个八度内 2、3 分组（C# D# / F# G# A#）
  let black_pattern = (1, 1, 0, 1, 1, 1, 0)
  for i in range(nwhite - 1) {
    if black_pattern.at(calc.rem(i, 7)) == 1 {
      let bx = kx0 + (i + 1) * kw
      draw.rect(P(bx - kw * 0.30, ky0), P(bx + kw * 0.30, ky0 + 32), fill: ink, stroke: none)
    }
  }

  // --- gen~ 对象：绿色虚线圈 + 黑圈 + 文字 ---
  draw.circle(P(208, 427), radius: 29 * u, stroke: (paint: green, thickness: 1.3pt, dash: "dotted"), fill: none)
  draw.circle(P(208, 427), radius: 22 * u, fill: white, stroke: 1.4pt + ink)
  txt(208, 427, [gen~], size: 5.2pt)
  // 输出：-inf dB 与扬声器方框
  txt(214, 449, [-inf dB], size: 4.7pt)
  rect(182, 515, 45, 46, fill: white, stroke: 1.1pt + ink, r: 0.02)
  // 扬声器图标
  draw.rect(P(192, 527), P(200, 546), fill: ink, stroke: none)
  draw.line(P(200, 527), P(210, 520), P(210, 553), P(200, 546), close: true, fill: ink, stroke: none)
  draw.line(P(214, 528), P(218, 537), P(214, 546), stroke: 1.2pt + ink)
  // 两种线：实线（参数）与点线（信号）接到输出
  draw.line(P(238, 446), P(238, 503), stroke: 1.4pt + ink)
  draw.line(P(238, 462), P(236, 472), (P(232, 486)), stroke: (paint: lime.darken(15%), thickness: 1.0pt, dash: "dotted"))

  // --- 右下矩阵（8×4 单元格） ---
  let gx0 = 340
  let gy0 = 458
  let cw = 27
  let ch = 26.5
  for r in range(4) {
    for c in range(8) {
      draw.rect(P(gx0 + c * cw, gy0 + r * ch), P(gx0 + (c + 1) * cw, gy0 + (r + 1) * ch), fill: rgb(120, 120, 120), stroke: 1.1pt + ink)
    }
  }
  // gen~ 到矩阵的底部黑线
  draw.line(P(238, 435), P(590, 435), stroke: 1.4pt + ink)
  draw.line(P(330, 435), P(330, 442), stroke: 1.4pt + ink)

  // ================= 右侧：gen~ 内部抽象 =================
  // 灰色导线
  curve(((758, 42), (758, 120), (722, 150), (722, 185)))
  curve(((747, 79), (747, 93)))
  curve(((747, 125), (747, 139)))
  curve(((786, 171), (786, 185)))
  curve(((722, 217), (722, 245)))
  curve(((722, 276), (722, 330), (704, 370), (704, 416)))
  curve(((758, 276), (758, 350), (780, 400), (800, 432), (720, 432), (719, 416)))
  curve(((719, 448), (719, 494), (704, 483)))
  curve(((704, 514), (704, 524)))
  curve(((752, 432), (752, 416), (758, 340), (760, 329), (790, 313)))
  curve(((690, 556), (670, 540), (672, 470), (690, 360), (690, 212)))
  curve(((785, 556), (785, 485), (785, 448)))

  // 对象框（绿边白底）
  let gbox(x, y, w, h, label, size: 4.8pt) = {
    rect(x, y, w, h, fill: rgb("#f2f2f2"), stroke: 1.1pt + green)
    txt(x + w / 2, y + h / 2, label, size: size)
  }
  gbox(680, 10, 219, 32, [in 1 \@comment impulse])
  gbox(708, 47, 324, 32, [in 2 \@comment "MIDI note number"], size: 4.5pt)
  gbox(732, 93, 31, 32, [mtof])
  gbox(732, 139, 108, 32, [t/ samplerate])
  gbox(704, 185, 37, 32, [delay])
  gbox(702, 245, 56, 31, [out 1])
  gbox(790, 297, 322, 32, [param decay 0.97 \@min 0 \@max 1])
  gbox(704, 416, 30, 32, [\*])
  gbox(866, 416, 342, 32, [param dampen 0.25 \@min 0 \@max 1])
  gbox(704, 483, 46, 31, [mix])
  gbox(704, 524, 81, 32, [history avg])

  // 说明文字（等宽）
  txt(1120, 20, [Very basic], size: 7pt, weight: "bold")
  txt(1120, 47, [Karplus-Strong], size: 7pt, weight: "bold")
  txt(1120, 74, [string synthesis], size: 7pt, weight: "bold")
  txt(800, 232, [control amplitude], size: 4.8pt, anchor: "west")
  txt(800, 260, [of feedback], size: 4.8pt, anchor: "west")
  txt(800, 288, [signal], size: 4.8pt, anchor: "west")
  txt(874, 352, [control the mix], size: 4.8pt, anchor: "west")
  txt(874, 380, [of the raw &], size: 4.8pt, anchor: "west")
  txt(874, 408, [smoothed], size: 4.8pt, anchor: "west")
  txt(784, 502, [mix+history used as a cheap smoothing filter], size: 4.5pt, anchor: "west")
  txt(784, 540, [need to use a history node for the feedback loops], size: 4.5pt, anchor: "west")
})
