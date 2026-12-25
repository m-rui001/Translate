// 表 11.1 X 电容与 Y 电容的浪涌电压峰值分级
#import "./_kit.typ": *
#fig(686, 203, 13.0, u => {
  let dk = rgb("#222222")
  let hdr = rgb("#d9d9d9")
  let cell(x0, y0, x1, y1, body, size: 7pt, fill: white, anchor: "left", weight: "regular") = {
    rect(u, x0, y0, x1, y1, fill: fill, stroke: 0.8pt + dk)
    txt(u, x0 + 5, (y0 + y1) / 2, body, size: size, anchor: anchor, weight: weight)
  }
  // ---------- (a) X 电容 ----------
  let ax0 = 6.0
  let aw = 86.0
  let bx0 = ax0 + aw
  // 表头
  cell(ax0, 24, bx0, 52, "子类", size: 7.5pt, fill: hdr, weight: "bold")
  cell(bx0, 24, 280, 52, "的峰值\n浪涌电压 $V_p$", size: 7pt, fill: hdr, weight: "bold")
  // 行
  cell(ax0, 52, bx0, 108, "X1", size: 8.5pt)
  txt(u, bx0 + 4, 68, "$C <= 1 mu F: V_p = 4 \"kV\"$", size: 7pt, anchor: "left")
  txt(u, bx0 + 4, 94, "$C > 1 mu F: V_p = 4 kV \\/ sqrt(C \" (\" mu F \")\" )$", size: 7pt, anchor: "left")
  cell(ax0, 108, bx0, 164, "X2", size: 8.5pt)
  txt(u, bx0 + 4, 124, "$C <= 1 mu F: V_p = 2.5 \"kV\"$", size: 7pt, anchor: "left")
  txt(u, bx0 + 4, 150, "$C > 1 mu F: V_p = 2.5 kV \\/ sqrt(C \" (\" mu F \")\" )$", size: 7pt, anchor: "left")
  cell(ax0, 164, 280, 190, "$X3$   没有测试", size: 8.5pt)
  txt(u, 142, 204, "(a) X 电容器分类。", size: 9pt)
  // ---------- (b) Y 电容 ----------
  let cx0 = 380.0
  let cw = 48.0
  let dx0 = cx0 + cw
  cell(cx0, 24, dx0, 52, "子类", size: 7.5pt, fill: hdr, weight: "bold")
  cell(dx0, 24, 620, 52, "的峰值\n浪涌电压 $V_p$", size: 7pt, fill: hdr, weight: "bold")
  cell(cx0, 52, dx0, 80, "Y1", size: 8.5pt)
  cell(dx0, 52, 620, 80, "8kV", size: 8.5pt)
  cell(cx0, 80, dx0, 108, "Y2", size: 8.5pt)
  cell(dx0, 80, 620, 108, "5kV", size: 8.5pt)
  cell(cx0, 108, dx0, 136, "Y3", size: 8.5pt)
  cell(dx0, 108, 620, 136, "非脉冲额定值", size: 8.5pt)
  cell(cx0, 136, dx0, 164, "Y4", size: 8.5pt)
  cell(dx0, 136, 620, 164, "2.5kV", size: 8.5pt)
  txt(u, 500, 204, "(b) Y 电容器分类。", size: 9pt)
})
