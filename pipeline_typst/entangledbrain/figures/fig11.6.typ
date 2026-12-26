// =====================================================================
// 图 11.6 —— 恐惧消退的对照解释（纯矢量重绘，CeTZ）
//   面板 A：反复暴露于听觉线索（CS）而不给予足底电击
//   面板 B：杏仁核及其多重输入/调节因素（MPFC、OFC、海马、丘脑）
//   面板 C：杏仁核、海马、丘脑、OFC 之间的非等级化连接示意
//
// 排版约定：页面 15cm × 6.5cm，坐标系以厘米为单位、原点在左上角，
// 由 P(x, y) 翻转 y 轴；所有文字采用中文，科学缩写保留 MPFC/OFC/CS。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------- 页面与基本样式 ----------
#set page(width: 15cm, height: 6.5cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 9pt, fill: rgb("#1f1f1f"), lang: "zh", region: "cn")

#let P(x, y) = (x * 1cm, -y * 1cm)

// 统一配色（与原图灰阶风格一致，仅保留少量明度层次）
#let ink = rgb("#1f1f1f")
#let arrow-col = rgb("#2b2b2b")
#let mouse-body = rgb("#979797")
#let mouse-outline = rgb("#3f3f3f")
#let mouse-dark = rgb("#666666")
#let mouse-tail = rgb("#7a7a7a")
#let mouse-ear = rgb("#b3b3b3")
#let mouse-ear-inner = rgb("#d6d6d6")
#let floor-gray = rgb("#efefef")
#let speaker-col = rgb("#555555")
#let edge-col = rgb("#7f7f7f")
#let ring-col = rgb("#9a9a9a")
#let node-col = rgb("#4a4a4a")
#let tag-stroke = rgb("#8c8c8c")

// 文字辅助：在厘米坐标处放置居中文字
#let label(x, y, body, size: 9pt, weight: "regular") = {
  draw.content(P(x, y), anchor: "center", text(size: size, weight: weight, body))
}

// 箭头辅助：直线箭头（实心 stealth 箭头）
#let arrow(a, b, col: arrow-col, t: 0.85pt) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
    stroke: (paint: col, thickness: t),
    mark: (end: "stealth", scale: 0.5, fill: col))
}

// 面板字母（A/B/C）
#let panel-letter(x, y, s) = {
  label(x, y, s, size: 10.2pt, weight: "medium")
}

// ---------- 面板 A：小鼠与重复听觉线索 ----------

// 扬声器与三条声波弧线（朝右发声）
#let speaker(x, y) = {
  // 扬声器底座与喇叭锥体
  draw.rect(P(x - 0.23, y - 0.055), P(x - 0.11, y + 0.055), fill: speaker-col, stroke: none)
  draw.line(
    P(x - 0.11, y - 0.055), P(x + 0.02, y - 0.17),
    P(x + 0.02, y + 0.17), P(x - 0.11, y + 0.055),
    fill: speaker-col, stroke: none, close: true)
  // 三条向右展开的声波弧（半径逐渐增大）
  let mouth-x = x + 0.04
  for r in (0.13, 0.23, 0.33) {
    let a = 48deg
    let p0 = (mouth-x + r * calc.cos(a), y - r * calc.sin(a))
    let p1 = (mouth-x + r, y)
    let p2 = (mouth-x + r * calc.cos(a), y + r * calc.sin(a))
    draw.bezier-through(
      P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)),
      stroke: (paint: speaker-col, thickness: 0.85pt))
  }
}

