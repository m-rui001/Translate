// ============================================================
//  CeTZ 重绘插图（中文标注）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let c-ink = rgb("#2b2b2b")
#let c-gray = luma(118)
#let c-gray2 = luma(150)
#let c-fill = luma(242)
#let c-line = luma(165)

// 圆角框 + 居中文字
#let cbox(x, y, w, h, body, fill: white, stroke: c-ink, size: 8.2pt, dashed: false, radius: 0.10) = {
  draw.rect(
    (x - w / 2, y - h / 2), (x + w / 2, y + h / 2),
    fill: fill,
    stroke: if dashed { (paint: stroke, thickness: 0.7pt, dash: "dashed") } else { (paint: stroke, thickness: 0.7pt) },
    radius: radius,
  )
  draw.content((x, y), text(size: size, fill: c-ink, body), anchor: "center")
}

// 箭头直线
#let carrow(a, b, stroke: 2.2pt + luma(120), scale: 0.55) = {
  draw.line(a, b, stroke: stroke, mark: (end: "stealth", scale: scale))
}

// 细影响箭头
#let cinfl(a, b, stroke: 0.9pt + luma(120)) = {
  draw.line(a, b, stroke: stroke, mark: (end: "stealth", scale: 0.42))
}

// ============================================================
// 第 2 章 图 1：健康发展概念模型的演进
// ============================================================
#let fig-ch02-1() = canvas({
  let ink = luma(45)
  // 左侧三个时代特征标签（深灰底白字）
  let tag(x, y, w, h, body) = {
    draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), fill: luma(125), stroke: 0.1pt + luma(125), radius: 0.04)
    draw.content((x, y), text(size: 8pt, fill: white, weight: "bold", body), anchor: "center")
  }
  tag(1.55, 7.15, 2.85, 1.05)[简单、还原论式\ 机械论、线性]
  tag(1.55, 4.05, 2.85, 1.05)[层级化、动态、\ 系统、多因素决定]
  tag(1.55, 0.95, 2.85, 1.20)[复杂、关系性、\ 适应性、动态、\ 发育性]

  // 中部三个模型节点
  cbox(6.55, 7.15, 2.55, 0.95, [生物医学模型], fill: luma(128), stroke: luma(128), size: 9pt)
  cbox(6.55, 4.05, 2.65, 1.05, [生物心理社会模型], fill: luma(205), stroke: luma(170), size: 9pt)
  cbox(6.55, 0.85, 3.05, 1.50, [*生命历程健康发育*\ （LCHD）综合], fill: luma(246), stroke: luma(160), size: 8.8pt, dashed: true)

  // 左侧与特征标签的虚线连接
  draw.line((2.95, 7.15), (5.25, 7.15), stroke: (paint: luma(150), thickness: 0.8pt, dash: "dashed"))
  draw.line((2.95, 4.05), (5.20, 4.05), stroke: (paint: luma(150), thickness: 0.8pt, dash: "dashed"))
  draw.line((2.95, 0.85), (5.00, 0.85), stroke: (paint: luma(150), thickness: 0.8pt, dash: "dashed"))

  // 主路径：粗箭头向下
  carrow((6.55, 6.60), (6.55, 4.66), stroke: 2.8pt + luma(110), scale: 0.6)
  carrow((6.55, 3.45), (6.55, 1.70), stroke: 2.8pt + luma(110), scale: 0.6)

  // 左上方括号组：行为影响
  let brace(x, y0, y1, side: "l") = {
    draw.line((x, y0), (x + 0.14, y0), (x + 0.14, y1), (x, y1), stroke: 0.8pt + luma(120))
    draw.line((x + 0.14, y0), (x + 0.14, y1), stroke: 0.8pt + luma(120))
  }
  // 用简洁的方括号表示分组
  let lgroup(x, y, w, h, title, items) = {
    draw.line((x, y - h / 2), (x - 0.16, y - h / 2), (x - 0.16, y + h / 2), (x, y + h / 2), stroke: 0.9pt + luma(115))
    draw.content((x + w / 2, y), text(size: 8pt, fill: ink, align(center)[#title\ #v(-0.25em) #items]), anchor: "center")
  }
  lgroup(3.45, 5.15, 2.15, 1.55, [*行为影响*], [吸烟\ 饮食\ 体力活动\ 压力])
  cinfl((4.55, 5.15), (6.40, 5.15))
  cinfl((4.55, 5.15), (5.42, 5.15))

  lgroup(3.45, 2.40, 2.15, 1.55, [*表观遗传学*], [成人疾病发育起源\ （DoAD）])
  cinfl((4.55, 2.40), (6.42, 2.40))

  // 右侧括号组
  let rgroup(x, y, h, title, sub) = {
    draw.line((x, y - h / 2), (x + 0.16, y - h / 2), (x + 0.16, y + h / 2), (x, y + h / 2), stroke: 0.9pt + luma(115))
    draw.content((x + 1.55, y), text(size: 8pt, fill: ink, align(center)[#title\ #v(-0.25em) #sub]), anchor: "center")
  }
  rgroup(8.30, 5.65, 0.95, [社会流行病学], [流行病学])
  cinfl((8.15, 5.65), (7.32, 5.95))
  // Framingham / Alameda
  draw.line((12.75, 5.98), (12.98, 5.98), (12.98, 6.62), (12.75, 6.62), stroke: 0.9pt + luma(115))
  draw.content((11.65, 6.30), text(size: 8pt, fill: ink, align(center)[_Framingham_\ _Alameda_]), anchor: "center")
  cinfl((11.10, 6.30), (9.75, 6.05))

  rgroup(8.30, 3.85, 1.05, [毕生人类发展心理学], [生命历程社会学])
  cinfl((8.25, 3.92), (7.38, 4.35))

  draw.content((9.35, 2.35), text(size: 8pt, fill: ink, align(left)[神经发育\ 生命历程慢性病\ 流行病学]), anchor: "center")
  cinfl((8.35, 2.45), (7.35, 2.65))
  cinfl((8.35, 2.20), (7.35, 2.15))
  draw.line((10.55, 2.98), (10.78, 2.98), (10.78, 1.45), (10.55, 1.45), stroke: 0.9pt + luma(115))
  draw.content((11.95, 2.20), text(size: 8pt, fill: ink, align(center)[全国出生队列\ 研究]), anchor: "center")
  cinfl((11.05, 2.20), (10.10, 2.20))

  // 图例
  draw.rect((10.55, -0.05), (13.15, 0.85), stroke: 0.7pt + luma(150), fill: white)
  draw.content((10.95, 0.55), text(size: 7.6pt, fill: ink)[路径], anchor: "center")
  carrow((11.55, 0.55), (12.95, 0.55), stroke: 2.0pt + luma(100), scale: 0.5)
  draw.content((10.95, 0.13), text(size: 7.6pt, fill: ink)[影响], anchor: "center")
  cinfl((11.55, 0.13), (12.95, 0.13), stroke: 0.8pt + luma(115))
}, length: 1cm)

// ============================================================
// 通用路径图绘制辅助
// ============================================================
#let ctext(x, y, body, size: 6.4pt, fill: c-ink, anchor: "center") = {
  draw.content((x, y), text(size: size, fill: fill, body), anchor: anchor)
}

// 小圆框
#let ccircle(x, y, r, body, size: 7pt, stroke: c-ink, fill: white) = {
  draw.circle((x, y), radius: r, fill: fill, stroke: 0.8pt + stroke)
  ctext(x, y, body, size: size)
}

// 沿圆弧画一段带箭头的自环
#let cloop(x, y, r, a0: 40deg, a1: 380deg, label: none, lx: 0, ly: 0, size: 5.5pt) = {
  let n = 18
  let pts = range(0, n + 1).map(i => {
    let a = a0 + (a1 - a0) * (i / n)
    (x + r * calc.cos(a), y + r * calc.sin(a))
  })
  draw.line(..pts, stroke: 0.65pt + c-ink, mark: (end: "stealth", scale: 0.3))
  if label != none {
    ctext(x + lx, y + ly, label, size: size)
  }
}

// 二次贝塞尔曲线（可双向箭头）
#let ccurve(p0, p1, p2, double: false, stroke: 0.65pt + c-gray, scale: 0.3) = {
  let n = 16
  let pts = range(0, n + 1).map(i => {
    let t = i / n
    ((1 - t) * (1 - t) * p0.at(0) + 2 * (1 - t) * t * p1.at(0) + t * t * p2.at(0),
     (1 - t) * (1 - t) * p0.at(1) + 2 * (1 - t) * t * p1.at(1) + t * t * p2.at(1))
  })
  if double {
    draw.line(..pts, stroke: stroke, mark: (start: "stealth", end: "stealth", scale: scale))
  } else {
    draw.line(..pts, stroke: stroke, mark: (end: "stealth", scale: scale))
  }
}

