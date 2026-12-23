// =====================================================================
// 图 4.31 —— 连续低聚工艺流程图（P&ID 风格）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_31.png（1062×669 px）
//
// 组成：左侧五股进料（CO、H₂、>1-十二烯、癸、DMF/彩妆）经计量泵送出；
//       CO 分两路：一路（x≈277）与 H₂ 支路（x≈253）各经阀门后并入 HCTR 盘管顶部，
//       另一路（x≈547）经阀门进入 CSTR 顶部；H₂ 与 CO 主管经阀门后并入 x≈877 下料管进倾析器；
//       另有三股有机进料汇入左侧总管（x≈308），经 HCTR 盘管换热后由阀门进 CSTR；
//       CSTR 釜底经泵送至倾析器；倾析器顶产物流出，底部经泵循环回左侧总管。
// 管线、设备符号均以 CeTZ 手工绘制；坐标沿用原图像素（左上原点）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 1062
#let H = 669
#let u = 20 / W // 20 cm 宽
#set page(width: 20cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm）
#let P(x, y) = (x * u, -y * u)

// 线型
#let c-ink = rgb("#111111")
#let pipe-st = stroke(paint: c-ink, thickness: 1.6pt)
#let eq-st   = stroke(paint: c-ink, thickness: 1.5pt)
#let gray-st = stroke(paint: rgb("#777777"), thickness: 0.8pt)

// 管线折线
#let pipe(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: pipe-st)

// 流向箭头（尖端在 (x,y)，(dx,dy) 为单位方向向量）
#let flow-arrow(x, y, dx, dy, s: 12) = {
  draw.line(
    P(x, y), P(x - dx * s - dy * s * 0.55, y - dy * s + dx * s * 0.55),
    stroke: pipe-st,
  )
  draw.line(
    P(x, y), P(x - dx * s + dy * s * 0.55, y - dy * s - dx * s * 0.55),
    stroke: pipe-st,
  )
}

// 进料标签：左端内凹人字缺口、右端尖出（x0..x1 为主体，尖点在 x1+12）
#let feed-tag(y0, y1, body, size: 11.5pt) = {
  let x0 = 12
  let x1 = 116
  let ym = (y0 + y1) / 2
  draw.line(
    P(x0, y0), P(x1, y0), P(x1 + 12, ym), P(x1, y1), P(x0, y1), P(x0 + 12, ym),
    close: true, fill: white, stroke: eq-st,
  )
  draw.content(P(64, ym), text(size: size)[#body], anchor: "center")
}

// 产物标签：左端内凹人字缺口、右端尖出
#let product-tag(y0, y1, body) = {
  let x0 = 932
  let x1 = 1036
  let ym = (y0 + y1) / 2
  draw.line(
    P(x0, y0), P(x1, y0), P(x1 + 13, ym), P(x1, y1), P(x0, y1), P(x0 + 13, ym),
    close: true, fill: white, stroke: eq-st,
  )
  draw.content(P(981, ym), text(size: 11.5pt)[#body], anchor: "center")
}

// 离心泵：圆 + 内部“T”与指向出口的三角形（mirror: false 表示流向向右）
#let pump(cx, cy, mirror: false, r: 28.5) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: eq-st)
  let s = if mirror { -1 } else { 1 }
  // 内部“T”形
  draw.line(P(cx - s * 13, cy - 9), P(cx - s * 13, cy + 9), stroke: eq-st)
  draw.line(P(cx - s * 13, cy), P(cx + s * 8, cy), stroke: eq-st)
  // 上下两条斜弦（自左上方/左下方圆弧指向右侧圆弧）
  draw.line(P(cx - s * 15, cy - 25), P(cx + s * 24, cy - 9), stroke: eq-st)
  draw.line(P(cx - s * 15, cy + 25), P(cx + s * 24, cy + 9), stroke: eq-st)
}

// 阀门：左右对顶三角形 + 上方执行器方框（方向朝上）
#let valve(cx, cy, half: 18.5, hh: 9.5) = {
  draw.line(
    P(cx - half, cy - hh), P(cx - half, cy + hh), P(cx, cy),
    P(cx + half, cy + hh), P(cx + half, cy - hh), P(cx, cy),
    close: true, fill: white, stroke: eq-st,
  )
  draw.line(P(cx, cy), P(cx, cy - 16), stroke: eq-st)
  draw.rect(P(cx - 7.5, cy - 30), P(cx + 7.5, cy - 16), fill: white, stroke: eq-st)
}