// 一只面向右侧的简化小鼠（cx, cy 为身体中心，s 为整体缩放）
#let mouse(cx, cy, s: 0.88) = {
  let M(x, y) = P(cx + s * x, cy + s * y)

  // 地面柔影
  draw.circle(M(0.02, 0.53), radius: (0.70 * s, 0.13 * s), fill: floor-gray, stroke: none)

  // 尾巴：从臀后向左伸出并向上卷曲
  draw.catmull(
    M(-0.53, 0.16), M(-0.68, 0.26), M(-0.83, 0.22),
    M(-0.88, 0.08), M(-0.80, -0.04), M(-0.69, -0.05),
    stroke: (paint: mouse-tail, thickness: 0.9pt))

  // 后脚与前脚（画在身体下方，身体会遮住上半部分）
  draw.circle(M(-0.30, 0.45), radius: (0.15 * s, 0.055 * s), fill: mouse-dark, stroke: none)
  draw.circle(M(0.22, 0.45), radius: (0.14 * s, 0.055 * s), fill: mouse-dark, stroke: none)

  // 外耳（先画耳朵，再让头部轮廓盖住下半部分）
  draw.circle(M(0.16, -0.36), radius: 0.16 * s,
    fill: mouse-ear, stroke: (paint: mouse-outline, thickness: 0.6pt))

  // 身体与头部一体化的平滑闭合轮廓（面向右侧，鼻尖在右）
  let body-pts = (
    (-0.57, 0.02), (-0.48, -0.20), (-0.27, -0.34), (-0.02, -0.36),
    (0.18, -0.34), (0.40, -0.30), (0.60, -0.16), (0.75, -0.03),
    (0.83, 0.055), (0.76, 0.125), (0.58, 0.17), (0.38, 0.24),
    (0.22, 0.38), (0.02, 0.45), (-0.24, 0.44), (-0.44, 0.34),
    (-0.57, 0.18),
  )
  let scaled = ()
  for p in body-pts { scaled.push(M(p.at(0), p.at(1))) }
  draw.catmull(..scaled, close: true,
    fill: mouse-body, stroke: (paint: mouse-outline, thickness: 0.65pt))

  // 内耳（只露在身体轮廓上方的部分）
  draw.circle(M(0.18, -0.43), radius: 0.078 * s, fill: mouse-ear-inner, stroke: none)

  // 眼睛、鼻子与胡须
  draw.circle(M(0.50, -0.12), radius: 0.032 * s, fill: rgb("#1f1f1f"), stroke: none)
  draw.circle(M(0.82, 0.045), radius: 0.038 * s, fill: rgb("#2a2a2a"), stroke: none)
  draw.line(
    M(0.76, 0.07), M(0.93, 0.00),
    stroke: (paint: mouse-tail, thickness: 0.4pt))
  draw.line(
    M(0.76, 0.08), M(0.93, 0.14),
    stroke: (paint: mouse-tail, thickness: 0.4pt))
}

// 三个连续的小箭头，表示“反复暴露”
#let repeat-arrows(x0, y) = {
  for i in range(3) {
    let x = x0 + i * 0.27
    draw.line(P(x, y), P(x + 0.085, y), stroke: (paint: rgb("#333333"), thickness: 1.5pt))
    draw.line(
      P(x + 0.06, y - 0.085), P(x + 0.18, y),
      P(x + 0.06, y + 0.085),
      fill: rgb("#333333"), stroke: none, close: true)
  }
}

// ---------- 面板 B：杏仁核的多重输入与调节 ----------
#let amygdala-oval = (
  center: (7.60, 3.15),
  rx: 1.18,
  ry: 0.72,
)

// ---------- 面板 C：非等级化的环形连接 ----------
#let ring-center = (12.75, 2.72)
#let ring-r = 1.42

// 极角（数学坐标，逆时针；屏幕上 y 向下）→ 圆上一点
#let on-ring(angle-deg, fac: 1.0) = {
  let a = angle-deg * 1deg
  let rr = ring-r * fac
  (ring-center.at(0) + rr * calc.cos(a), ring-center.at(1) - rr * calc.sin(a))
}

// 圆内带双向箭头的弯曲连接：a、b 为两端节点，ctrl 为二次贝塞尔控制点
#let cedge(a, b, ctrl, off: 0.17) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let p0 = (a.at(0) + ux * off, a.at(1) + uy * off)
  let p1 = (b.at(0) - ux * off, b.at(1) - uy * off)
  // CeTZ 的 bezier 参数顺序为：起点、终点、控制点
  draw.bezier(
    P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)),
    P(ctrl.at(0), ctrl.at(1)),
    stroke: (paint: edge-col, thickness: 1.05pt),
    mark: (start: "stealth", end: "stealth", scale: 0.42, fill: edge-col))
}

// 面板 C 节点标签：白底圆角框，确保连线不会穿过文字
#let ctag(x, y, body) = {
  draw.content(P(x, y), anchor: "center", box(
    fill: white,
    stroke: (paint: tag-stroke, thickness: 0.6pt),
    radius: 2.4pt,
    inset: (x: 3.2pt, y: 1.1pt),
    text(size: 8.4pt, body)))
}

