// 图 5.4 时域与频域中的数字信号
// (a) 数字波形与周期、脉宽、上升/下降时间；(b) 幅度频谱与包络线
#import "./_kit.typ": *
#fig(685, 586, 11.5, u => {
  // ---------- (a) 时域波形 ----------
  let ax = 48.0
  let ay = 278.0
  let xr = 560.0
  arr(u, (ax, ay), (xr, ay), t: 0.8pt)
  arr(u, (ax, ay), (ax, 30), t: 0.8pt)
  txt(u, ax + 2, 20, "x(t) [V]", size: 8pt, anchor: "left")
  txt(u, xr + 6, ay + 18, "t [秒]", size: 8pt, anchor: "right")
  txt(u, ax - 12, ay - 8, "0", size: 7pt)
  // 波形（梯形脉冲，两周期）
  let hi = 70.0
  let lo = 268.0
  let wf = ((ax + 30, lo), (ax + 62, hi), (ax + 168, hi), (ax + 208, lo), (ax + 330, lo), (ax + 362, hi), (ax + 460, hi), (ax + 500, lo), (ax + 550, lo))
  // 梯形斜坡直接折线
  pl(u, wf, stroke: 1.2pt + blue)
  // 虚线电平线 100%, 90%, 50%, 10%
  for (v, lab) in ((hi, "100%"), (hi + 14, "90%"), ((hi + lo) / 2, "50%"), (lo - 14, "10%")) {
    ln(u, (ax, v), (520, v), stroke: 0.4pt + rgb("#9a9a9a"), dash: (4pt, 3pt))
    txt(u, 528, v, lab, size: 6.5pt, anchor: "left")
  }
  txt(u, ax - 14, hi - 4, "A", size: 8pt, style: "italic")
  // 上升时间、下降时间、脉宽、周期标注
  let dim(x1, x2, y, label) = {
    ln(u, (x1, y), (x2, y), stroke: 0.7pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.35))
    ln(u, (x1, y - 4), (x1, y + 20), stroke: 0.4pt + gray)
    ln(u, (x2, y - 4), (x2, y + 20), stroke: 0.4pt + gray)
    txt(u, (x1 + x2) / 2, y - 10, label, size: 6.5pt)
  }
  dim(ax + 62, ax + 102, 44, [上升时间 $t_r$])
  dim(ax + 168, ax + 208, 44, [下降时间 $t_f$])
  dim(ax + 62, ax + 168, 120, [脉宽 $t_p$])
  dim(ax + 30, ax + 330, 300, [周期 $T$])

  // ---------- (b) 幅度频谱 ----------
  let bx = 380.0
  let by = 528.0
  arr(u, (bx, by), (bx + 255, by), t: 0.8pt)
  arr(u, (bx, by), (bx, 330), t: 0.8pt)
  txt(u, bx + 4, 326, "X(f) [分贝值]", size: 8pt, anchor: "left")
  txt(u, bx + 258, by + 18, "f[赫兹]", size: 8pt, anchor: "right")
  txt(u, bx - 8, 350, [$20 log ((2 A t_p) / T)$], size: 5.8pt, anchor: "right")
  // 频谱包络：0 dB/dec 水平段，随后 -20 dB/dec，再 -40 dB/dec
  let f1 = bx + 60.0
  let f2 = bx + 170.0
  let y0 = 380.0
  ln(u, (bx, y0), (f1, y0), stroke: 0.9pt + rgb("#1f6fb2"))
  ln(u, (f1, y0), (f2, y0 + 38), stroke: 0.9pt + rgb("#1f6fb2"))
  ln(u, (f2, y0 + 38), (bx + 245, y0 + 100), stroke: 0.9pt + rgb("#1f6fb2"))
  // 虚线折点
  ln(u, (f1, by), (f1, y0), stroke: 0.4pt + gray, dash: (4pt, 3pt))
  ln(u, (f2, by), (f2, y0 + 38), stroke: 0.4pt + gray, dash: (4pt, 3pt))
  txt(u, f1, by + 14, [$1 / (pi t_p)$], size: 6.5pt)
  txt(u, f2, by + 14, [$1 / (pi t_r)$], size: 6.5pt)
  txt(u, (f1 + f2) / 2 + 10, y0 - 12, "0 dB/十倍频程", size: 6.5pt)
  txt(u, f2 + 16, y0 + 6, "-20 dB/十倍频程", size: 6.5pt, angle: 26deg)
  txt(u, bx + 222, y0 + 86, "-40 dB/十倍频程", size: 6.5pt, angle: 26deg)
  // 离散谱点（蓝色短竖线）
  let sp = (
    (bx + 12, 392), (bx + 28, 386), (bx + 44, 400), (f1, 410), (f1 + 18, 425),
    (f1 + 38, 447), (f1 + 58, 470), (f1 + 78, 495), (f1 + 98, 515),
    (f2, 520), (f2 + 14, 505), (f2 + 30, 500), (f2 + 46, 510), (f2 + 60, 518), (f2 + 76, 524),
  )
  for p in sp {
    ln(u, (p.at(0), p.at(1) + 8), (p.at(0), p.at(1) - 8), stroke: 1.0pt + blue)
  }
  // 图例
  ln(u, (bx + 100, 400), (bx + 124, 400), stroke: 0.9pt + rgb("#1f6fb2"))
  txt(u, bx + 128, 400, "信封", size: 6.5pt, anchor: "left")
  ln(u, (bx + 100, 418), (bx + 124, 418), stroke: 0.6pt + gray, dash: (2pt, 2pt))
  txt(u, bx + 128, 418, "准确", size: 6.5pt, anchor: "left")
})
