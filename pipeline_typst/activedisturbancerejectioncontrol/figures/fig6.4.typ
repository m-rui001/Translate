// =====================================================================
// 图 6.4 —— 不利用 / 利用一阶、二阶微分信息时的闭环阶跃响应
// 原图：figures/fig6.4.png（1403×485）
// 左：参考 r(t)（灰色粗点线）与三种对象输出 y(t)；
// 右：三种情形下的控制器输出 u(t)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1403
#let kit = kit(1403, 485, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 485 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cgray = rgb("#8a8a8a")
#let cgreen = rgb("#7cc499")
#let ccyan = rgb("#1b9cc4")
#let cblue = rgb("#1552a8")

#context canvas({
  draw.rect(P(0, 0), P(W, 485), fill: white, stroke: none)

  // ================= 左面板：y(t) =================
  let x = 78
  let y0 = 415
  let xp = 166.0
  let yp = 355.0
  let xt(t) = x + xp * t
  let yv(v) = y0 - yp * v
  ln((x, 50), (x, y0), stroke: st(caxis, 0.9pt))
  ln((x, y0), (xt(3.5), y0), stroke: st(caxis, 0.9pt))
  for t in (0, 1, 2, 3) {
    ln((xt(t), y0), (xt(t), y0 + 8), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), y0 + 25), text(size: 7.8pt, fill: ink, str(t)))
  }
  for (k, lab) in ("1", "0.5", "0").enumerate() {
    let yy = yv(1 - 0.5 * k)
    ln((x, yy), (x - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x - 14, yy + 1), anchor: "east", text(size: 7.8pt, fill: ink, lab))
  }
  txt(355, 448, [时间（s）], size: 8.4pt)

  // 参考 r(t)：灰色粗点线（平滑上升至 1）
  let ref = ()
  for m in range(0, 71) {
    let t = m * 3.5 / 70
    ref.push((xt(t), yv(1 - calc.exp(-calc.pow(t / 0.62, 1.65)))))
  }
  pl(ref, stroke: st(cgray, 2.6pt, dash: (1.6pt, 1.8pt)))
  // 无微分：绿色，慢
  let g = ()
  for m in range(0, 71) {
    let t = m * 3.5 / 70
    g.push((xt(t), yv(1 - calc.exp(-calc.pow(t / 1.12, 1.85)))))
  }
  pl(g, stroke: st(cgreen, 1.9pt))
  // 一阶微分：青色，有超调
  let c = ()
  for m in range(0, 71) {
    let t = m * 3.5 / 70
    let v = 1 - calc.exp(-calc.pow(t / 0.65, 2.6)) + 0.075 * calc.exp(-calc.pow((t - 1.55) / 0.55, 2))
    c.push((xt(t), yv(v)))
  }
  pl(c, stroke: st(ccyan, 1.9pt))
  // 一阶+二阶微分：蓝色，紧跟参考
  let b = ()
  for m in range(0, 71) {
    let t = m * 3.5 / 70
    b.push((xt(t), yv(1 - calc.exp(-calc.pow(t / 0.72, 1.6)))))
  }
  pl(b, stroke: st(cblue, 1.9pt))
  // 图例
  pl(((210, 295), (275, 295)), stroke: st(cgray, 2.6pt, dash: (1.6pt, 1.8pt)))
  draw.content(P(290, 295), anchor: "west", text(size: 8.2pt, fill: ink)[参考 $r(t)$])
  ln((210, 342), (275, 342), stroke: st(cgreen, 1.9pt))
  draw.content(P(290, 342), anchor: "west", text(size: 8.2pt, fill: ink)[$y(t)$, 无导数])
  ln((210, 388), (275, 388), stroke: st(ccyan, 1.9pt))
  draw.content(P(290, 388), anchor: "west", text(size: 8.2pt, fill: ink)[$y(t)$, using 1#super[st] derivative])
  ln((210, 434), (275, 434), stroke: st(cblue, 1.9pt))
  draw.content(P(290, 434), anchor: "west", text(size: 8.2pt, fill: ink)[$y(t)$, using 1#super[st] and 2#super[nd]])

  // ================= 右面板：u(t) =================
  let xr = 775
  let xpr = 166.0
  let ypr = 23.0
  let xtr(t) = xr + xpr * t
  let yvr(v) = y0 - ypr * v
  ln((xr, 40), (xr, y0), stroke: st(caxis, 0.9pt))
  ln((xr, y0), (xtr(3.5), y0), stroke: st(caxis, 0.9pt))
  for t in (0, 1, 2, 3) {
    ln((xtr(t), y0), (xtr(t), y0 + 8), stroke: st(caxis, 0.9pt))
    draw.content(P(xtr(t), y0 + 25), text(size: 7.8pt, fill: ink, str(t)))
  }
  for (k, lab) in ("15", "10", "5", "0").enumerate() {
    let yy = yvr(15 - 5 * k)
    ln((xr, yy), (xr - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(xr - 14, yy + 1), anchor: "east", text(size: 7.8pt, fill: ink, lab))
  }
  txt(1070, 448, [时间（s）], size: 8.4pt)
  // 绿色：无微分 —— 低峰、慢衰减
  let ug = ()
  for m in range(0, 71) {
    let t = m * 3.5 / 70
    let v = 1.0 + 1.5 * calc.pow(t / 0.72, 1.8) * calc.exp(1.8 * (1 - t / 0.72))
    ug.push((xtr(t), yvr(v)))
  }
  pl(ug, stroke: st(cgreen, 1.9pt))
  // 青色：一阶微分 —— 峰值约 5.8
  let uc = ()
  for m in range(0, 71) {
    let t = m * 3.5 / 70
    let v = 1.0 + 4.8 * calc.pow(t / 0.28, 1.5) * calc.exp(1.5 * (1 - t / 0.28))
    uc.push((xtr(t), yvr(v)))
  }
  pl(uc, stroke: st(ccyan, 1.9pt))
  // 蓝色：一阶+二阶微分 —— 初始 15 快速衰减
  let ub = ()
  for m in range(0, 71) {
    let t = m * 3.5 / 70
    let v = 1.0 + 14.0 * calc.exp(-t / 0.23)
    ub.push((xtr(t), yvr(v)))
  }
  pl(ub, stroke: st(cblue, 1.9pt))
  // 图例
  ln((840, 62), (910, 62), stroke: st(cgreen, 1.9pt))
  draw.content(P(925, 62), anchor: "west", text(size: 8.2pt, fill: ink)[$u(t)$, 不使用导数])
  ln((840, 108), (910, 108), stroke: st(ccyan, 1.9pt))
  draw.content(P(925, 108), anchor: "west", text(size: 8.2pt, fill: ink)[$u(t)$, using 1#super[st] derivative])
  ln((840, 154), (910, 154), stroke: st(cblue, 1.9pt))
  draw.content(P(925, 154), anchor: "west", text(size: 8.2pt, fill: ink)[$u(t)$, using 1#super[st] and 2#super[nd] derivative])
})