#context canvas({
  // 白色满幅底板：固定画布包围盒，避免 CeTZ 自动裁切
  draw.rect(P(0, 0), P(15, 6.5), fill: white, stroke: none)

  // ================= 面板 A =================
  panel-letter(0.42, 0.55, "A")

  speaker(1.03, 1.55)
  speaker(3.54, 1.55)
  mouse(1.15, 2.60, s: 0.88)
  mouse(3.66, 2.60, s: 0.88)
  repeat-arrows(2.075, 2.62)

  label(2.40, 4.42, "反复暴露于听觉线索（CS）", size: 8.6pt)
  label(2.40, 4.90, "而不给予足底电击", size: 8.6pt)

  // ================= 面板 B =================
  panel-letter(5.08, 0.55, "B")

  // 中央杏仁核椭圆
  draw.circle(P(amygdala-oval.center.at(0), amygdala-oval.center.at(1)),
    radius: (amygdala-oval.rx, amygdala-oval.ry),
    fill: white, stroke: (paint: rgb("#333333"), thickness: 0.9pt))
  label(7.60, 3.15, "杏仁核", size: 9.2pt, weight: "medium")

  // 椭圆上方的“效价”
  label(7.60, 2.02, "效价", size: 9pt)

  // 左侧标签与指向杏仁核的箭头
  label(5.42, 1.30, "MPFC", size: 9pt)
  label(5.30, 2.20, "调节", size: 9pt)
  label(5.30, 3.15, "动机", size: 9pt)
  label(5.48, 5.05, "OFC", size: 9pt)

  arrow((5.98, 1.54), (6.98, 2.52))
  arrow((5.98, 4.74), (6.98, 3.76))

  // 右侧标签与指向杏仁核的箭头
  label(9.92, 1.30, "海马", size: 9pt)
  label(9.98, 2.20, "背景", size: 9pt)
  label(9.98, 3.50, "感觉", size: 9pt)
  label(9.92, 5.05, "丘脑", size: 9pt)

  arrow((9.40, 1.54), (8.26, 2.53))
  arrow((9.40, 4.74), (8.28, 3.75))

  // ================= 面板 C =================
  panel-letter(10.62, 0.55, "C")

  // 圆环外框
  draw.circle(P(ring-center.at(0), ring-center.at(1)), radius: ring-r,
    fill: white, stroke: (paint: ring-col, thickness: 1.05pt))

  // 四个脑区节点（放在圆周上）：杏仁核、海马、丘脑、OFC
  let n-a = on-ring(138)
  let n-h = on-ring(42)
  let n-t = on-ring(270)
  let n-o = on-ring(215)

  // 六条带双向箭头的弯曲连接，体现非等级化的相互影响
  cedge(n-a, n-h, (12.75, 1.15))   // 杏仁核 ↔ 海马（向上拱）
  cedge(n-h, n-t, (13.55, 2.95))   // 海马 ↔ 丘脑（向右拱）
  cedge(n-t, n-o, (12.02, 3.96))   // 丘脑 ↔ OFC（向左下拱）
  cedge(n-o, n-a, (11.30, 2.58))   // OFC ↔ 杏仁核（向左拱）
  cedge(n-a, n-t, (12.02, 2.98))   // 杏仁核 ↔ 丘脑
  cedge(n-h, n-o, (12.80, 2.25))   // 海马 ↔ OFC

  // 节点：白色底圈 + 深灰实心圆（画在连线之上，遮住线头）
  for p in (n-a, n-h, n-t, n-o) {
    draw.circle(P(p.at(0), p.at(1)), radius: 0.125, fill: white, stroke: none)
    draw.circle(P(p.at(0), p.at(1)), radius: 0.082, fill: node-col, stroke: none)
  }

  // 节点标签框（放在圆外、节点径向方向外侧，互不遮挡）
  ctag(n-a.at(0) - 0.48 * 0.7431, n-a.at(1) - 0.48 * 0.6691, "杏仁核")
  ctag(n-h.at(0) + 0.46 * 0.7431, n-h.at(1) - 0.46 * 0.6691, "海马")
  ctag(n-t.at(0), n-t.at(1) + 0.43, "丘脑")
  ctag(n-o.at(0) - 0.64 * 0.8192, n-o.at(1) + 0.64 * 0.5736, "OFC")

  // 圆下方两行描述词图例
  label(12.75, 5.14, "效价 · 调节 · 背景", size: 8.4pt)
  label(12.75, 5.60, "动机 · 感觉", size: 8.4pt)
})
