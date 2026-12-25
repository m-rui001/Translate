// =====================================================================
// 图 1.6 —— 长链烯烃的氢甲酰化 / 酯化水解 / 还原胺化 / 氨甲基化反应路线图
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_1_6.png（930×648 px）
//
// 绘制约定：
//   * 左侧“长链烯烃”方框内的三条烯烃骨架式一律改用 typed-smiles
//     （SMILES → 规范骨架式，Rust/WASM 排版 + CeTZ 绘制）生成，不再手绘碳链/双键；
//     其余文字、方框、箭头均由 CeTZ 按原图像素坐标摆放（左上为原点、y 向下），
//     经 P(x, y) 换算为画布坐标（单位 cm、y 向上）；
//   * 左侧方框内三条烯烃（自上而下）：
//       1) {R}CCCCC=C  （末端烯烃 R–(CH2)4–CH=CH2）
//       2) {R}CCC=CCC  （内烯烃 R–CH2–CH2–CH=CH–CH2–CH3）
//       3) {R}CCC=CC{X}（末端带 X 基团 R–CH2–CH2–CH=CH–CH2–X）
//     书写时反向为 C=CCCCC{R} / CCC=CCC{R} / {X}CC=CCC{R} 并加 mirror: "horizontal"，
//     使 R 在左、双键内侧平行线朝上，与原图朝向一致；
//   * 右侧为反应流程树；
//   * 箭头采用原图的开口“>”形箭头（两条斜线），非实心三角。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布尺寸按原图比例 930 : 648，宽 18 cm
#let u = 18 / 930
#set page(width: 18cm, height: 648 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 样式常量
// ---------------------------------------------------------------------
#let c-ink = rgb("#231F20") // 文字与线条的深灰黑色
#let c-box = rgb("#808285") // 圆角方框的灰色边框
#let stroke-main = stroke(paint: c-ink, thickness: 1.1pt)

// 普通文字（流程标签）
#let T(body) = text(fill: c-ink, body)
// 小号化合物名称
#let Ts(body) = text(fill: c-ink, size: 11pt, body)

// ---------------------------------------------------------------------
// 基础图元
// ---------------------------------------------------------------------

// 水平箭头：自 x0 到 x1（自动在右端画开口“>”形箭头）
#let arrow-h(y, x0, x1) = {
  let d = if x1 >= x0 { 1 } else { -1 }
  draw.line(P(x0, y), P(x1 - d * 2, y), stroke: stroke-main)
  // 开口箭头：尖端在 (x1, y)，两翼向左张开
  draw.line(P(x1, y), P(x1 - d * 14, y - 8), stroke: stroke-main)
  draw.line(P(x1, y), P(x1 - d * 14, y + 8), stroke: stroke-main)
}

// 烯烃分子均改用 typed-smiles 的 SMILES 骨架式绘制（见下方 smiles-cetz 调用）。
// 说明：typed-smiles 在 CeTZ 画布内以 1 个键长 = 1 cm 绘制骨架，
// 原图键长约 23 px（≈0.45 cm），故用 draw.scale(0.44) 缩放几何图形；
// 原子标签（R、X）的字号单独设为 12pt，与原图粗体 R/X 大小接近。

