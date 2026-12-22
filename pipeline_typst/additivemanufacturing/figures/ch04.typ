// ============================================================
//  第 4 章插图
// ============================================================
#import "common.typ": *

// ---------- 图 4.5 轮廓线与填充图案 ----------
#let fig-4-5() = canvas(length: 0.74cm, {
  let cfill = rgb("#eef1f6")
  let cstroke = rgb("#2b2b2b")
  // 顶部：轮廓线 + 填充图案
  let blob(cx, cy, rx, ry, pts: 40) = {
    let out = ()
    for i in range(pts) {
      let a = 2 * PI * i / pts
      out.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
    }
    out
  }
  let b1 = blob(7.6, 8.0, 2.6, 1.05)
  draw.line(..b1, close: true, fill: cfill, stroke: 0.8pt + cstroke)
  // 内部填充线
  for k in range(-3, 4) {
    let dy = k * 0.24
    let hw = 2.45 * calc.sqrt(1 - (dy / 0.92) * (dy / 0.92))
    draw.line((7.6 - hw, 8.0 + dy), (7.6 + hw, 8.0 + dy), stroke: 0.45pt + luma(90))
  }
  lbl(7.6, 9.55, [不同填充策略对时间与应力的影响对比], size: 8.2pt)
  lbl(3.4, 8.85, [轮廓线], size: 7.6pt)
  lin((4.1, 8.78), (5.9, 8.9), (6.55, 8.75), stroke: 0.5pt + ink)
  lbl(11.6, 8.85, [填充图案], size: 7.6pt)
  lin((11.2, 8.78), (10.4, 8.85), (9.4, 8.55), stroke: 0.5pt + ink)
  // 三种填充策略面板
  let labels = (
    ([蛇形填充图案], [成形速率高\ 残余应力较高\ 适用于小型/薄壁零件]),
    ([条纹填充图案], [成形速率中等\ 残余应力中等\ 适用于大型零件]),
    ([棋盘格填充图案], [成形速率慢\ 残余应力较低\ 适用于大型零件]),
  )
  for (i, (h, d)) in labels.enumerate() {
    let cx = 2.7 + i * 4.9
    let cy = 4.7
    let rx = 2.15
    let ry = 1.05
    let pts = blob(cx, cy, rx, ry)
    draw.line(..pts, close: true, fill: cfill, stroke: 0.7pt + cstroke)
    if i == 0 {
      // 蛇形（连续往复）
      let rows = 8
      let ystep = (2 * ry * 0.85) / rows
      let p = ()
      for r in range(rows + 1) {
        let y = cy - ry * 0.85 + r * ystep
        let hw = rx * 0.9 * calc.sqrt(1 - (y - cy) * (y - cy) / (ry * ry))
        let xa = cx - hw
        let xb = cx + hw
        if calc.rem(r, 2) == 0 { p.push((xa, y)); p.push((xb, y)) } else { p.push((xb, y)); p.push((xa, y)) }
      }
      draw.line(..p, stroke: 0.4pt + rgb("#3b5b9a"))
    } else if i == 1 {
      // 条纹（间断长条）
      let rows = 8
      let ystep = (2 * ry * 0.85) / rows
      for r in range(rows + 1) {
        let y = cy - ry * 0.85 + r * ystep
        let hw = rx * 0.9 * calc.sqrt(1 - (y - cy) * (y - cy) / (ry * ry))
        let off = if calc.rem(r, 2) == 0 { 0 } else { 0.35 }
        let x = cx - hw + off
        while x < cx + hw - 0.15 {
          let xe = calc.min(x + 0.55, cx + hw)
          draw.line((x, y), (xe, y), stroke: 0.4pt + rgb("#3b5b9a"))
          x += 0.75
        }
      }
    } else {
      // 棋盘格
      let rows = 8
      let ystep = (2 * ry * 0.85) / rows
      let cw = 0.45
      for r in range(rows + 1) {
        let y = cy - ry * 0.85 + r * ystep
        let hw = rx * 0.9 * calc.sqrt(1 - (y - cy) * (y - cy) / (ry * ry))
        let n = calc.floor((2 * hw) / cw)
        for j in range(n) {
          if calc.rem(j + r, 2) == 0 {
            draw.rect((cx - hw + j * cw, y - ystep * 0.45), (cx - hw + (j + 1) * cw, y + ystep * 0.45), fill: rgb("#7d97c8"), stroke: none)
          }
        }
      }
    }
    lbl(cx, 2.75, h, size: 8pt)
    draw.content((cx, 1.65), text(size: 7.2pt, fill: ink, d), anchor: "center")
  }
})
})

