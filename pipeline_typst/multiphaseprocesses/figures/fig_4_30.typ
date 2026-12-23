// =====================================================================
// 图 4.30 —— 内十二碳烯连续流氢甲酰化/异构化工艺流程示意图
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_30.png（1060×458 px）
//
// 全部由 CeTZ 手写矢量绘制：三层灰色圆角底板、加料标牌、两台进料缓冲罐、
// SBR 鼓泡反应器、CSTR 搅拌釜、倾析器、实线/虚线管线与箭头、中文标注。
// 坐标一律沿用原图像素（左上原点、y 向下），经 P(x,y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---- 画布：原图 1060×458，宽 18 cm，保持宽高比 ----------------------
#let W = 18
#let u = W / 1060 // 1 原图像素 = u cm
#set page(width: W * 1cm, height: 458 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh", region: "cn", fill: black)

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---- 颜色与线宽 ------------------------------------------------------
#let c-dark = rgb("#6D6E70")   // 最外层深灰底板
#let c-mid = rgb("#939597")    // 中间层灰底板
#let c-light = rgb("#BBBDC0")  // 中部浅灰底板
#let c-line = rgb("#231F20")   // 线条/箭头/文字黑
#let lw = 1.4pt                // 主线宽（约 3 px）
#let st-main = (paint: c-line, thickness: lw)
#let dash = (3.4pt, 2.4pt)     // 虚线样式

