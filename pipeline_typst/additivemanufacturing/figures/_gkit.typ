// ============================================================
//  第 4 章指南卡（guide_*.jpg）CAD 零件图的公用矢量绘制工具
//  约定：所有坐标按原图像素坐标（左上原点、y 向下），由调用方传入
//        P(x, y) 映射函数（来自 _kit.typ）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let g1 = rgb("#8a8fa8")   // 顶面浅灰蓝
#let g2 = rgb("#6a6f88")   // 侧面中灰蓝
#let g3 = rgb("#5a5f78")   // 暗面
#let g4 = rgb("#a8adc0")   // 高光面
#let g5 = rgb("#7a7fa0")   // 圆柱侧面
#let g6 = rgb("#4a4e66")   // 轮廓线

// 带圆柱的 L 形支架（guide_p117_1 等，324×262 坐标）
#let lbracket(P) = {
  // 竖直板（左侧）
  let wallTop = ((8, 78), (92, 20), (114, 34), (34, 96), (34, 214), (8, 196))
  // 底板（水平）
  let baseTop = ((34, 96), (248, 232), (314, 200), (114, 74))
  // 竖直板正面
  draw.line(..((8, 78), (34, 96), (34, 214), (8, 196)).map(p => P(p.at(0), p.at(1))), close: true, fill: g1, stroke: 0.7pt + g6)
  // 竖直板顶面
  draw.line(..((8, 78), (92, 20), (114, 34), (34, 96)).map(p => P(p.at(0), p.at(1))), close: true, fill: g4, stroke: 0.7pt + g6)
  // 竖直板侧面
  draw.line(..((92, 20), (114, 34), (114, 152), (92, 138)).map(p => P(p.at(0), p.at(1))), close: true, fill: g3, stroke: 0.7pt + g6)
  // 底板顶面
  draw.line(..baseTop.map(p => P(p.at(0), p.at(1))), close: true, fill: g1, stroke: 0.7pt + g6)
  // 底板侧边
  draw.line(..((8, 196), (34, 214), (248, 232), (248, 250), (34, 232), (8, 214)).map(p => P(p.at(0), p.at(1))), close: true, fill: g2, stroke: 0.7pt + g6)
  draw.line(..((248, 232), (314, 200), (314, 218), (248, 250)).map(p => P(p.at(0), p.at(1))), close: true, fill: g3, stroke: 0.7pt + g6)
  // 竖直板上的水平圆柱（d1）
  draw.rect(P(120, 64), P(174, 108), fill: g5, stroke: 0.6pt + g6)
  draw.circle(P(174, 86), radius: 0, fill: none, stroke: none)
  // 用椭圆端面近似（16 点折线）
  let ell-c(cx, cy, rx, ry, fillc, strokec) = {
    let pts = ()
    for i in range(16) {
      let a = i * 22.5deg
      pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fillc, stroke: 0.6pt + strokec)
  }
  // 水平圆柱端面（右端）
  ell-c(174, 86, 14, 24, g4, g6)
  // 水平圆柱左侧底座圆环（贴在竖板上）
  ell-c(117, 90, 12, 26, g3, g6)
  ell-c(117, 90, 7, 20, g2, g6)
  // 底板上的竖直圆柱（d2）
  draw.rect(P(186, 128), P(226, 200), fill: g5, stroke: 0.6pt + g6)
  ell-c(206, 128, 20, 10, g4, g6)
  ell-c(206, 200, 20, 10, g2, g6)
  // 圆柱底座圆环
  ell-c(206, 200, 26, 13, g2, g6)
  // 直径标注线（细灰）
  draw.line(P(214, 118), P(252, 144), stroke: (paint: g6, thickness: 0.6pt))
  draw.line(P(164, 74), P(118, 42), stroke: (paint: g6, thickness: 0.6pt))
  // d1 / d2 小字（原图为灰色 CAD 标注）
  let txt-s(x, y, s, ang: 0deg) = {
    draw.content(P(x, y), anchor: "center", rotate(ang, reflow: true, text(size: 8pt, fill: g6, weight: "bold", s)))
  }
  txt-s(126, 44, [d1], ang: 34deg)
  txt-s(252, 150, [d2], ang: 26deg)
  draw.circle(P(214, 118), radius: 0, fill: none, stroke: none)
}