// ---------- 图 4.11 支撑策略的类型 ----------
#let fig-4-11() = canvas(length: 0.74cm, {
  let drawcase(x0, y0, kind) = {
    let lw = 0.85pt + ink
    // 零件轮廓（L 形悬臂）
    lin((x0, y0), (x0, y0 + 2.0), (x0 + 1.55, y0 + 2.0), stroke: lw)
    lin((x0 + 0.35, y0), (x0 + 0.35, y0 + 1.65), (x0 + 1.75, y0 + 1.65), stroke: 0.55pt + luma(90))
    // 基线
    draw.line((x0 - 0.55, y0 - 0.05), (x0 + 1.95, y0 - 0.05), stroke: 0.7pt + ink)
    if kind == 0 {
      // 智能支撑：悬臂下方竖向细柱
      for i in range(9) {
        let x = x0 + 0.42 + i * 0.155
        draw.line((x, y0 + 0.05), (x, y0 + 1.6), stroke: 0.45pt + rgb("#7d97c8"))
      }
      // 局部短横线
      for i in range(5) {
        let y = y0 + 0.35 + i * 0.28
        draw.line((x0 + 0.42, y), (x0 + 1.65, y), stroke: 0.35pt + rgb("#7d97c8"))
      }
    } else if kind == 1 {
      // 稀疏支撑：横向稀疏线条
      for i in range(9) {
        let y = y0 + 0.12 + i * 0.18
        draw.line((x0 + 0.42, y), (x0 + 1.6, y), stroke: 0.45pt + rgb("#7d97c8"))
      }
      for i in range(4) {
        let x = x0 + 0.5 + i * 0.35
        draw.line((x, y0 + 0.05), (x, y0 + 1.6), stroke: 0.35pt + rgb("#7d97c8"))
      }
    } else {
      // 环绕支撑：两侧竖向支撑包围
      for i in range(6) {
        let x = x0 + 0.42 + i * 0.16
        draw.line((x, y0 + 0.05), (x, y0 + 1.6), stroke: 0.45pt + rgb("#7d97c8"))
      }
      for i in range(5) {
        let y = y0 + 0.2 + i * 0.3
        draw.line((x0 + 0.42, y), (x0 + 2.1, y), stroke: 0.35pt + rgb("#7d97c8"))
      }
      draw.line((x0 + 2.1, y0 + 0.05), (x0 + 2.1, y0 + 1.7), stroke: 0.45pt + rgb("#7d97c8"))
    }
  }
  drawcase(1.0, 0.9, 0)
  drawcase(6.1, 0.9, 1)
  drawcase(11.2, 0.9, 2)
  lbl(2.15, 0.25, [智能支撑], size: 8pt)
  lbl(7.25, 0.25, [稀疏支撑], size: 8pt)
  lbl(12.35, 0.25, [环绕支撑], size: 8pt)
})

