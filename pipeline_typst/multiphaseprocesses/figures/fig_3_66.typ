// =====================================================================
// 图 3.66 —— 带在线取样/循环回路的搅拌釜装置流程示意（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_66.png（744×705 px）
//
// 自上而下/自左至右的构成：
//   * 搅拌釜：双线釜壁 + 顶盖法兰 + 三层液相（黄有机相 / 灰相 / 蓝水相）
//   * 釜内构件：搅拌电机 4a、搅拌轴与 4b 叶轮、温度计 3（TI）、三根插入管 1；
//   * 釜外回路：泵 5a/5b/5c（圆形泵符号，虚线轴相连）、三通阀、
//               取样瓶 6a（org. phase）/6b（aq. phase）/6c（tracer）；
//   * 底部：数据采集盒 7 与计算机 PC（虚线信号线连接）。
//
// 坐标沿用原图像素（左上为原点，y 向下），由 P(x, y) 换算到画布坐标（cm）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：744 : 705，宽 18 cm
#let u = 18 / 744
#set page(width: 18cm, height: 705 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 原图像素长度 → Typst 长度
#let L(px) = px * u * 1cm

// 调色板（取自原图）
#let c-yellow = rgb("#FDBD29") // 有机相
#let c-gray   = rgb("#939597") // 中间相 / 金属构件描线
#let c-blue   = rgb("#0EAEE5") // 水相
#let c-red    = rgb("#ED1C24") // 示踪剂
#let c-ink    = rgb("#221F20") // 轮廓线与文字

// 通用线宽
#let sw-thin = stroke(paint: c-ink, thickness: L(2.2))
#let sw-main = stroke(paint: c-ink, thickness: L(2.6))

// ---------------------------------------------------------------------
// 通用构件
// ---------------------------------------------------------------------
// 圆角矩形描边 + 填充
#let rrect(x0, y0, x1, y1, r, fill: white, stroke-col: c-ink, sw: 2.4) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: r * u, fill: fill,
    stroke: if sw > 0 { stroke(paint: stroke-col, thickness: L(sw)) } else { none })
}

// 实心/空心小三角（用于阀门与流向箭头）
#let tri(ax, ay, bx, by, cx, cy, fill: white) = {
  draw.line(P(ax, ay), P(bx, by), P(cx, cy), close: true, fill: fill,
    stroke: stroke(paint: c-ink, thickness: L(2.2)))
}

// 三通阀：中心圆 + 上/下/右三个三角形（右侧三角形即侧向出口箭头）
#let valve(cx, cy) = {
  draw.circle(P(cx, cy), radius: 10 * u, fill: white, stroke: sw-thin)
  // 上、下三角（指向圆心）
  tri(cx - 10, cy - 23, cx + 10, cy - 23, cx, cy - 11, fill: white)
  tri(cx - 10, cy + 23, cx + 10, cy + 23, cx, cy + 11, fill: white)
  // 右侧三角（背离圆心，作为侧向出口箭头）
  tri(cx + 11, cy - 11, cx + 11, cy + 11, cx + 26, cy, fill: white)
}

// 泵符号：圆形泵体 + 内部“楔形 + 竖挡板”图形
#let pump(cx, cy) = {
  draw.circle(P(cx, cy), radius: 24 * u, fill: white, stroke: sw-main)
  draw.line(P(cx - 22, cy), P(cx - 4, cy - 14), P(cx - 4, cy + 14), close: true, stroke: sw-thin)
  draw.line(P(cx - 4, cy), P(cx + 4, cy), stroke: sw-thin)
  draw.line(P(cx + 4, cy - 14), P(cx + 4, cy + 14), stroke: sw-thin)
}

// 取样瓶：圆角胶囊 + 底部液体填充 + 液位三角标记
//   (x0,y0)-(x1,y1) 瓶体范围，ly 液面高度，col 液体颜色
#let bottle(x0, y0, x1, y1, ly, col) = {
  let r = 17
  // 瓶身白底与轮廓
  draw.rect(P(x0, y0), P(x1, y1), radius: r * u, fill: white, stroke: sw-main)
  // 液体：直段矩形 + 底部半椭圆
  draw.rect(P(x0 + 1.2, ly), P(x1 - 1.2, y1 - r), fill: col, stroke: none)
  draw.arc(
    P(x0 + 1.2, y1 - r),
    start: 180deg,
    stop: 360deg,
    radius: ((x1 - x0 - 2.4) / 2 * u, (r - 1.2) * u),
    fill: col,
    stroke: none,
  )
  // 液位标记：小倒三角置于液面上方，三条短横线位于其下
  tri(x0 + 8, ly - 17, x0 + 22, ly - 17, x0 + 15, ly - 6, fill: white)
  for k in range(3) {
    draw.line(P(x0 + 4, ly - 2 + k * 6), P(x0 + 11, ly - 2 + k * 6), stroke: stroke(paint: c-ink, thickness: L(1.8)))
  }
}

