// ============================================================
//  emcompatibility 附录 K 限值曲线图公用工具
//  - 统一绘制对数/线性坐标框、网格、刻度、标题与轴标题；
//  - 各图仅需给出数据折线与坐标范围，保持原图比例；
//  - 与 _kit.typ 一致的像素坐标（u = 画布宽cm / 原图宽px）。
// ============================================================
#import "./_kit.typ": *

// 在图表坐标系内画折线（pts 为数据坐标序列）
#let plot(u, xp, yp, pts, col: blue, t: 1.2pt, dash: none) = {
  let pp = pts.map(p => P(u, xp(p.at(0)), yp(p.at(1))))
  if dash == none {
    draw.line(..pp, stroke: (paint: col, thickness: t))
  } else {
    draw.line(..pp, stroke: (paint: col, thickness: t, dash: dash))
  }
}

#let chart(
  W, H, wcm,
  px0, py0, px1, py1,
  xmin, xmax, ymin, ymax,
  xlog: true,
  ylog: false,
  title: (),
  xlabels: (),
  yticks: (),
  ylabels: (),
  ygrid: (),
  xsub: true,
  xlabel: "频率/兆赫",
  ylabel: "传导发射/dBuV",
  body: none,
) = {
  let u = wcm / W
  set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
  set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
  // 数据坐标 → 像素坐标
  let xp(v) = if xlog {
    px0 + (calc.log(v / xmin) / calc.log(xmax / xmin)) * (px1 - px0)
  } else {
    px0 + (v - xmin) / (xmax - xmin) * (px1 - px0)
  }
  let yp(v) = if ylog {
    py1 - (calc.log(v / ymin) / calc.log(ymax / ymin)) * (py1 - py0)
  } else {
    py1 - (v - ymin) / (ymax - ymin) * (py1 - py0)
  }
  context canvas(length: 1cm, {
    // 满幅白色底板，固定包围盒
    draw.rect((0pt, 0pt), (W * u * 1cm, -H * u * 1cm), fill: white, stroke: none)
    // 竖直网格
    if xlog {
      let ld(x) = calc.log(x) / calc.log(10)
      let d0 = calc.floor(ld(xmin) + 0.001)
      let d1 = calc.ceil(ld(xmax) - 0.001)
      for d in range(d0, d1 + 1) {
        let v = calc.pow(10, d)
        if v > xmin * 1.001 and v < xmax * 0.999 {
          draw.line(P(u, xp(v), py0), P(u, xp(v), py1), stroke: (paint: rgb("#9c9c9c"), thickness: 0.45pt))
        }
      }
      if xsub {
        for d in range(d0, d1) {
          for m in range(2, 10) {
            let v = calc.pow(10, d) * m
            if v > xmin * 1.001 and v < xmax * 0.999 {
              draw.line(P(u, xp(v), py0), P(u, xp(v), py1), stroke: (paint: rgb("#c8c8c8"), thickness: 0.35pt))
            }
          }
        }
      }
    } else {
      for (v, _) in xlabels {
        if v > xmin * 1.001 and v < xmax * 0.999 {
          draw.line(P(u, xp(v), py0), P(u, xp(v), py1), stroke: (paint: rgb("#9c9c9c"), thickness: 0.45pt))
        }
      }
    }
    // 水平网格
    let gl = if ygrid.len() > 0 { ygrid } else { yticks }
    for v in gl {
      draw.line(P(u, px0, yp(v)), P(u, px1, yp(v)), stroke: (paint: rgb("#9c9c9c"), thickness: 0.45pt))
    }
    // 外框
    draw.rect(P(u, px0, py0), P(u, px1, py1), stroke: (paint: rgb("#555555"), thickness: 0.7pt))
    // x 轴标签
    for (v, lab) in xlabels {
      txt(u, xp(v), py1 + 9, lab, size: 6.3pt)
    }
    // y 轴标签
    if ylabels.len() > 0 {
      for (v, lab) in ylabels {
        txt(u, px0 - 4, yp(v), lab, size: 6.3pt, anchor: "right")
      }
    } else {
      for v in yticks {
        txt(u, px0 - 4, yp(v), str(v), size: 6.3pt, anchor: "right")
      }
    }
    // 标题（首行加粗）
    for (k, line) in title.enumerate() {
      txt(u, W / 2, 11 + k * 12.5, line, size: if k == 0 { 8pt } else { 7.6pt }, weight: if k == 0 { "bold" } else { "regular" })
    }
    // 轴标题
    if xlabel != none { txt(u, (px0 + px1) / 2, H - 8, xlabel, size: 7pt) }
    if ylabel != none { txt(u, 13, (py0 + py1) / 2, ylabel, size: 7pt, angle: 90deg) }
    if body != none { body(u, xp, yp) }
  })
}
