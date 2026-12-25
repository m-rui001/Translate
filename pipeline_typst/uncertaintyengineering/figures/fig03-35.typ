// =====================================================================
// 图 3.35 —— V 模型（Vee model）与“传感器集成 / 轴承 / 闭环控制”支撑示意
// 原图：figures/fig03-35.png（997×681 px）
// 版本：中文版。左侧下降支为需求分解（运动学+、传感器、控制、…），
//   右侧上升支为集成验证（研究版本原型）；外层灰色 V 带标“系统设计”
//   与“系统集成”，内层白色 V 带标“验证与确认”“建模与分析”，底部
//   三条箭头形标签为“机械 / 电气 / 软件”；顶部三张灰卡片为传感器集成、
//   轴承与闭环控制；上方两张照片以灰阶示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 997
#let H = 681
#let u = 15.0 / W
#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#1a1a1a")
#let gray = rgb("#bcbcbc")
#let lgray = rgb("#e0e0e0")
#let card = rgb("#eeeeee")
#let ln = (paint: ink, thickness: 1.0pt)
#let thin = (paint: ink, thickness: 0.6pt)
#let dash = (paint: ink, thickness: 0.8pt, dash: (5pt, 3pt))

#let txt(x, y, body, size: 10pt, anchor: "center", angle: 0deg, fill: ink) = {
  let c = text(font: ("Times New Roman", "Noto Sans SC"), size: size, fill: fill, body)
  if angle != 0deg { c = rotate(angle, origin: center, reflow: true, c) }
  draw.content(P(x, y), anchor: anchor, c)
}
#let poly(pts, fill: none, s: none) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: s)
#let lnp(a, b, s: ln, mark: none) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s, mark: mark)
// 箭头形标签（左端凹口、右端尖凸）
#let chevron(x0, y, w, h, body, fs: 10pt) = {
  let t = h / 2
  let pts = ((x0, y - t), (x0 + w - 8, y - t), (x0 + w, y), (x0 + w - 8, y + t), (x0, y + t), (x0 + 8, y))
  poly(pts, fill: rgb("#f7f7f7"), s: thin)
  txt(x0 + w / 2, y, body, size: fs)
}
// 小照片示意：灰底上画简化的机械/机架轮廓
#let photo(x0, y0, x1, y1, kind) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#d9d9d9"), stroke: (paint: rgb("#b0b0b0"), thickness: 0.6pt))
  let w = x1 - x0
  let h = y1 - y0
  if kind == 0 {
    // 压力机机架：立柱 + 横梁
    draw.rect(P(x0 + w * 0.18, y0 + h * 0.15), P(x0 + w * 0.34, y0 + h * 0.85), fill: rgb("#a8a8a8"), stroke: none)
    draw.rect(P(x0 + w * 0.66, y0 + h * 0.15), P(x0 + w * 0.82, y0 + h * 0.85), fill: rgb("#a8a8a8"), stroke: none)
    draw.rect(P(x0 + w * 0.15, y0 + h * 0.10), P(x0 + w * 0.85, y0 + h * 0.28), fill: rgb("#909090"), stroke: none)
    draw.rect(P(x0 + w * 0.35, y0 + h * 0.40), P(x0 + w * 0.65, y0 + h * 0.62), fill: rgb("#787878"), stroke: none)
  } else {
    // 齿轮箱/整机轮廓
    draw.rect(P(x0 + w * 0.15, y0 + h * 0.30), P(x0 + w * 0.85, y0 + h * 0.85), fill: rgb("#a0a0a0"), stroke: none)
    draw.circle(P(x0 + w * 0.5, y0 + h * 0.45), radius: w * 0.18 * u, fill: rgb("#c8c8c8"), stroke: none)
    draw.rect(P(x0 + w * 0.30, y0 + h * 0.08), P(x0 + w * 0.70, y0 + h * 0.30), fill: rgb("#b5b5b5"), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 顶部：技术就绪度箭头 + 两张示意图 ----------
  lnp((693, 32), (978, 32), s: ln, mark: (end: "stealth", scale: 0.6, fill: ink))
  txt(838, 20, [技术就绪度], size: 10pt)
  photo(86, 18, 153, 102, 0)
  photo(712, 76, 785, 111, 1)
  photo(861, 16, 922, 102, 1)
  txt(798, 121, [研究版本原型], size: 10.5pt)

  // “10 kN”“1600 kN”及向上箭头
  txt(740, 142, [10 kN], size: 10.5pt)
  lnp((731, 188), (731, 168), s: (paint: ink, thickness: 1.1pt), mark: (end: "stealth", scale: 0.55, fill: ink))
  txt(877, 146, [1600 kN], size: 10.5pt)
  lnp((877, 182), (877, 162), s: (paint: ink, thickness: 1.1pt), mark: (end: "stealth", scale: 0.55, fill: ink))

  // ---------- 顶部三张功能卡片 ----------
  draw.rect(P(286, 64), P(419, 172), fill: card, stroke: none)
  draw.rect(P(425, 64), P(548, 172), fill: card, stroke: none)
  draw.rect(P(553, 64), P(690, 172), fill: card, stroke: none)
  txt(352, 84, [传感器], size: 10pt); txt(352, 106, [集成], size: 10pt)
  txt(486, 84, [轴承], size: 10.5pt)
  txt(621, 84, [闭环], size: 10pt); txt(621, 106, [控制], size: 10pt)
  // 传感器集成小图标：支架 + 斜置传动杆 + 箭头
  lnp((300, 148), (335, 138), s: thin)
  poly(((296, 150), (306, 143), (306, 156)), fill: rgb("#c8c8c8"), s: thin)
  draw.line(P(340, 128), P(400, 140), P(404, 152), P(344, 140), close: true, fill: rgb("#dcdcdc"), stroke: thin)
  lnp((350, 146), (350, 158), s: thin, mark: (end: "stealth", scale: 0.45, fill: ink))
  lnp((352, 110), (352, 122), s: thin, mark: (end: "stealth", scale: 0.45, fill: ink))
  // 轴承图标：外圈矩形 + 中间轴 + 四角滚子
  draw.line(P(445, 118), P(528, 118), P(528, 140), P(445, 140), close: true, fill: rgb("#f3f3f3"), stroke: thin)
  draw.rect(P(462, 123), P(511, 135), fill: rgb("#e2e2e2"), stroke: thin)
  for (bx, by) in ((450, 110), (514, 110), (450, 136), (514, 136)) {
    draw.circle(P(bx, by), radius: 7 * u, fill: rgb("#f7f7f7"), stroke: thin)
    draw.circle(P(bx, by), radius: 3 * u, fill: rgb("#bbbbbb"), stroke: none)
  }
  // 闭环控制小图标：圆 + 方块 + 反馈线
  draw.circle(P(568, 126), radius: 5 * u, fill: white, stroke: thin)
  lnp((573, 126), (585, 126), s: thin, mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.rect(P(585, 119), P(601, 133), fill: rgb("#f3f3f3"), stroke: thin)
  lnp((601, 126), (618, 126), s: thin, mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.rect(P(618, 119), P(636, 133), fill: rgb("#f3f3f3"), stroke: thin)
  lnp((636, 126), (656, 126), s: thin, mark: (end: "stealth", scale: 0.4, fill: ink))
  lnp((646, 126), (646, 146), s: thin)
  lnp((646, 146), (561, 146), s: thin)
  lnp((561, 146), (561, 131), s: thin, mark: (end: "stealth", scale: 0.4, fill: ink))

  // ---------- 左侧下降支：需求分解（虚线框堆栈） ----------
  txt(168, 133, [需求], size: 10pt)
  lnp((111, 133), (111, 156), s: (paint: ink, thickness: 1.0pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  lnp((229, 133), (229, 156), s: (paint: ink, thickness: 1.0pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  // 4 层斜四边形虚线框
  for i in range(4) {
    let y0 = 182 + i * 38
    let y1 = y0 + 36
    let xl = 64 - i * 8
    let xr = 172 - i * 8
    draw.line(P(xl + 14, y0), P(xr, y0), P(xr, y1), P(xl + 14, y1), P(xl, y0 + 18), close: true, stroke: dash)
  }
  txt(118, 202, [运动学 +], size: 10pt)
  txt(122, 240, [传感器], size: 10pt)
  txt(126, 278, [控制], size: 10pt)
  txt(106, 318, [⋯], size: 11pt)
  // 左侧竖排说明文字
  txt(30, 345, [节省的设计与验证], size: 10.5pt, angle: -90deg)
  txt(56, 360, [通过原型放大], size: 10.5pt, angle: -90deg)
  // 底部左侧文字
  txt(190, 452, [节省的建模与分析], size: 10.5pt)
  txt(205, 480, [通过原型放大], size: 10.5pt)

  // ---------- 右侧上升支：集成验证（虚线框堆栈） ----------
  for i in range(4) {
    let y0 = 176 + i * 46
    let y1 = y0 + 42
    let xl = 820 + i * 10
    let xr = 930 + i * 10
    draw.line(P(xl + 20, y0), P(xr, y0), P(xr, y1), P(xl + 20, y1), P(xl, y0 + 20), close: true, stroke: dash)
  }
  // 顶部大折角箭头指向右侧原型
  lnp((700, 150), (795, 150), s: dash)
  lnp((795, 150), (795, 165), s: dash)

  // ---------- 中央 V 形：外层灰色带 + 内层白色带 ----------
  // 外层灰 V（左臂、右臂、底部平台）
  poly(((222, 188), (296, 188), (455, 520), (545, 520), (662, 188), (736, 188), (612, 590), (388, 590)), fill: gray, s: (paint: rgb("#6e6e6e"), thickness: 0.8pt))
  // 底部加厚平台（机械/电气/软件所在）
  poly(((388, 520), (612, 520), (612, 612), (388, 612)), fill: gray, s: none)
  lnp((388, 612), (612, 612), s: (paint: rgb("#6e6e6e"), thickness: 0.8pt))
  // 内层白色 V 带（验证与确认 + 建模与分析）
  poly(((296, 188), (340, 188), (480, 470), (520, 470), (618, 188), (662, 188), (530, 500), (470, 500)), fill: rgb("#f4f4f4"), s: (paint: rgb("#6e6e6e"), thickness: 0.8pt))
  // 内层 V 内部中央白底（放“验证与确认”）
  poly(((340, 188), (618, 188), (500, 470), (480, 470)), fill: white, s: none)
  // 灰色带外轮廓加深描边
  draw.line(P(222, 188), P(388, 520), P(388, 612), P(612, 612), P(612, 520), P(736, 188), stroke: (paint: rgb("#5e5e5e"), thickness: 1.0pt))
  draw.line(P(296, 188), P(470, 500), P(530, 500), P(662, 188), stroke: (paint: rgb("#6e6e6e"), thickness: 0.8pt))
  // 带内文字
  txt(500, 360, [验证与], size: 10.5pt)
  txt(500, 390, [确认], size: 10.5pt)
  draw.rect(P(402, 494), P(598, 522), fill: rgb("#f4f4f4"), stroke: none)
  txt(500, 508, [建模与分析], size: 10.5pt)
  // 底部三条箭头形标签：机械 / 电气 / 软件
  chevron(430, 540, 150, 24, [机械], fs: 10.5pt)
  chevron(430, 568, 150, 24, [电气], fs: 10.5pt)
  chevron(430, 596, 150, 24, [软件], fs: 10.5pt)

  // 左臂白色斜带“系统设计”，右臂白色斜带“系统集成”
  poly(((218, 336), (286, 306), (338, 414), (270, 444)), fill: rgb("#f2f2f2"), s: (paint: rgb("#777777"), thickness: 0.6pt))
  txt(276, 382, [系统设计], size: 12pt, angle: -52deg)
  poly(((640, 330), (708, 300), (760, 408), (692, 438)), fill: rgb("#f2f2f2"), s: (paint: rgb("#777777"), thickness: 0.6pt))
  txt(700, 372, [系统集成], size: 13pt, angle: 52deg)

  // ---------- 横向关联箭头（从右支指向左支） ----------
  for (yy, x0) in ((205, 640), (242, 610), (278, 590), (330, 560)) {
    lnp((x0, yy), (185, yy), s: (paint: ink, thickness: 0.9pt), mark: (end: "stealth", scale: 0.55, fill: ink))
  }
})
