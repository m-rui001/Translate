// =====================================================================
// 图 5.4 —— 方程/函数块与符号对象的结构示意图（CeTZ 手绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_4.png（1027×543 px）
//
// 图面结构：自上而下四个圆角框——“方程组 2”“方程组 3”“等式 1:”
// “函数调用”，框内以灰底圆角标签表示“转型/接插件/政策/说明/表示法”等
// 部件；“函数调用”框内含一个白底内框（功能 / 说明 / 表示法）和底行
// 的接插件标签。右侧“符号 B”“符号 C”两个圆角框分别以左向箭头指向
// “方程组 2”和“函数调用”框的“表示法”标签。原图顶部还露出上一框的
// 下边缘与“符号 A”框的底边，本图一并还原。
// 所有坐标均沿用原图像素值（左上原点、y 向下），经 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：1027 : 543，宽 24 cm
#let u = 24 / 1027
#set page(width: 24cm, height: 543 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-ink   = rgb("#221F20") // 边框、箭头与文字
#let c-light = rgb("#BBBDC0") // 浅灰标签（转型、接插件）
#let c-dark  = rgb("#939597") // 深灰标签（政策、说明、表示法）

// 线型
#let frame-st = stroke(paint: c-ink, thickness: 1.7pt)
#let sym-st   = stroke(paint: c-ink, thickness: 2.6pt)
#let arrow-st = stroke(paint: c-ink, thickness: 1.5pt, cap: "round", join: "round")
#let inner-st = stroke(paint: c-ink, thickness: 1.6pt)

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------

// 大圆角框（白底）
#let frame(x0, y0, x1, y1, radius: 9) = draw.rect(
  P(x0, y0),
  P(x1, y1),
  radius: radius * u,
  fill: white,
  stroke: frame-st,
)

// 灰底圆角标签 + 文字（文字位置由 cx、cy 显式给出，还原原图的左对齐/偏移排版）
#let pill(x0, y0, x1, y1, cx, cy, body, fill, size: 15pt) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 18 * u, fill: fill, stroke: none)
  draw.content(P(cx, cy), text(size: size, fill: c-ink, body), anchor: "center")
}

// 左侧框标题
#let title(x, y, body, size: 22pt) = draw.content(
  P(x, y),
  text(size: size, fill: c-ink, body),
  anchor: "west",
)

// 符号对象框（较粗圆角框）+ 文字
#let symbox(x0, y0, x1, y1, body) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 12 * u, fill: white, stroke: sym-st)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 17pt, fill: c-ink, body), anchor: "center")
}

// 左向箭头（水平线 + 大号 V 形头，尖端在 tx）
#let left-arrow(x0, tx, y) = {
  draw.line(P(x0, y), P(tx + 10, y), stroke: arrow-st)
  draw.line(P(tx + 15, y - 11), P(tx, y), P(tx + 15, y + 11), stroke: arrow-st)
}

// 一行五个标签（三个框共用）：转型、接插件 + 政策、说明、表示法
//   yl：浅灰行上沿，yd：深灰行上沿
#let tag-rows(yl, yd) = {
  // 浅灰：转型 / 接插件
  pill(350, yl, 539, yl + 41, 388, yl + 25, [转型], c-light)
  pill(565, yl, 753, yl + 41, 637, yl + 25, [接插件], c-light)
  // 深灰：政策 / 说明 / 表示法
  pill(350, yd, 484, yd + 42, 410, yd + 25, [政策], c-dark)
  pill(498, yd, 629, yd + 42, 525, yd + 25, [说明], c-dark)
  pill(643, yd, 746, yd + 42, 681, yd + 25, [表示法], c-dark)
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布边界为原图范围 (0,0)~(1027,543)
  draw.rect(P(0, 0), P(1027, 543), fill: white, stroke: none)

  // ---------------- 顶部残缺的上一框与“符号 A”底边 ----------------
  // 上一框：下边自画布左缘延伸到右侧，经 1/4 圆角转为右壁后向上出画布
  draw.line(P(0, 21), P(758, 21), stroke: frame-st)
  {
    let pts = ()
    for k in range(0, 9) {
      let t = k / 8 * 90deg
      pts.push(P(758 + 12 * calc.sin(t), 21 - 12 * (1 - calc.cos(t))))
    }
    draw.line(..pts, stroke: frame-st)
  }
  draw.line(P(770, 9), P(770, 0), stroke: frame-st)
  // 顶部被裁切的灰色标签底缘
  draw.rect(P(350, 0), P(539, 4), radius: 2 * u, fill: c-dark, stroke: none)
  draw.rect(P(565, 0), P(753, 4), radius: 2 * u, fill: c-dark, stroke: none)
  // “符号 A”框：只露出底边及两侧下圆角
  draw.line(P(870, 4), P(1000, 4), stroke: sym-st)
  {
    let pts-l = ()
    let pts-r = ()
    for k in range(0, 7) {
      let t = k / 6 * 90deg
      // 左下角：圆心 (870, -8)，从底边切点 (870,4) 转到左壁 (858,-8)
      pts-l.push(P(870 - 12 * calc.sin(t), 4 - 4 * (1 - calc.cos(t))))
      // 右下角：圆心 (1000, -8)
      pts-r.push(P(1000 + 12 * calc.sin(t), 4 - 4 * (1 - calc.cos(t))))
    }
    draw.line(..pts-l, stroke: sym-st)
    draw.line(..pts-r, stroke: sym-st)
  }

  // ---------------- 框 1：方程组 2 ----------------
  frame(14, 37, 770, 149)
  // 顶部连接短线：把框 1 与上方残缺框相连
  draw.line(P(78, 21), P(78, 37), stroke: frame-st)
  title(32, 69, [方程组 2])
  tag-rows(46, 96)

  // ---------------- 框 2：方程组 3 ----------------
  frame(46, 164, 770, 277)
  draw.line(P(78, 149), P(78, 164), stroke: frame-st)
  title(61, 200, [方程组 3])
  tag-rows(173, 223)

  // ---------------- 框 3：等式 1 ----------------
  frame(14, 291, 770, 403)
  draw.line(P(46, 277), P(46, 291), stroke: frame-st)
  title(32, 323, [等式 1:])
  tag-rows(300, 350)

  // ---------------- 框 4：函数调用 ----------------
  frame(14, 418, 770, 530)
  draw.line(P(46, 403), P(46, 418), stroke: frame-st)
  title(33, 447, [函数调用])

  // 内层白底圆角框：功能 + 说明 + 表示法
  draw.rect(
    P(365, 428),
    P(752, 478),
    radius: 10 * u,
    fill: white,
    stroke: inner-st,
  )
  draw.content(P(405, 457), text(size: 16pt, fill: c-ink)[功能], anchor: "center")
  pill(498, 437, 629, 479, 524, 459, [说明], c-dark)
  pill(643, 437, 746, 479, 680, 459, [表示法], c-dark)

  // 底行：两端为深灰标签，中间白底处标注“接插件”
  pill(363, 493, 503, 521, 433, 507, [], c-dark)
  draw.content(P(537, 509), text(size: 16pt, fill: c-ink)[接插件], anchor: "center")
  pill(615, 493, 752, 521, 683, 507, [], c-dark)

  // ---------------- 右侧：符号 B / 符号 C ----------------
  symbox(858, 97, 1012, 142, [符号 B])
  left-arrow(858, 752, 119.5)
  symbox(858, 437, 1012, 479, [符号 C])
  left-arrow(858, 752, 458)
})