// 从圆周到目标的箭头（避免箭头穿过圆内部）
#let carrow-from-circle(cx, cy, r, tx, ty, stroke: 0.85pt + c-ink, scale: 0.35) = {
  let dx = tx - cx
  let dy = ty - cy
  let d = calc.sqrt(dx * dx + dy * dy)
  draw.line((cx + dx / d * r, cy + dy / d * r), (tx, ty), stroke: stroke, mark: (end: "stealth", scale: scale))
}

// ============================================================
// 第 21 章 图 2：双方法计划缺失数据设计（两个示例）
// ============================================================
#let fig-ch21-2() = canvas({
  let panel(ox, title, boxes, outcome) = {
    ctext(ox + 0.1, 10.0, title, size: 7.8pt, anchor: "west")
    // 上部偏倚潜变量
    ccircle(ox + 2.9, 7.9, 1.22, [自我报告测量\ 的偏倚], size: 6.8pt)
    cloop(ox + 1.75, 8.55, 0.35, label: none)
    // 四个观测框
    let xs = (ox + 1.25, ox + 3.55, ox + 6.05, ox + 8.25)
    for i in range(4) {
      cbox(xs.at(i), 4.95, 1.72, 0.92, boxes.at(i), size: 6.7pt)
      cloop(xs.at(i) - 0.86 - 0.28, 4.95, 0.27, label: none)
    }
    // 偏倚到前两个自我报告指标
    carrow-from-circle(ox + 2.9, 7.9, 1.22, xs.at(0), 5.41, stroke: 0.9pt + c-ink)
    carrow-from-circle(ox + 2.9, 7.9, 1.22, xs.at(1) - 0.30, 5.41, stroke: 0.9pt + c-ink)
    // 底部无偏结果潜变量
    ccircle(ox + 5.0, 1.65, 1.42, outcome, size: 6.9pt)
    cloop(ox + 3.75, 1.05, 0.35, label: none)
    for i in range(4) {
      let sx = if i < 2 { 0.72 } else { 0.55 }
      carrow-from-circle(ox + 5.0, 1.65, 1.42, xs.at(i) + (if i == 0 { -0.25 } else if i == 1 { 0.30 } else if i == 2 { -0.25 } else { 0.25 }), 4.49, stroke: 0.9pt + c-ink)
    }
  }
  panel(0.2, [A) 戒烟示例], ([自我报告\ 组块1], [自我报告\ 组块2], [可替宁], [CO₂]), [戒烟\ （无偏！）])
  panel(10.6, [B) 应激示例], ([自我报告\ 组块1], [自我报告\ 组块2], [皮质醇\ 时间1], [皮质醇\ 时间2]), [实际应激\ （无偏！）])
}, length: 0.72cm)

