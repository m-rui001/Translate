// =====================================================================
// 图 5.10 —— 利益相关者、产品数据与设计单元的框架图
// 原图：figures/fig05-10.png（1000×557）
// 说明：左侧 设计任务；内部/外部利益相关者；中央 product/data 圆柱；
//       下方 设计单元（决策过程 → 需求 / 技术视界）；右侧 目标 / 新手段。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 557
#let wcm = 15.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let gray = rgb("#8f8f8f")
#let lgray = rgb("#c9c9c9")
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let arrow(a, b, t: 1.2pt, both: false) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: if both { (start: "stealth", end: "stealth", fill: black, scale: 0.5) } else { (end: "stealth", fill: black, scale: 0.5) },
)
#let arrow2(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(2pt, black))
#let rbox(x0, y0, x1, y1, fill: white, t: 1.2pt, radius: 5pt) = draw.rect(
  P(x0, y0), P(x1, y1), fill: fill, stroke: st(t, black), radius: radius,
)
#let hline(a, b, t: 1.2pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
#let vline(a, b, t: 1.2pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
#let lline(..ps) = draw.line(..ps.pos().map(q => P(q.at(0), q.at(1))), stroke: st(1.2pt, black))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左侧 设计任务 ============
  rbox(10, 28, 84, 128, fill: white, t: 1pt, radius: 6pt)
  txt(42, 58, [设计], size: 15.5pt)
  txt(42, 96, [任务], size: 15.5pt)

  // ============ 内部利益相关者框 ============
  draw.rect(P(96, 10), P(352, 162), fill: white, stroke: st(1.2pt, black))
  draw.rect(P(97, 11), P(351, 47), fill: gray, stroke: none)
  txt(224, 29, [内部利益相关者], size: 16pt, fill: white)
  rbox(118, 66, 330, 108, fill: white, t: 1.2pt, radius: 6pt)
  txt(174, 87, [产品], size: 16pt)
  txt(268, 87, [定义], size: 16pt)
  rbox(118, 118, 330, 152, fill: white, t: 1.2pt, radius: 6pt)
  txt(174, 135, [产品], size: 16pt)
  txt(268, 135, [实现], size: 16pt)

  // ============ 外部利益相关者框 ============
  draw.rect(P(628, 10), P(880, 244), fill: white, stroke: st(1.2pt, black))
  draw.rect(P(629, 11), P(879, 47), fill: gray, stroke: none)
  txt(754, 29, [外部利益相关者], size: 16pt, fill: white)
  let ext = ([客户], [国家与社会], [竞争者], [供应商])
  for (i, s) in ext.enumerate() {
    let yy = 66 + i * 38
    rbox(648, yy, 856, yy + 32, fill: white, t: 1.2pt, radius: 6pt)
    txt(752, yy + 16, s, size: 16pt)
  }

  // ============ 中央数据圆柱 ============
  let cx = 482
  let rx = 54
  let ry = 16
  let ytop = 80
  // 侧壁
  draw.rect(P(cx - rx, ytop), P(cx + rx, 220), fill: white, stroke: none)
  vline((cx - rx, ytop), (cx - rx, 220))
  vline((cx + rx, ytop), (cx + rx, 220))
  // 三段弧
  for yy in (114, 150, 188, 220) {
    let pts = ()
    for i in range(0, 41) {
      let a = calc.pi * i / 40
      pts.push(P(cx + rx * calc.cos(a), yy + ry * calc.sin(a)))
    }
    draw.line(..pts, stroke: st(1.4pt, black))
    // 上弧(仅顶部开口)
    if yy == ytop {
      let tp = ()
      for i in range(0, 41) {
        let a = calc.pi + calc.pi * i / 40
        tp.push(P(cx + rx * calc.cos(a), yy + ry * calc.sin(a)))
      }
      draw.line(tp.at(0), tp.at(tp.len() - 1), stroke: st(1.4pt, black))
    }
  }
  // 顶椭圆
  let tp = ()
  for i in range(0, 61) {
    let a = 2 * calc.pi * i / 60
    tp.push(P(cx + rx * calc.cos(a), ytop + ry * calc.sin(a)))
  }
  draw.line(..tp, close: true, fill: white, stroke: st(1.4pt, black))
  // 文字
  txt(cx, 122, [产品], size: 16pt, style: "italic")
  txt(cx, 158, [数据], size: 16pt, style: "italic")

  // ============ 设计单元大框 ============
  draw.rect(P(204, 282), P(744, 518), fill: white, stroke: st(1.2pt, black))
  draw.rect(P(205, 283), P(743, 322), fill: rgb("#595959"), stroke: none)
  txt(262, 302, [设计单元], size: 17pt, fill: white)
  // 决策过程（圆角框）
  rbox(420, 374, 562, 442, fill: white, t: 1.2pt, radius: 12pt)
  txt(480, 400, [决策], size: 16pt)
  txt(480, 426, [过程], size: 16pt)
  // 需求 / 技术视界
  rbox(276, 446, 458, 480, fill: white, t: 1.2pt, radius: 8pt)
  txt(376, 463, [需求], size: 16pt)
  rbox(510, 446, 692, 480, fill: white, t: 1.2pt, radius: 8pt)
  txt(580, 463, [技术视界], size: 16pt)

  // ============ 右侧 目标 / 新手段 ============
  rbox(882, 316, 966, 352, fill: white, t: 1.2pt, radius: 2pt)
  txt(932, 334, [目标], size: 16pt)
  rbox(818, 380, 902, 432, fill: white, t: 1.2pt, radius: 2pt)
  txt(848, 396, [新], size: 16pt)
  txt(848, 416, [手段], size: 16pt)

  // ============ 连线与箭头 ============
  // 外部↔内部（顶部双向粗箭头）
  arrow((352, 42), (626, 42), t: 2pt, both: true)
  // 内部/外部 ↔ 圆柱
  arrow((352, 103), (426, 103), t: 2pt, both: true)
  arrow((538, 103), (626, 103), t: 2pt, both: true)
  arrow((330, 130), (426, 130), t: 2pt, both: true)
  arrow((538, 130), (626, 130), t: 2pt, both: true)
  // 内部/外部 → 设计单元、圆柱（折线）
  lline((118, 138), (108, 138), (108, 468), (272, 468))
  arrow((272, 468), (280, 468))
  lline((330, 152), (330, 162), (452, 162), (452, 374))
  arrow((452, 360), (452, 374))
  lline((640, 152), (640, 202), (452, 202), (452, 374))
  arrow((452, 360), (452, 374))
  // 设计任务 → 设计单元（灰箭头）
  draw.line(P(84, 76), P(204, 290), stroke: st(1.6pt, lgray), mark: (end: "stealth", fill: lgray, scale: 0.6))
  // 外部框 → 目标 / 新手段
  arrow((858, 84), (932, 84))
  lline((932, 84), (932, 84), (932, 316))
  lline((858, 122), (932, 122), (932, 316))
  lline((858, 160), (932, 160), (932, 316))
  arrow((858, 198), (868, 198))
  lline((868, 198), (868, 400), (880, 400))
  arrow((858, 236), (868, 236))
  arrow((932, 352), (932, 380), t: 1.2pt)
  // 新手段 ← 设计单元 / 技术视界
  lline((744, 468), (810, 468), (810, 400), (818, 400))
  // 重新画设计单元到新手段的箭头
  arrow((744, 463), (810, 463), t: 1.2pt)
  lline((810, 463), (810, 416), (818, 416))

  // 决策过程 ↔ 需求 / 技术视界
  arrow((400, 446), (400, 432)) // 左上台
  lline((400, 446), (400, 430), (420, 416))
  arrow((470, 442), (440, 446))
  arrow((520, 442), (540, 446))
  arrow((590, 446), (562, 416))
  arrow((560, 468), (590, 432)) // 右上台
  // 需求/技术视界 → 决策过程
  lline((330, 446), (330, 408), (420, 408))
  arrow((330, 408), (420, 408))
  lline((640, 446), (640, 404), (562, 404))

  // 设计单元 ↔ 圆柱（定义）
  arrow((458, 220), (458, 282), t: 1.4pt)
  arrow((502, 220), (502, 282), t: 1.4pt)
  // 决策过程 → 圆柱（定义）
  lline((462, 374), (462, 282), (490, 282))
  arrow((490, 282), (490, 374))
  txt(500, 262, [定义], size: 16pt)
  // 设计单元底部 → 圆柱？底边引线（原图底部闭环）
  lline((300, 518), (300, 540), (760, 540), (760, 468))
  arrow((760, 468), (760, 468))
})
