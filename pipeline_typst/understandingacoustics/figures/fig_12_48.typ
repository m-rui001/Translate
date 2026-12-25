// 图 12.48 典型动圈直接辐射式扬声器产品页与结构图（含全部说明文字、尺寸键与剖面示意）
#set page(width: 14cm, height: 8.78cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 702
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let gray = luma(160)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左侧：扬声器剖面图（示意） =====
  // 中心轴点划线
  draw.line(P(10, 360), P(320, 360), stroke: 0.6pt + ink, dash: "dash-dotted")
  // 盆架 BP（左侧竖条与上下横条）
  draw.rect(P(28, 160), P(40, 520), fill: luma(225), stroke: 0.8pt + ink)
  // 磁体 S/PM（上下交叉纹区域）
  draw.rect(P(40, 162), P(190, 228), fill: luma(225), stroke: 0.8pt + ink)
  draw.rect(P(40, 462), P(190, 528), fill: luma(225), stroke: 0.8pt + ink)
  for k in range(16) {
    draw.line(P(42 + k * 9, 162), P(51 + k * 9, 228), stroke: 0.5pt + ink)
    draw.line(P(42 + k * 9, 462), P(51 + k * 9, 528), stroke: 0.5pt + ink)
    draw.line(P(51 + k * 9, 162), P(42 + k * 9, 228), stroke: 0.5pt + ink)
    draw.line(P(51 + k * 9, 462), P(42 + k * 9, 528), stroke: 0.5pt + ink)
  }
  // 极板 PP、导磁柱
  draw.line(..(P(40, 280), P(150, 280), P(170, 295), P(190, 295), P(190, 425), P(170, 425), P(150, 440), P(40, 440)), stroke: 0.8pt + ink)
  // 磁极 N、CP
  draw.rect(P(148, 228), P(185, 330), fill: white, stroke: 0.8pt + ink)
  draw.rect(P(148, 390), P(185, 462), fill: white, stroke: 0.8pt + ink)
  // 音圈 VC 与骨架 B
  draw.rect(P(188, 320), P(205, 400), fill: luma(210), stroke: 0.8pt + ink)
  // 防尘帽 DC
  draw.line(..(P(190, 300), P(240, 320), P(265, 360), P(240, 400), P(190, 420)), stroke: 0.8pt + ink)
  // 振膜 PC（上、下两条斜线到折环 CS）
  draw.line(P(195, 300), P(390, 130), stroke: 0.9pt + ink)
  draw.line(P(225, 300), P(400, 155), stroke: 0.9pt + ink)
  draw.line(P(195, 420), P(390, 590), stroke: 0.9pt + ink)
  draw.line(P(225, 420), P(400, 565), stroke: 0.9pt + ink)
  // 折环/垫圈 CS（右上、右下小方块）
  draw.rect(P(330, 40), P(365, 70), fill: luma(215), stroke: 0.8pt + ink)
  draw.rect(P(330, 620), P(365, 650), fill: luma(215), stroke: 0.8pt + ink)
  // 弹波 SP（波纹线）
  for k in range(2) {
    let yy = 260 + k * 200
    let pts = ()
    for j in range(9) {
      pts.push(P(205 + j * 5, yy + (if calc.rem(j, 2) == 0 { 0 } else { 8 })))
    }
    draw.line(..pts, stroke: 0.7pt + ink)
  }
  // 信号输入引线
  draw.line(P(205, 400), P(230, 470), P(250, 500), stroke: 0.7pt + ink)
  draw.line(P(215, 405), P(240, 470), P(260, 495), stroke: 0.7pt + ink)
  // 剖面图内字母标注
  for (s, x, y) in (("S", 55, 190), ("S", 55, 500), ("BP", 40, 340), ("PM", 105, 250), ("N", 152, 250), ("CP", 155, 290), ("N", 152, 440), ("B", 180, 350), ("B", 180, 380), ("PP", 100, 350), ("VC", 105, 430), ("DC", 235, 370), ("SP", 220, 235), ("PC", 295, 250), ("CS", 330, 100), ("+", 240, 470), ("+", 250, 485)) {
    draw.content(P(x, y), anchor: "center", text(size: 7pt)[#s])
  }
  draw.content(P(245, 542), anchor: "center", text(size: 6.5pt)[信号])
  draw.content(P(245, 566), anchor: "center", text(size: 6.5pt)[输入])
  // 底部图注
  draw.content(P(90, 654), anchor: "center", text(size: 6.2pt)[图 51  动圈直接辐射式扬声器的])
  draw.content(P(90, 676), anchor: "center", text(size: 6.2pt)[典型结构特征。])
  // ===== 右侧：产品文字 =====
  draw.content(P(400, 30), anchor: "west", text(size: 12pt, weight: "bold")[MW-142 5 英寸 DPC 低音单元])
  let lines = (
    "独特的 5 英寸单元，采用阻尼聚合物复合振膜、",
    "大型 3 英寸 Hexatech 音圈、带通气孔的双磁体",
    "系统，响应平滑延伸至 5 kHz，是一款非常出色的",
    "低音/中音驱动单元。",
    "◆功率处理：150 W RMS / 210 W 峰值 ◆音圈直径：3 英寸",
    "◆阻抗：8 Ω ◆直流电阻：5.2 Ω ◆频率响应：48–5,000 Hz",
    "◆Fs：52 Hz ◆V_AS：0.25 ft³ ◆Q_MS：2.14 ◆Q_ES：0.62",
    "◆Q_TS：0.45 ◆X_MAX：3.5 mm ◆净重：2-1/8 lb",
    "◆尺寸：A：5-5/8\"，B：4-5/8\"，C：2-1/16\"，D：3-3/8\"，E：1-1/4\"",
  )
  for (i, s) in lines.enumerate() {
    draw.content(P(400, 64 + i * 18), anchor: "west", text(size: 5.6pt)[#s])
  }
  // 价格行
  draw.content(P(400, 236), anchor: "west", text(size: 8pt, weight: "bold")[#297-020])
  draw.line(P(400, 249), P(505, 249), stroke: 0.8pt + ink, dash: "dotted")
  draw.content(P(555, 236), anchor: "center", text(size: 9.5pt, weight: "bold")[\$71.50])
  draw.content(P(605, 246), anchor: "center", text(size: 5.6pt)[(1-3)])
  draw.content(P(655, 236), anchor: "center", text(size: 9.5pt, weight: "bold")[\$68.90])
  draw.content(P(705, 246), anchor: "center", text(size: 5.6pt)[(4-11)])
  draw.content(P(760, 236), anchor: "center", text(size: 9.5pt, weight: "bold")[\$65.50])
  draw.content(P(812, 246), anchor: "center", text(size: 5.6pt)[（≥12 件）])
  // 产品照片（灰色椭圆扬声器示意）
  for k in range(12) {
    let t = k / 11
    let c = luma(110 + 50 * calc.sin(calc.pi * t))
    draw.circle(P(900 - 25 + 50 * t, 110), radius: (55 + 10 * calc.sin(calc.pi * t)) * u, fill: c, stroke: none)
  }
  draw.circle(P(890, 100), radius: 30 * u, fill: luma(120), stroke: 0.8pt + luma(70))
  draw.rect(P(840, 168), P(900, 205), fill: luma(120), stroke: 0.7pt + luma(70))
  draw.rect(P(910, 168), P(970, 205), fill: luma(130), stroke: 0.7pt + luma(70))
  // 灰色 "SPEAKER DIMENSION KEY" 块
  draw.rect(P(405, 300), P(540, 400), fill: luma(170), stroke: none)
  draw.content(P(472, 325), anchor: "center", text(size: 9pt, weight: "bold", fill: luma(60))[扬声器])
  draw.content(P(472, 350), anchor: "center", text(size: 9pt, weight: "bold", fill: luma(60))[尺寸])
  draw.content(P(472, 375), anchor: "center", text(size: 9pt, weight: "bold", fill: luma(60))[图例])
  // ===== 右下：尺寸键线图 =====
  let Q = (780, 300, 1090, 540)
  draw.rect(P(Q.at(0), Q.at(1)), P(Q.at(2), Q.at(3)), fill: white, stroke: 0.9pt + ink)
  // 截面示意（梯形剖面）
  draw.line(..(P(810, 345), P(1060, 345), P(1040, 360), P(860, 400), P(860, 445), P(1000, 445), P(1000, 480), P(830, 480), P(800, 520), P(800, 345)), stroke: 0.8pt + ink)
  draw.line(P(860, 400), P(820, 400), P(800, 345), stroke: 0.8pt + ink)
  draw.line(P(1000, 445), P(1035, 445), P(1060, 345), stroke: 0.8pt + ink)
  // 尺寸箭头 A、B、C、D、E
  draw.line(P(795, 322), P(1065, 322), stroke: 0.7pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.6))
  draw.content(P(930, 314), anchor: "center", text(size: 8pt)[A])
  draw.line(P(795, 522), P(1070, 522), stroke: 0.7pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.6))
  draw.content(P(930, 514), anchor: "center", text(size: 8pt)[B])
  draw.line(P(1075, 340), P(1075, 500), stroke: 0.7pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.6))
  draw.content(P(1067, 420), anchor: "east", text(size: 8pt)[C])
  draw.line(P(865, 500), P(995, 500), stroke: 0.7pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.6))
  draw.content(P(930, 492), anchor: "center", text(size: 8pt)[D])
  draw.line(P(1010, 455), P(1010, 490), stroke: 0.7pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.6))
  draw.content(P(1018, 472), anchor: "west", text(size: 8pt)[E])
  // 灰色块文字（左侧 "SPEAKER DIMENSION KEY" 延伸到旁边）
  draw.rect(P(400, 380), P(420, 440), fill: luma(150), stroke: none)
})
