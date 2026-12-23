// =====================================================================
// 图 4.48（图注编号 4.47）—— 不同表面活性剂/催化剂络合物下三相分布
// 与液–液界面催化示意（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_48.png（1227×1340 px）
//
// 内容：
//   上半部：2×5 个胶囊形容器，每个容器内自上而下为
//           黄色有机相、绿色织纹中间相、蓝色水相，并标注各相质量分数；
//           第一行标签为 Rh 前体 / Rh-TPPTS / Rh-SX / Rh-TPP / Rh-Xantphos，
//           第二行标签为 C4E1 / C4E2 / Marilpal® 24/50 / 24/60 / 24/70；
//   中部  ：图注“图4.47：取决于所用表面活性剂和催化剂络合物[212]。”；
//   下半部：有机相（黄）/ 水相（蓝）界面处的催化循环示意：
//           5 个红色亲水头基带波浪状疏水尾链，界面处 Rh 络合物
//           （H、CO、P/P 配体）及“产物”“化学试剂”“有机物相”“接口”
//           “(水基的相)”等文字标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：16 cm 宽，按原图比例 1227 : 1340
#let W = 16
#let u = W / 1227
#set page(width: W * 1cm, height: 1340 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 以像素圆心画圆弧：a1、a2 为画布坐标中的角度（y 向上，逆时针为正）
#let arc-px(cx, cy, rx, ry, a1, a2, st) = draw.arc(
  P(cx + rx * calc.cos(a1), cy - ry * calc.sin(a1)),
  start: a1,
  stop: a2,
  radius: (rx * u, ry * u),
  stroke: st,
)

// 调色板（取自原图）
#let c-ink    = rgb("#1A1A1A")
#let c-yellow = rgb("#FDBD29") // 有机相（黄）
#let c-blue   = rgb("#0EAEE5") // 水相（蓝）
#let c-green  = rgb("#89C763") // 中间织纹相的绿色
#let c-red    = rgb("#ED1C24") // 表面活性剂亲水头基（红）

// 容器轮廓与键线
#let line-stroke = stroke(paint: c-ink, thickness: 1pt)
#let thick-stroke = stroke(paint: c-ink, thickness: 1.5pt)

// 文字样式
#let vial-label(body) = text(size: 9.5pt, fill: c-ink, body)
#let pct-text(body) = text(size: 10pt, fill: c-ink, body)
#let diag-label(body) = text(size: 12pt, fill: c-ink, body)
#let caption-text(body) = text(size: 11.5pt, weight: "bold", fill: c-ink, body)

// ---------------------------------------------------------------------
// 胶囊容器：几何常量（以容器中心 cx 为基准）
// ---------------------------------------------------------------------
#let half-w = 88 // 内胆半宽
#let dome-y = 60 // 顶部椭圆弧中心高度
#let dome-ry = 48 // 顶部椭圆弧竖向半径（顶点 y = 12）
#let wall-end = 204 // 直壁下端
#let bot-r = 110.8 // 底部圆弧半径
#let bot-cy = 136.7 // 底部圆弧圆心高度（圆心 (cx, 136.7)）

