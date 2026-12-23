// =====================================================================
// 图 4.41 —— 反应-分离-膜分离连续工艺流程图（带物料/压力/温度标注）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_41.png（1058×659 px）
//
// 左：H₂、CO、1-癸烯、二乙胺、正十二烷、methanol 进料（计量泵、调节阀）；
// 中：反应器 (B1) 36巴 125°C（绿色液、红色夹套、搅拌器）及 PIC/FI/PI 仪表；
// 右：蒸馏塔 (B2) 36巴 5°C、缓冲液 (B5) 36巴 5°C、闪蒸罐 (B4)/(B3) 1巴 RT；
// 下：膜组件 (M1) 36巴 RT、压缩机及渗透物罐 (B6) 1巴 RT。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x,y) 换算到厘米画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 1058
#let H = 659
#let u = 20 / W
#set page(width: 20cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.6pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#111111")
#let c-green = rgb("#89C763")
#let c-red = rgb("#ED1C24")
#let c-blue = rgb("#1BB3E6")
#let c-yel = rgb("#FDBE2E")
#let c-gray = rgb("#4D4D4D")

#let pst = stroke(paint: c-ink, thickness: 1.1pt)
#let est = stroke(paint: c-ink, thickness: 1.3pt)
#let thin = stroke(paint: c-ink, thickness: 0.7pt)

#let pipe(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: pst)

// 箭头（尖端 (x,y)，单位方向 (ux,uy)）
#let arr(x, y, ux, uy, s: 8) = {
  draw.line(P(x, y), P(x - ux * s - uy * s * 0.5, y - uy * s + ux * s * 0.5), stroke: pst)
  draw.line(P(x, y), P(x - ux * s + uy * s * 0.5, y - uy * s - ux * s * 0.5), stroke: pst)
}

// 虚线
#let dline(x0, y0, x1, y1, dash: 6, gap: 5) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let n = int(len / (dash + gap)) + 1
  for i in range(n) {
    let d0 = i * (dash + gap)
    let d1 = calc.min(d0 + dash, len)
    if d0 < len {
      draw.line(
        P(x0 + dx * d0 / len, y0 + dy * d0 / len),
        P(x0 + dx * d1 / len, y0 + dy * d1 / len),
        stroke: thin,
      )
    }
  }
}

// 进料标签（左缺口、右尖端）
#let tag(cx, cy, w: 140, h: 28, body) = {
  let x0 = cx - w / 2
  let x1 = cx + w / 2
  let y0 = cy - h / 2
  draw.line(
    P(x0, y0), P(x1 - 12, y0), P(x1, cy), P(x1 - 12, y0 + h),
    P(x0, y0 + h), P(x0 + 12, cy), close: true, fill: white, stroke: est,
  )
  draw.content(P(cx - 4, cy), text(size: 9.3pt)[#body], anchor: "center")
}

// 出口标签（左缺口、右尖端；可加灰底黑字）
#let outtag(cx, cy, body, w: 144, h: 28, fill-half: 0) = {
  let x0 = cx - w / 2
  let x1 = cx + w / 2
  let y0 = cy - h / 2
  draw.line(
    P(x0, y0), P(x1 - 12, y0), P(x1, cy), P(x1 - 12, y0 + h),
    P(x0, y0 + h), P(x0 + 12, cy), close: true, fill: white, stroke: est,
  )
  if fill-half > 0 {
    draw.rect(P(cx - fill-half, y0 + 1), P(cx + fill-half, y0 + h - 1), fill: c-gray, stroke: none)
  }
  draw.content(P(cx - 4, cy), text(size: 9.3pt, fill: c-ink)[#body], anchor: "center")
}

// 阀（对顶双三角 + 小方框执行器）
#let valve(cx, cy, half: 17, hh: 8) = {
  draw.line(
    P(cx - half, cy - hh), P(cx - half, cy + hh), P(cx, cy),
    P(cx + half, cy + hh), P(cx + half, cy - hh), P(cx, cy),
    close: true, fill: white, stroke: pst,
  )
  draw.line(P(cx, cy), P(cx, cy - 12), stroke: pst)
  draw.rect(P(cx - 4.5, cy - 21), P(cx + 4.5, cy - 12), fill: white, stroke: pst)
}

// 竖直安装阀（无执行器，如 B5 底部）
#let vvalve(cx, cy, half: 10, hh: 7) = {
  draw.line(
    P(cx - hh, cy - half), P(cx + hh, cy - half), P(cx, cy),
    P(cx + hh, cy + half), P(cx - hh, cy + half), P(cx, cy),
    close: true, fill: white, stroke: pst,
  )
}

