// =====================================================================
// 图 3.17 —— 交叉流与管壳式换热器的 ε–NTU 曲线（四种情形 a–d）
// 原图：figures/fig03-17.png（1710×2086 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 2086
#let u = W / 1710
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 绘制一个小面板：x0,y0 左上，w,h；mode 决定曲线形状（0-3）
#let panel(x0, y0, w, h, mode) = {
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: white, stroke: 1.8pt)
  // 网格/刻度
  for i in range(1, 5) {
    let x = x0 + w * i / 5
    draw.line(P(x, y0), P(x, y0 + h), stroke: (paint: rgb("#bbb"), thickness: 0.7pt))
  }
  for i in range(1, 10) {
    let y = y0 + h * i / 10
    draw.line(P(x0, y), P(x0 + w, y), stroke: (paint: rgb("#bbb"), thickness: 0.7pt))
  }
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: none, stroke: 1.8pt)
  // 轴刻度标签
  for i in range(6) {
    draw.content(P(x0 + w * i / 5, y0 + h + 28), text(size: fs(15))[#i], anchor: "center")
  }
  for i in range(6) {
    let yy = y0 + h - h * i / 5
    draw.content(P(x0 - 18, yy), text(size: fs(15))[#(i / 5)], anchor: "east")
  }
  // 曲线族（不同 Cmin/Cmax）
  let ratios = (0, 0.25, 0.5, 0.75, 1.0)
  for j in range(ratios.len()) {
    let cr = ratios.at(j)
    let pts = ()
    for i in range(31) {
      let ntu = i / 30 * 5 + 0.0001
      let eps = 0
      if mode == 0 {
        // 两者均不混合（交叉流），近似式
        eps = 1 - calc.exp(-(1 - calc.exp(-ntu)) / calc.max(cr, 0.001))
        if cr == 0 { eps = 1 - calc.exp(-ntu) }
        if eps > 1 { eps = 1 }
      } else if mode == 1 {
        // 一个流体混合
        if cr == 0 { eps = 1 - calc.exp(-ntu) } else {
          eps = (1 / cr) * (1 - calc.exp(-cr * (1 - calc.exp(-ntu))))
        }
      } else if mode == 2 {
        // 1 壳程 2 管程
        if cr == 0 {
          eps = 1 - calc.exp(-ntu)
        } else {
          let sq = calc.sqrt(1 + cr * cr)
          eps = 2 / (1 + cr + sq * (1 + calc.exp(-ntu * sq)) / (1 - calc.exp(-ntu * sq)))
        }
      } else {
        // 2 壳程 4 管程
        if cr == 0 {
          eps = 1 - calc.exp(-ntu)
        } else {
          let sq = calc.sqrt(1 + cr * cr)
          let e = (1 + calc.exp(-ntu * sq)) / (1 - calc.exp(-ntu * sq))
          let p1 = 1 / (cr + 1 + sq * e)
          eps = 2 * p1
        }
      }
      if i == 0 { eps = 0 }
      pts.push(P(x0 + w * ntu / 5, y0 + h - h * eps))
    }
    draw.line(..pts, stroke: (paint: rgb("#1b3e8c"), thickness: 1.4pt), curve: "catmull-rom")
  }
  // 右上曲线标签
  let lbls = if mode < 2 { ("0", "0.25", "0.50", "0.75", "1.00") } else { ("0", "0.25", "0.50", "0.75", "1.00") }
  for j in range(5) {
    let yy = if mode < 2 { y0 + 25 + j * 38 } else { y0 + 25 + j * 32 }
    draw.content(P(x0 + w - 10, yy), text(size: fs(14))[#lbls.at(j)], anchor: "east")
  }
}

// 小插图：方块 exchanger
#let box-sketch(cx, cy, kind) = {
  draw.rect(P(cx - 42, cy - 32), P(cx + 42, cy + 32), fill: white, stroke: 1.4pt)
  if kind == 0 {
    for i in range(4) {
      draw.line(P(cx - 34, cy - 22 + i * 14), P(cx + 34, cy - 22 + i * 14), stroke: 0.8pt)
    }
  } else if kind == 1 {
    for i in range(3) {
      draw.line(P(cx - 30 + i * 24, cy - 26), P(cx - 30 + i * 24, cy + 26), stroke: 0.8pt)
    }
  } else if kind == 2 {
    for i in range(2) {
    }
  } else {
    for i in range(2) {
      draw.line(P(cx - 34, cy - 18 + i * 26), P(cx + 34, cy - 18 + i * 26), stroke: 0.8pt)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1710, 2086), fill: white, stroke: none)

  // 面板 a、b（上排）
  panel(170, 120, 600, 360, 0)
  panel(950, 120, 600, 360, 1)
  draw.content(P(100, 560), rotate(-90deg, reflow: true, text(size: fs(17))[换热器效能 $epsilon$]), anchor: "center")
  draw.content(P(470, 540), text(size: fs(18))[传热单元数 $N T U equiv U A \/ C_("min")$], anchor: "center")
  // 小插图
  box-sketch(300, 420, 0)
  draw.content(P(300, 520), text(size: fs(16))[两流体均不混合], anchor: "center")
  draw.content(P(300, 495), text(size: fs(15))[流体混合], anchor: "center")
  box-sketch(1090, 420, 1)
  draw.content(P(1090, 510), text(size: fs(16))[一种流体混合], anchor: "center")
  draw.content(P(1090, 485), text(size: fs(15))[流体混合], anchor: "center")

  // 上排标题标签
  draw.content(P(240, 80), text(size: fs(16))[Cmin/Cmax = 0], anchor: "west")
  draw.content(P(1010, 80), text(size: fs(16))[Cmin/Cmax = 0 或], anchor: "west")
  draw.content(P(1010, 105), text(size: fs(16))[Cunmixed/], anchor: "west")
  draw.content(P(1010, 130), text(size: fs(16))[Cmixed = 1.00], anchor: "west")

  // 面板 c、d（下排）
  panel(170, 1150, 600, 360, 2)
  panel(950, 1150, 600, 360, 3)
  draw.content(P(100, 1590), rotate(-90deg, reflow: true, text(size: fs(17))[换热器效能 $epsilon$]), anchor: "center")
  draw.content(P(470, 1570), text(size: fs(18))[传热单元数 $N T U equiv U A \/ C_("min")$], anchor: "center")
  // 简单插图（管壳式）
  draw.rect(P(300, 1380), P(460, 1450), fill: white, stroke: 1.2pt)
  draw.line(P(320, 1400), P(440, 1400), stroke: 1pt)
  draw.line(P(320, 1430), P(440, 1430), stroke: 1pt)
  draw.rect(P(1070, 1350), P(1230, 1450), fill: white, stroke: 1.2pt)
  for i in range(4) {
    draw.line(P(1090, 1370 + i * 22), P(1210, 1370 + i * 22), stroke: 1pt)
  }

  // 顶部/右侧数值标注（简化）
  draw.content(P(790, 180), text(size: fs(14))[0.25], anchor: "west")
  draw.content(P(790, 220), text(size: fs(14))[0.50], anchor: "west")
  draw.content(P(790, 260), text(size: fs(14))[0.75], anchor:"west")
  draw.content(P(790, 300), text(size: fs(14))[1.00], anchor:"west")
  draw.content(P(1570, 180), text(size: fs(14))[0.25], anchor: "west")
  draw.content(P(1570, 220), text(size: fs(14))[0.50], anchor: "west")
  draw.content(P(1570, 260), text(size: fs(14))[0.75], anchor: "west")
  draw.content(P(1570, 300), text(size: fs(14))[1.00], anchor: "west")

  // 图注
  draw.content(P(90, 600), text(size: fs(16))[a.) 交叉流换热器，两流体], anchor: "west")
  draw.content(P(90, 625), text(size: fs(16))[流体混合], anchor: "west")
  draw.content(P(870, 600), text(size: fs(16))[b.) 交叉流换热器，一种流体], anchor: "west")
  draw.content(P(870, 625), text(size: fs(16))[流体混合], anchor: "west")
  draw.content(P(90, 1640), text(size: fs(16))[c.) 单壳程双管程换热器。], anchor: "west")
  draw.content(P(90, 1670), text(size: fs(16))[（亦可用于 4、6、8、10、12 管程，], anchor: "west")
  draw.content(P(90, 1700), text(size: fs(16))[在 $epsilon$ 上最大误差 0.040], anchor: "west")
  draw.content(P(90, 1730), text(size: fs(16))[（Cmin/Cmax = 1 且 NTU 较大时）], anchor: "west")
  draw.content(P(870, 1640), text(size: fs(16))[d.) 双壳程四管程换热器。], anchor: "west")
  draw.content(P(870, 1670), text(size: fs(16))[（亦可用于 4、6、8、… 管程，], anchor: "west")
  draw.content(P(870, 1700), text(size: fs(16))[在合理精度内，只要], anchor: "west")
  draw.content(P(870, 1730), text(size: fs(16))[各壳程的管程数], anchor: "west")
  draw.content(P(870, 1760), text(size: fs(16))[相等。）], anchor: "west")
})
