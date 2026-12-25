// =====================================================================
// 图 7.7 —— 国家权力与社会权力的组合：三个区域与典型国家
// 原图：pipeline_typst/macro/figures/fig7_7.png（1334×801 px）
// 方框内两条蓝色边界曲线划分出三个区域；绿色直线与彩色弧形箭头
// 表示区域移动方向；红色/绿色/蓝色文字分别标注 Region I/II/III。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 801 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb(66, 149, 209)
#let c-green = rgb(38, 179, 74)
#let c-red = rgb(229, 30, 37)
#let c-purple = rgb(77, 41, 120)
#let c-ink = rgb(34, 31, 31)

// 蓝色边界曲线 1（左上）与 2（右下）量取点（原图像素坐标）
#let blue1 = ((736,80),(598,336),(548,422),(520,466),(478,527),(440,577),(414,608))
#let blue2 = ((486,667),(548,608),(608,556),(675,504),(735,466),(798,434),(900,392),(1002,345))
// 绿色直线（带箭头的区域移动方向）
#let greenline = ((472,610),(514,560),(578,495),(765,324),(819,271),(864,222))
// 红色弧形箭头曲线
#let redcurve = ((443,433),(452,415),(463,384),(469,357),(472,329),(471,301),(466,283),(458,270),(449,262))
// 紫色弧形箭头曲线
#let purplecurve = ((679,640),(721,625),(755,616),(791,610),(820,609),(843,613),(859,620),(868,630),(873,638))

// 实心三角形箭头
#let head(tip, from, len, half) = {
  let (tx, ty) = tip
  let (fx, fy) = from
  let dx = tx - fx
  let dy = ty - fy
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  let bx = tx - len * ux
  let by = ty - len * uy
  let px = -uy
  let py = ux
  draw.line(P(tx, ty), P(bx + half * px, by + half * py), P(bx - half * px, by - half * py), close: true, fill: c-ink, stroke: none)
}

#context canvas({
  // 白色满幅底板：固定 bbox，避免画布按内容裁切
  draw.rect(P(0, 0), P(1334, 801), fill: white, stroke: none)

  // 方框边界
  draw.line(P(413, 80), P(1004, 80), stroke: 0.8pt + c-ink)
  draw.line(P(413, 80), P(413, 668), stroke: 0.8pt + c-ink)
  draw.line(P(1003, 80), P(1003, 668), stroke: 0.8pt + c-ink)
  draw.line(P(413, 668), P(1004, 668), stroke: 0.8pt + c-ink)

  // 坐标轴（向上/向右延长并带实心箭头）
  draw.line(P(413, 668), P(413, 34), stroke: 0.8pt + c-ink)
  head((413, 20), (413, 40), 16, 7.5)
  draw.line(P(413, 668), P(1040, 668), stroke: 0.8pt + c-ink)
  head((1058, 668), (1038, 668), 16, 7.5)

  // 两条蓝色边界曲线
  draw.hobby(..blue1.map(p => P(p.at(0), p.at(1))), stroke: 1pt + c-blue)
  draw.hobby(..blue2.map(p => P(p.at(0), p.at(1))), stroke: 1pt + c-blue)

  // 绿色直线（箭头指向右上）
  draw.hobby(..greenline.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + c-green)
  head((883, 200), (864, 222), 24, 10)
  // 箭头颜色改为绿色
  // （覆盖：重画绿色箭头头部）
  let ghead(tip, from, len, half) = {
    let (tx, ty) = tip
    let (fx, fy) = from
    let dx = tx - fx
    let dy = ty - fy
    let n = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / n
    let uy = dy / n
    let bx = tx - len * ux
    let by = ty - len * uy
    let px = -uy
    let py = ux
    draw.line(P(tx, ty), P(bx + half * px, by + half * py), P(bx - half * px, by - half * py), close: true, fill: c-green, stroke: none)
  }
  // 用绿色三角形覆盖上方黑色箭头
  ghead((883, 200), (864, 222), 25, 10.5)

  // 红色弧形箭头（向左上）
  draw.hobby(..redcurve.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + c-red)
  head((426, 251), (448, 263), 22, 9)
  // 红色箭头头部用红色重画
  let rhead(tip, from, len, half) = {
    let (tx, ty) = tip
    let (fx, fy) = from
    let dx = tx - fx
    let dy = ty - fy
    let n = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / n
    let uy = dy / n
    let bx = tx - len * ux
    let by = ty - len * uy
    let px = -uy
    let py = ux
    draw.line(P(tx, ty), P(bx + half * px, by + half * py), P(bx - half * px, by - half * py), close: true, fill: c-red, stroke: none)
  }
  rhead((426, 251), (448, 263), 24, 9.5)

  // 紫色弧形箭头（向下）
  draw.hobby(..purplecurve.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + c-purple)
  let phead(tip, from, len, half) = {
    let (tx, ty) = tip
    let (fx, fy) = from
    let dx = tx - fx
    let dy = ty - fy
    let n = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / n
    let uy = dy / n
    let bx = tx - len * ux
    let by = ty - len * uy
    let px = -uy
    let py = ux
    draw.line(P(tx, ty), P(bx + half * px, by + half * py), P(bx - half * px, by - half * py), close: true, fill: c-purple, stroke: none)
  }
  phead((878, 658), (876, 638), 19, 8.5)

  // ---- 文字标注 ----
  draw.content(P(405, 31), text(size: 7.5pt)[权力], anchor: "east")
  draw.content(P(405, 61), text(size: 7.5pt)[国家], anchor: "east")
  draw.content(P(967, 696), text(size: 7.5pt)[社会权力], anchor: "center")

  // Region I（红色）
  draw.content(P(538, 267), text(size: 7.5pt, fill: c-red)[区域 I], anchor: "center")
  draw.content(P(542, 172), text(size: 7.5pt, fill: c-ink)[专制国家：], anchor: "center")
  draw.content(P(536, 200), text(size: 7.5pt, fill: c-ink)[普鲁士，], anchor: "center")
  draw.content(P(541, 230), text(size: 7.5pt, fill: c-ink)[中国], anchor: "center")

  // Region II（绿色）
  draw.content(P(918, 240), text(size: 7.5pt, fill: c-green)[区域 II], anchor: "center")
  draw.content(P(901, 280), text(size: 7.5pt, fill: c-ink)[包容性国家：], anchor: "center")
  draw.content(P(912, 310), text(size: 7.5pt, fill: c-ink)[英国，], anchor: "center")
  draw.content(P(915, 340), text(size: 7.5pt, fill: c-ink)[瑞士], anchor: "center")

  // Region III（蓝色）
  draw.content(P(842, 421), text(size: 7.5pt, fill: c-blue)[区域 III], anchor: "center")
  draw.content(P(846, 503), text(size: 7.5pt, fill: c-ink)[弱国家：], anchor: "center")
  draw.content(P(838, 533), text(size: 7.5pt, fill: c-ink)[黑山，], anchor: "center")
  draw.content(P(850, 563), text(size: 7.5pt, fill: c-ink)[索马里], anchor: "center")
})
