// =====================================================================
// 图 5.9 —— 分类 / 决策 / 创建 三环与产品数据（圆柱）的关系
// 原图：figures/fig05-09.png（709×645）
// 说明：环外圈文字沿圆弧排布；虚线双箭头标注 目标保证、
//       objective analysis、decision preparation；定义→数据圆柱。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 709
#let H = 645
#let wcm = 13.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]),
  anchor: anchor, padding: 0pt,
)
// 沿圆弧排布文字（每个字符按角度旋转）
#let arc-text(cx, cy, r, text-str, start: 0deg, step: 0deg, size: 15pt, flip: false) = {
  let n = text-str.clusters().len()
  for (i, ch) in text-str.clusters().enumerate() {
    let a = start + i * step
    let px = cx + r * calc.cos(a)
    let py = cy + r * calc.sin(a)
    let rot = if flip { a - 90deg } else { a + 90deg }
    draw.content(P(px, py), text(size: size, rotate(rot, reflow: true)[#ch]), anchor: "center", padding: 0pt)
  }
}
// 圆环（外灰环 + 内白圆）
#let ring(cx, cy, r, label) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#dddddd"), stroke: (paint: rgb("#555555"), thickness: 1.2pt, dash: (8pt, 4pt)))
  draw.circle(P(cx, cy), radius: r * 0.68 * u, fill: white, stroke: st(1.2pt, rgb("#555555")))
  txt(cx, cy, label, size: 17pt)
}
// 双向虚线箭头
#let darr(a, b, t: 1.2pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
  stroke: (paint: black, thickness: t, dash: (5pt, 4pt)),
  mark: (start: "stealth", end: "stealth", fill: black, scale: 0.55),
)
// 数据圆柱（三层）
#let cyl(cx, cy, rx, ry, h) = {
  // 下两层（后弧、竖直边）
  draw.line(P(cx - rx, cy - h / 2), P(cx - rx, cy + h * 1.5), stroke: st(1.4pt, black))
  draw.line(P(cx + rx, cy - h / 2), P(cx + rx, cy + h * 1.5), stroke: st(1.4pt, black))
  draw.line(P(cx - rx, cy + h * 1.5), P(cx - rx, cy + h * 2.5), stroke: st(1.4pt, black))
  draw.line(P(cx + rx, cy + h * 1.5), P(cx + rx, cy + h * 2.5), stroke: st(1.4pt, black))
  // 底弧（下半椭圆）
  let bp = ()
  for i in range(0, 41) {
    let a = calc.pi * i / 40
    bp.push(P(cx + rx * calc.cos(a), cy + h * 2.5 + ry * calc.sin(a)))
  }
  draw.line(..bp, stroke: st(1.4pt, black))
  let bp2 = ()
  for i in range(0, 41) {
    let a = calc.pi * i / 40
    bp2.push(P(cx + rx * calc.cos(a), cy + h * 1.5 + ry * calc.sin(a)))
  }
  draw.line(..bp2, stroke: st(1.4pt, black))
  let bp3 = ()
  for i in range(0, 41) {
    let a = calc.pi * i / 40
    bp3.push(P(cx + rx * calc.cos(a), cy + h * 0.5 + ry * calc.sin(a)))
  }
  draw.line(..bp3, stroke: st(1.4pt, black))
  // 顶椭圆（完整椭圆）
  let tp = ()
  for i in range(0, 61) {
    let a = 2 * calc.pi * i / 60
    tp.push(P(cx + rx * calc.cos(a), cy + h / 2 + ry * calc.sin(a)))
  }
  draw.line(..tp, stroke: st(1.4pt, black))
  // 白色填充顶椭圆内部
  let tp3 = ()
  for i in range(0, 61) {
    let a = 2 * calc.pi * i / 60
    tp3.push(P(cx + rx * calc.cos(a), cy + h / 2 + ry * calc.sin(a)))
  }
  draw.line(..tp3, close: true, fill: white, stroke: st(1.4pt, black))
  txt(cx, cy + h * 1.05, [产品], size: 17pt, style: "italic")
  txt(cx, cy + h * 2.0, [数据], size: 17pt, style: "italic")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 三个环 ============
  ring(120, 135, 112, [分类])
  ring(585, 130, 110, [决策])
  ring(430, 520, 106, [创建])

  // 环外文字（沿圆弧）
  // 分类：stakeholder 在上弧（顺时针从左向右读）
  arc-text(120, 135, 92, "利益相关者", start: 198deg, step: 24deg, size: 14pt, flip: true)
  // 分类：产品定义在下弧（自左向右、字头朝外）
  arc-text(120, 135, 92, "产品定义", start: 150deg, step: -28deg, size: 14pt, flip: false)
  // 决策：利益相关者上弧
  arc-text(585, 130, 90, "利益相关者", start: 200deg, step: 24deg, size: 14pt, flip: true)
  // 决策：产品实现下弧
  arc-text(585, 130, 90, "产品实现", start: 150deg, step: -28deg, size: 14pt, flip: false)
  // 创建：设计单元下弧
  arc-text(430, 520, 88, "设计单元", start: 122deg, step: -21deg, size: 14pt, flip: false)

  // ============ 中央圆柱 ============
  cyl(395, 225, 60, 20, 52)
  txt(395, 195, [评估], size: 18pt)

  // ============ 箭头与标注 ============
  // 目标保证：分类 ↔ 决策
  darr((250, 122), (470, 122))
  txt(360, 62, [目标], size: 16pt)
  txt(360, 88, [保证], size: 16pt)

  // 评估 ↔ 分类（实线箭头）
  draw.line(P(350, 225), P(200, 175), stroke: st(1.4pt, black), mark: (end: "stealth", fill: black, scale: 0.55))
  // 评估 ↔ 决策（实线箭头）
  draw.line(P(450, 220), P(520, 168), stroke: st(1.4pt, black), mark: (end: "stealth", fill: black, scale: 0.55))

  // 分类 ↔ 创建（虚线，文字 objective analysis）
  darr((186, 222), (300, 455))
  txt(212, 322, [客观分析], size: 16pt, style: "italic", rot: 60deg)

  // 决策 ↔ 创建（虚线，文字 decision preparation）
  darr((510, 218), (420, 420))
  txt(478, 362, [决策], size: 16pt, style: "italic", rot: 64deg)
  txt(524, 350, [准备], size: 16pt, style: "italic", rot: 64deg)

  // 创建 → 圆柱（定义）
  draw.line(P(370, 430), P(370, 340), stroke: st(1.4pt, black), mark: (end: "stealth", fill: black, scale: 0.55))
  txt(408, 360, [定义], size: 17pt)
})