// 圆角矩形（像素坐标）
#let rrect(x0, y0, x1, y1, r, fill: none, st: none) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: r * u, fill: fill, stroke: st)
}
// 实心三角形箭头（尖端 (x,y)，方向 dir: "d"/"l"/"r"）
#let arrow-tip(x, y, dir, size: 12) = {
  let w = size * 0.62
  let pts = if dir == "d" {
    (P(x, y), P(x - w / 2, y - size), P(x + w / 2, y - size))
  } else if dir == "r" {
    (P(x, y), P(x - size, y - w / 2), P(x - size, y + w / 2))
  } else {
    (P(x, y), P(x + size, y - w / 2), P(x + size, y + w / 2))
  }
  draw.line(..pts, close: true, fill: c-line, stroke: none)
}
// 折线（像素坐标点列，支持虚线）
#let poly(pts, st: lw, dashed: false, color: c-line) = {
  let p = pts.map(((x, y)) => P(x, y))
  draw.line(
    ..p,
    stroke: if dashed { (paint: color, thickness: st, dash: dash) } else { (paint: color, thickness: st) },
  )
}
// 下半圆夹套（两侧竖边 + 底部椭圆弧），先灰填充再在其上画白釜体
#let jacket(xl, xr, ytop, ymid, ry, fill: c-mid) = {
  let pts = ((xl, ytop), (xl, ymid))
  for k in range(1, 16) {
    let a = 180deg - k * 180deg / 16
    pts.push(((xl + xr) / 2 + (xr - xl) / 2 * calc.cos(a), ymid + ry * calc.sin(a)))
  }
  pts.push((xr, ymid))
  pts.push((xr, ytop))
  poly(pts, st: lw)
  let p = pts.map(((x, y)) => P(x, y))
  draw.line(..p, close: true, fill: fill, stroke: none)
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: st-main)
}
// 加料标牌：左端内凹 V 形缺口、右端外凸尖角（像素坐标）
#let feed-tag(x0, y0, x1, y1, label, fs: 8.6pt) = {
  let ym = (y0 + y1) / 2
  let notch = 11
  let tip = 11
  let xr = x1 - tip
  draw.line(
    P(x0, y0), P(xr, y0), P(x1, ym), P(xr, y1),
    P(x0, y1), P(x0 + notch, ym), close: true,
    fill: white, stroke: st-main,
  )
  draw.content(P((x0 + xr) / 2 + 1, ym), anchor: "center", text(size: fs, label))
}
// 胶囊标签（OP1 / OP2 / RSBR）
#let pill(x0, y0, x1, y1, label, fs: 10pt) = {
  rrect(x0, y0, x1, y1, (y1 - y0) / 2, fill: white, st: (paint: c-line, thickness: 1.1pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(size: fs, label))
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(1060, 458), fill: white, stroke: none)

  // ---- 一、三层灰色圆角底板 ------------------------------------------
  rrect(12, 8, 1050, 443, 18, fill: c-dark)
  rrect(24, 20, 1038, 431, 14, fill: c-mid)
  rrect(170, 68, 620, 420, 22, fill: c-light)

  // ---- 二、左上方框图区（OP2 / OP1 / RSBR / 内十二碳烯） ------------
  pill(22, 12, 88, 50, "OP 2")
  // 内十二碳烯/异构体 尖角标牌（右端尖角）
  draw.line(
    P(88, 19), P(250, 19), P(262, 41), P(250, 63), P(88, 63), close: true,
    fill: white, stroke: st-main,
  )
  draw.content(P(172, 31), anchor: "center", text(size: 9.5pt)[内十二碳烯])
  draw.content(P(172, 50), anchor: "center", text(size: 9.5pt)[异构体])
  pill(32, 72, 100, 108, "OP 1")
  pill(170, 64, 238, 100, "RSBR")

  // ---- 三、加料标牌 --------------------------------------------------
  feed-tag(42, 108, 149, 139, [CO / H#sub[2]])
  feed-tag(42, 179, 149, 210, [>1-十二烯])
  feed-tag(42, 256, 149, 287, [癸])
  feed-tag(38, 320, 163, 353, [DMF补充液])

  // ---- 四、左缓冲罐（进料缓冲罐） ------------------------------------
  // 罐体（白色胶囊）
  rrect(224, 163, 288, 302, 32, fill: white, st: st-main)
  draw.content(P(256, 190), anchor: "center", text(size: 10pt)[CO])
  draw.content(P(256, 212), anchor: "center", text(size: 10pt)[H#sub[2]])
  poly(((228, 232), (285, 232)), st: 1.0pt, color: c-mid)
  poly(((233, 239), (278, 239)), st: 0.9pt, color: c-mid)
  poly(((239, 245), (269, 245)), st: 0.9pt, color: c-mid)
  poly(((256, 302), (256, 308)))

  // ---- 五、SBR 鼓泡反应器 --------------------------------------------
  // 外层夹套（下半部 U 形）
  jacket(351, 453, 297, 333, 38)
  // 釜体（白色）
  rrect(357, 233, 447, 355, 32, fill: white, st: st-main)
  // 中心轴与底部排出管
  poly(((402, 234), (402, 331)))
  poly(((402, 355), (402, 372)))
  // 导流筒（两侧竖线 + 弧形底）
  poly(((382, 296), (382, 320), (392, 328), (402, 332), (412, 328), (422, 320), (422, 296)))
  // 上部三条水平线
  poly(((360, 262), (444, 262)), st: 0.9pt, color: c-mid)
  poly(((375, 270), (430, 270)), st: 0.9pt, color: c-mid)
  poly(((388, 277), (418, 277)), st: 0.9pt, color: c-mid)

  // ---- 六、右缓冲罐（CO/H2 缓冲罐） ----------------------------------
  rrect(510, 163, 574, 300, 32, fill: white, st: st-main)
  draw.content(P(545, 190), anchor: "center", text(size: 10pt)[CO])
  draw.content(P(545, 213), anchor: "center", text(size: 10pt)[H#sub[2]])
  poly(((514, 260), (570, 260)), st: 1.0pt, color: c-mid)
  poly(((520, 267), (563, 267)), st: 0.9pt, color: c-mid)
  poly(((526, 273), (554, 273)), st: 0.9pt, color: c-mid)

  // ---- 七、CSTR 连续搅拌釜 -------------------------------------------
  // 外层夹套（下半部 U 形）
  jacket(656, 804, 288, 338, 36)
  // 釜体（白色）
  rrect(665, 198, 795, 362, 62, fill: white, st: st-main)
  // 搅拌轴
  poly(((730, 196), (730, 322)))
  // 挡板/导流筒（两侧竖线 + 弧形底）
  poly(((698, 283), (698, 316), (712, 328), (730, 334), (748, 328), (762, 316), (762, 283)))
  // 水平线（液位/桨叶）
  poly(((668, 291), (782, 291)), st: 0.9pt, color: c-mid)
  poly(((690, 297), (770, 297)), st: 0.9pt, color: c-mid)
  poly(((706, 303), (752, 303)), st: 0.9pt, color: c-mid)
  // 右侧倾斜挡板
  poly(((784, 293), (762, 341)))
  // 底部出料 → 右侧竖管 → 倾析器顶部
  poly(((730, 362), (730, 405), (821, 405), (821, 195), (868, 195), (868, 208)))
  arrow-tip(868, 214, "d")

  // ---- 八、倾析器（分层器） ------------------------------------------
  // 外层夹套（U 形）
  jacket(840, 989, 226, 320, 22)
  // 器体（白色）
  rrect(849, 206, 979, 334, 55, fill: white, st: st-main)
  // 内部两相液位分层线
  poly(((852, 252), (976, 252)), st: 0.9pt, color: c-mid)
  poly(((862, 261), (930, 261)), st: 0.9pt, color: c-mid)
  poly(((878, 269), (906, 269)), st: 0.9pt, color: c-mid)
  poly(((852, 300), (976, 300)), st: 0.9pt, color: c-mid)
  poly(((862, 309), (940, 309)), st: 0.9pt, color: c-mid)
  poly(((876, 317), (918, 317)), st: 0.9pt, color: c-mid)
  // 底部催化剂回收管：沿底部回收到左侧进料竖管
  poly(((911, 334), (911, 425), (196, 425), (196, 147), (241, 147)))
  // 侧线产物：右侧出口 → 上方“产物”标牌
  draw.line(
    P(884, 159), P(896, 144), P(991, 144), P(979, 159), P(991, 174), P(896, 174), close: true,
    fill: white, stroke: st-main,
  )
  draw.content(P(940, 159), anchor: "center", text(size: 10.5pt)[产物])
  poly(((979, 273), (1006, 273), (1006, 159), (991, 159)))
  arrow-tip(984, 159, "l")

  // ---- 九、顶空气路（实线）与加料管线 ---------------------------------
  // CO/H2 总管：CO 标牌 → 右行 → 下入 CSTR 右肩
  poly(((149, 124), (778, 124), (778, 211)))
  arrow-tip(778, 217, "d")
  // 途中分支：下入 SBR 右肩
  poly(((434, 124), (434, 246)))
  arrow-tip(434, 252, "d")
  // 左缓冲罐顶部两股进料：左侧竖管与内十二碳烯标牌
  poly(((240, 147), (240, 169)))
  arrow-tip(240, 176, "d")
  poly(((262, 41), (269, 41), (269, 166)))
  arrow-tip(269, 172, "d")
  // 癸 / DMF 补充液并入左侧竖管
  poly(((149, 271), (196, 271)))
  poly(((163, 336), (196, 336)))
  // 右缓冲罐底部 → 左侧竖管 → CSTR 左肩
  poly(((540, 300), (540, 331), (607, 331), (607, 193), (677, 193), (677, 211)))
  arrow-tip(677, 217, "d")

  // ---- 十、虚线回路 --------------------------------------------------
  // (1) >1-十二烯 → 顶部 → SBR 左肩
  poly(((158, 194), (158, 136), (372, 136), (372, 231)), dashed: true)
  arrow-tip(372, 238, "d")
  // (2) 左缓冲罐底部 → 绕行 → SBR 左侧
  poly(((256, 308), (256, 322), (322, 322), (322, 220), (366, 220), (366, 231)), dashed: true)
  arrow-tip(366, 238, "d")
  // (3) SBR 底部 → 右缓冲罐顶部（缓冲区，微量回补）
  poly(((402, 372), (480, 372), (480, 155), (510, 155)), dashed: true)
  poly(((523, 155), (523, 163)), dashed: true)
  arrow-tip(523, 170, "d")

  // ---- 十一、中文标注 -------------------------------------------------
  draw.content(P(199, 309), anchor: "west", text(size: 9pt)[缓冲区])
  draw.content(P(199, 330), anchor: "west", text(size: 9pt)[进料])
  draw.content(P(486, 310), anchor: "west", text(size: 9pt)[缓冲区])
  draw.content(P(486, 331), anchor: "west", text(size: 9pt)[蜻蜓点水])
  draw.content(P(301, 371), anchor: "west", text(size: 10pt)[SBR])
  draw.content(P(640, 373), anchor: "west", text(size: 10pt)[CSTR])
  draw.content(P(828, 366), anchor: "west", text(size: 10pt)[倾析器])
  draw.content(P(470, 405), anchor: "center", text(size: 10pt)[催化剂回收])
})