// 两个圆之间的箭头（端点落在圆周上）
#let ccircle-arrow(c1x, c1y, r1, c2x, c2y, r2, stroke: 1.0pt + c-ink, scale: 0.5) = {
  let dx = c2x - c1x
  let dy = c2y - c1y
  let d = calc.sqrt(dx * dx + dy * dy)
  draw.line((c1x + dx / d * r1, c1y + dy / d * r1), (c2x - dx / d * r2, c2y - dy / d * r2), stroke: stroke, mark: (end: "stealth", scale: scale))
}

// 第 21 章 图 3：传统序列设计示意图（网格 + 图例）
#let fig-ch21-3() = canvas({
  let x0 = 1.35
  let cw = 0.95
  let rh = 0.58
  let top = 0.0
  let yy(i) = top - 0.32 - i * rh
  // 表头
  ctext(x0 - 0.15, 0.62, [队列\ （出生年）], size: 6.0pt)
  ctext(x0 + 7.5 * cw, 0.62, [测量时间（年）], size: 7.0pt)
  for j in range(15) {
    ctext(x0 + (j + 0.5) * cw, 0.02, str(1996 + j), size: 5.2pt)
  }
  draw.line((x0, -0.25), (x0 + 15 * cw, -0.25), stroke: 0.8pt + c-ink)
  for i in range(16) {
    let coh = 1980 + i
    ctext(x0 - 0.12, yy(i + 0.5), str(coh), size: 5.3pt, anchor: "east")
    for j in range(15) {
      ctext(x0 + (j + 0.5) * cw, yy(i + 0.5), str(1996 + j - coh), size: 4.5pt, fill: luma(85))
    }
  }
  for i in range(17) {
    draw.line((x0, yy(i)), (x0 + 15 * cw, yy(i)), stroke: if i == 0 or i == 16 { 0.6pt + luma(140) } else { 0.2pt + luma(210) })
  }
  for j in range(16) {
    draw.line((x0 + j * cw, yy(0)), (x0 + j * cw, yy(16)), stroke: if j == 0 or j == 15 { 0.6pt + luma(140) } else { 0.2pt + luma(210) })
  }
  // 时间序列设计：1986–1995 队列 × 1996–1998 测量年
  draw.line((x0, yy(6)), (x0 + 3 * cw, yy(6)), (x0 + 3 * cw, yy(16)), (x0, yy(16)), (x0, yy(6)), stroke: 1.4pt + rgb("#2e6f8e"))
  // 队列序列设计：1980–1985 队列，沿对角线追踪
  let dpts = ((x0, yy(0)), (x0 + 9 * cw, yy(5)), (x0 + 9 * cw, yy(6)), (x0, yy(1)), (x0, yy(0)))
  draw.line(..dpts, stroke: 1.4pt + rgb("#b06b2c"))
  // 交叉序列设计：1986–1995 队列 × 2001–2010 测量年
  draw.rect((x0 + 5 * cw, yy(16)), (x0 + 15 * cw, yy(6)), stroke: 1.4pt + rgb("#1b7a3e"))
  // 图例
  let ly = yy(16) - 0.55
  draw.line((x0, ly), (x0 + 0.75, ly), stroke: 1.4pt + rgb("#2e6f8e"))
  ctext(x0 + 0.92, ly, [时间序列设计（重复横断面，部分个体纵向追踪）], size: 6.2pt, anchor: "west")
  draw.line((x0 + 7.4, ly), (x0 + 8.15, ly), stroke: 1.4pt + rgb("#b06b2c"))
  ctext(x0 + 8.32, ly, [队列序列设计（各队列自特定年龄起纵向追踪）], size: 6.2pt, anchor: "west")
  let ly2 = ly - 0.52
  draw.line((x0, ly2), (x0 + 0.75, ly2), stroke: 1.4pt + rgb("#1b7a3e"))
  ctext(x0 + 0.92, ly2, [交叉序列设计（横断面样本的整体纵向追踪）], size: 6.2pt, anchor: "west")
  ctext(x0, ly2 - 0.62, [网格数字为受试者年龄（岁）；每行代表一个出生队列，每列代表一次横断面测查。], size: 6.4pt, anchor: "west")
}, length: 0.84cm)

