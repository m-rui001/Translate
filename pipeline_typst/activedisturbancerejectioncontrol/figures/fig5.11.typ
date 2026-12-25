// =====================================================================
// 图 5.11 —— 控制器增益参数 b0 对四个闭环传递函数阶跃响应的影响
// 原图：figures/fig5.11.png（1385×953）
// 四面板：(左上) G_yr、(右上) G_yd、(左下) G_ur、(右下) G_ud；
// 13 条曲线由蓝（b0 小）经黑（标称 b0=1）过渡到深红（b0 大）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1385
#let kit = kit(1385, 953, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 953 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cblk = rgb("#111111")
#let cgray = rgb("#8a8a8a")
// let pal = 由蓝到红的 13 色（索引 0 = 蓝，6 = 黑，12 = 深红）
#let pal = (
  rgb("#cfe3f2"), rgb("#a8cbe4"), rgb("#7fb2d8"), rgb("#5498ca"), rgb("#3a84ba"), rgb("#255fa4"),
  rgb("#111111"),
  rgb("#e8a087"), rgb("#dd7d66"), rgb("#cf5b4c"), rgb("#bd3b3a"), rgb("#a01f2c"), rgb("#670720"),
)

#context canvas({
  draw.rect(P(0, 0), P(W, 953), fill: white, stroke: none)

  // 四个面板的公共框架：(x0, y0零点, 每单位像素, x每单位像素)
  let panel(x0, y0px, ypx, xpx, xmax, yticks, ytitle, title, ylabfmt) = {
    // 坐标轴
    ln((x0, y0px - yticks.at(0) * ypx - 18), (x0, y0px), stroke: st(caxis, 0.9pt))
    ln((x0, y0px), (x0 + xmax * xpx, y0px), stroke: st(caxis, 0.9pt))
    // 横轴刻度
    for t in range(0, xmax + 1, step: 2) {
      ln((x0 + t * xpx, y0px), (x0 + t * xpx, y0px + 9), stroke: st(caxis, 0.9pt))
      if ytitle {
        draw.content(P(x0 + t * xpx, y0px + 25), text(size: 7.6pt, fill: ink, str(t)))
      }
    }
    // 纵轴刻度
    for (k, lab) in yticks.enumerate() {
      let yp = y0px - lab * ypx
      ln((x0, yp), (x0 - 9, yp), stroke: st(caxis, 0.9pt))
      draw.content(P(x0 - 14, yp + 1), anchor: "east", text(size: 7.4pt, fill: ink, ylabfmt(lab)))
    }
    txt(x0 + xmax * xpx / 2, title-y, title, size: 8.4pt)
    if ytitle {
      txt(x0 + xmax * xpx / 2, y0px + 122, [时间（s）], size: 8.4pt)
    }
  }
  let title-y = 30

  // ================= 左上：G_yr =================
  let x = 68
  let y0 = 405
  let yp = 323
  let xp = 56.2
  let yv(v) = y0 - yp * v
  let xt(t) = x + xp * t
  ln((x, 72), (x, y0), stroke: st(caxis, 0.9pt))
  ln((x, y0), (x + 10 * xp, y0), stroke: st(caxis, 0.9pt))
  for t in range(0, 11, step: 2) {
    ln((xt(t), y0), (xt(t), y0 + 9), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), y0 + 25), text(size: 7.6pt, fill: ink, str(t)))
  }
  for (k, lab) in ("1", "0.8", "0.6", "0.4", "0.2", "0").enumerate() {
    let yy = yv(1 - 0.2 * k)
    ln((x, yy), (x - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x - 14, yy + 1), anchor: "east", text(size: 7.4pt, fill: ink, lab))
  }
  txt(360, 28, [阶跃响应： $G_("yr")$，变化参数 $b_0$], size: 8.4pt)
  for j in range(13) {
    let u0 = j / 12
    let tau = 0.42 + 2.9 * u0
    let pts = ()
    for m in range(0, 61) {
      let t = m * 10 / 60
      let v = 1 - calc.exp(-calc.pow(t / tau, 1.45))
      pts.push((xt(t), yv(v)))
    }
    pl(pts, stroke: st(pal.at(j), 1.8pt))
  }
  draw.content(P(370, 300), text(size: 8.2pt, fill: cgray)[$b_0 ↑$])
  arr((330, 272), (372, 288), col: cgray, t: 0.8pt, scale: 0.38)

  // ================= 右上：G_yd =================
  let x = 790
  let yp = 795
  let xp = 56.6
  let yv(v) = y0 - yp * v
  let xt(t) = x + xp * t
  ln((x, 72), (x, y0), stroke: st(caxis, 0.9pt))
  ln((x, y0), (x + 10 * xp, y0), stroke: st(caxis, 0.9pt))
  for t in range(0, 11, step: 2) {
    ln((xt(t), y0), (xt(t), y0 + 9), stroke: st(caxis, 0.9pt))
    draw.content(P(xt(t), y0 + 25), text(size: 7.6pt, fill: ink, str(t)))
  }
  for (k, lab) in ("0.4", "0.3", "0.2", "0.1", "0").enumerate() {
    let yy = yv(0.4 - 0.1 * k)
    ln((x, yy), (x - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x - 14, yy + 1), anchor: "east", text(size: 7.4pt, fill: ink, lab))
  }
  txt(1070, 28, [阶跃响应： $G_("yd")$，变化参数 $b_0$], size: 8.4pt)
  for j in range(13) {
    let u0 = j / 12
    let amp = 0.022 + 0.39 * u0
    let tp = 0.85 + 1.85 * u0
    let om = calc.pi / (2 * tp)
    let sig = (1.55 - 1.1 * u0) / tp
    let raw = ()
    let mx = 0.0001
    for m in range(0, 101) {
      let t = m * 10 / 100
      let v = calc.exp(-sig * t) * calc.sin(om * t)
      raw.push(v)
      if v > mx { mx = v }
    }
    let pts = ()
    for (m, v) in raw.enumerate() {
      pts.push((xt(m * 10 / 100), yv(amp * v / mx)))
    }
    pl(pts, stroke: st(pal.at(j), 1.8pt))
  }
  draw.content(P(1180, 152), text(size: 8.2pt, fill: cgray)[$b_0 ↑$])
  arr((1130, 205), (1185, 152), col: cgray, t: 0.8pt, scale: 0.38)

  // ================= 左下：G_ur =================
  let x = 68
  let y0b = 790
  let ypb = 35.0
  let yvb(v) = y0b - ypb * v
  let xtb(t) = x + xp * t
  ln((x, 570), (x, y0b), stroke: st(caxis, 0.9pt))
  ln((x, y0b), (x + 10 * xp, y0b), stroke: st(caxis, 0.9pt))
  for t in range(0, 11, step: 2) {
    ln((xtb(t), y0b), (xtb(t), y0b + 9), stroke: st(caxis, 0.9pt))
    draw.content(P(xtb(t), y0b + 25), text(size: 7.6pt, fill: ink, str(t)))
  }
  for (k, lab) in ("5", "0").enumerate() {
    let yy = yvb(5 - 5 * k)
    ln((x, yy), (x - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x - 14, yy + 1), anchor: "east", text(size: 7.4pt, fill: ink, lab))
  }
  txt(360, 478, [阶跃响应： $G_("ur")$，变化参数 $b_0$], size: 8.4pt)
  txt(360, 900, [时间（s）], size: 8.4pt)
  for j in range(13) {
    let u0 = j / 12
    let om = 20 - 18.5 * u0
    let sig = 0.45 + 0.9 * u0
    let amp = 5.6 * (1 - u0) + 0.15
    let pts = ()
    for m in range(0, 141) {
      let t = m * 10 / 140
      let v = 1.6 + amp * calc.exp(-sig * t) * calc.cos(om * t - 1.855)
      pts.push((xtb(t), yvb(v)))
    }
    pl(pts, stroke: st(pal.at(j), 1.7pt))
  }
  draw.content(P(250, 810), text(size: 8.2pt, fill: cgray)[$b_0 ↑$])
  arr((272, 772), (258, 800), col: cgray, t: 0.8pt, scale: 0.38)

  // ================= 右下：G_ud =================
  let x = 790
  let y0b = 537
  let ypb = 180.0
  let yvb(v) = y0b - ypb * v
  let xtb(t) = x + xp * t
  ln((x, 500), (x, 828), stroke: st(caxis, 0.9pt))
  ln((x, y0b), (x + 10 * xp, y0b), stroke: st(caxis, 0.9pt))
  for t in range(0, 11, step: 2) {
    ln((xtb(t), y0b), (xtb(t), y0b + 9), stroke: st(caxis, 0.9pt))
    draw.content(P(xtb(t), y0b + 25), text(size: 7.6pt, fill: ink, str(t)))
  }
  for (k, lab) in ("0", "-0.5", "-1", "-1.5").enumerate() {
    let yy = yvb(-0.5 * k)
    ln((x, yy), (x - 9, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(x - 14, yy + 1), anchor: "east", text(size: 7.4pt, fill: ink, lab))
  }
  txt(1070, 478, [阶跃响应： $G_("ud")$，变化参数 $b_0$], size: 8.4pt)
  txt(1070, 900, [时间（s）], size: 8.4pt)
  for j in range(13) {
    let u0 = j / 12
    let om = 18 - 16.8 * u0
    let sig = 0.5 + 0.2 * u0
    let kk = 0.55 * (1 - u0)
    let pts = ()
    for m in range(0, 141) {
      let t = m * 10 / 140
      let v = -1 + calc.exp(-sig * t) * (calc.cos(om * t) + kk * calc.sin(om * t))
      pts.push((xtb(t), yvb(v)))
    }
    pl(pts, stroke: st(pal.at(j), 1.7pt))
  }
  draw.content(P(1040, 620), text(size: 8.2pt, fill: cgray)[$b_0 ↑$])
  arr((1010, 660), (1042, 630), col: cgray, t: 0.8pt, scale: 0.38)
})
