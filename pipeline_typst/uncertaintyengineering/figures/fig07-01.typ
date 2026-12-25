// =====================================================================
// 图 7.1 —— 产品全生命周期的锥形层级模型:
// (E) 采购 → (B) production → (C) usage → (D) reuse → (E) sourcing
// 沿时间轴推进；每个锥体由外向内为 材料/部件/模块/系统/… 层级；
// 右下角为 (F)(A)(G) 支撑框（利益相关者管理、产品设计、FAIR 数据管理）。
// 原图：figures/fig07-01.png（971×755）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 971
#let H = 755
#let wcm = 16.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 1.05 * 1cm + 0.58 * 1cm, height: H * u * 1cm + 1.05 * 1cm + 0.58 * 1cm, margin: 0.81cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]),
  anchor: anchor, padding: 0pt,
)
// 8 级灰度（外→内）
#let lays = (
  (rgb("#eeeeee"), 1.0, false),
  (rgb("#e2e2e2"), 0.90, true),
  (rgb("#d2d2d2"), 0.80, false),
  (rgb("#bcbcbc"), 0.69, false),
  (rgb("#a2a2a2"), 0.57, false),
  (rgb("#848484"), 0.45, false),
  (rgb("#626262"), 0.33, false),
  (rgb("#3c3c3c"), 0.22, false),
  (rgb("#1e1e1e"), 0.11, false),
)
// 绘制一个锥体（多层同心椭圆）
#let cone(cx, cy, rx, ry, n: 9) = {
  for i in range(n) {
    let (col, sc, dashed) = lays.at(i)
    let r1 = rx * sc
    let r2 = ry * sc
    let stroke = if dashed {
      (paint: rgb("#8a8a8a"), thickness: 0.8pt, dash: (5pt, 4pt))
    } else if i == n - 1 {
      st(1pt, rgb("#1e1e1e"))
    } else {
      st(0.7pt, rgb("#707070"))
    }
    draw.circle(
      P(cx, cy - ry * (1 - sc) * 0.18),
      radius: r2 * u,
      fill: col,
      stroke: stroke,
    )
    // 用椭圆纵横比修正：CeTZ circle 无法设椭圆，用 scale 变换
  }
}
// 椭圆辅助：以 cetz 的 draw.circle + 缩放变换构造椭圆
#let ell(cx, cy, rx, ry, fill: none, stroke: none) = {
  draw.circle(P(cx, cy), radius: 1 * u, fill: fill, stroke: stroke)
}
// 使用 transform 画椭圆
#let ellipse(cx, cy, rx, ry, fill: none, stroke: none) = {
  draw.group(
    {
      draw.circle((0, 0), radius: 1, fill: fill, stroke: stroke)
    },
    transform: (translate: P(cx, cy), scale-x: rx * u, scale-y: ry * u),
  )
}
#let cone2(cx, cy, rx, ry, n: 9) = {
  for i in range(n) {
    let (col, sc, dashed) = lays.at(i)
    let r1 = rx * sc
    let r2 = ry * sc
    let stroke = if dashed {
      (paint: rgb("#8a8a8a"), thickness: 0.8pt, dash: (5pt, 4pt))
    } else if i == n - 1 {
      st(1pt, rgb("#1a1a1a"))
    } else {
      st(0.7pt, rgb("#6e6e6e"))
    }
    ellipse(cx, cy, r1, r2, fill: col, stroke: stroke)
  }
}
// 剪刀图标
#let scissors(cx, cy, s: 1.0, rot: -20deg) = {
  let dx = 11 * s
  let dy = 2 * s
  draw.line(P(cx - dx * calc.cos(rot) + dy * calc.sin(rot), cy - dx * calc.sin(rot) - dy * calc.cos(rot)),
    P(cx + dx * calc.cos(rot) - dy * calc.sin(rot), cy + dx * calc.sin(rot) + dy * calc.cos(rot)),
    stroke: st(1.1pt, rgb("#444444")))
  draw.line(P(cx - dx * calc.cos(rot) - dy * calc.sin(rot), cy - dx * calc.sin(rot) + dy * calc.cos(rot)),
    P(cx + dx * calc.cos(rot) + dy * calc.sin(rot), cy + dx * calc.sin(rot) - dy * calc.cos(rot)),
    stroke: st(1.1pt, rgb("#444444")))
  draw.circle(P(cx - dx * calc.cos(rot), cy - dx * calc.sin(rot)), radius: 3.4 * s * u, fill: white, stroke: st(1pt, rgb("#444444")))
  draw.circle(P(cx + dx * calc.cos(rot), cy + dx * calc.sin(rot)), radius: 3.4 * s * u, fill: white, stroke: st(1pt, rgb("#444444")))
}
#let leader(a, b, t: 1pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
#let dot(x, y, r: 5) = draw.circle(P(x, y), radius: r * u, fill: rgb("#1e1e1e"), stroke: st(0.8pt, rgb("#555555")))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================== 五个锥体（沿时间轴由大到小） ==================
  // (E) 采购（左下大锥）
  cone2(196, 572, 168, 150)
  // (B) production
  cone2(392, 345, 98, 115)
  // (C) usage
  cone2(630, 245, 82, 86)
  // (D) reuse
  cone2(744, 172, 60, 66)
  // (E) sourcing（最小）
  cone2(774, 156, 34, 42, n: 7)

  // ================== 时间轴箭头 ==================
  draw.line(P(262, 452), P(890, 152), stroke: st(1.6pt, rgb("#333333")),
    mark: (end: "stealth", fill: rgb("#333333"), scale: 0.7))
  txt(868, 188, [时间], size: 15pt)

  // ================== 沿时间轴的阶段标注 ==================
  txt(180, 358, [（B）生产], size: 14pt, rot: -27deg)
  txt(478, 152, [（C）使用], size: 14pt, rot: -40deg)
  txt(692, 60, [（D）再利用], size: 14pt, rot: -70deg)
  txt(866, 66, [（E）采购], size: 14pt, rot: -75deg)
  txt(66, 720, [(E) 采购], size: 14pt)

  // ================== 剪刀图标（采购锥内） ==================
  scissors(108, 434, s: 1.0, rot: -15deg)
  scissors(220, 450, s: 1.0, rot: -25deg)
  scissors(208, 492, s: 1.0, rot: 10deg)

  // ================== 层级节点与引线 ==================
  // 采购锥：信息物理系统、模块 / 部件 / 材料
  dot(222, 528, r: 4.5)
  dot(246, 546, r: 5)
  dot(176, 566, r: 9)
  leader((222, 528), (366, 552))
  leader((246, 546), (352, 638))
  leader((176, 566), (322, 700))
  txt(400, 556, [信息物理], size: 15pt, anchor: "center")
  txt(400, 586, [系统、], size: 15pt)
  txt(400, 616, [模块], size: 15pt)
  txt(472, 616, [(A, G)], size: 15pt)
  txt(424, 660, [部件], size: 15pt)
  txt(492, 660, [(A, G)], size: 15pt)
  txt(420, 704, [材料], size: 15pt)
  txt(486, 704, [(A, G)], size: 15pt)

  // production 锥：服务 / 技术经济系统 / 社会技术系统
  dot(330, 374, r: 5)
  dot(362, 398, r: 5)
  dot(410, 346, r: 5)
  leader((330, 374), (520, 478))
  leader((362, 398), (520, 438))
  leader((410, 346), (520, 390))
  txt(600, 500, [服务 (A, F, G)], size: 15pt)
  txt(650, 438, [技术经济], size: 15pt)
  txt(762, 438, [系统 (F, G)], size: 15pt)
  txt(676, 376, [社会技术系统], size: 15pt)
  txt(806, 376, [(F, G)], size: 15pt)

  // ================== 左上说明文字 ==================
  txt(196, 22, [基于记录的], size: 14pt)
  txt(196, 50, [经验，通过 (G) FAIR], size: 14pt)
  txt(196, 78, [数据管理反馈至后续], size: 14pt)
  txt(196, 106, [(类似) 阶段 B、C、D、E，以及], size: 14pt)
  txt(196, 134, [(A) 产品设计和], size: 14pt)
  txt(196, 162, [(F) 利益相关者管理], size: 14pt)

  // ================== 右下支撑框 ==================
  draw.line(P(602, 536), P(916, 536), P(916, 716), P(602, 716), close: true, stroke: st(1.2pt, rgb("#444444")))
  // 顶部向上空心箭头
  draw.line(P(856, 536), P(856, 516), P(882, 516), P(882, 508), P(896, 524), P(882, 540), P(882, 532), P(856, 532),
    close: false, stroke: st(1.4pt, rgb("#444444")))
  // 框内文字
  txt(662, 566, [(F) 利益相关者], size: 14pt)
  txt(734, 594, [管理], size: 14pt)
  txt(632, 638, [(A) 产品 设计], size: 14pt)
  txt(700, 678, [(G) FAIR 数据管理], size: 14pt)
  // 框左侧指向“部件”的回指箭头
  draw.line(P(602, 632), P(592, 640), P(602, 648), stroke: st(1.2pt, rgb("#444444")))
  draw.line(P(532, 640), P(596, 640), stroke: st(1.2pt, rgb("#444444")))
})
