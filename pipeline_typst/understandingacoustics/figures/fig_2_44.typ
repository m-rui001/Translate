// =====================================================================
// 图 2.44 —— MW-142 低音扬声器产品目录页（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_44.png（1120×688 px）
//
// 左侧为动圈式扬声器结构剖面示意图及标注（S、BP、PM、CP、N、SP、PC、CS、
// DC、PP、VC、B 等）；右侧为产品型号/参数文字与价格；右上角为扬声器
// 实物照片（黑白示意近似）；下方为 SPEAKER DIMENSION KEY 与尺寸图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1120
#let H = 688
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.1pt)
#let thin = stroke(paint: ink, thickness: 0.75pt)

// 斜线阴影矩形
#let hatch(x0, y0, x1, y1, step: 8, dir: 1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: thin)
  let hh = y1 - y0
  let c = x0 - hh
  while c < x1 {
    let xa = calc.max(x0, c)
    let xb = calc.min(x1, c + hh)
    if xb > xa + 0.1 {
      if dir > 0 {
        draw.line(P(xa, y1 - (xa - c)), P(xb, y1 - (xb - c)), stroke: thin)
      } else {
        draw.line(P(xa, y0 + (xa - c)), P(xb, y0 + (xb - c)), stroke: thin)
      }
    }
    c += step
  }
}

// 黑色实心多边形
#let poly(pts, fill: ink, stroke: none) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
}