// 带圆孔与角度标注的三角形板（guide_p118_1，324×172）
#let triplate(P) = {
  let ell-c(cx, cy, rx, ry, fillc, strokec) = {
    let pts = ()
    for i in range(20) {
      let a = i * 18deg
      pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fillc, stroke: 0.6pt + strokec)
  }
  // 顶面厚度窄条（上缘）
  draw.line(..((6, 40), (286, 10), (318, 30), (34, 62)).map(p => P(p.at(0), p.at(1))), close: true, fill: g4, stroke: 0.7pt + g6)
  // 正面（大致等边三角形，尖端朝下）
  draw.line(..((6, 40), (34, 62), (160, 162), (120, 138), (20, 58)).map(p => P(p.at(0), p.at(1))), close: true, fill: g2, stroke: 0.7pt + g6)
  // 正面主体（平板面）
  draw.line(..((34, 62), (318, 30), (196, 166), (160, 162)).map(p => P(p.at(0), p.at(1))), close: true, fill: g1, stroke: 0.7pt + g6)
  // 圆孔
  ell-c(176, 106, 26, 24, g3, g6)
  ell-c(174, 104, 20, 18, g4, g6)
  // α 角度圆弧（左侧夹角内部）
  let arc = ()
  for i in range(0, 13) {
    let a = i * 4.6deg
    arc.push((34 + 48 * calc.cos(a), 62 + 48 * calc.sin(a)))
  }
  draw.line(..arc.map(p => P(p.at(0), p.at(1))), stroke: (paint: g6, thickness: 0.7pt, dash: "dashed"))
  draw.content(P(96, 100), anchor: "center", rotate(26deg, reflow: true, text(size: 11pt, fill: g6, weight: "bold")[α]))
}

// 带顶孔与侧孔的方块（guide_p123_1，325×305）
#let blockholes(P) = {
  let ell-c(cx, cy, rx, ry, fillc, strokec) = {
    let pts = ()
    for i in range(20) {
      let a = i * 18deg
      pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fillc, stroke: 0.6pt + strokec)
  }
  // 正面（左前）
  draw.line(..((30, 96), (116, 150), (116, 286), (30, 244)).map(p => P(p.at(0), p.at(1))), close: true, fill: g3, stroke: 0.7pt + g6)
  // 右侧面
  draw.line(..((116, 150), (300, 66), (300, 226), (116, 286)).map(p => P(p.at(0), p.at(1))), close: true, fill: g2, stroke: 0.7pt + g6)
  // 顶面
  draw.line(..((30, 96), (214, 20), (300, 66), (116, 150)).map(p => P(p.at(0), p.at(1))), close: true, fill: g1, stroke: 0.7pt + g6)
  // 顶面圆孔
  ell-c(180, 78, 36, 15, g3, g6)
  ell-c(180, 78, 27, 10, g2, g6)
  // 正面圆孔（左前侧面）
  ell-c(74, 212, 20, 30, g1, g6)
  ell-c(74, 212, 15, 23, g4, g6)
  // 标注 v（顶面斜向尺寸线） / h（正面高度方向）
  draw.line(P(214, 34), P(268, 18), stroke: (paint: g6, thickness: 0.6pt))
  draw.content(P(280, 16), anchor: "center", text(size: 12pt, fill: g6, weight: "bold")[v])
  draw.line(P(150, 280), P(190, 272), stroke: (paint: g6, thickness: 0.6pt))
  draw.content(P(202, 282), anchor: "center", text(size: 12pt, fill: g6, weight: "bold")[h])
}

