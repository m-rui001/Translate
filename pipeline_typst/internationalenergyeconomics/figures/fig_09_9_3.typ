// ============================================================
// 图 9.3：2010–2018 年 CSP 与 PV 总安装成本区间及加权平均
// 原图 755×602 px；上下浮动区间柱 + 虚线/实线加权平均
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 12.76cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 755
#let H = 602

#canvas(length: 16cm / 755, {
  rect(0, 0, W, H, fill: white)
  let x0 = 112.0
  let x1 = 716.0
  let y0 = 446.0
  let y1 = 28.0
  let ky = (y0 - y1) / 14000.0
  // y 轴 0–14000，每 2000
  for i in range(0, 8) {
    let y = y0 - i * 2000 * ky
    seg(104, y, 724, y, col: rgb("#e3e3e3"), w: 0.7pt)
    txt(92, y, str(i * 2000), size: 9.5pt, fill: ink, anchor: "east")
  }
  rtxt(24, 235, "总安装成本（美元/千瓦）", size: 10pt, fill: ink)
  let dx = (x1 - x0) / 9.0
  // 区间与平均值数据（2010–2018）
  let csp_lo = (5500, 6300, 4300, 3600, 3400, 4800, 5700, 3900, 3600)
  let csp_hi = (12000, 12500, 11000, 9200, 7000, 8700, 11100, 8700, 7000)
  let pv_lo = (3400, 2800, 2100, 1700, 1400, 1700, 1400, 1100, 800)
  let pv_hi = (7800, 8000, 6500, 5200, 5100, 4000, 3300, 2900, 2800)
  let csp_avg = (8800, 10300, 8500, 7000, 5400, 7200, 7500, 7300, 5200)
  let pv_avg = (4600, 4000, 3000, 2600, 2400, 1800, 1600, 1400, 1300)
  let csp_col = rgb("#f2b48c")
  let pv_col = rgb("#f7efb2")
  for i in range(9) {
    let xc = x0 + (i + 0.5) * dx
    let w = 52.0
    // CSP 区间（浅橙）
    rect(xc - w / 2, y0 - csp_hi.at(i) * ky, w, (csp_hi.at(i) - csp_lo.at(i)) * ky, fill: csp_col, stroke: (paint: rgb("#e3c3ad"), thickness: 0.6pt))
    // PV 区间（浅黄）
    rect(xc - w / 2, y0 - pv_hi.at(i) * ky, w, (pv_hi.at(i) - pv_lo.at(i)) * ky, fill: pv_col, stroke: (paint: rgb("#e6dfa8"), thickness: 0.6pt))
    txt(xc, y0 + 22, str(2010 + i), size: 9.5pt, fill: ink)
  }
  // 加权平均线
  let p_csp = ()
  let p_pv = ()
  for i in range(9) {
    let xc = x0 + (i + 0.5) * dx
    p_csp.push((xc, y0 - csp_avg.at(i) * ky))
    p_pv.push((xc, y0 - pv_avg.at(i) * ky))
  }
  pline(p_csp, col: rgb("#c55a11"), w: 3pt, dash: "dashed")
  pline(p_pv, col: rgb("#ffc000"), w: 3pt)
  // 图例
  let ly = (498, 546)
  rect(70, 555 - 48, 35, 10, fill: csp_col, stroke: (paint: rgb("#e3c3ad"), thickness: 0.5pt))
  txt(115, 555 - 43, "5%–95%区间（CSP）", size: 10pt, fill: ink, anchor: "west")
  rect(430, 555 - 48, 35, 10, fill: pv_col, stroke: (paint: rgb("#e6dfa8"), thickness: 0.5pt))
  txt(475, 555 - 43, "5%–95%区间（光伏）", size: 10pt, fill: ink, anchor: "west")
  seg(70, 594 - 48, 105, 594 - 48, col: rgb("#c55a11"), w: 3pt, dash: "dashed")
  txt(115, 594 - 43, "加权平均CSP", size: 10pt, fill: ink, anchor: "west")
  seg(430, 594 - 48, 465, 594 - 48, col: rgb("#ffc000"), w: 3pt)
  txt(475, 594 - 43, "加权平均光伏", size: 10pt, fill: ink, anchor: "west")
})