// 虚线：沿折线顶点数组绘制固定步长的虚线段
#let dashed(pts, dash: 12, gap: 8) = {
  for i in range(pts.len() - 1) {
    let (x0, y0) = pts.at(i)
    let (x1, y1) = pts.at(i + 1)
    let d = calc.sqrt((x1 - x0) * (x1 - x0) + (y1 - y0) * (y1 - y0))
    let ux = (x1 - x0) / d
    let uy = (y1 - y0) / d
    let t = 0
    while t < d {
      let e = calc.min(t + dash, d)
      draw.line(P(x0 + ux * t, y0 + uy * t), P(x0 + ux * e, y0 + uy * e), stroke: stroke(paint: c-ink, thickness: L(2)))
      t += dash + gap
    }
  }
}


// 管路流向箭头（开放 V 形）：tip 为箭尖，dir=1 向右 / -1 向左
#let flow-arrow(x, y, dir) = {
  draw.line(P(x, y), P(x - dir * 11, y - 7), stroke: sw-main)
  draw.line(P(x, y), P(x - dir * 11, y + 7), stroke: sw-main)
}

// 釜内液位标记：倒三角 + 三条短横线
#let level-mark(x, y) = {
  tri(x - 7, y, x + 7, y, x, y + 11, fill: white)
  for k in range(3) {
    draw.line(P(x - 6, y + 15 + k * 5), P(x + 1, y + 15 + k * 5), stroke: stroke(paint: c-ink, thickness: L(1.8)))
  }
}

