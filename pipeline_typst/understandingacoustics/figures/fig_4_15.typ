// =====================================================================
// 图 4.15 —— 开槽圆柱形弹性结构（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_15.png（544×648 px）
//
// 三维透视的圆柱体：顶面为带 8 个安装孔的圆环，侧壁开有多排交错的长槽
// （编号 72、74、76、78、80、70 以及尺寸 R、b、u、v、g、t、3）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 544
#let H = 648
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.5pt)
#let thin = stroke(paint: ink, thickness: 1.0pt)
#let arrow = (end: "stealth", scale: 0.7)

#let txt(x, y, s, sz, anchor, weight) = {
  draw.content(P(x, y), text(s, size: sz, fill: ink, font: ("Arial",), weight: weight), anchor: anchor)
}

// 椭圆弧点列
#let ell-pts(cx, cy, rx, ry, a0, a1, n: 46) = {
  let pts = ()
  for i in range(0, n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  pts
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 圆柱外轮廓 ----------
  let cx = 271
  let rx = 186
  let ry = 58
  let ytop = 95
  let ybot = 560
  // 顶面外椭圆
  draw.line(..ell-pts(cx, ytop, rx, ry, 0, 360), close: true, stroke: st, fill: white)
  // 两侧竖边
  draw.line(P(cx - rx, ytop), P(cx - rx, ybot), stroke: st)
  draw.line(P(cx + rx, ytop), P(cx + rx, ybot), stroke: st)
  // 底部前半弧
  draw.line(..ell-pts(cx, ybot, rx, ry, 0, 180), stroke: st)
  // 底部后半弧（虚线）
  draw.line(..ell-pts(cx, ybot, rx, ry, 180, 360), stroke: (paint: ink, thickness: 1pt, dash: (4pt, 4pt)))

  // ---------- 顶部圆环与安装孔 ----------
  draw.line(..ell-pts(cx, ytop, rx - 26, ry - 16, 0, 360), close: true, stroke: thin)
  for i in range(0, 8) {
    let a = (i * 45 + 20) * 1deg
    let hx = cx + (rx - 40) * calc.cos(a)
    let hy = ytop + (ry - 22) * calc.sin(a)
    draw.circle(P(hx, hy), radius: 8 * u, stroke: thin, fill: white)
  }
  // 中央开口（内椭圆 + 内壁可见的环槽）
  draw.line(..ell-pts(cx, ytop, rx - 70, ry - 26, 0, 360), close: true, stroke: st)
  // 内壁槽（三条弧形带）
  for (dy, ww) in ((-18, 110), (0, 130), (16, 95)) {
    let band = ()
    for i in range(0, 31) {
      let a = (200 + 140 * i / 30) * 1deg
      band.push(P(cx + ww * calc.cos(a), ytop + dy + 18 * calc.sin(a)))
    }
    draw.line(..band, stroke: thin)
    let band2 = ()
    for i in range(0, 31) {
      let a = (200 + 140 * i / 30) * 1deg
      band2.push(P(cx + ww * calc.cos(a), ytop + dy + 26 + 18 * calc.sin(a)))
    }
    draw.line(..band2, stroke: thin)
  }

  // ---------- 侧壁长槽（多排交错） ----------
  let rows = (255, 300, 342, 384, 426, 468, 508)
  for (ri, yy) in rows.enumerate() {
    // 每条槽为圆角长条（左右两段），用折线近似
    let shift = if calc.rem(ri, 2) == 0 { 0 } else { 10 }
    for (x0, x1) in ((104 + shift, 262), (286, 432 - shift)) {
      let h = 15
      // 槽轮廓（圆角矩形，底部带阴影）
      draw.line(
        P(x0 + 8, yy), P(x1 - 8, yy), P(x1, yy + h / 2), P(x1 - 8, yy + h),
        P(x0 + 8, yy + h), P(x0, yy + h / 2), close: true,
        stroke: thin, fill: white,
      )
      // 槽内底部阴影线
      draw.line(P(x0 + 10, yy + h - 4), P(x1 - 10, yy + h - 4), stroke: thin)
      for k in range(0, 7) {
        let sx = x0 + 16 + k * 20
        draw.line(P(sx, yy + h - 4), P(sx - 4, yy + h - 1), stroke: thin)
      }
    }
  }

  // ---------- 标注与引线 ----------
  // 70：顶部边缘
  txt(510, 24, "70", 9pt, "center", "regular")
  draw.line(P(488, 44), P(462, 76), stroke: st, mark: arrow)
  // b：顶部厚度
  txt(462, 20, "b", 9pt, "center", "regular")
  draw.line(P(455, 30), P(430, 52), stroke: st)
  // R：顶面半径
  txt(240, 72, "R", 10pt, "center", "regular")
  draw.line(P(268, 85), P(330, 42), stroke: st, mark: (start: "stealth", scale: 0.6))
  // 72：顶面边缘
  txt(42, 148, "72", 9pt, "center", "regular")
  draw.line(P(58, 142), P(90, 128), stroke: st)
  // g：顶面与侧壁间距
  txt(42, 190, "g", 9pt, "center", "regular")
  draw.line(P(58, 195), P(96, 195), stroke: thin)
  draw.line(P(52, 192), P(52, 244), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.5))
  // u：顶部高度
  txt(508, 122, "u", 9pt, "center", "regular")
  draw.line(P(482, 102), P(495, 102), stroke: thin)
  draw.line(P(482, 190), P(495, 190), stroke: thin)
  draw.line(P(488, 104), P(488, 188), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.5))
  // 78：槽（右）
  txt(494, 290, "78", 9pt, "center", "regular")
  draw.line(P(480, 286), P(448, 274), stroke: st)
  draw.line(P(480, 292), P(448, 316), stroke: st)
  // 76：槽（右中）
  txt(492, 366, "76", 9pt, "center", "regular")
  draw.line(P(478, 366), P(448, 364), stroke: st)
  // t：壁厚
  txt(48, 336, "t", 9pt, "center", "regular")
  draw.line(P(66, 290), P(80, 290), stroke: thin)
  draw.line(P(66, 368), P(80, 368), stroke: thin)
  draw.line(P(72, 292), P(72, 366), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.5))
  // 3：上下标记
  txt(14, 512, "3", 10pt, "center", "regular")
  draw.line(P(30, 520), P(30, 548), stroke: st, mark: arrow)
  txt(528, 508, "3", 10pt, "center", "regular")
  draw.line(P(526, 520), P(526, 556), stroke: st, mark: arrow)
  // v：底部高度
  txt(505, 528, "v", 9pt, "center", "regular")
  draw.line(P(478, 490), P(492, 490), stroke: thin)
  draw.line(P(478, 548), P(492, 548), stroke: thin)
  draw.line(P(482, 492), P(482, 546), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.5))
  // 74：底部
  txt(48, 530, "74", 9pt, "center", "regular")
  draw.line(P(62, 524), P(92, 548), stroke: st)
  // 80：底部三处
  txt(166, 604, "80", 9pt, "center", "regular")
  draw.line(P(172, 592), P(186, 554), stroke: st)
  txt(280, 616, "80", 9pt, "center", "regular")
  draw.line(P(280, 602), P(280, 560), stroke: st)
  txt(366, 604, "80", 9pt, "center", "regular")
  draw.line(P(360, 592), P(346, 556), stroke: st)
})
