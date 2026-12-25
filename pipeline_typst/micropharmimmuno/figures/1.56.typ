// =====================================================================
// 图 1.56 —— 重症肌无力（myasthenia gravis）的发病机制：
//             (a) 正常神经肌肉接头：乙酰胆碱结合受体 → 肌肉收缩；
//             (b) 抗 AChR 抗体封闭受体 → 信号阻断 → 肌肉麻痹。
// 原图：1.56.jpg（780×612）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 780
#let H = 612
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let nerve = rgb("#f2e2b4")
#let nerve-d = rgb("#d0b070")
#let ves = rgb("#f0b050")
#let ves-d = rgb("#c08020")
#let ach = rgb("#e0605a")
#let mus = rgb("#f2b8b0")
#let mus-d = rgb("#d08a80")
#let rec = rgb("#5aa050")
#let rec-d = rgb("#3a6a30")
#let yel = rgb("#f0d050")
#let yel-d = rgb("#a88a18")

// 乙酰胆碱受体（绿色小叉）
#let receptor(x, y) = {
  draw.line(P(x, y), P(x, y - 12), stroke: st(rec, 2.6pt))
  draw.line(P(x, y - 12), P(x - 6, y - 20), stroke: st(rec, 2.2pt))
  draw.line(P(x, y - 12), P(x + 6, y - 20), stroke: st(rec, 2.2pt))
}
// 抗 AChR 抗体（黄色 Y）
#let achrab(x, y, rot) = {
  let a = if type(rot) == angle { rot / 1rad } else { rot }
  let rp(px, py) = (x + px * calc.cos(a) - py * calc.sin(a), y + px * calc.sin(a) + py * calc.cos(a))
  for (pts) in ((
    ((0, 0), (0, -14)),
    ((0, -14), (-9, -24)),
    ((0, -14), (9, -24)),
  )) {
    let p1 = rp(pts.at(0).at(0), pts.at(0).at(1))
    let p2 = rp(pts.at(1).at(0), pts.at(1).at(1))
    draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: (paint: yel-d, thickness: 5.4pt, cap: "round"))
    draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: (paint: yel, thickness: 3.0pt, cap: "round"))
  }
}