// 带立筋与圆柱的底板（guide_p138_2，324×231）
#let ribplate(P) = {
  let ell-c(cx, cy, rx, ry, fillc, strokec) = {
    let pts = ()
    for i in range(16) {
      let a = i * 22.5deg
      pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fillc, stroke: 0.6pt + strokec)
  }
  // 底板顶面
  draw.line(..((24, 120), (240, 184), (316, 148), (106, 70)).map(p => P(p.at(0), p.at(1))), close: true, fill: g1, stroke: 0.7pt + g6)
  // 底板侧面
  draw.line(..((24, 120), (240, 184), (240, 202), (24, 138)).map(p => P(p.at(0), p.at(1))), close: true, fill: g3, stroke: 0.7pt + g6)
  draw.line(..((240, 184), (316, 148), (316, 166), (240, 202)).map(p => P(p.at(0), p.at(1))), close: true, fill: g2, stroke: 0.7pt + g6)
  // 竖立长筋（左后）
  draw.line(..((78, 94), (116, 24), (138, 34), (104, 104)).map(p => P(p.at(0), p.at(1))), close: true, fill: g4, stroke: 0.7pt + g6)
  draw.line(..((104, 104), (138, 34), (138, 128), (104, 150)).map(p => P(p.at(0), p.at(1))), close: true, fill: g2, stroke: 0.7pt + g6)
  draw.line(..((78, 94), (104, 104), (104, 150), (78, 136)).map(p => P(p.at(0), p.at(1))), close: true, fill: g3, stroke: 0.7pt + g6)
  // 底板上的圆柱
  draw.rect(P(190, 110), P(234, 176), fill: g5, stroke: 0.6pt + g6)
  ell-c(212, 110, 22, 11, g4, g6)
  ell-c(212, 176, 22, 11, g2, g6)
  ell-c(212, 176, 28, 13, g2, g6)
  // 标注 w / d4
  draw.line(P(112, 22), P(156, 6), stroke: (paint: g6, thickness: 0.6pt))
  draw.content(P(164, 10), anchor: "center", rotate(-14deg, reflow: true, text(size: 11pt, fill: g6, weight: "bold")[w]))
  draw.line(P(224, 96), P(278, 72), stroke: (paint: g6, thickness: 0.6pt))
  draw.content(P(288, 70), anchor: "center", rotate(-18deg, reflow: true, text(size: 10pt, fill: g6, weight: "bold")[d4]))
}

// 带螺纹的螺柱（guide_p139_1 / guide_p141_1，285×272）
#let thread(P) = {
  // 底部法兰底板（水平长条）
  draw.rect(P(10, 232), P(276, 262), fill: g5, stroke: 0.7pt + g6)
  draw.line(P(10, 232), P(276, 232), stroke: (paint: g6, thickness: 0.8pt))
  // 中央圆柱颈部
  draw.rect(P(102, 196), P(182, 232), fill: g5, stroke: 0.7pt + g6)
  draw.line(P(182, 196), P(182, 232), stroke: (paint: g6, thickness: 0.7pt))
  // 螺纹段：多层 V 形齿（左右对称）
  let y0 = 14
  let y1 = 196
  let n = 13
  let h = (y1 - y0) / n
  // 螺纹芯柱
  draw.rect(P(112, y0), P(172, y1), fill: g1, stroke: none)
  for i in range(n) {
    let yt = y0 + i * h
    let ym = yt + h * 0.5
    let yb = yt + h
    // 左侧齿
    draw.line(..((112, yt), (88, ym), (112, yb)).map(p => P(p.at(0), p.at(1))), close: true, fill: g2, stroke: 0.5pt + g6)
    // 右侧齿
    draw.line(..((172, yt), (196, ym), (172, yb)).map(p => P(p.at(0), p.at(1))), close: true, fill: g2, stroke: 0.5pt + g6)
    // 中间圆柱面亮带
    draw.line(..((112, yt), (172, yt), (172, yb), (112, yb)).map(p => P(p.at(0), p.at(1))), close: true, fill: g1, stroke: 0.4pt + rgb("#b0b4c8"))
  }
  // 顶部封口
  draw.rect(P(108, 10), P(176, 18), fill: g4, stroke: 0.5pt + g6)
}