// 第 21 章 图 4：检验中介的半纵向设计
#let fig-ch21-4() = canvas({
  let r = 1.30
  let lx = 2.65
  let rx = 10.15
  ccircle(lx, 9.0, r, [预测变量\ T1（1）], size: 7.6pt)
  ccircle(lx, 5.5, r, [中介变量\ T1（2）], size: 7.6pt)
  ccircle(lx, 2.0, r, [结果变量\ T1（3）], size: 7.6pt)
  ccircle(rx, 5.5, r, [中介变量\ T2（4）], size: 7.6pt)
  ccircle(rx, 2.0, r, [结果变量\ T2（5）], size: 7.6pt)
  // 残差自环
  cloop(lx - 0.95, 9.55, 0.30, label: [$psi_(1,1)$], lx: -0.78, ly: 0.64, size: 6.8pt)
  cloop(lx - 0.95, 6.05, 0.30, label: [$psi_(2,2)$], lx: -0.78, ly: 0.64, size: 6.8pt)
  cloop(lx - 0.95, 2.55, 0.30, label: [$psi_(3,3)$], lx: -0.78, ly: 0.64, size: 6.8pt)
  cloop(rx + 0.95, 5.55, 0.30, label: [$psi_(4,4)$], lx: 0.80, ly: 0.64, size: 6.8pt)
  cloop(rx + 0.95, 2.05, 0.30, label: [$psi_(5,5)$], lx: 0.80, ly: -0.60, size: 6.8pt)
  // 结构路径（a、b 及自回归路径）
  ccircle-arrow(lx, 9.0, r, rx, 5.5, r, stroke: 1.25pt + c-ink)
  ctext(6.05, 8.05, [$beta_(4,1) = a$], size: 8.0pt)
  ccircle-arrow(lx, 5.5, r, rx, 5.5, r, stroke: 1.25pt + c-ink)
  ctext(6.40, 6.02, [$beta_(4,2)$], size: 8.0pt)
  ccircle-arrow(lx, 5.5, r, rx, 2.0, r, stroke: 1.25pt + c-ink)
  ctext(6.05, 4.45, [$beta_(5,2) = b$], size: 8.0pt)
  ccircle-arrow(lx, 2.0, r, rx, 2.0, r, stroke: 1.25pt + c-ink)
  ctext(6.40, 2.52, [$beta_(5,3)$], size: 8.0pt)
  // 残差相关曲线（左移，避免与自环标注相撞）
  ccurve((lx - r - 0.05, 9.0), (lx - r - 1.65, 5.7), (lx - r - 0.05, 5.5), double: true)
  ctext(lx - r - 1.62, 7.75, [$psi_(2,1)$], size: 7.2pt)
  ccurve((lx - r - 0.25, 9.15), (lx - r - 2.30, 5.6), (lx - r - 0.25, 2.0), double: true)
  ctext(lx - r - 2.10, 4.55, [$psi_(3,1)$], size: 7.2pt)
  ccurve((lx - r - 0.05, 5.5), (lx - r - 1.65, 3.7), (lx - r - 0.05, 2.0), double: true)
  ctext(lx - r - 1.62, 3.35, [$psi_(3,2)$], size: 7.2pt)
  ccurve((rx + r + 0.05, 5.5), (rx + r + 1.15, 3.7), (rx + r + 0.05, 2.0), double: true)
  ctext(rx + r + 0.95, 3.35, [$psi_(5,4)$], size: 7.2pt)
}, length: 0.84cm)