// 泵（圆 + 内接右向三角）
#let pump(cx, cy, r: 20) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: pst)
  draw.line(P(cx - 7, cy - 12), P(cx + 11, cy), P(cx - 7, cy + 12), close: true, stroke: pst)
}

// 仪表框（方框 + 内圆 + 水平分隔线，标签位于下半圆）
#let instr(cx, cy, lab, r: 21) = {
  draw.rect(P(cx - r, cy - r), P(cx + r, cy + r), fill: white, stroke: pst)
  draw.circle(P(cx, cy), radius: 16 * u, fill: white, stroke: pst)
  draw.line(P(cx - 16, cy), P(cx + 16, cy), stroke: pst)
  draw.content(P(cx, cy + 8), text(size: 8.2pt)[#lab], anchor: "center")
}

// 立式圆顶小罐（闪蒸罐 / 缓冲罐 / B6）
#let small-tank(cx, top, bot, w: 37, fill-col: none, fill-top: none, dome: 18, brad: 18) = {
  let hw = w / 2
  let ys = top + dome
  // 顶部半椭圆（CeTZ arc 起点为角度 start 处的点：start 0 在右端点）
  draw.arc(P(cx + hw, ys), start: 0deg, stop: 180deg, radius: (hw * u, dome * u), fill: white, stroke: pst)
  draw.line(P(cx - hw, ys), P(cx - hw, bot), stroke: pst)
  draw.line(P(cx + hw, ys), P(cx + hw, bot), stroke: pst)
  draw.arc(P(cx - hw, bot), start: 180deg, stop: 360deg, radius: (hw * u, brad * u), fill: white, stroke: pst)
  if fill-col != none {
    let fy = if fill-top != none { fill-top } else { ys + 5 }
    draw.rect(P(cx - hw + 1.5, fy), P(cx + hw - 1.5, bot), fill: fill-col, stroke: none)
    draw.arc(P(cx - hw + 1.5, bot), start: 180deg, stop: 360deg, radius: ((hw - 1.5) * u, (brad - 1.2) * u), fill: fill-col, stroke: none)
    // 液位标记“=”
    draw.line(P(cx - hw + 5, fy + 6), P(cx - hw + 13, fy + 6), stroke: thin)
    draw.line(P(cx - hw + 5, fy + 11), P(cx - hw + 13, fy + 11), stroke: thin)
  }
}