// ---------- 图 4.14 金属 AM 技术的层次结构 ----------
#let fig-4-14() = canvas(length: 0.72cm, {
  let inkg = rgb("#555555")
  let bx(x, y, w, h, body, size: 6.3pt) = {
    draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), fill: white, stroke: 0.55pt + inkg, radius: 0.02)
    draw.content((x, y), text(size: size, fill: ink, body), anchor: "center")
  }
  bx(7.4, 8.35, 2.8, 0.72, [金属增材制造], size: 7.2pt)
  // 第二层：5 类
  bx(1.5, 6.3, 2.6, 1.35, [粘结剂喷射技术\ \ #text(size: 5.9pt)[ExOne、Digital Metal]], size: 6.2pt)
  bx(4.65, 6.3, 2.3, 1.35, [粉末床熔融技术], size: 6.4pt)
  bx(7.85, 6.3, 3.0, 1.35, [挤出技术\ \ #text(size: 5.7pt)[掩模立体光刻、熔丝制造、\ 浆料挤出]], size: 6.2pt)
  bx(11.1, 6.3, 2.4, 1.35, [定向能量沉积技术], size: 6.4pt)
  bx(13.7, 6.3, 2.2, 1.35, [喷墨技术\ \ #text(size: 5.9pt)[Xjet]], size: 6.2pt)
  // 第三层
  bx(3.75, 4.45, 2.5, 0.85, [激光束熔化\ （LBM、SLM）], size: 6.2pt)
  bx(6.4, 4.45, 2.5, 0.85, [电子束熔化\ （EBM）], size: 6.2pt)
  bx(10.85, 4.45, 3.0, 0.85, [吹粉技术\ （LMD、CLAD、LENS）], size: 6.2pt)
  bx(13.75, 4.45, 2.35, 0.85, [焊丝技术\ （EBAM）], size: 6.2pt)
  // 第四层：混合技术
  bx(12.4, 3.1, 2.7, 0.8, [混合技术\ （AM + CNC）], size: 6.2pt)
  // 连线
  let st = 0.5pt + inkg
  lin((7.4, 7.99), (7.4, 7.55), stroke: st)
  lin((1.5, 7.55), (13.7, 7.55), stroke: st)
  for x in (1.5, 4.65, 7.85, 11.1, 13.7) {
    lin((x, 7.55), (x, 6.98), stroke: st)
  }
  lin((4.65, 5.62), (4.65, 5.15), stroke: st)
  lin((3.75, 5.15), (6.4, 5.15), stroke: st)
  lin((3.75, 5.15), (3.75, 4.88), stroke: st)
  lin((6.4, 5.15), (6.4, 4.88), stroke: st)
  lin((11.1, 5.62), (11.1, 5.15), stroke: st)
  lin((10.85, 5.15), (13.75, 5.15), stroke: st)
  lin((10.85, 5.15), (10.85, 4.88), stroke: st)
  lin((13.75, 5.15), (13.75, 4.88), stroke: st)
  lin((13.75, 4.02), (13.75, 3.5), stroke: st)
  lin((12.4, 3.5), (13.75, 3.5), stroke: st)
  lin((12.4, 3.5), (12.4, 3.5), stroke: st)
})

// ---------- 图 4.15 金属 AM 成形过程总览 ----------
#let fig-4-15() = canvas(length: 0.72cm, {
  // 成形基板
  draw.rect((1.0, 0.35), (12.2, 0.9), fill: rgb("#6f6f76"), stroke: 0.6pt + ink)
  lbl(6.6, 0.12, [成形基板], size: 7.4pt)
  // 未熔化粉末区域
  draw.rect((1.0, 0.9), (12.2, 4.9), fill: rgb("#f1f1ec"), stroke: none)
  // 粉末颗粒
  for i in range(90) {
    let x = 1.12 + calc.rem(i * 37, 109) * 0.1
    let y = 1.02 + calc.rem(i * 53, 36) * 0.1
    if not (x > 2.6 and x < 9.9 and y < 3.75) {
      dot(x, y, r: 0.035, fill: luma(170))
    }
  }
  lbl(10.7, 2.6, [未熔化粉末], size: 7.6pt)
  // 支撑材料
  for i in range(70) {
    let x = 2.55 + calc.rem(i * 41, 73) * 0.1
    let y = 0.95 + calc.rem(i * 29, 5) * 0.07
    dot(x, y, r: 0.045, fill: luma(120))
  }
  lbl(6.2, 0.62, [支撑材料], size: 7.2pt)
  // 零件（阶梯层）
  let layers = ((2.6, 3.05, 0.9), (3.1, 5.1, 0.9), (3.5, 7.2, 0.9), (3.9, 8.6, 0.9), (4.7, 9.7, 0.9), (5.7, 9.7, 0.9))
  for (i, (x0, x1, h)) in layers.enumerate() {
    let y = 1.05 + i * 0.45
    draw.rect((x0, y), (x1, y + 0.44), fill: rgb("#e6e6e6"), stroke: 0.5pt + luma(100))
  }
  lbl(4.0, 2.8, [零件], size: 7.4pt)
  // 熔池与已凝固材料
  draw.rect((5.7, 3.77), (8.0, 4.2), fill: rgb("#e8e8e8"), stroke: 0.5pt + luma(100))
  draw.line((8.0, 4.0), (9.5, 4.0), stroke: 0.55pt + luma(100))
  oval(8.85, 4.0, 0.62, 0.26, fill: rgb("#e05a2b"), stroke: 0.4pt + rgb("#a8321a"))
  // 激光束（红色梯形）
  draw.line((8.65, 7.9), (9.05, 7.9), (9.3, 4.25), (8.55, 4.25), close: true, fill: rgb("#f2a6a0"), stroke: none)
  lbl(8.85, 8.3, [激光束], size: 7.6pt)
  // 激光扫描方向
  arr((1.6, 7.55), (3.8, 7.55), stroke: 1.2pt + luma(70), scale: 0.42)
  lbl(2.7, 7.95, [激光扫描方向], size: 7.4pt)
  // 标注
  lbl(5.35, 5.65, [已凝固材料], size: 7.4pt)
  ptr((5.4, 5.35), (6.3, 4.4))
  lbl(9.35, 6.25, [熔池], size: 7.6pt)
  ptr((9.2, 5.95), (8.95, 4.35))
  // 外框
  draw.rect((0.85, 0.25), (12.35, 5.05), fill: none, stroke: 0.7pt + ink)
})