// ============================================================
// 第 21 章 图 1：同一构念不同测量跨时间可比性的两个 SEM 模型
// ============================================================
#let fig-ch21-1() = canvas({
  let xs = (0.95, 2.50, 4.05, 6.85, 8.40, 9.95, 11.70, 13.25, 14.80, 17.70, 19.25, 20.80)
  let obs = ([A₁], [A₂], [A₃], [A₁], [A₂], [A₃], [B₁], [B₂], [B₃], [B₁], [B₂], [B₃])
  let lam = ([$lambda_(1,1)^a$], [$lambda_(2,1)^b$], [$lambda_(3,1)^c$], [$lambda_(4,2)^a$], [$lambda_(5,2)^b$], [$lambda_(6,2)^c$], [$lambda_(7,2)^d$], [$lambda_(8,2)^e$], [$lambda_(9,2)^f$], [$lambda_(10,3)^d$], [$lambda_(11,3)^e$], [$lambda_(12,3)^f$])
  let tau = ([$tau_1^g$], [$tau_2^h$], [$tau_3^i$], [$tau_4^g$], [$tau_5^h$], [$tau_6^i$], [$tau_7^j$], [$tau_8^k$], [$tau_9^j$], [$tau_10^j$], [$tau_11^k$], [$tau_12^l$])
  let th = ([$theta_(1,1)$], [$theta_(2,2)$], [$theta_(3,3)$], [$theta_(4,4)$], [$theta_(5,5)$], [$theta_(6,6)$], [$theta_(7,7)$], [$theta_(8,8)$], [$theta_(9,9)$], [$theta_(10,10)$], [$theta_(11,11)$], [$theta_(12,12)$])
  let bw = 1.02
  let bh = 0.80
  let wtag(x, y, body, size: 6.4pt, w: 0.92, h: 0.38) = {
    draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), fill: white, stroke: none)
    draw.content((x, y), text(size: size, fill: c-ink, body), anchor: "center")
  }

  let panel(ty, cy, by, title) = {
    let ybase = by - bh / 2 - 0.95
    ctext(0.10, ty, title, size: 7.4pt, anchor: "west")
    // 潜变量
    ccircle(2.50, cy, 1.30, [测量 A\ 时间 1], size: 7.0pt)
    ccircle(10.40, cy, 1.36, [测量 A 和 B\ 时间 2], size: 7.0pt)
    ccircle(19.25, cy, 1.30, [测量 B\ 时间 3], size: 7.0pt)
    // 潜变量残差自环与均值
    cloop(1.30, cy + 0.72, 0.30, label: [$psi_(1,1)$], lx: -0.68, ly: 0.46, size: 7.6pt)
    cloop(9.12, cy + 0.82, 0.30, label: [$psi_(2,2)$], lx: -0.68, ly: 0.46, size: 7.6pt)
    cloop(18.08, cy + 0.72, 0.30, label: [$psi_(3,3)$], lx: -0.68, ly: 0.46, size: 7.6pt)
    draw.line((3.42, cy + 0.98), (3.24, cy + 0.80), stroke: 0.7pt + c-ink, mark: (end: "stealth", scale: 0.32))
    ctext(3.68, cy + 1.02, [$alpha_1$], size: 8.0pt)
    draw.line((11.44, cy + 1.08), (11.24, cy + 0.90), stroke: 0.7pt + c-ink, mark: (end: "stealth", scale: 0.32))
    ctext(11.72, cy + 1.12, [$alpha_2$], size: 8.0pt)
    draw.line((20.20, cy + 0.98), (20.02, cy + 0.80), stroke: 0.7pt + c-ink, mark: (end: "stealth", scale: 0.32))
    ctext(20.46, cy + 1.02, [$alpha_3$], size: 8.0pt)

    for i in range(12) {
      let x = xs.at(i)
      cbox(x, by, bw, bh, obs.at(i), size: 7.3pt)
      let (cx, cyc, rr) = if i < 3 { (2.50, cy, 1.30) } else if i < 9 { (10.40, cy, 1.36) } else { (19.25, cy, 1.30) }
      carrow-from-circle(cx, cyc, rr, x, by + bh / 2, stroke: 0.85pt + c-ink)
      // 载荷标注：沿箭头中段（白底遮断箭线）
      let tx = x
      let ty = by + bh / 2
      let f = if i >= 3 and i < 9 { if calc.rem(i, 2) == 0 { 0.53 } else { 0.64 } } else { 0.58 }
      let mx = cx + f * (tx - cx)
      let my = cyc + f * (ty - cyc)
      wtag(mx, my, lam.at(i), size: 8.2pt, w: 0.98)
      // 残差 θ 自环及标注（位于框的左下角下方）
      let lpx = x - bw / 2 - 0.27
      cloop(lpx, by, 0.24, label: none)
      wtag(lpx, by - 0.52, th.at(i), size: 7.2pt, w: 0.80, h: 0.38)
      // 截距 τ 箭头与标注
      draw.line((x, ybase), (x, by - bh / 2 - 0.02), stroke: 0.62pt + c-ink, mark: (end: "stealth", scale: 0.28))
      wtag(x + 0.31, ybase + 0.42, tau.at(i), size: 7.4pt, w: 0.74, h: 0.38)
    }
    // 基线（常数 1）
    draw.line((0.55, ybase), (21.05, ybase), stroke: 0.85pt + c-ink)
    draw.line((21.05, ybase), (21.28, ybase - 0.27), (20.84, ybase - 0.27), (21.05, ybase), stroke: 0.85pt + c-ink)
    ctext(21.50, ybase - 0.12, [1], size: 5.6pt)
    // 跨时间对应残差相关
    let pairs = ((0, 3), (1, 4), (2, 5), (6, 9), (7, 10), (8, 11))
    for (a, b) in pairs {
      let x0 = xs.at(a) - bw / 2 - 0.27
      let x1 = xs.at(b) - bw / 2 - 0.27
      ccurve((x0, by - 0.16), ((x0 + x1) / 2, by - 0.92), (x1, by - 0.16), double: true)
    }
  }

  panel(25.05, 22.55, 15.55, [A) 建立同一构念不同测量随时间可比性：无偏倚])
  panel(12.05, 9.55, 2.55, [B) 建立同一构念不同测量随时间可比性：偏倚校正])

  // 面板 B：测量 A 的偏倚程度潜变量（影响 T1 与 T2 的所有 A 指标）
  let bx = 5.70
  let bcy = -2.35
  ccircle(bx, bcy, 1.38, [测量 A 的\ 偏倚程度], size: 7.0pt)
  cloop(bx - 1.05, bcy - 0.78, 0.28, label: [$psi_(4,4)$], lx: -0.70, ly: -0.32, size: 7.6pt)
  let blam = ([$lambda_(1,4)^m$], [$lambda_(2,4)^n$], [$lambda_(3,4)^o$], [$lambda_(4,4)^m$], [$lambda_(5,4)^n$], [$lambda_(6,4)^o$])
  for i in range(6) {
    let tx = xs.at(i)
    let offset = if calc.rem(i, 2) == 0 { 0.26 } else { -0.26 }
    carrow-from-circle(bx, bcy, 1.38, tx + offset, 2.55 - bh / 2 - 0.02, stroke: 0.70pt + c-ink, scale: 0.30)
    let f = if calc.rem(i, 2) == 0 { 0.48 } else { 0.62 }
    let mx = bx + f * (tx + offset - bx)
    let my = bcy + f * (2.55 - bh / 2 - bcy)
    wtag(mx, my, blam.at(i), size: 7.8pt, w: 0.94, h: 0.38)
  }
}, length: 0.68cm)