// 搅拌釜 / 分液罐：椭圆顶 + 直壁 + 椭圆底，外加下半部夹套
//   cx：中心 x；top：顶顶点 y；bot：底顶点 y；w：内宽；dome：顶椭圆半高；
//   jy0：夹套上沿 y；jbot：夹套底顶点 y；jw：夹套外半宽
#let vessel(cx, top, bot, w: 138, dome: 35, jy0: 452, jbot: 545, jw: 78.5) = {
  let hw = w / 2
  let ys = top + dome        // 直壁上端
  let yb = bot - (bot - ys) * 0.46 // 直壁下端（底部椭圆起点）
  yb = bot - 34
  draw.arc(P(cx + hw, ys), start: 0deg, stop: 180deg, radius: (hw * u, dome * u), stroke: eq-st)
  draw.line(P(cx - hw, ys), P(cx - hw, yb), stroke: eq-st)
  draw.line(P(cx + hw, ys), P(cx + hw, yb), stroke: eq-st)
  draw.arc(P(cx - hw, yb), start: 180deg, stop: 360deg, radius: (hw * u, (bot - yb) * u), stroke: eq-st)
  // 夹套：外侧竖线 + 底部椭圆弧 + 顶部短连接线
  draw.line(P(cx - jw, jy0), P(cx - jw, yb), stroke: eq-st)
  draw.line(P(cx + jw, jy0), P(cx + jw, yb), stroke: eq-st)
  draw.arc(P(cx - jw, yb), start: 180deg, stop: 360deg, radius: (jw * u, (jbot - yb) * u), stroke: eq-st)
  draw.line(P(cx - jw, jy0), P(cx - hw, jy0), stroke: eq-st)
  draw.line(P(cx + jw, jy0), P(cx + hw, jy0), stroke: eq-st)
}

// 液位线组：一条主液位（宽 w1）加三条渐短细线
#let level(cx, y, w1, w2, w3, w4, ystep: 4.6, stroke: gray-st) = {
  draw.line(P(cx - w1 / 2, y), P(cx + w1 / 2, y), stroke: stroke)
  draw.line(P(cx - w2 / 2, y + ystep), P(cx + w2 / 2, y + ystep), stroke: stroke)
  draw.line(P(cx - w3 / 2, y + ystep * 2), P(cx + w3 / 2, y + ystep * 2), stroke: stroke)
  draw.line(P(cx - w4 / 2, y + ystep * 3), P(cx + w4 / 2, y + ystep * 3), stroke: stroke)
}

