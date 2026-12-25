// ============================================================
// 图 9.4：2010–2018 年 CSP 与 PV 容量因子区间及加权平均
// 原图 755×572 px；纵轴 10%–60%
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 12.12cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 755
#let H = 572

#canvas(length: 16cm / 755, {
  rect(0, 0, W, H, fill: white)
  let x0 = 112.0
  let x1 = 716.0
  let y0 = 428.0
  let y1 = 18.0
  let ky = (y0 - y1) / 50.0
  // y 轴 10%–60%，每 10%
  for i in range(0, 6) {
    let y = y0 - i * 10 * ky
    seg(104, y, 724, y, col: rgb("#e3e3e3"), w: 0.7pt)
    txt(92, y, str(10 + i * 10) + "%", size: 9.5pt, fill: ink, anchor: "east")
  }
  rtxt(24, 220, "容量系数（%）", size: 10pt, fill: ink)
  let dx = (x1 - x0) / 9.0
  let csp_lo = (27, 36, 27, 33, 27, 38, 35, 34, 38)
  let csp_hi = (39, 53, 39, 43, 32, 50, 50, 43, 60)
  let pv_lo = (14, 16, 15, 14, 15, 21, 14, 13, 12)
  let pv_hi = (23, 26, 26, 23, 24, 28, 26, 27, 27)
  let csp_avg = (30, 35, 27.5, 30.5, 28.5, 40, 36, 37.5, 44)
  let pv_avg = (14, 15, 15, 15.5, 17, 17, 17, 18, 18)
  let csp_col = rgb("#f2b48c")
  let pv_col = rgb("#f7efb2")
  for i in range(9) {
    let xc = x0 + (i + 0.5) * dx
    let w = 52.0
    rect(xc - w / 2, y0 - (csp_hi.at(i) - 10) * ky, w, (csp_hi.at(i) - csp_lo.at(i)) * ky, fill: csp_col, stroke: (paint: rgb("#e3c3ad"), thickness: 0.6pt))
    rect(xc - w / 2, y0 - (pv_hi.at(i) - 10) * ky, w, (pv_hi.at(i) - pv_lo.at(i)) * ky, fill: pv_col, stroke: (paint: rgb("#e6dfa8"), thickness: 0.6pt))
    txt(xc, y0 + 22, str(2010 + i), size: 9.5pt, fill: ink)
  }
  let p_csp = ()
  let p_pv = ()
  for i in range(9) {
    let xc = x0 + (i + 0.5) * dx
    p_csp.push((xc, y0 - (csp_avg.at(i) - 10) * ky))
    p_pv.push((xc, y0 - (pv_avg.at(i) - 10) * ky))
  }
  pline(p_csp, col: rgb("#c55a11"), w: 3pt, dash: "dashed")
  pline(p_pv, col: rgb("#ffc000"), w: 3pt)
  // 图例
  rect(70, 502, 35, 10, fill: csp_col, stroke: (paint: rgb("#e3c3ad"), thickness: 0.5pt))
  txt(115, 507, "5%–95%区间（CSP）", size: 10pt, fill: ink, anchor: "west")
  rect(430, 502, 35, 10, fill: pv_col, stroke: (paint: rgb("#e6dfa8"), thickness: 0.5pt))
  txt(475, 507, "5%–95%区间（光伏）", size: 10pt, fill: ink, anchor: "west")
  seg(70, 550, 105, 550, col: rgb("#c55a11"), w: 3pt, dash: "dashed")
  txt(115, 555, "加权平均CSP", size: 10pt, fill: ink, anchor: "west")
  seg(430, 550, 465, 550, col: rgb("#ffc000"), w: 3pt)
  txt(475, 555, "加权平均光伏", size: 10pt, fill: ink, anchor: "west")
})