// 半侧面板：x0 为面板左边界，normal 为真表示正常（左）
#let panel(x0, normal: true) = {
  // ---- 神经末梢（浅黄，L 形：右侧竖直轴突 + 左向膨大终扣）----
  let n1 = ((x0 + 178, 168), (x0 + 250, 158), (x0 + 306, 160), (x0 + 336, 170), (x0 + 344, 10),
            (x0 + 366, 10), (x0 + 366, 250), (x0 + 340, 276), (x0 + 290, 288), (x0 + 230, 286),
            (x0 + 190, 272), (x0 + 172, 240), (x0 + 168, 200))
  curve(n1, fill: nerve, stroke: st(nerve-d, 1.6pt), close: true)
  // 终扣内 4 个突触小泡（橙色圆 + 红点）
  for (vx, vy, r) in ((218, 232, 17), (268, 214, 18), (312, 240, 17), (272, 262, 16)) {
    circle(x0 + vx, vy, r, fill: ves, stroke: st(ves-d, 1.2pt))
    for i in range(6) {
      let a = i * 60deg + 12deg
      circle(x0 + vx + r * 0.45 * calc.cos(a), vy + r * 0.45 * calc.sin(a), 2.4, fill: ach, stroke: none)
    }
  }
  // 释放到突触间隙的乙酰胆碱小点
  for i in range(40) {
    let x = x0 + 176 + calc.rem(i * 53, 162)
    let y = 296 + calc.rem(i * 29, 62)
    circle(x, y, 2.6, fill: ach, stroke: none)
  }

  // ---- 肌细胞（粉红，顶部带连接褶）----
  let m = ((x0, 400), (x0, 600), (x0 + 360, 600), (x0 + 360, 400))
  // 用波浪顶部：4 个隆起褶（圆拱）
  let top = ()
  let nfold = 4
  let fw = 352 / nfold
  for i in range(nfold) {
    let cx = x0 + 8 + fw * (i + 0.5)
    // 圆拱（向上）
    for j in range(9) {
      let t = calc.pi + j / 8 * calc.pi
      top.push((cx + fw * 0.46 * calc.cos(t), 414 + 32 * calc.sin(t) * -1))
    }
    // 褶间下凹
    for j in range(6) {
      let t = j / 5 * calc.pi
      top.push((cx + fw * 0.5 + fw * 0.10 * j / 5, 408 + 40 * calc.sin(t)))
    }
  }
  // 直接画肌细胞体矩形 + 上方 4 个圆拱（更简单）
  curve(((x0, 418), (x0 + 4, 430), (x0 + 356, 430), (x0 + 360, 418), (x0 + 360, 600), (x0, 600)),
        fill: mus, stroke: st(mus-d, 1.8pt), close: true)
  // 四个连接褶（圆顶 + 侧壁）
  for i in range(4) {
    let cx = x0 + 52 + i * 86
    let bump = ((cx - 40, 430), (cx - 38, 392), (cx - 26, 364), (cx, 350), (cx + 26, 364), (cx + 38, 392), (cx + 40, 430))
    curve(bump, fill: mus, stroke: st(mus-d, 1.8pt))
    // 绿色受体（分布在小拱顶）
    for (dx, dy) in ((-20, -56), (-8, -68), (8, -68), (20, -56)) {
      receptor(cx + dx, 430 + dy)
    }
  }
  // 肌细胞膜轮廓线（加深）
  draw.line(P(x0, 430), P(x0 + 360, 430), stroke: st(mus-d, 1.2pt))

  // ---- 文字标签（各面板共用坐标）----
  txt(x0 + 206, 10, if normal { [正常] } else { [重症肌无力] }, size: 9.4pt, weight: "bold")
  txt(x0 + 250, 48, [神经细胞], size: 8.8pt)
  draw.line(P(x0 + 292, 56), P(x0 + 340, 98), stroke: st(ink, 1.2pt))
  txt(x0 + 206, 140, [乙酰胆碱], size: 8.8pt)
  draw.line(P(x0 + 244, 150), P(x0 + 256, 196), stroke: st(ink, 1.2pt))
  txt(x0 + 186, 562, [肌细胞], size: 8.8pt)

  if normal {
    // 正常：信号向下传导，肌纤维收缩
    txt(x0 + 76, 214, [信号继续传导。], size: 8.8pt)
    draw.line(P(x0 + 126, 224), P(x0 + 148, 330), stroke: st(ink, 1.2pt))
    txt(x0 + 44, 264, [受体], size: 8.8pt)
    draw.line(P(x0 + 72, 274), P(x0 + 104, 342), stroke: st(ink, 1.2pt))
    // 三根向下的黑色箭头
    for ax in (148, 208, 280) {
      draw.line(P(x0 + ax, 344), P(x0 + ax, 420), stroke: st(ink, 2pt),
        mark: (end: "triangle", fill: ink, scale: 1.6))
    }
    txt(x0 + 190, 454, [收缩], size: 8.8pt)
    // 肌原纤维锯齿线（收缩波纹）
    for row in range(4) {
      let y = 492 + row * 16
      let zz = ()
      for i in range(24) {
        zz.push((x0 + 40 + i * 12.6, y + (if calc.rem(i, 2) == 0 { 5 } else { -5 })))
      }
      curve(zz, stroke: st(mus-d, 2.4pt))
    }
  } else {
    // 重症肌无力：抗 AChR 抗体结合受体，胞内 X 标记，肌肉麻痹
    txt(x0 + 500 - 360, 200, [抗 AChR 抗体], size: 8.8pt, anchor: "west")
    draw.line(P(x0 + 460 - 360 + 112, 210), P(x0 + 230, 300), stroke: st(ink, 1.2pt))
    txt(x0 + 44, 278, [信号被阻断。], size: 8.8pt)
    draw.line(P(x0 + 118, 288), P(x0 + 170, 348), stroke: st(ink, 1.2pt))
    // 游离及结合的黄色抗体
    for (ax, ay, r) in ((178, 302, -20), (212, 326, 10), (256, 300, 40), (292, 322, -10),
                        (198, 344, 60), (238, 342, -40), (322, 304, 30), (150, 322, -50)) {
      achrab(x0 + ax, ay, r)
    }
    // 三个受体被抗体封闭（橙褐色 X 标记）
    for cx in (102, 188, 274) {
      for (dx, dy) in ((-10, -10), (10, 10)) {
        draw.line(P(x0 + cx + dx - 14, 414 + dy - 8), P(x0 + cx - dx - 14, 414 - dy - 8), stroke: st(rgb("#a85a20"), 4pt))
      }
      for (dx, dy) in ((-10, -10), (10, 10)) {
        draw.line(P(x0 + cx + dx + 14, 414 + dy - 8), P(x0 + cx - dx + 14, 414 - dy - 8), stroke: st(rgb("#a85a20"), 4pt))
      }
    }
    txt(x0 + 200, 454, [瘫痪], size: 8.8pt)
    // 肌原纤维（松弛、平直）
    for row in range(3) {
      let y = 492 + row * 18
      draw.line(P(x0 + 42, y), P(x0 + 308, y), stroke: st(mus-d, 2.4pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(0, normal: true)
  panel(392, normal: false)
  txt(196, 604, [(a)], size: 9.2pt)
  txt(596, 604, [(b)], size: 9.2pt)
})