// 单个容器内的三相液层（自上而下）：(颜色或织纹, 上边界, 下边界)
//   ytop：黄相顶面；y1：黄/织纹分界；y2：织纹/蓝分界
//   liquid-bottom：蓝色相底部椭圆弧中心（y2 - 11），竖向半径 60
#let draw-vial(cx, ytop, y1, y2, pcts, pattern: true) = {
  // ty 为行偏移：第一行 ytop = 139，第二行 ytop = 466（相对偏移 327）
  let ty = ytop - 139
  let liquid-ry = 60
  let liquid-cy = y2 - 11
  // ---- 黄色有机相 ----
  draw.rect(P(cx - 87, ytop), P(cx + 87, y1), fill: c-yellow, stroke: none)
  // ---- 绿色织纹中间相（绿色底 + 蓝色/黄色斜向交叉网纹） ----
  draw.rect(P(cx - 87, y1), P(cx + 87, y2), fill: c-green, stroke: none)
  if pattern {
    // 用蓝/黄小方格交替铺在绿色底上，模拟原图的编织状纹理
    let s = 4.2 // 小方格边长
    let nx = int(174 / s) + 2
    let ny = int((y2 - y1) / (s * 0.78)) + 1
    for r in range(0, ny) {
      for c in range(0, nx) {
        let xoff = if calc.odd(r) { s / 2 } else { 0 }
        let x = cx - 87 + c * s + xoff
        let y = y1 + r * s * 0.78
        if x >= cx - 87 and x + s <= cx + 87 and y + s * 0.78 <= y2 {
          let col = if calc.even(c + r) { c-blue } else { c-yellow }
          draw.rect(P(x, y), P(x + s, y + s * 0.78), fill: col, stroke: none)
        }
      }
    }
  }
  // ---- 蓝色水相：矩形 + 底部半椭圆 ----
  draw.rect(P(cx - 87, y2), P(cx + 87, liquid-cy), fill: c-blue, stroke: none)
  draw.arc(
    P(cx - 87, liquid-cy),
    start: 180deg,
    stop: 360deg,
    radius: (87 * u, liquid-ry * u),
    fill: c-blue,
    stroke: none,
  )

  // ---- 各相中的质量分数文字 ----
  let yc1 = (ytop + y1) / 2
  let yc2 = (y1 + y2) / 2
  let yc3 = (y2 + liquid-cy + liquid-ry) / 2
  draw.content(P(cx, yc1), pct-text[#pcts.at(0) %], anchor: "center")
  draw.content(P(cx, yc2), pct-text[#pcts.at(1) %], anchor: "center")
  draw.content(P(cx, yc3), pct-text[#pcts.at(2) %], anchor: "center")

  // ---- 内胆轮廓（顶部椭圆弧 + 直壁 + 底部圆弧） ----
  draw.arc(
    P(cx + half-w, dome-y + ty),
    start: 0deg,
    stop: 180deg,
    radius: (half-w * u, dome-ry * u),
    stroke: line-stroke,
  )
  draw.line(P(cx - half-w, dome-y + ty), P(cx - half-w, wall-end + ty), stroke: line-stroke)
  draw.line(P(cx + half-w, dome-y + ty), P(cx + half-w, wall-end + ty), stroke: line-stroke)
  arc-px(cx, bot-cy + ty, bot-r, bot-r, 217.4deg, 322.6deg, line-stroke)
  // ---- 中心竖线（从顶部到黄相顶面） ----
  draw.line(P(cx, 12 + ty), P(cx, ytop), stroke: line-stroke)

  // ---- 外部夹套（U 形外轮廓，位于下半部） ----
  // 左侧圆角肩部
  arc-px(cx - 98, 143 + ty, 10, 11, 90deg, 180deg, line-stroke)
  // 右侧圆角肩部
  arc-px(cx + 98, 143 + ty, 10, 11, 0deg, 90deg, line-stroke)
  // 外侧竖壁
  draw.line(P(cx - 108, 143 + ty), P(cx - 108, 203 + ty), stroke: line-stroke)
  draw.line(P(cx + 108, 143 + ty), P(cx + 108, 203 + ty), stroke: line-stroke)
  // 外侧底部圆弧：圆心 (cx, 141.7)，半径 117.3，经过 (cx±100, 203) 与底部 (cx, 259)
  arc-px(cx, 141.7 + ty, 117.3, 117.3, 211.5deg, 328.5deg, line-stroke)
}

// ---------------------------------------------------------------------
// 下半部界面示意辅助函数
// ---------------------------------------------------------------------
// 竖直波浪尾链：由 (x0,y0) 向上延伸到 (x1,y1)，约 2.3 个周期
#let tail(x0, y0, x1, y1, amp: 11, cycles: 2.3) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len
  let ny = dx / len
  let n = 60
  let pts = range(0, n + 1).map(i => {
    let t = i / n
    let off = amp * calc.sin(t * cycles * 360deg)
    P(x0 + t * dx + off * nx, y0 + t * dy + off * ny)
  })
  draw.line(..pts, stroke: stroke(paint: c-ink, thickness: 1.4pt))
}

// 平滑折线（用足够密的插值点近似曲线）
#let poly(pts, st) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}

#canvas({
  // 白色背景，固定画布边界
  draw.rect(P(0, 0), P(1227, 1340), fill: white, stroke: none)

  // =================================================================
  // 上半部：2 × 5 个容器
  // =================================================================
  let centers = (196, 405, 614, 822, 1032)

  // ---------------- 第一行 ----------------
  // 三相质量分数（黄 / 织纹 / 蓝，单位 %）
  let row1 = (
    (76, 24, 0),
    (0, 60, 40),
    (0, 96.3, 3.7),
    (90, 10, 0),
    (74, 26, 0),
  )
  for (i, cx) in centers.enumerate() {
    draw-vial(cx, 139, 169, 197, row1.at(i))
  }
  // 第一行容器下方标签（原位置略偏于容器中心左侧）
  let labels1 = (
    (166, "铑前体"),
    (398, "Rh-TPPTS"),
    (601, "Rh-SX"),
    (805, "Rh-TPP"),
    (1008, "Rh-Xantphos"),
  )
  for (lx, name) in labels1 {
    draw.content(P(lx, 283), vial-label[#name], anchor: "center")
  }

  // ---------------- 第二行 ----------------
  let row2 = (
    (0, 33.7, 66.3),
    (0, 82.5, 17.5),
    (0, 98.3, 1.7),
    (0, 96.4, 3.6),
    (0, 96.3, 3.7),
  )
  for (i, cx) in centers.enumerate() {
    draw-vial(cx, 466, 496, 525, row2.at(i))
  }
  // 第二行容器下方标签
  let labels2 = (
    (196, [C#sub[4]E#sub[1]]),
    (405, [C#sub[4]E#sub[2]]),
    (614, [Marilpal#super[®] 24/50]),
    (822, [Marilpal#super[®] 24/60]),
    (1032, [Marilpal#super[®] 24/70]),
  )
  for (lx, name) in labels2 {
    draw.content(P(lx, 603), vial-label[#name], anchor: "center")
  }

  // =================================================================
  // 中部：图注文字（两行，左对齐）
  // =================================================================
  draw.content(P(92, 670), caption-text[图4.47：取决于所用表面活性剂和], anchor: "west")
  draw.content(P(92, 705), caption-text[催化剂络合物\[212\]。], anchor: "west")

  // =================================================================
  // 下半部：液–液界面催化示意
  // =================================================================
  // 1) 有机相（黄色大矩形）—— 先铺满整个区域
  draw.rect(P(97, 784), P(783, 1140), fill: c-yellow, stroke: none)
  // 2) 水相（蓝色）：上边界为弯曲的界面曲线，下边界为矩形底边
  let iface = (
    (97, 1132), (120, 1115), (150, 1098), (180, 1085), (210, 1074),
    (250, 1063), (300, 1057), (350, 1056), (420, 1056), (500, 1056),
    (560, 1054), (600, 1054), (630, 1058), (660, 1066), (690, 1076),
    (720, 1090), (750, 1105), (783, 1124),
  )
  let blue-pts = iface.map(p => P(p.at(0), p.at(1)))
  blue-pts.push(P(783, 1326))
  blue-pts.push(P(97, 1326))
  draw.line(..blue-pts, close: true, fill: c-blue, stroke: none)

  // 3) 表面活性剂：5 条波浪尾链 + 5 个红色亲水头基（圆）
  //    (头基中心 x, y, 尾链上端 x, y)
  let surf = (
    (185, 1129, 143, 955),
    (250, 1105, 247, 932),
    (472, 1100, 486, 928),
    (566, 1096, 581, 926),
    (634, 1103, 641, 938),
  )
  for (hx, hy, tx, ty) in surf {
    // 尾链自头基顶部向上伸展
    tail(hx, hy - 20, tx, ty)
  }
  for (hx, hy, ..) in surf {
    draw.circle(P(hx, hy), radius: 27.5 * u, fill: c-red, stroke: none)
  }

  // 4) 界面处的 Rh 络合物
  // Rh 中心、H（上）、CO（下）、CO（右）
  draw.content(P(371, 1126), text(size: 12pt, fill: c-ink)[Rh], anchor: "center")
  draw.content(P(372, 1076), diag-label[H], anchor: "center")
  draw.content(P(370, 1172), diag-label[CO], anchor: "center")
  draw.content(P(434, 1127), diag-label[CO], anchor: "center")
  // 竖直键：Rh–H、Rh–CO（下）
  draw.line(P(371, 1090), P(371, 1112), stroke: thick-stroke)
  draw.line(P(371, 1141), P(371, 1159), stroke: thick-stroke)
  // 水平键：Rh–CO（右）
  draw.line(P(388, 1126), P(415, 1126), stroke: thick-stroke)
  // 左上 P 配体：三条短斜线（“///”）
  draw.content(P(307, 1091), diag-label[P], anchor: "center")
  for i in range(0, 3) {
    draw.line(P(319 + i * 8, 1106), P(329 + i * 8, 1090), stroke: thick-stroke)
  }
  // 左下 P 配体：实心楔形键 + P 标签
  draw.line(P(354, 1137), P(327, 1143), P(340, 1156), close: true, fill: c-ink, stroke: none)
  draw.content(P(305, 1151), diag-label[P], anchor: "center")
  // 环绕左侧 P/P 的弧形括号
  arc-px(309, 1125, 22, 30, 100deg, 260deg, thick-stroke)

  // 5) 反应/传递箭头（两条弯曲箭头）
  // 产物：自界面向左上方引出，箭头指向上方“产物”
  let prod-pts = (
    (370, 1053), (340, 1043), (310, 1022), (285, 995),
    (268, 960), (260, 925), (259, 890),
  )
  poly(prod-pts, stroke(paint: c-ink, thickness: 1.3pt))
  // 箭头头部（朝上）
  draw.line(P(250, 893), P(259, 877), P(268, 893),
    stroke: stroke(paint: c-ink, thickness: 1.3pt))
  // 化学试剂：自文字下方向下再弯向左，箭头指向界面
  let react-pts = (
    (447, 880), (447, 950), (445, 990), (437, 1020),
    (420, 1038), (395, 1049), (368, 1054),
  )
  poly(react-pts, stroke(paint: c-ink, thickness: 1.3pt))
  // 箭头头部（朝左）
  draw.line(P(372, 1046), P(357, 1054), P(372, 1062),
    stroke: stroke(paint: c-ink, thickness: 1.3pt))

  // 6) 文字标注
  draw.content(P(247, 866), diag-label[产物], anchor: "center")
  draw.content(P(446, 864), diag-label[化学试剂], anchor: "center")
  draw.content(P(345, 920), diag-label[有机物], anchor: "center")
  draw.content(P(345, 946), diag-label[相], anchor: "center")
  // “接口”大字（覆盖在界面附近）
  draw.content(P(719, 1085), text(size: 15pt, fill: c-ink)[接口], anchor: "center")
  // 水相标注（两行）
  draw.content(P(578, 1210), diag-label[(水基的], anchor: "center")
  draw.content(P(560, 1242), diag-label[相)], anchor: "center")
})