// 小号无衬线文字
#let atxt(x, y, s, size, ..rest) = {
  let anchor = if rest.pos().len() > 0 { rest.pos().at(0) } else { "center" }
  let weight = if rest.pos().len() > 1 { rest.pos().at(1) } else { "regular" }
  draw.content(P(x, y), text(s, size: size, fill: ink, font: ("Arial",), weight: weight), anchor: anchor)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：扬声器剖面结构图 =================
  // 磁钢/导磁柱（黑色填充块）
  poly(((55, 120), (120, 120), (120, 165), (75, 165), (55, 150)))
  poly(((55, 350), (120, 350), (120, 305), (75, 305), (55, 320)))
  // 内磁极
  poly(((120, 185), (165, 185), (165, 215), (120, 215)))
  poly(((120, 285), (165, 285), (165, 255), (120, 255)))
  // 中心极靴与气隙
  draw.rect(P(120, 215), P(165, 255), fill: rgb("#d8d8d8"), stroke: thin)
  // 骨架/纸盆（向右张开的锥形）
  draw.line(P(168, 168), P(265, 70), stroke: st)
  draw.line(P(168, 302), P(265, 400), stroke: st)
  // 折环与盆架边缘
  draw.line(P(265, 70), P(305, 40), stroke: st)
  draw.line(P(265, 400), P(305, 430), stroke: st)
  // 盆架横撑
  draw.line(P(160, 120), P(305, 40), stroke: st)
  draw.line(P(160, 350), P(305, 430), stroke: st)
  // 防尘帽
  poly(((165, 195), (225, 210), (225, 262), (165, 275)), fill: rgb("#e6e6e6"), stroke: st)
  // 音圈
  draw.line(P(165, 178), P(225, 195), stroke: st)
  draw.line(P(165, 290), P(225, 268), stroke: st)
  // 外部保护罩/支架轮廓
  draw.line(P(140, 55), P(340, 20), P(360, 60), stroke: thin)
  draw.line(P(140, 420), P(340, 455), P(360, 415), stroke: thin)
  draw.line(P(330, 40), P(315, 430), stroke: thin)
  // 信号端子
  draw.line(P(310, 430), P(332, 470), stroke: st)
  draw.line(P(320, 436), P(342, 472), stroke: st)
  draw.circle(P(336, 474), radius: 5 * u, fill: white, stroke: st)
  draw.circle(P(346, 480), radius: 5 * u, fill: white, stroke: st)

  // 标注文字与引线
  atxt(24, 152, "S", 7pt, "center", "bold")
  atxt(24, 180, "BP", 7pt)
  atxt(66, 158, "PM", 7pt)
  atxt(126, 162, "CP", 7pt)
  atxt(168, 126, "N", 7pt)
  atxt(180, 118, "SP", 7pt)
  atxt(238, 148, "PC", 7pt)
  atxt(302, 68, "CS", 7pt)
  atxt(244, 238, "DC", 7pt)
  atxt(86, 244, "PP", 7pt)
  atxt(116, 356, "VC", 7pt)
  atxt(164, 240, "B", 7pt)
  atxt(164, 284, "B", 7pt)
  atxt(24, 404, "S", 7pt, "center", "bold")
  atxt(196, 497, "信号", 6.5pt)
  atxt(196, 512, "输入", 6.5pt)
  atxt(146, 532, "图 8.1 动圈直接辐射式扬声器的", 7.5pt, "west")
  atxt(146, 548, "典型结构特征（含阻尼聚合物", 7.5pt, "west")
  atxt(146, 564, "复合振膜、大型导磁柱与", 7.5pt, "west")
  atxt(180, 580, "双磁体系统）。", 7.5pt, "west")

  // ================= 右上：产品文字 =================
  atxt(400, 42, "MW-142 5 英寸 DPC 低音单元", 11.5pt, "west", "bold")
  let lines = (
    "独特的 5 英寸单元，采用阻尼聚合物复合振膜、",
    "大型 3 英寸 Hexatech 音圈、带通气孔的双磁体",
    "系统，响应平滑延伸至 5 kHz。所有这些造就了",
    "一款非常出色的低音/中音驱动单元。",
  )
  for (i, ln) in lines.enumerate() {
    atxt(400, 74 + i * 16, ln, 7.5pt, "west")
  }
  let specs = (
    "◆Power handling: 150 watts RMS/210 watts max ◆Voice",
    "coil diameter: 3\" ◆Impedance: 8 ohms ◆DC resistance: 5.2",
    "ohms ◆Frequency response: 48-5,000 Hz ◆Fs: 52 Hz ◆Vas:",
    "25 cu. ft ◆Qms: 2.14 ◆Qes: .62 ◆Qts: .45 ◆XMAX: 3.5mm ◆Net weight: 2-1/8 lbs.",
    "◆Dimensions: A: 5-5/8\", B: 4-5/8\", C: 2-1/16\", D: 3-3/8\", E: 1-1/4\"",
  )
  for (i, ln) in specs.enumerate() {
    atxt(400, 164 + i * 17, ln, 6.8pt, "west")
  }
  // 价格行
  atxt(400, 268, "#297-020 ...............................", 9pt, "west")
  atxt(752, 268, "$71.50", 9.5pt, "west", "bold")
  atxt(866, 268, "$68.90", 9.5pt, "west", "bold")
  atxt(972, 268, "$65.50", 9.5pt, "west", "bold")
  atxt(820, 280, "(1-3)", 5pt, "center")
  atxt(930, 280, "(4-11)", 5pt, "center")
  atxt(1036, 280, "(12-UP)", 5pt, "center")

  // ================= 右上角：扬声器照片（黑白示意） =================
  // 外框/盆架
  for i in range(16) {
    let g = 24 + i * 8
    let rx = 108 - i * 0.5
    let ry = 58 - i * 2.2
    draw.circle(P(978, 118), radius: 1 * u, stroke: none, fill: rgb(int(g), int(g), int(g)))
  }
  // 用椭圆近似锥盆（多圈灰度椭圆）
  for i in range(0, 14) {
    let t = i / 13
    let rx = 96 - 55 * t
    let ry = 52 - 30 * t
    let g = 65 + 55 * t
    let pts = ()
    for k in range(0, 48) {
      let a = 2 * calc.pi * k / 48
      pts.push(P(978 + rx * calc.cos(a), 118 - 12 + ry * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: rgb(int(g), int(g), int(g)), stroke: none)
  }
  // 防尘帽（中心）
  for i in range(0, 8) {
    let t = i / 7
    let r = 30 - 18 * t
    let g = 30 + 50 * t
    draw.circle(P(978, 106), radius: r * u, fill: rgb(int(g), int(g), int(g)), stroke: none)
  }
  // 安装孔（法兰上的亮点）
  for k in range(0, 8) {
    let a = k * 45deg + 20deg
    draw.circle(P(978 + 98 * calc.cos(a), 118 - 12 + 54 * calc.sin(a)), radius: 3.5 * u, fill: rgb("#cccccc"), stroke: none)
  }

  // ================= 右下：SPEAKER DIMENSION KEY =================
  // 灰色纹理底框
  draw.rect(P(405, 385), P(735, 552), fill: rgb("#9a9a9a"), stroke: none)
  for i in range(180) {
    let gx = 407 + calc.rem(i * 71, 326)
    let gy = 387 + calc.rem(i * 53, 163)
    let g = 110 + calc.rem(i * 37, 80)
    draw.circle(P(gx, gy), radius: 1.2 * u, fill: rgb(int(g), int(g), int(g)), stroke: none)
  }
  atxt(425, 428, "SPEAKER", 13pt, "west", "bold")
  atxt(425, 466, "DIMENSION", 13pt, "west", "bold")
  atxt(425, 504, "KEY", 13pt, "west", "bold")

  // 尺寸图框与内部剖面
  draw.rect(P(760, 388), P(1075, 565), stroke: st, fill: white)
  // 盆架与锥盆简图
  draw.line(P(792, 455), P(1050, 455), stroke: st)
  draw.line(P(792, 455), P(820, 420), P(1022, 420), P(1050, 455), stroke: st)
  draw.line(P(820, 420), P(858, 468), P(988, 468), P(1022, 420), stroke: st)
  draw.line(P(858, 468), P(858, 495), P(988, 495), P(988, 468), stroke: st)
  draw.line(P(838, 495), P(1008, 495), stroke: st)
  draw.line(P(850, 510), P(996, 510), stroke: st)
  // 尺寸箭头 A（顶宽）
  draw.line(P(792, 410), P(1050, 410), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.6))
  draw.line(P(792, 404), P(792, 420), stroke: thin)
  draw.line(P(1050, 404), P(1050, 420), stroke: thin)
  atxt(920, 408, "A", 7pt)
  // 尺寸箭头 B（底宽）
  draw.line(P(780, 538), P(1058, 538), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.6))
  draw.line(P(780, 528), P(780, 548), stroke: thin)
  draw.line(P(1058, 528), P(1058, 548), stroke: thin)
  atxt(920, 536, "B", 7pt)
  // 尺寸箭头 C（右高）
  draw.line(P(1064, 420), P(1064, 548), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.6))
  atxt(1064, 485, "C", 7pt)
  // 尺寸箭头 D（内宽）
  draw.line(P(758, 512), P(1058, 512), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.55))
  atxt(900, 512, "D", 7pt)
  // 尺寸箭头 E（右侧小高）
  draw.line(P(1002, 470), P(1002, 510), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.5))
  atxt(1014, 490, "E", 6.5pt)
})