// =====================================================================
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 左侧进料 =====================
  tag(90, 85, [H#sub[2]])
  tag(90, 138, [CO])
  tag(90, 190, [1-癸烯])
  tag(90, 243, [二乙胺])
  tag(90, 296, [正十二烷])
  tag(90, 350, [methanol])
  // 标签出口小箭头
  for y in (85, 138, 190, 243, 296, 350) {
    arr(168, y, 1, 0, s: 7)
  }

  // H2 / CO 管线与调节阀
  pipe(((160, 85), (178, 85))); valve(195, 85); pipe(((212, 85), (267, 85), (267, 205), (291, 205)))
  pipe(((160, 138), (178, 138))); valve(195, 138); pipe(((212, 138), (280, 138), (280, 205)))
  arr(291, 205, 1, 0)

  // 四台液体进料泵
  pump(197, 190); pump(197, 243); pump(197, 296); pump(197, 350)
  pipe(((160, 190), (177, 190))); pipe(((217, 190), (240, 190), (240, 217)))
  pipe(((160, 243), (177, 243))); pipe(((217, 243), (240, 243), (240, 217)))
  pipe(((240, 217), (291, 217))); arr(291, 217, 1, 0)
  pipe(((160, 296), (177, 296))); pipe(((217, 296), (236, 296), (236, 230), (291, 230))); arr(291, 230, 1, 0)
  pipe(((160, 350), (177, 350))); pipe(((217, 350), (250, 350), (250, 242), (291, 242))); arr(291, 242, 1, 0)
  pipe(((267, 85), (267, 405)))

  // 阀位信号虚线 → PIC
  dline(199, 64, 292, 64)
  dline(199, 117, 292, 117)
  dline(292, 64, 292, 129)

  // ===================== 反应器 B1 =====================
  // 顶部搅拌电机（带散热横线）
  draw.rect(P(337, 115), P(360, 153), fill: white, stroke: pst)
  draw.line(P(330, 124), P(367, 124), stroke: thin)
  draw.line(P(330, 144), P(367, 144), stroke: thin)
  let rx = 348.5
  let rtop = 202
  let rbot = 297
  let rhw = 57.5
  // 内胆（绿色液体）
  draw.arc(P(rx + rhw, rtop), start: 0deg, stop: 180deg, radius: (rhw * u, 30 * u), fill: white, stroke: pst)
  draw.line(P(rx - rhw, rtop), P(rx - rhw, rbot), stroke: pst)
  draw.line(P(rx + rhw, rtop), P(rx + rhw, rbot), stroke: pst)
  draw.arc(P(rx - rhw, rbot), start: 180deg, stop: 360deg, radius: (rhw * u, 36 * u), fill: white, stroke: pst)
  // 绿色液位（自 y=229 至底部）
  draw.rect(P(rx - rhw + 1.5, 229), P(rx + rhw - 1.5, rbot), fill: c-green, stroke: none)
  draw.arc(P(rx - rhw + 1.5, rbot), start: 180deg, stop: 360deg, radius: ((rhw - 1.5) * u, 34.5 * u), fill: c-green, stroke: none)
  draw.line(P(rx - rhw + 1.5, 229), P(rx + rhw - 1.5, 229), stroke: stroke(paint: c-ink, thickness: 1.0pt))
  // 液位标记“=”
  draw.line(P(377, 243), P(388, 243), stroke: thin)
  draw.line(P(377, 249), P(388, 249), stroke: thin)
  // 红色夹套（包覆下半部）
  let jw = 64.5
  draw.line(P(rx - jw, 257), P(rx - jw, rbot), stroke: stroke(paint: c-red, thickness: 3.5pt))
  draw.line(P(rx + jw, 257), P(rx + jw, rbot), stroke: stroke(paint: c-red, thickness: 3.5pt))
  draw.arc(P(rx - jw, rbot), start: 180deg, stop: 360deg, radius: (jw * u, 35 * u), stroke: stroke(paint: c-red, thickness: 3.5pt))
  // 搅拌轴 + 双叶桨（蝶形）
  draw.line(P(rx, 153), P(rx, 280), stroke: pst)
  draw.line(P(323, 270), P(346, 280), P(323, 290), close: true, stroke: pst)
  draw.line(P(374, 270), P(351, 280), P(374, 290), close: true, stroke: pst)
  // 内伸管/挡板
  draw.line(P(392, 232), P(392, 303), P(353, 312), stroke: pst)
  // 仪表
  instr(298, 150, "PIC")
  instr(297, 372, "FI")
  instr(371, 372, "PI")
  // 标签（左对齐）
  draw.content(P(397, 177), text(size: 9.3pt)[反应器 (B1)], anchor: "west")
  draw.content(P(397, 200), text(size: 9.3pt)[36巴], anchor: "west")
  draw.content(P(397, 223), text(size: 9.3pt)[125°C], anchor: "west")

  // 反应器出口 → 换热器（圆内 N 形管）→ 顶部总线
  pipe(((348, 333), (348, 349), (420, 349)))
  arr(430, 349, 1, 0)
  draw.circle(P(440, 349), radius: 20 * u, fill: white, stroke: pst)
  pipe(((431, 354), (435, 342), (440, 354), (445, 342), (449, 349)))
  pipe(((460, 349), (492, 349), (492, 80)))
  // 顶部横向总线
  pipe(((348, 80), (732, 80)))
  pipe(((348, 115), (348, 80)))
  valve(742, 80)
  pipe(((760, 80), (812, 80)))
  // 总线 → B5 顶部
  pipe(((558, 80), (558, 352)))

  // ===================== 蒸馏塔 B2 =====================
  draw.rect(P(626, 235), P(730, 330), fill: white, stroke: pst)
  // 内部色块：左黄/蓝，右黄/蓝，中部留白为升气管
  draw.rect(P(633, 266), P(661, 281), fill: c-yel, stroke: none)
  draw.rect(P(633, 281), P(661, 323), fill: c-blue, stroke: none)
  draw.rect(P(696, 266), P(724, 293), fill: c-yel, stroke: none)
  draw.rect(P(713, 297), P(724, 323), fill: c-blue, stroke: none)
  draw.line(P(712, 330), P(712, 374), stroke: pst)
  // 塔顶仪表 PI
  instr(655, 175, "PI")
  pipe(((655, 196), (655, 235)))
  // 塔底 → B5
  pipe(((678, 330), (678, 370), (580, 370)))
  arr(578, 370, -1, 0)
  draw.content(P(710, 177), text(size: 9.3pt)[蒸馏塔 (B2)], anchor: "west")
  draw.content(P(710, 200), text(size: 9.3pt)[36巴], anchor: "west")
  draw.content(P(710, 223), text(size: 9.3pt)[5°C], anchor: "west")

  // ===================== 缓冲液 B5 =====================
  small-tank(558, 354, 420, w: 38, fill-col: c-blue, fill-top: 373, dome: 11, brad: 19)
  draw.content(P(585, 397), text(size: 9.3pt)[缓冲液 (B5)], anchor: "west")
  draw.content(P(585, 420), text(size: 9.3pt)[36巴], anchor: "west")
  draw.content(P(585, 443), text(size: 9.3pt)[5°C], anchor: "west")

  // ===================== 闪蒸罐 B4（上）与 B3（中） =====================
  // B4
  small-tank(828.5, 42, 111, w: 37, dome: 10, brad: 19)
  pipe(((828.5, 42), (828.5, 24), (902, 24)))
  outtag(974, 24, [尾气], w: 144, h: 27, fill-half: 32)
  draw.content(P(860, 77), text(size: 9.3pt)[闪光灯 (B4)], anchor: "west")
  draw.content(P(860, 100), text(size: 9.3pt)[1巴], anchor: "west")
  draw.content(P(860, 122), text(size: 9.3pt)[RT], anchor: "west")
  // B4 底部 → B3
  pipe(((828.5, 130), (828.5, 355)))

  // B3
  small-tank(828.5, 355, 423, w: 37, fill-col: c-yel, fill-top: 374, dome: 19, brad: 19)
  pipe(((712, 374), (808, 374)))
  draw.rect(P(750, 364), P(779, 384), fill: white, stroke: pst)
  draw.line(P(753, 381), P(776, 367), stroke: pst)
  arr(744, 374, 1, 0)
  arr(806, 374, 1, 0)
  // B3 底部 → 产品
  pipe(((828.5, 442), (828.5, 456), (902, 456)))
  outtag(976, 456, [产品], w: 150, h: 29, fill-half: 45)
  draw.content(P(860, 350), text(size: 9.3pt)[(B3)], anchor: "west")
  draw.content(P(860, 373), text(size: 9.3pt)[1巴], anchor: "west")
  draw.content(P(860, 396), text(size: 9.3pt)[RT], anchor: "west")

  // ===================== 下部：膜组件 M1 =====================
  instr(457, 453, "FI")
  // 进膜管线
  pipe(((348, 333), (348, 472)))
  pipe(((385, 405), (385, 472)))
  // B5 底部 → 阀 → 压缩机
  pipe(((558, 439), (558, 445)))
  vvalve(558, 455)
  pipe(((558, 465), (558, 495), (528, 495)))
  // 膜组件
  draw.rect(P(337, 472), P(417, 506), fill: c-blue, stroke: pst)
  dline(346, 502, 410, 478, dash: 9, gap: 4)
  // 膜右侧 → 压缩机（箭头指向膜）
  pipe(((417, 495), (490, 495)))
  arr(425, 495, -1, 0)
  pipe(((457, 474), (457, 495)))
  draw.content(P(215, 468), text(size: 9.3pt)[膜 (M1)], anchor: "west")
  draw.content(P(215, 492), text(size: 9.3pt)[36巴], anchor: "west")
  draw.content(P(215, 515), text(size: 9.3pt)[RT], anchor: "west")
  // 循环管线（y=405）→ 缓冲罐
  pipe(((267, 405), (539, 405)))
  valve(327, 405)
  valve(487, 405)
  arr(345, 405, -1, 0)
  arr(533, 405, 1, 0)

  // 压缩机（圆内双叶“8”形 + 左侧三角形）
  draw.circle(P(509, 495), radius: 19 * u, fill: white, stroke: pst)
  draw.circle(P(509, 488), radius: 6.5 * u, fill: none, stroke: pst)
  draw.circle(P(509, 502), radius: 6.5 * u, fill: none, stroke: pst)
  draw.line(P(499, 481), P(490, 495), P(499, 509), stroke: pst)

  // 膜底 → B6
  pipe(((372, 506), (372, 556), (668, 556)))
  valve(610, 556)
  arr(668, 556, 1, 0)

  // ===================== B6 =====================
  small-tank(686.5, 538, 615, w: 37, fill-col: c-yel, fill-top: 557, dome: 18, brad: 17)
  pipe(((686.5, 538), (686.5, 520), (734, 520)))
  outtag(805, 520, [尾气], w: 142, h: 27, fill-half: 32)
  pipe(((686.5, 630), (686.5, 629), (740, 629)))
  outtag(811, 629, [渗透物], w: 144, h: 28)
  draw.content(P(600, 580), text(size: 9.3pt)[(B6)], anchor: "west")
  draw.content(P(600, 602), text(size: 9.3pt)[1巴], anchor: "west")
  draw.content(P(600, 624), text(size: 9.3pt)[RT], anchor: "west")
})