// HCTR 盘管：上下两条薄集箱 + 中间 33 道略倾斜的往复盘管（左端低、右端高 4 px）
#let coil() = {
  let xl = 351
  let xr = 448
  let rr = 4.55
  // 顶部集箱
  draw.rect(P(355, 268), P(448, 276), fill: white, stroke: eq-st)
  // 蛇形盘管：自右向左为第 0 道，左右两端以半圆连接
  let pts = ()
  let ns = 33
  let dy = 9.1
  for i in range(ns) {
    let yR = 272 + i * dy
    let yL = yR + 4
    if calc.even(i) {
      // 自右向左
      pts.push((xr, yR))
      pts.push((xl, yL))
      if i < ns - 1 {
        for j in range(1, 8) {
          let th = j * calc.pi / 8
          pts.push((xl - rr * calc.sin(th), yL + rr - rr * calc.cos(th)))
        }
      }
    } else {
      // 自左向右
      pts.push((xl, yL))
      pts.push((xr, yR))
      if i < ns - 1 {
        for j in range(1, 8) {
          let th = j * calc.pi / 8
          pts.push((xr + rr * calc.sin(th), yR + rr - rr * calc.cos(th)))
        }
      }
    }
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: eq-st)
  // 底部集箱
  draw.rect(P(355, 564), P(448, 572), fill: white, stroke: eq-st)
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 左侧进料标签与计量泵 =====================
  feed-tag(23, 59, [CO])
  feed-tag(105, 141, [H#sub[2]])
  feed-tag(279, 315, [>1-十二烯])
  feed-tag(380, 416, [癸])

  // DMF / 彩妆 双行标签（框略高）
  draw.line(
    P(12, 494), P(116, 494), P(128, 515.5), P(116, 537), P(12, 537), P(24, 515.5),
    close: true, fill: white, stroke: eq-st,
  )
  draw.content(P(69, 506.5), text(size: 10pt)[DMF], anchor: "center")
  draw.content(P(56, 526.5), text(size: 12pt)[彩妆], anchor: "center")

  // 进料标签尖端至泵入口的短连接管
  for y in (41, 123, 297.5, 398, 515.5) {
    pipe(((128, y), (169.5, y)))
  }
  // 五台计量泵（与进料标签同高）
  pump(198, 41)
  pump(198, 123)
  pump(198, 297.5)
  pump(198, 398)
  pump(198, 515.5)

  // ===================== CO 管线 =====================
  // 主管：泵 → 右行至 x=767 → 下折至 y=174 → 阀 → x=877 → 下入倾析器顶部
  pipe(((226, 41), (767, 41), (767, 174), (794, 174)))
  flow-arrow(790, 174, 1, 0)
  valve(813, 174)
  pipe(((832, 174), (877, 174), (877, 318)))
  flow-arrow(877, 318, 0, 1)
  // 支管 1（x=277）：下至 y=158 → 阀 → 右行至 x=396 → 下入盘管顶部
  pipe(((277, 41), (277, 158), (305, 158)))
  flow-arrow(301, 158, 1, 0)
  valve(323.5, 158)
  pipe(((342, 158), (396, 158), (396, 268)))
  // 支管 2（x=547）：下至 y=174 → 阀 → x=660 → 下入 CSTR 顶部
  pipe(((547, 41), (547, 174), (575, 174)))
  flow-arrow(571, 174, 1, 0)
  valve(594, 174)
  pipe(((613, 174), (660, 174), (660, 360)))
  flow-arrow(660, 360, 0, 1)

  // ===================== H₂ 管线 =====================
  // 主管：泵 → 右行（在 x=277、547 跨越处断开）→ 至 x=739 → 下折至 y=232 → 阀 → 并入 x=877
  pipe(((226, 123), (270, 123)))
  pipe(((284, 123), (540, 123)))
  pipe(((554, 123), (739, 123), (739, 232), (794, 232)))
  flow-arrow(790, 232, 1, 0)
  valve(813, 232)
  pipe(((832, 232), (877, 232)))
  flow-arrow(876, 232, 1, 0)
  // 支管（x=253）：下至 y=218 → 阀 → 右行汇入 x=396 竖管
  pipe(((253, 123), (253, 218), (305, 218)))
  flow-arrow(301, 218, 1, 0)
  valve(323.5, 218)
  pipe(((342, 218), (396, 218)))
  flow-arrow(394, 218, 1, 0)

  // ===================== 三股有机进料与总管 =====================
  // >1-十二烯、癸、DMF 各自经泵后由箭头汇入 x=308 竖直总管
  pipe(((226, 297.5), (309, 297.5)))
  flow-arrow(306, 297.5, 1, 0)
  pipe(((226, 398), (309, 398)))
  flow-arrow(306, 398, 1, 0)
  pipe(((226, 515.5), (309, 515.5)))
  flow-arrow(306, 515.5, 1, 0)
  // 竖直总管
  pipe(((308.5, 255), (308.5, 627)))
  // 总管顶端 → 右行汇入 x=396（盘管进料竖管），并带斜杠标记
  pipe(((308.5, 255), (397, 255)))
  flow-arrow(396, 255, 1, 0)
  draw.line(P(385, 265), P(406, 245), stroke: pipe-st)

  // ===================== HCTR 换热盘管 =====================
  coil()
  draw.content(P(367, 596), text(size: 13pt)[HCTR], anchor: "center")
  // 盘管底部出口：下 → 右至 x=466 → 上至 y=306 → 阀 → x=599 → 下入 CSTR 顶部
  pipe(((396, 572), (396, 597), (466, 597), (466, 306), (507, 306)))
  flow-arrow(503, 306, 1, 0)
  valve(526, 306)
  pipe(((545, 306), (599, 306), (599, 357)))
  flow-arrow(599, 357, 0, 1)

  // ===================== CSTR 搅拌反应器 =====================
  vessel(621, 352, 535, w: 138, dome: 35, jy0: 452, jbot: 545, jw: 78.5)
  // 搅拌轴与锚式搅拌桨
  draw.line(P(621.5, 352), P(621.5, 481), stroke: eq-st)
  draw.line(P(587, 444), P(587, 471), stroke: eq-st)
  draw.line(P(656, 444), P(656, 471), stroke: eq-st)
  draw.arc(P(587, 471), start: 180deg, stop: 360deg, radius: (34.5 * u, 10 * u), stroke: eq-st)
  // 液位线组（上层）
  level(621, 422.5, 138, 109, 83, 41)
  draw.content(P(586, 562), text(size: 11.5pt)[CSTR], anchor: "center")

  // ===================== CSTR → 倾析器 输送泵 =====================
  pipe(((621.5, 535), (621.5, 575.5), (664, 575.5)))
  pump(692.5, 575.5)
  pipe(((721, 575.5), (748, 575.5), (748, 300), (822, 300), (822, 338)))
  flow-arrow(822, 338, 0, 1)

  // ===================== 倾析器 =====================
  vessel(877.5, 316, 516, w: 151, dome: 36, jy0: 421, jbot: 526, jw: 85.5)
  // 上、下两层液位线组
  level(877.5, 367.5, 151, 120, 90, 45)
  level(877.5, 442, 151, 116, 83, 41)
  draw.content(P(821, 548), text(size: 12pt)[倾析器], anchor: "center")

  // ===================== 产物出口 =====================
  product-tag(280, 315, [产物])
  // 罐内插管斜向上 → 竖升至 y=298 → 右入产物标签
  pipe(((897, 405), (924, 331), (924, 298), (945, 298)))

  // ===================== 底部循环管线 =====================
  // 倾析器底 → 下至 y=627.5 → 左经泵 → 至 x=308.5 总管
  pipe(((877.5, 516), (877.5, 627.5), (821, 627.5)))
  flow-arrow(833, 627.5, -1, 0)
  pump(792.5, 627.5, mirror: true)
  pipe(((764, 627.5), (308.5, 627)))
})
