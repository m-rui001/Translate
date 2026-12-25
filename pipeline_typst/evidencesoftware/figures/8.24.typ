// =====================================================================
// 图 8.24 —— Microsoft Server Protocol 规范中文档之间的引用关系（两幅网络图）
// 原图：figures/8.24.png（759×1318 px）
// 节点为规范文档简称（红色文字），青色细线为文档间引用；
// 上图为密集簇，下图为较稀疏的簇（示意重绘，节点位置近似）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.5
#let u = W / 759
#set page(width: W*1cm, height: 1318 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let RD = rgb("#C00000")
#let CY = rgb("#66C2CC")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 5.5) * 43758.5453; v - calc.floor(v) }

#let g1 = ("MS-SMB2","MS-NBTE","MS-SWN","MS-RPCE","MS-SMB","MS-FSCC","MS-DFSC","MS-SMB2","MS-NAV","MS-DSSO","MS-DSP","MS-DMRP","MS-RDPBCGR","MS-TSGU","MS-RDPEGDI","MS-TSTS","MS-FSCC","MS-SAMR","MS-LSAD","MS-DRSR","MS-WSTIM","MS-PAC","MS-KILE","MS-NLMP","MS-APDS","MS-LSAT","MS-RPCE","MS-DCOM","MS-OXCRPC","MS-OXAB","MS-OXCROPS","MS-OXCDATA","MS-OXWAV","MS-OXWS","MS-OXWSDL","MS-OXWSC","MS-OXWSC","MS-OXWSX")
#let g2 = ("MS-SMB2","MS-SMB","MS-FSCC","MS-DFSC","MS-NBTE","MS-SWN","MS-RPCE","MS-SAMR","MS-LSAD","MS-DRSR","MS-PAC","MS-KILE","MS-NLMP","MS-APDS","MS-LSAT")

#context canvas({
  draw.rect(P(0, 0), P(759, 1318), fill: white, stroke: none)
  // 上图：密集簇（中心环 + 外围）
  let cx = 360; let cy = 300
  let pts1 = ()
  for (i, t) in g1.enumerate() {
    let ang = 6.283185 * (i / g1.len()) + 0.25 * rnd(i + 2)
    let rad = 150 + 110 * rnd(i + 50)
    let x = cx + rad * calc.cos(ang); let y = cy + rad * 0.85 * calc.sin(ang)
    pts1.push((x, y, t))
  }
  for i in range(g1.len()) {
    let a = pts1.at(i)
    for k in range(1, 4) {
      let b = pts1.at(calc.rem(i * 3 + k * 7 + 5, g1.len()))
      draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 0.5pt + CY)
    }
  }
  for (x, y, t) in pts1 {
    draw.circle(P(x, y), radius: 3 * u, fill: RD, stroke: none)
    draw.content(P(x, y - 8), text(size: 6.5pt, fill: RD)[#t], anchor: "center")
  }
  // 下图：较稀疏的簇
  let cy2 = 980
  let pts2 = ()
  for (i, t) in g2.enumerate() {
    let ang = 6.283185 * (i / g2.len()) + 0.3
    let rad = 120 + 150 * rnd(i + 80)
    let x = 400 + rad * calc.cos(ang); let y = cy2 + rad * 0.8 * calc.sin(ang)
    pts2.push((x, y, t))
  }
  for i in range(g2.len()) {
    let a = pts2.at(i)
    for k in range(1, 3) {
      let b = pts2.at(calc.rem(i * 2 + k * 5 + 3, g2.len()))
      draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 0.6pt + CY)
    }
  }
  for (x, y, t) in pts2 {
    draw.circle(P(x, y), radius: 3.4 * u, fill: RD, stroke: none)
    draw.content(P(x, y - 9), text(size: 7pt, fill: RD)[#t], anchor: "center")
  }
})
