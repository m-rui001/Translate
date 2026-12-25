// ============================================================
// 图 17.3：水电项目融资结构（Public Procurer / SPV / Debt / Equity）
// 原图 880×440 px
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 8.0cm, margin: 0pt)
#set text(font: font, size: 7.2pt)
#let W = 880
#let H = 440

#canvas(length: 16cm / 880, {
  rect(0, 0, W, H, fill: white)
  let bl = rgb("#2e4a7d")
  let red = rgb("#e02020")
  let org = rgb("#e06a1b")
  let blue = rgb("#3a5f9a")
  // 虚线框
  let dbox(x, y, w, h, label, col: bl, sz: 7.2pt) = {
    rect(x, y, w, h, fill: white, stroke: (paint: col, thickness: 0.8pt))
    txt(x + w / 2, y + h / 2, label, size: sz, fill: col, weight: "bold")
  }
  rect(12, 88, 183, 44, fill: white, stroke: (paint: bl, thickness: 0.8pt))
  txt(103, 102, "公共采购方", size: 7pt, fill: bl, weight: "bold")
  txt(103, 121, "国有背景企业", size: 5.8pt, fill: bl)
  // 中央 SPV 虚线椭圆
  let ell_dash(cx, cy, rx, ry, label, col) = {
    let pts = ()
    for i in range(0, 72) {
      let a = i * 360deg / 72
      pts.push((cx + rx * calc.cos(a), -(cy + ry * calc.sin(a))))
    }
    draw.line(..pts, close: true, fill: white, stroke: (paint: col, thickness: 0.9pt, dash: "dashed"))
    let lines = label.split("\n")
    for (i, l) in lines.enumerate() { txt(cx, cy - (lines.len() - 1) * 6 + i * 12, l, size: 6.5pt, fill: col, weight: "bold") }
  }
  ell_dash(357, 108, 90, 39, "SPV 水电项目公司", bl)
  dbox(532, 12, 94, 40, "承购方", col: bl, sz: 6.8pt)
  dbox(592, 73, 161, 55, "其他供应商与", col: bl, sz: 6.8pt)
  txt(672, 121, "承包商", size: 6.6pt, fill: bl, weight: "bold")
  // SPV 与左右连接
  arrow(195, 108, 265, 108, col: bl, w: 1.2pt, markscale: 0.35)
  arrow(265, 108, 195, 108, col: bl, w: 1.2pt, markscale: 0.35)
  arrow(430, 90, 532, 42, col: bl, w: 1.2pt, markscale: 0.35)
  arrow(532, 42, 430, 90, col: bl, w: 1.2pt, markscale: 0.35)
  txt(472, 60, "购电协议", size: 6.8pt, fill: bl, weight: "bold")
  arrow(447, 108, 592, 108, col: bl, w: 1.2pt, markscale: 0.35)
  arrow(592, 108, 447, 108, col: bl, w: 1.2pt, markscale: 0.35)
  txt(506, 124, "含前端设计与EPC", size: 5.9pt, fill: bl)
  txt(506, 140, "合约", size: 5.9pt, fill: bl)

  // DEBT 与 EQUITY 框
  rect(108, 176, 127, 80, fill: rgb("#fbe9df"), stroke: (paint: org, thickness: 4pt))
  txt(171, 203, "债务", size: 8.5pt, fill: ink, weight: "bold")
  txt(171, 224, "(65% -75%)", size: 7.5pt, fill: ink)
  rect(505, 176, 167, 80, fill: rgb("#e4e9f5"), stroke: (paint: blue, thickness: 4.5pt))
  txt(588, 204, "股权", size: 8.5pt, fill: blue, weight: "bold")
  txt(588, 226, "25%-35%", size: 7.5pt, fill: ink)
  // SPV 到 Debt/Equity 粗箭头
  arrow(270, 200, 320, 145, col: org, w: 3pt, markscale: 0.55)
  arrow(505, 215, 447, 150, col: blue, w: 3pt, markscale: 0.55)
  arrow(447, 150, 505, 215, col: blue, w: 3pt, markscale: 0.55)

  // Debt 子项
  let dib(y, label) = {
    arrow(152, y, 108, y, col: org, w: 0.9pt, markscale: 0.3)
    txt(108, y, label, size: 7pt, fill: ink, anchor: "west")
  }
  dib(290, "项目债券")
  dib(337, "本币贷款")
  dib(385, "美元贷款")
  // 右侧注释与箭头
  txt(340, 318, "国内银行", size: 6.8pt, fill: ink)
  arrow(338, 322, 282, 332, col: org, w: 0.9pt, markscale: 0.3)
  txt(340, 344, "区域银行", size: 6.8pt, fill: ink)
  arrow(338, 340, 282, 338, col: org, w: 0.9pt, markscale: 0.3)
  txt(240, 368, "直接贷款人（开发银行）", size: 6.8pt, fill: ink)
  arrow(236, 372, 250, 382, col: org, w: 0.9pt, markscale: 0.3)
  txt(240, 386, "出口信贷机构", size: 6.8pt, fill: ink)
  arrow(236, 388, 250, 385, col: org, w: 0.9pt, markscale: 0.3)
  txt(240, 405, "政治风险担保与保险（MIGA）", size: 6.8pt, fill: ink)
  arrow(236, 403, 250, 388, col: org, w: 0.9pt, markscale: 0.3)

  // Equity 子项
  arrow(520, 308, 622, 308, col: blue, w: 0.9pt, markscale: 0.3)
  txt(626, 306, "私营", size: 6.6pt, fill: bl, anchor: "west")
  txt(626, 323, "股东", size: 6.6pt, fill: bl, anchor: "west")
  arrow(520, 388, 622, 388, col: blue, w: 0.9pt, markscale: 0.3)
  txt(626, 376, "地方政府", size: 6.4pt, fill: bl, anchor: "west")
  txt(626, 393, "BACKED", size: 6.4pt, fill: bl, anchor: "west")
  txt(626, 410, "公司", size: 6.4pt, fill: bl, anchor: "west")
  // 右侧列表
  let expl = ("国内独立发电商", "上市基础设施或电力公司", "外国公用事业企业")
  for (i, s) in expl.enumerate() {
    let y = 272 + i * 18
    txt(730, y, s, size: 6.4pt, fill: ink, anchor: "west")
    arrow(732, y + 4, 708, 302, col: blue, w: 0.8pt, markscale: 0.28)
  }
  txt(730, 390, "贷款与赠款来自", size: 6.2pt, fill: ink)
  txt(730, 407, "商业与开发银行", size: 6.2pt, fill: ink)
  arrow(724, 394, 686, 390, col: blue, w: 0.8pt, markscale: 0.28)
  // 虚线斜箭头（主承包商）
  seg(720, 128, 650, 250, col: bl, w: 0.9pt, dash: "dashed")
  rtxt(688, 190, "其中一家担任主承包商", size: 6.4pt, fill: bl, angle: -60deg)
})
