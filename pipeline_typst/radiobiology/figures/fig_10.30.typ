// =====================================================================
// 图 10.30 —— 上下两幅拼版：
// 上：NASA 空间辐射研究体系（Exploration Missions、Animal & Cell Models、
//     NSRL Facility Parameters 三个圆被灰色区域囊括，连到 NASA GCR
//     Simulation 椭圆）；
// 下：粒子加速装置结构示意（与图 10.31 同一幅图）：离子源、栅极、
//     离子枪、聚束器、加速段、RF 馈入、带电粒子团与底部区间括号。
// 原图：fig_10.30.png（933×937 px）
// 纯 CeTZ：彩色圆/椭圆（渐变的近似为纯色）、灰色连接区、装置示意图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 937
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let ptxt = rgb("#7a2a7a")
#let pfill = rgb("#8a3a8a")
#let lblue = rgb("#a8d8f4")
#let navy = rgb("#1a4a7a")
#let ink = rgb("#1a1a1a")

// ---------- 通用图形辅助 ----------
#let ell(cx, cy, rx, ry, fill: none, stroke: none, th: 1pt) = {
  let pts = ()
  for i in range(44) {
    let a = i / 44 * 2 * calc.pi
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
}
#let fpg(..pts, fill: none, stroke: none, th: 1pt) = draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let L(x1, y1, x2, y2, fill: ink, th: 1.4pt, dash: none) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th, dash: dash))
#let arr(x1, y1, x2, y2, fill: ink, th: 1.4pt, s: 9) = {
  L(x1, y1, x2, y2, fill: fill, th: th)
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  L(x2, y2, x2 - ux * s - uy * s * 0.6, y2 - uy * s + ux * s * 0.6, fill: fill, th: th)
  L(x2, y2, x2 - ux * s + uy * s * 0.6, y2 - uy * s - ux * s * 0.6, fill: fill, th: th)
}
#let rfarrow(x, y1, y2) = {
  L(x, y1, x, y2, fill: ink, th: 4pt)
  draw.line(P(x - 9, y2 - 14), P(x, y2), P(x + 9, y2 - 14), fill: ink, stroke: (paint: ink, thickness: 3pt))
}
#let bunch(x, y) = ell(x, y, 12, 6, fill: pfill)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =====================================================
  // 上部：NASA 空间辐射研究体系
  // =====================================================
  // 灰色囊括区域（覆盖左侧三个圆，并向右伸出颈部连接蓝色椭圆）
  fpg(P(0, 0), P(420, 0), P(450, 15), P(462, 60), P(455, 110), P(440, 145),
      P(520, 160), P(575, 185), P(585, 215), P(575, 260), P(540, 300),
      P(462, 335), P(430, 380), P(400, 420), P(340, 448), P(150, 462),
      P(30, 465), P(0, 450), fill: rgb("#d4d4d4"), stroke: none)
  // 三个彩色圆（先画）
  ell(150, 150, 132, 132, fill: rgb("#6db84a"))
  ell(180, 318, 130, 130, fill: rgb("#f2e63a"))
  ell(348, 266, 124, 124, fill: rgb("#f2c21c"))
  // 右侧蓝色椭圆
  ell(741, 240, 187, 98, fill: rgb("#45b9da"))

  // --- 绿色圆文字 ---
  T(152, 68, [探索], size: 9.8pt, weight: "bold")
  T(152, 95, [任务], size: 9.8pt, weight: "bold")
  T(78, 128, [• 环境], size: 8pt, anchor: "west")
  T(100, 154, [参考辐射场], size: 8pt, anchor: "west")
  T(78, 182, [• 任务暴露], size: 8pt, anchor: "west")
  T(100, 208, [已明确], size: 8pt, anchor: "west")
  // --- 黄色圆文字 ---
  T(185, 283, [动物与细胞], size: 9.8pt, weight: "bold")
  T(185, 309, [模型], size: 9.8pt, weight: "bold")
  T(88, 342, [• 饲养与护理], size: 8pt, anchor: "west")
  T(88, 368, [• 向人体的], size: 8pt, anchor: "west")
  T(105, 394, [转化], size: 8pt, anchor: "west")
  // --- 橙色圆文字 ---
  T(348, 155, [NSRL 设施], size: 9.8pt, weight: "bold")
  T(348, 181, [参数], size: 9.8pt, weight: "bold")
  T(272, 211, [• 高能及], size: 8pt, anchor: "west")
  T(292, 237, [控制系统升级], size: 8pt, anchor: "west")
  T(272, 263, [• 剂量学], size: 8pt, anchor: "west")
  T(272, 290, [• 可靠性与], size: 8pt, anchor: "west")
  T(292, 316, [重复性], size: 8pt, anchor: "west")
  // --- 蓝色椭圆文字 ---
  T(741, 181, [NASA GCR], size: 9.8pt, weight: "bold")
  T(741, 208, [模拟], size: 9.8pt, weight: "bold")
  T(643, 247, [• 对抗措施测试], size: 8pt, anchor: "west")
  T(643, 273, [• 风险模型验证], size: 8pt, anchor: "west")

  // =====================================================
  // 下部：加速装置示意（整体下移 496 px）
  // =====================================================
  draw.group({
    draw.translate((0, -496 * u))
    // 离子枪圆筒
    draw.rect(P(88, 230), P(238, 278), fill: lblue, stroke: (paint: navy, thickness: 1.4pt), radius: 6 * u)
    ell(90, 254, 10, 24, fill: rgb("#3a5a7a"))
    ell(90, 254, 7, 21, fill: ink)
    // 栅极网格
    ell(125, 254, 14, 21, fill: rgb("#f0f0f0"), stroke: ink, th: 1.4pt)
    for i in range(-2, 3) {
      L(111 + (i + 2) * 5, 238, 125 + (i + 2) * 4, 270, fill: rgb("#8a8a8a"), th: 0.7pt)
    }
    bunch(160, 252)
    ell(200, 254, 13, 23, fill: none, stroke: ink, th: 3.2pt)
    L(196, 283, 214, 283, fill: navy, th: 1.4pt)
    L(201, 288, 209, 288, fill: navy, th: 1.4pt)
    // 束流管 1
    draw.rect(P(236, 246), P(300, 262), fill: lblue, stroke: (paint: navy, thickness: 1.2pt))
    bunch(262, 254)
    // 聚束器
    draw.rect(P(300, 230), P(365, 278), fill: lblue, stroke: (paint: navy, thickness: 1.4pt), radius: 5 * u)
    draw.rect(P(322, 140), P(338, 230), fill: lblue, stroke: (paint: navy, thickness: 1.4pt))
    rfarrow(330, 88, 132)
    T(370, 78, [RF], size: 11pt, fill: ptxt, style: "italic")
    // 束流管 2
    draw.rect(P(365, 246), P(445, 262), fill: lblue, stroke: (paint: navy, thickness: 1.2pt))
    bunch(388, 254)
    bunch(422, 254)
    // 加速段
    draw.rect(P(445, 224), P(870, 280), fill: lblue, stroke: (paint: navy, thickness: 1.4pt), radius: 5 * u)
    draw.rect(P(645, 140), P(661, 224), fill: lblue, stroke: (paint: navy, thickness: 1.4pt))
    rfarrow(653, 88, 132)
    T(690, 78, [RF], size: 11pt, fill: ptxt, style: "italic")
    for x in (470, 520, 594, 660, 745, 825, 905) {
      bunch(x, 254)
    }
    // 虚线分界与底部括号
    L(415, 286, 415, 412, fill: rgb("#6a6a6a"), th: 1.2pt, dash: (array: (4pt, 4pt), phase: 0pt))
    L(88, 410, 855, 410, fill: ink, th: 1.4pt)
    arr(150, 410, 88, 410, fill: ink, th: 1.4pt)
    arr(790, 410, 855, 410, fill: ink, th: 1.4pt)
    L(88, 392, 88, 418, fill: ink, th: 1.4pt)
    L(415, 392, 415, 418, fill: ink, th: 1.4pt)
    L(855, 392, 855, 418, fill: ink, th: 1.4pt)
    // 文字标注
    T(30, 200, [源], size: 9.5pt, fill: ptxt, anchor: "west")
    arr(45, 210, 78, 243, fill: ink, th: 1.2pt, s: 8)
    T(125, 158, [栅极], size: 9.5pt, fill: ptxt)
    T(125, 184, [（门）], size: 9.5pt, fill: ptxt)
    arr(125, 196, 125, 228, fill: ink, th: 1.2pt, s: 8)
    T(240, 30, [带电], size: 10.5pt, fill: ptxt, style: "italic", weight: "bold")
    T(245, 56, [粒子团], size: 10.5pt, fill: ptxt, style: "italic", weight: "bold")
    arr(255, 82, 255, 235, fill: ink, th: 1.2pt, s: 8)
    T(155, 322, [离子枪], size: 11pt, fill: ptxt, weight: "bold")
    T(305, 322, [聚束器], size: 11pt, fill: ptxt, weight: "bold")
    T(255, 382, [注入器], size: 14pt, fill: ptxt, weight: "bold")
    T(640, 382, [加速段], size: 14pt, fill: ptxt, weight: "bold")
  })
})