// =====================================================================
// 开始绘制
// =====================================================================
#context canvas({
  // 白色底板：铺满整页，固定画布边界避免坐标漂移
  draw.rect(P(0, 0), P(930, 648), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 一、左侧“长链烯烃”圆角方框
  // -------------------------------------------------------------------
  draw.rect(
    P(12, 197),
    P(227, 400),
    radius: 8 * u,
    fill: white,
    stroke: stroke(paint: c-box, thickness: 1.5pt),
  )
  // 标题分隔横线（y = 253）
  draw.line(P(12, 253), P(227, 253), stroke: stroke(paint: c-box, thickness: 1.2pt))
  draw.content(P(22, 234), anchor: "west", T[长链烯烃])

  // 三条烯烃骨架式（R 为长链烷基；双键位置逐行不同）
  // 全部由 typed-smiles 按 SMILES 生成规范锯齿骨架，R、X 为自定义原子标签。
  // 造型说明：SMILES 自右向左书写并加 mirror: "horizontal"，使 R 回到左端、
  //   双键内侧平行线位于主链上方（与原图一致）；draw.scale(0.47) 把键长缩到
  //   原图的约 23 px（1 cm × 0.47 ≈ 0.47 cm ≈ 24 px），bond-stroke 1.1pt 与图中线条同粗。
  //
  // 第一行：末端烯烃 R–CH2–CH2–CH2–CH2–CH=CH2
  //   等价 SMILES 写法 C=CCCCC{R}（展开即 R–C5 直链末端 C=C）
  draw.scale(0.47, origin: P(117, 286))
  smiles-cetz("C=CCCCC{R}", origin: P(117, 286), color: false, font: "Arial",
    font-size: 12.5pt, bond-stroke: 1.1pt, mirror: "horizontal")
  draw.set-transform(none)
  // 第二行：内烯烃 R–CH2–CH2–CH=CH–CH2–CH3（反式双键位于链中段）
  //   等价 SMILES 写法 CCC=CCC{R}：双键位于第 3、4 个碳之间
  draw.scale(0.47, origin: P(117, 321))
  smiles-cetz("CCC=CCC{R}", origin: P(117, 321), color: false, font: "Arial",
    font-size: 12.5pt, bond-stroke: 1.1pt, mirror: "horizontal")
  draw.set-transform(none)
  // 第三行：末端带 X 基团的烯烃 R–CH2–CH2–CH=CH–CH2–X
  //   等价 SMILES 写法 {X}CC=CCC{R}：R–C5 链，双键在 C3=C4，末端为 X 标签
  draw.scale(0.47, origin: P(121, 358))
  smiles-cetz("{X}CC=CCC{R}", origin: P(121, 358), color: false, font: "Arial",
    font-size: 12.5pt, bond-stroke: 1.1pt, mirror: "horizontal")
  draw.set-transform(none)

  // 方框右缘到主干竖线的连接横线（y = 296）
  draw.line(P(227, 296), P(251.5, 296), stroke: stroke-main)

  // -------------------------------------------------------------------
  // 二、流程主干（竖线 x = 251.5，自 y = 74 到 y = 501）
  // -------------------------------------------------------------------
  draw.line(P(251.5, 74), P(251.5, 501), stroke: stroke-main)

  // -------------------------------------------------------------------
  // 三、第一分支：氢甲酰化反应（y = 74）
  // -------------------------------------------------------------------
  draw.line(P(251.5, 74), P(520.5, 74), stroke: stroke-main)
  // 原图“氢甲酰化反应”中心 x≈358（原稿 330 偏左 28 px）
  draw.content(P(358, 59), anchor: "center", T[氢甲酰化反应])
  // 右侧分叉竖线 x = 520.5，y = 39 ~ 106
  draw.line(P(520.5, 39), P(520.5, 106), stroke: stroke-main)
  // 上支：1-十二烯 → 十三醛（“十三醛”在原图与箭头同一高度，左端 x≈763）
  arrow-h(39, 520.5, 756)
  draw.content(P(620, 26), anchor: "center", T[1-十二烯])
  draw.content(P(763, 42), anchor: "west", T[十三醛])
  // 下支：不饱和油脂化学品 → 双功能油脂化学品（原图右列文字左端 x≈767）
  arrow-h(106, 520.5, 750)
  draw.content(P(627, 94), anchor: "center", T[不饱和油脂化学品])
  draw.content(P(767, 96), anchor: "west", T[双功能])
  draw.content(P(767, 122), anchor: "west", T[油脂化学品])

  // -------------------------------------------------------------------
  // 四、第二分支：酯化水解（y = 190）
  // -------------------------------------------------------------------
  draw.line(P(251.5, 190), P(526, 190), stroke: stroke-main)
  // 原图“酯化水解”中心 x≈332
  draw.content(P(332, 173), anchor: "center", T[酯化水解])
  // 右侧分叉竖线 x = 525.5，y = 155 ~ 222
  draw.line(P(525.5, 155), P(525.5, 222), stroke: stroke-main)
  // 上支：1-十二烯 → 酯（“酯”与箭头同高：原图 y≈159，左端 x≈745）
  arrow-h(155, 525.5, 742)
  draw.content(P(620, 142), anchor: "center", T[1-十二烯])
  draw.content(P(745, 159), anchor: "west", T[酯])
  // 下支：不饱和油脂化学品 → 二酯（“二酯”与箭头同高：y≈225）
  arrow-h(222, 525.5, 750)
  draw.content(P(630, 210), anchor: "center", T[不饱和油脂化学品])
  draw.content(P(753, 225), anchor: "west", T[二酯])

  // -------------------------------------------------------------------
  // 五、两个圆角说明框：氧气的引入（上）/ 氮气的引入（下）
  // -------------------------------------------------------------------
  for (y0, y1, label) in ((222, 269, [氧气的引入]), (320, 367, [氮气的引入])) {
    draw.rect(
      P(257, y0),
      P(503, y1),
      radius: 8 * u,
      fill: white,
      stroke: stroke(paint: c-box, thickness: 1.2pt),
    )
    draw.content(P(270, (y0 + y1) / 2), anchor: "west", T(label))
  }

  // -------------------------------------------------------------------
  // 六、第三分支：氢甲酰化反应 → 还原胺化（y = 412）
  // -------------------------------------------------------------------
  arrow-h(412, 251.5, 522)
  arrow-h(412, 527, 754)
  draw.content(P(358, 398), anchor: "center", T[氢甲酰化反应])
  draw.content(P(361, 431), anchor: "center", T[癸烯])
  draw.content(P(620, 398), anchor: "center", T[还原胺化])
  draw.content(P(603, 431), anchor: "center", T[癸醛])
  draw.content(P(763, 400), anchor: "west", T[长链])
  draw.content(P(753, 426), anchor: "west", T[胺])

  // -------------------------------------------------------------------
  // 七、第四分支：氢甲酰化反应 → 还原胺化（y = 500）
  // -------------------------------------------------------------------
  arrow-h(500, 251.5, 522)
  arrow-h(500, 527, 754)
  draw.content(P(358, 486), anchor: "center", T[氢甲酰化反应])
  draw.content(P(350, 520), anchor: "center", T[10-十一碳烯酸])
  draw.content(P(361, 549), anchor: "center", T[(%甲酯)])
  draw.content(P(620, 486), anchor: "center", T[还原胺化])
  draw.content(P(632, 520), anchor: "center", T[十二烷(1)醛-])
  draw.content(P(625, 545), anchor: "center", T[(12) 酸甲酯])
  draw.content(P(753, 487), anchor: "west", T[长链])
  draw.content(P(753, 510), anchor: "west", T[氨基-烷基-酸])
  draw.content(P(766, 540), anchor: "west", T[(%甲酯)])

  // -------------------------------------------------------------------
  // 八、底部的氨甲基化反应大括号（两端上翘，中间向下 V 形凹口）
  // -------------------------------------------------------------------
  let br = stroke(paint: c-ink, thickness: 1.2pt)
  draw.line(P(265, 579), P(265, 589), P(486, 589), P(504, 608), P(522, 589), P(743, 589), P(743, 579), stroke: br)
  draw.content(P(442, 627), anchor: "center", T[氨甲基化反应])
})