// 文字标注：cx, cy 为锚点，px 为字号
#let lbl(x, y, px, body, anchor: "center", weight: "bold") = {
  draw.content(P(x, y), anchor: anchor, text(size: L(px), fill: c-ink, weight: weight, body))
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：铺满整张原图范围，固定画布边界
  draw.rect(P(0, 0), P(744, 705), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 1. 搅拌釜：内胆填充（三层液体）、内外壁、顶盖法兰
  // -------------------------------------------------------------------
  // 液层（内胆 x=30..325）
  draw.rect(P(30, 333), P(325, 435), fill: c-yellow, stroke: none)
  draw.rect(P(30, 437), P(325, 564), fill: c-gray, stroke: none)
  draw.rect(P(30, 566), P(325, 678), fill: c-blue, stroke: none)
  // 相界面细线
  for y in (435.5, 565) {
    draw.line(P(30, y), P(325, y), stroke: stroke(paint: c-ink, thickness: L(1.6)))
  }
  // 内胆轮廓（上端接顶盖）
  draw.line(P(30, 262), P(30, 679), P(325, 679), P(325, 262), stroke: sw-main)
  // 外壁与釜底
  draw.line(P(19, 262), P(19, 690), P(336, 690), P(336, 262), stroke: sw-main)
  // 顶盖法兰：上下两块白底矩形（中间留出搅拌轴孔）
  draw.rect(P(12, 220), P(177, 240), fill: white, stroke: sw-main)
  draw.rect(P(190, 220), P(343, 240), fill: white, stroke: sw-main)
  draw.rect(P(19, 240), P(177, 262), fill: white, stroke: sw-main)
  draw.rect(P(190, 240), P(337, 262), fill: white, stroke: sw-main)

  // -------------------------------------------------------------------
  // 2. 釜内构件：插入管 1、温度计 3、电机 4a、搅拌轴与叶轮 4b
  // -------------------------------------------------------------------
  // 两根长插入管（上端分别连顶部管线）：
  //   x=100 管自顶线 y=20 下至黄相 y=375（底部带向下箭头）
  draw.line(P(100, 20), P(100, 368), stroke: sw-main)
  tri(93, 366, 107, 366, 100, 379, fill: c-ink)
  //   x=112 管自 y=78 下至黄相 y=377
  draw.line(P(112, 78), P(112, 370), stroke: sw-main)
  tri(105, 368, 119, 368, 112, 381, fill: c-ink)
  // 右侧两根取样管：x=301 自 y=185 下至蓝相 616；x=312 自 y=207 下至 616
  draw.line(P(301, 185), P(301, 616), stroke: sw-main)
  draw.line(P(312, 207), P(312, 616), stroke: sw-main)
  // 温度计 3：圆表 + 水平直径 + 下插探杆
  draw.circle(P(66, 166), radius: 23 * u, fill: white, stroke: sw-main)
  draw.line(P(43, 166), P(89, 166), stroke: sw-main)
  draw.line(P(66, 189), P(66, 491), stroke: sw-main)
  lbl(66, 176, 15, [TI], weight: "bold")
  lbl(66.5, 125, 24, [3])

  // 电机 4a：矩形机体 + 上下两条伸出的散热线
  draw.rect(P(165, 129), P(203, 191), fill: white, stroke: sw-main)
  draw.line(P(152, 144), P(216, 144), stroke: sw-main)
  draw.line(P(152, 175), P(215, 175), stroke: sw-main)
  lbl(185, 111, 24, [4a])

  // 搅拌轴（双线）与叶轮 4b
  draw.line(P(177, 191), P(177, 397), stroke: sw-main)
  draw.line(P(190, 191), P(190, 397), stroke: sw-main)
  // 叶轮：左右方格 + 梯形桨臂 + 竖板 + 中心轮毂（白底黑边）
  draw.rect(P(124, 393), P(144, 412), fill: white, stroke: sw-thin)
  draw.rect(P(223, 393), P(244, 412), fill: white, stroke: sw-thin)
  draw.line(P(144, 398), P(162, 393), P(162, 412), P(144, 412), close: true, fill: white, stroke: sw-thin)
  draw.line(P(202, 393), P(220, 398), P(220, 412), P(202, 412), close: true, fill: white, stroke: sw-thin)
  draw.rect(P(162, 395), P(169, 419), fill: white, stroke: sw-thin)
  draw.rect(P(195, 395), P(202, 419), fill: white, stroke: sw-thin)
  draw.rect(P(169, 395), P(195, 415), fill: white, stroke: sw-thin)
  lbl(181, 645, 26, [4b])
  lbl(42, 277, 24, [1])

  // -------------------------------------------------------------------
  // 3. 顶部与釜外的固相管线
  // -------------------------------------------------------------------
  // 顶部管线：x=100 上端 → 右至 x=614 → 下接三通阀（613,52）上端
  draw.line(P(100, 20), P(614, 20), P(614, 30), stroke: sw-main)
  flow-arrow(390, 20, 1)   // 顶线向右流动
  flow-arrow(372, 77, -1)  // 5a 吸入线向左流动
  // 取样管 x=301 上端 → y=185 右至 x=612 → 下接三通阀（613,228）上端
  draw.line(P(301, 185), P(613, 185), P(613, 206), stroke: sw-main)
  flow-arrow(390, 185, 1)  // 取样线向右流动
  // 取样管 x=312 上端 → y=207 右至 x=434 → 下接三通阀（434,250）上端
  draw.line(P(312, 207), P(434, 207), P(434, 228), stroke: sw-main)
  flow-arrow(372, 207, -1) // 取样线向左流动
  // 插入管 x=112 上端 → y=78 右至泵 5a 左侧（501,77）
  draw.line(P(112, 78), P(501, 77), stroke: sw-main)

  // 三通阀（上方与 5a 回路、中右、下方）
  valve(613, 52)
  valve(613, 228)
  valve(434, 250)

  // 泵 5a / 5b / 5c
  pump(525, 77)
  pump(525, 253)
  pump(525, 408)
  // 釜底右侧出料泵 2（紧贴釜外壁）
  pump(360, 661)
  lbl(346, 640, 24, [2])
  // 釜底中央的搅拌子（白底胶囊）
  draw.rect(P(158, 665), P(208, 679), radius: 7 * u, fill: white, stroke: sw-main)
  // 三个液位标记（各液层顶部右侧）
  level-mark(250, 318)
  level-mark(250, 422)
  level-mark(250, 551)

  // 5a 出口 → 上接阀（613,52）下端
  draw.line(P(549, 77), P(613, 77), P(613, 63), stroke: sw-main)
  // 阀（613,52）侧口 → 右至 x=667 → 下至瓶 6a 顶（箭头）
  draw.line(P(640, 52), P(667, 52), P(667, 68), stroke: sw-main)
  draw.line(P(667, 78), P(657, 70), stroke: sw-main)
  draw.line(P(667, 78), P(677, 70), stroke: sw-main)

  // 5b 回路：泵右（549,252）← 阀（613,228）下端
  draw.line(P(613, 240), P(613, 252), P(549, 252), stroke: sw-main)
  // 阀（613,228）侧口 → 右至 x=667 → 下至瓶 6b 顶（箭头）
  draw.line(P(640, 228), P(667, 228), P(667, 242), stroke: sw-main)
  draw.line(P(667, 251), P(657, 243), stroke: sw-main)
  draw.line(P(667, 251), P(677, 243), stroke: sw-main)

  // 阀（434,250）侧口 → 泵 5b 左（501,253）；下端 → 下至 y=408 → 泵 5c 左（501,408）
  draw.line(P(450, 253), P(501, 253), stroke: sw-main)
  draw.line(P(434, 262), P(434, 408), P(501, 408), stroke: sw-main)
  // 泵 5c 右（549,408）→ 右至 x=669 → 下至瓶 6c 顶（箭头）
  draw.line(P(549, 408), P(669, 408), P(669, 426), stroke: sw-main)
  draw.line(P(669, 436), P(659, 428), stroke: sw-main)
  draw.line(P(669, 436), P(679, 428), stroke: sw-main)

  // 泵间虚线（同轴串接）
  dashed(((525, 101), (525, 229)), dash: 13, gap: 8)
  dashed(((525, 277), (525, 384)), dash: 13, gap: 8)

  // 泵编号
  lbl(536, 40, 24, [5a], anchor: "west")
  lbl(536, 215, 24, [5b], anchor: "west")
  lbl(536, 371, 24, [5c], anchor: "west")

  // -------------------------------------------------------------------
  // 4. 三只取样瓶与相名称
  // -------------------------------------------------------------------
  bottle(640, 78, 696, 163, 108, c-yellow)
  lbl(668, 136, 26, [6a])
  bottle(642, 251, 697, 336, 281, c-blue)
  lbl(670, 305, 26, [6b])
  bottle(643, 436, 697, 521, 465, c-red)
  lbl(669, 489, 26, [6c])
  lbl(675, 184, 22, [org. phase])
  lbl(672, 363, 22, [aq. phase])
  lbl(671, 542, 22, [tracer])

  // -------------------------------------------------------------------
  // 5. 底部数据采集盒 7、计算机 PC 与虚线信号线
  // -------------------------------------------------------------------
  // 泵 5c 底部 → 虚线至盒 7 顶部
  dashed(((525, 433), (525, 484)), dash: 13, gap: 8)
  // 盒 7（含左侧小盒）与显示器
  draw.rect(P(496, 484), P(552, 521), fill: white, stroke: sw-main)
  draw.rect(P(476, 490), P(491, 516), fill: white, stroke: sw-thin)
  lbl(525.5, 502, 24, [7])
  // 盒 7 底部 → 虚线至显示器顶部
  dashed(((525, 521), (525, 601)), dash: 13, gap: 8)
  // PC 显示器：外框 + 内屏 + 底座
  draw.rect(P(479, 601), P(568, 666), fill: white, stroke: sw-main)
  draw.rect(P(487, 605), P(561, 662), fill: white, stroke: sw-thin)
  draw.rect(P(515, 666), P(532, 677), fill: white, stroke: sw-main)
  draw.rect(P(502, 677), P(547, 681), fill: white, stroke: sw-main)
  lbl(524, 634, 24, [PC])
  // PC 主机塔（含电源符号）
  draw.rect(P(442, 601), P(475, 681), fill: white, stroke: sw-main)
  draw.circle(P(458, 661), radius: 7 * u, fill: white, stroke: stroke(paint: c-ink, thickness: L(2)))
  draw.line(P(458, 654), P(458, 662), stroke: stroke(paint: c-ink, thickness: L(2)))
  // 泵 5c 下方虚线分支：y=457 向右至 x=593 → 下至 y=636 → 左接显示器右侧
  dashed(((525, 457), (593, 457), (593, 636), (568, 636)), dash: 13, gap: 8)
})
