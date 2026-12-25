// ============================================================
// 图 17.5：LNG 液化项目的三种融资结构（一体化/代加工/股权成本）
// 原图 878×460 px
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 8.38cm, margin: 0pt)
#set text(font: font, size: 7pt)
#let W = 878
#let H = 460

#canvas(length: 16cm / 878, {
  rect(0, 0, W, H, fill: white)
  let bl = rgb("#2e4a7d")
  let red = rgb("#e01b24")
  let org = rgb("#e06a1b")
  let ell_fill(x, y, rx, ry, fill, stroke, sw: 1pt) = {
    let pts = ()
    for i in range(0, 72) {
      let a = i * 360deg / 72
      pts.push((x + rx * calc.cos(a), -(y + ry * calc.sin(a))))
    }
    draw.line(..pts, close: true, fill: fill, stroke: (paint: stroke, thickness: sw))
  }
  // 两条列间虚线
  seg(262, 20, 262, 395, col: rgb("#bdbdbd"), w: 1pt)
  seg(618, 20, 618, 395, col: rgb("#bdbdbd"), w: 1pt)
  // 底部时间轴
  let gg = ("#1f4e79", "#285987", "#316590", "#3a7098", "#437ba1", "#4c86aa", "#5592b3", "#5e9dbc", "#67a8c5", "#70b3ce", "#79bed6", "#82c9df", "#8bd3e6", "#8bd3e6", "#8bd3e6", "#8bd3e6", "#8bd3e6", "#8bd3e6", "#8bd3e6", "#8bd3e6")
  for i in range(0, 20) {
    rect(8 + i * 43.2, 402, 44, 14, fill: rgb(gg.at(i)))
  }
  draw.line((858, -402), (872, -409), (858, -416), close: true, fill: rgb("#1f4e79"), stroke: none)
  txt(720, 399, "时间", size: 6.8pt, fill: rgb("#1f4e79"), style: "italic")
  txt(130, 434, "一体化", size: 7.4pt, fill: ink, weight: "bold")
  txt(130, 446, "融资结构", size: 7.4pt, fill: ink, weight: "bold")
  txt(390, 434, "代加工", size: 7.4pt, fill: ink, weight: "bold")
  txt(390, 446, "融资结构", size: 7.4pt, fill: ink, weight: "bold")
  txt(700, 434, "股权/成本", size: 7.4pt, fill: ink, weight: "bold")
  txt(700, 446, "融资结构", size: 7.4pt, fill: ink, weight: "bold")

  // ============ 第 1 列：一体化 ============
  rect(11, 65, 101, 48, fill: white, stroke: (paint: bl, thickness: 1.4pt))
  txt(61, 85, "投资者", size: 7.4pt, fill: bl, weight: "bold")
  rect(102, 32, 112, 48, fill: white, stroke: (paint: bl, thickness: 0.8pt, dash: "dashed"))
  txt(158, 52, "EPC", size: 7pt, fill: bl, weight: "bold")
  txt(158, 65, "承包商", size: 7pt, fill: bl, weight: "bold")
  ell_fill(136, 205, 80, 68, rgb("#e8e8e8"), bl, sw: 1pt)
  txt(136, 180, "SPV", size: 7.2pt, fill: bl, weight: "bold")
  txt(136, 196, "上游资产", size: 6.8pt, fill: bl, weight: "bold")
  txt(136, 222, "液化", size: 6.8pt, fill: bl, weight: "bold")
  txt(136, 236, "电厂", size: 6.8pt, fill: bl, weight: "bold")
  rect(96, 332, 108, 48, fill: white, stroke: (paint: bl, thickness: 0.8pt, dash: "dashed"))
  txt(150, 352, "LNG承购方", size: 7pt, fill: bl, weight: "bold")
  txt(176, 374, "风险", size: 7pt, fill: red, weight: "bold")
  // 粗箭头：Investors → SPV
  draw.line((12, -92), (58, -126), (80, -158), (65, -172), (102, -178), (90, -142), close: true, fill: rgb("#9dc3e6"), stroke: (paint: rgb("#5b9bd5"), thickness: 0.8pt))
  rtxt(38, 130, "100%股权", size: 6.4pt, fill: bl, angle: 55deg)
  // SPV ↔ EPC, Offtakers
  arrow(140, 137, 152, 80, col: bl, w: 0.9pt, markscale: 0.3)
  arrow(152, 80, 140, 137, col: bl, w: 0.9pt, markscale: 0.3)
  arrow(140, 273, 150, 332, col: bl, w: 0.9pt, markscale: 0.3)
  arrow(150, 332, 140, 273, col: bl, w: 0.9pt, markscale: 0.3)
  txt(10, 292, "与……签订长期合同", size: 6.6pt, fill: bl, style: "italic")
  txt(10, 305, "信用良好的买方", size: 6.6pt, fill: bl, style: "italic")

  // ============ 第 2 列：代加工 ============
  rect(283, 65, 101, 48, fill: white, stroke: (paint: bl, thickness: 1.4pt))
  txt(333, 85, "投资者", size: 7.4pt, fill: bl, weight: "bold")
  rect(368, 32, 112, 48, fill: white, stroke: (paint: bl, thickness: 0.8pt, dash: "dashed"))
  txt(424, 52, "EPC", size: 7pt, fill: bl, weight: "bold")
  txt(424, 65, "承包商", size: 7pt, fill: bl, weight: "bold")
  ell_fill(388, 200, 78, 66, rgb("#e8e8e8"), bl, sw: 1pt)
  txt(388, 178, "SPV", size: 7.2pt, fill: bl, weight: "bold")
  txt(388, 194, "液化", size: 6.8pt, fill: bl, weight: "bold")
  txt(388, 208, "仅工厂", size: 6.8pt, fill: bl, weight: "bold")
  txt(388, 222, "(代加工公司)", size: 6.4pt, fill: bl, weight: "bold")
  ell_fill(330, 298, 72, 32, rgb("#e8e8e8"), bl, sw: 1pt)
  txt(330, 288, "上游", size: 6.6pt, fill: bl, weight: "bold")
  txt(330, 300, "生产", size: 6.6pt, fill: bl, weight: "bold")
  txt(330, 312, "设施", size: 6.6pt, fill: bl, weight: "bold")
  rect(370, 332, 108, 48, fill: white, stroke: (paint: bl, thickness: 0.8pt, dash: "dashed"))
  txt(424, 352, "LNG承购方", size: 7pt, fill: bl, weight: "bold")
  // 粗箭头
  draw.line((288, -92), (334, -126), (356, -158), (341, -172), (378, -178), (366, -142), close: true, fill: rgb("#9dc3e6"), stroke: (paint: rgb("#5b9bd5"), thickness: 0.8pt))
  rtxt(314, 130, "100%股权", size: 6.4pt, fill: bl, angle: 55deg)
  arrow(392, 134, 418, 80, col: bl, w: 0.9pt, markscale: 0.3)
  arrow(418, 80, 392, 134, col: bl, w: 0.9pt, markscale: 0.3)
  // 气源与代加工协议
  arrow(400, 286, 410, 255, col: bl, w: 0.9pt, markscale: 0.3)
  txt(400, 278, "天然气", size: 6.4pt, fill: bl, style: "italic")
  txt(400, 288, "供给", size: 6.4pt, fill: bl, style: "italic")
  arrow(418, 266, 424, 332, col: bl, w: 0.9pt, markscale: 0.3)
  txt(430, 266, "代加工协议", size: 6.4pt, fill: bl, style: "italic")
  rect(440, 280, 38, 16, fill: white, stroke: (paint: bl, thickness: 0.6pt))
  txt(459, 288, "代加工方", size: 6.4pt, fill: bl, weight: "bold")
  txt(482, 290, "风险", size: 6.4pt, fill: red, weight: "bold")
  arrow(440, 330, 418, 305, col: bl, w: 0.9pt, markscale: 0.3)
  txt(436, 324, "灵活合同", size: 6.4pt, fill: bl, style: "italic")

  // ============ 第 3 列：股权/成本 ============
  let invbox(y, t1, t2) = {
    rect(598, y, 108, 37, fill: white, stroke: (paint: bl, thickness: 1.6pt))
    txt(652, y + 13, t1, size: 6.8pt, fill: bl, weight: "bold")
    txt(652, y + 27, t2, size: 6.4pt, fill: bl, weight: "bold")
    txt(704, y + 27, "风险", size: 6.2pt, fill: red, weight: "bold")
  }
  invbox(14, "投资者“A”", "SPV的A%")
  invbox(57, "投资者“B”", "SPV的B%")
  invbox(100, "投资者“C”", "SPV的C%")
  rect(742, 12, 116, 42, fill: rgb("#fbe9df"), stroke: (paint: org, thickness: 2.4pt))
  txt(800, 28, "公司融资", size: 6.8pt, fill: org, weight: "bold")
  txt(800, 42, "贷款人", size: 6.8pt, fill: org, weight: "bold")
  rect(738, 105, 120, 42, fill: rgb("#fbe9df"), stroke: (paint: org, thickness: 2.4pt))
  txt(798, 121, "项目融资", size: 6.8pt, fill: org, weight: "bold")
  txt(798, 135, "贷款人", size: 6.8pt, fill: org, weight: "bold")
  ell_fill(736, 224, 76, 58, rgb("#e8e8e8"), bl, sw: 1pt)
  txt(736, 208, "SPV", size: 7.2pt, fill: bl, weight: "bold")
  txt(736, 224, "液化", size: 6.6pt, fill: bl, weight: "bold")
  txt(736, 238, "电厂", size: 6.6pt, fill: bl, weight: "bold")
  // 粗箭头
  draw.line((600, -150), (646, -184), (668, -216), (653, -230), (690, -236), (678, -200), close: true, fill: rgb("#9dc3e6"), stroke: (paint: rgb("#5b9bd5"), thickness: 0.8pt))
  rtxt(626, 188, "100%股权", size: 6.4pt, fill: bl, angle: 55deg)
  // 橙色箭头：贷款机构
  arrow(742, 36, 708, 58, col: org, w: 1.8pt, markscale: 0.35)
  arrow(742, 40, 706, 100, col: org, w: 1.8pt, markscale: 0.35)
  arrow(736, 136, 688, 168, col: org, w: 1.8pt, markscale: 0.35)
  // 底部三条承购协议
  seg(736, 282, 736, 365, col: bl, w: 1.2pt)
  let off(y, l1, l2) = {
    rect(690, y, 172, 30, fill: white, stroke: (paint: bl, thickness: 1.2pt))
    txt(776, y + 12, l1, size: 6.6pt, fill: bl, weight: "bold")
    txt(776, y + 24, l2, size: 6.2pt, fill: bl, weight: "bold")
    seg(680, y + 12, 736, y + 12, col: bl, w: 1pt)
  }
  off(252, "承购方“A”=投资者“A”", "")
  off(305, "承购方“B”=投资者“B”", "")
  off(358, "承购方“C”=投资者“C”", "")
  txt(694, 264, "A%", size: 6.2pt, fill: bl, weight: "bold")
  txt(694, 273, "LNG", size: 6.2pt, fill: bl, weight: "bold")
  txt(694, 317, "B%", size: 6.2pt, fill: bl, weight: "bold")
  txt(694, 326, "LNG", size: 6.2pt, fill: bl, weight: "bold")
  txt(694, 370, "C%", size: 6.2pt, fill: bl, weight: "bold")
  txt(694, 379, "LNG", size: 6.2pt, fill: bl, weight: "bold")
  txt(640, 300, "承购拆分基于", size: 6.6pt, fill: bl, style: "italic")
  txt(640, 313, "按股权比例", size: 6.6pt, fill: bl, style: "italic")
})
