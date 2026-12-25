// =====================================================================
// 图 5.27 —— 网格混合er 雕刻（雕刻）工具界面与外表面雕刻结果
// 原图：figures/fig5.27.jpg（610×545）。左：工具栏（导入/网格混合/
// 选择/雕刻/印章/Edit/分析/材质/Export/Print）；中左：
// Properties 面板（Volume/Surface、Brush、Strength/Size/Depth/
// Laziness 等）；中部：Brushes 网格与 Secondary Brush 网格；右：
// 灰色低多边形雕塑头部（矢量示意）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 610
#let H = 545
#let kit = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let txtc = rgb("#2c2c2c")
#let panelc = rgb("#e4e4e4")
#let lightc = rgb("#f2f2f2")
#let linec = rgb("#b8b8b8")
#let accent = rgb("#5a9ac8")

// 笔刷格：圆角方框 + 圆圈 + 标签
#let 笔刷(cx, cy, label, sz: 11) = {
  draw.rect(P(cx - sz, cy - sz), P(cx + sz, cy + sz), radius: 3pt, fill: lightc, stroke: st(linec, 0.55pt))
  circle(cx, cy, sz * 0.66, fill: white, stroke: st(rgb("#555555"), 0.8pt))
  txt(cx, cy + sz + 5, label, size: 4.0pt, fill: txtc, anchor: "north")
}

#context canvas({
  // ================= 背景：Maya 视口（深灰） + 雕塑头 =================
  draw.rect(P(0, 0), P(W, H), fill: rgb("#3a3a3a"), stroke: none)
  // 右侧视口底色（浅灰渐变示意）
  rect(190, 0, 610, 545, fill: rgb("#6e6e6e"), stroke: none)
  // 顶部深色条
  rect(0, 0, 610, 12, fill: rgb("#2e2e2e"), stroke: none)

  // 低多边形雕塑头部：灰色多面体
  // 头顶到面部的大轮廓
  pl(((470, 60), (540, 120), (575, 220), (585, 330), (560, 420), (510, 470), (440, 430), (430, 330), (445, 230)), close: true, fill: rgb("#8a8a8a"), stroke: none)
  // 五官/脸颊分面（不同灰度）
  pl(((470, 160), (530, 170), (545, 250), (500, 300), (450, 270), (445, 210)), close: true, fill: rgb("#9a9a9a"), stroke: none)
  pl(((500, 300), (545, 250), (570, 330), (545, 400), (500, 410), (470, 360)), close: true, fill: rgb("#7a7a7a"), stroke: none)
  // 鼻梁
  pl(((470, 200), (490, 205), (505, 300), (480, 315)), close: true, fill: rgb("#a8a8a8"), stroke: none)
  // 眼眶
  ell(500, 215, 16, 10, ang: 18, fill: rgb("#666666"), stroke: none)
  // 嘴/下颌阴影
  pl(((480, 350), (540, 360), (525, 390), (490, 380)), close: true, fill: rgb("#5e5e5e"), stroke: none)
  // 顶部高光
  pl(((490, 90), (540, 130), (530, 150), (480, 110)), close: true, fill: rgb("#b0b0b0"), stroke: none)
  // 右侧轮廓外的低面片（背景雕塑肩部）
  pl(((560, 300), (610, 250), (610, 545), (500, 545), (545, 430)), close: true, fill: rgb("#7e7e7e"), stroke: none)

  // ================= 左：竖向工具栏 =================
  rect(0, 0, 46, 545, fill: rgb("#e8e8e8"), stroke: st(linec, 0.6pt))
  // 导入（带圆环 X 图标）
  circle(20, 22, 12, fill: rgb("#5a5a5a"), stroke: st(rgb("#333333"), 0.7pt))
  ln((14, 16), (26, 28), stroke: st(white, 1.6pt))
  ln((26, 16), (14, 28), stroke: st(white, 1.6pt))
  txt(15, 40, [导入], size: 4.6pt, fill: txtc)

  let tool(y, label, kind) = {
    // 图标：圆形/多边形示意
    if kind == "球" {
      circle(22, y, 9, fill: rgb("#c8c8c8"), stroke: st(rgb("#666666"), 0.7pt))
      ell(19, y - 3, 4, 2.5, ang: -30, fill: rgb("#f0f0f0"), stroke: none)
    } else if kind == "箭头" {
      pl(((14, y + 6), (26, y - 8), (24, y), (30, y + 2)), close: true, fill: rgb("#8a8a8a"), stroke: st(rgb("#555555"), 0.6pt))
    } else if kind == "笔刷" {
      ln((14, y + 8), (28, y - 8), stroke: st(rgb("#555555"), 2.2pt))
      circle(30, y - 10, 5, fill: rgb("#d8c89a"), stroke: st(rgb("#8a7a4a"), 0.6pt))
    } else if kind == "网格" {
      circle(22, y, 9, fill: rgb("#cfd8e0"), stroke: st(rgb("#5a7a9a"), 0.8pt))
      ln((14, y), (30, y), stroke: st(rgb("#5a7a9a"), 0.5pt))
      ln((22, y - 9), (22, y + 9), stroke: st(rgb("#5a7a9a"), 0.5pt))
      ln((16, y - 6), (28, y + 6), stroke: st(rgb("#5a7a9a"), 0.5pt))
    } else if kind == "半" {
      pl(((13, y), (16, y - 7), (22, y - 9), (28, y - 7), (31, y)), stroke: st(rgb("#555555"), 2.0pt))
    } else if kind == "凸轮" {
      rect(12, y - 7, 32, y + 7, fill: rgb("#a8a8a8"), stroke: st(rgb("#555555"), 0.6pt), radius: 2pt)
      circle(22, y, 4.5, fill: rgb("#4a4a4a"), stroke: none)
    }
    txt(22, y + 15, label, size: 4.4pt, fill: txtc)
  }
  tool(74, [网格混合], "球")
  tool(120, [选择], "箭头")
  tool(178, [雕刻], "笔刷")
  tool(232, [印章], "球")
  tool(288, [编辑], "网格")
  tool(342, [分析], "网格")
  tool(392, [材质], "球")
  tool(448, [Export], "凸轮")
  tool(516, [Print], "凸轮")

  // ================= 中左：Properties 面板 =================
  rect(50, 4, 158, 458, fill: rgb("#dcdcdc"), stroke: st(linec, 0.7pt))
  // 顶部 Volume / Surface 切换
  circle(68, 18, 6, fill: rgb("#d8d8d8"), stroke: st(rgb("#666666"), 0.7pt))
  txt(78, 18, [Volume], size: 5.0pt, fill: txtc, anchor: "west")
  circle(114, 18, 6, fill: rgb("#a8c8e0"), stroke: st(rgb("#4a7a9a"), 0.7pt))
  circle(114, 18, 3, fill: rgb("#4a7a9a"), stroke: none)
  txt(124, 18, [Surface], size: 5.0pt, fill: txtc, anchor: "west")
  // 三行折叠项：Brush / Falloff / Color
  draw.rect(P(56, 32), P(152, 54), radius: 2pt, fill: rgb("#c8dcec"), stroke: st(rgb("#8aaac8"), 0.5pt))
  txt(82, 43, [Brush], size: 5.2pt, fill: txtc)
  pl(((140, 40), (146, 46), (152 - 6, 40)), close: true, fill: rgb("#555555"), stroke: none)
  txt(82, 68, [Falloff], size: 5.2pt, fill: txtc)
  ln((56, 80), (152, 80), stroke: st(rgb("#c0c0c0"), 0.5pt))
  txt(82, 96, [Color], size: 5.2pt, fill: txtc)
  ln((56, 110), (152, 110), stroke: st(rgb("#c0c0c0"), 0.5pt))

  // Properties 标题
  rect(50, 112, 158, 130, fill: rgb("#c8c8c8"), stroke: st(linec, 0.5pt))
  txt(60, 121, [Properties], size: 5.6pt, fill: txtc, anchor: "west")
  // Strength / Size / Depth / Laziness 滑块
  let slider(y, label, val) = {
    txt(60, y, label, size: 5.0pt, fill: txtc, anchor: "west")
    txt(148, y, val, size: 5.0pt, fill: txtc, anchor: "east")
  }
  slider(150, [Strength], [50])
  ln((58, 160), (152, 160), stroke: st(rgb("#9a9a9a"), 1.2pt))
  circle(104, 160, 4.5, fill: rgb("#d8d8d8"), stroke: st(rgb("#666666"), 0.7pt))
  slider(178, [Size], [34])
  ln((58, 188), (152, 188), stroke: st(rgb("#9a9a9a"), 1.2pt))
  circle(98, 188, 4.5, fill: rgb("#d8d8d8"), stroke: st(rgb("#666666"), 0.7pt))
  slider(210, [Depth], [0])
  ln((58, 220), (152, 220), stroke: st(rgb("#9a9a9a"), 1.2pt))
  circle(104, 220, 4.5, fill: rgb("#d8d8d8"), stroke: st(rgb("#666666"), 0.7pt))
  slider(238, [Laziness], [0])
  ln((58, 248), (152, 248), stroke: st(rgb("#9a9a9a"), 1.2pt))
  circle(104, 248, 4.5, fill: rgb("#d8d8d8"), stroke: st(rgb("#666666"), 0.7pt))

  // 复选框列表
  let chk(y, label, on) = {
    rect(60, y - 4, 68, y + 4, fill: if on { rgb("#5a8a5a") } else { white }, stroke: st(rgb("#888888"), 0.5pt))
    if on {
      ln((61, y), (63, y + 2.5), stroke: st(white, 0.9pt))
      ln((63, y + 2.5), (67, y - 2.5), stroke: st(white, 0.9pt))
    }
    txt(73, y, label, size: 4.9pt, fill: txtc, anchor: "west")
  }
  chk(272, [Symmetry], false)
  chk(286, [Flow], true)
  chk(300, [Volumetric], true)
  chk(314, [SymDrag], false)
  // 右侧小图标
  circle(146, 272, 4, fill: none, stroke: st(rgb("#666666"), 0.7pt))

  // Refinement / Filters 折叠项
  rect(52, 330, 156, 354, fill: rgb("#e0e0e0"), stroke: st(linec, 0.5pt))
  txt(60, 342, [Refinement], size: 5.2pt, fill: txtc, anchor: "west")
  pl(((140, 338), (146, 344), (152 - 6, 338)), close: true, fill: rgb("#555555"), stroke: none)
  rect(52, 362, 156, 386, fill: rgb("#e0e0e0"), stroke: st(linec, 0.5pt))
  txt(60, 374, [Filters], size: 5.2pt, fill: txtc, anchor: "west")
  pl(((140, 370), (146, 376), (152 - 6, 370)), close: true, fill: rgb("#555555"), stroke: none)

  // ================= 中部：Brushes 面板 =================
  rect(190, 22, 420, 480, fill: rgb("#efefef"), stroke: st(linec, 0.8pt))
  txt(201, 48, [Brushes], size: 8.5pt, fill: txtc, anchor: "west")
  txt(400, 48, [Left-click+Hold], size: 4.8pt, fill: rgb("#888888"), anchor: "east")

  // 4 列 × 5 行笔刷
  let xs = (226, 278, 330, 382)
  let ys = (92, 148, 204, 270, 338)
  // 行 1
  笔刷(xs.at(0), ys.at(0), [Drag])
  笔刷(xs.at(1), ys.at(0), [Draw])
  笔刷(xs.at(2), ys.at(0), [Draw2])
  笔刷(xs.at(3), ys.at(0), [Flatten])
  // 行 2
  笔刷(xs.at(0), ys.at(1), [Inflate])
  笔刷(xs.at(1), ys.at(1), [Pinch])
  笔刷(xs.at(2), ys.at(1), [Move])
  笔刷(xs.at(3), ys.at(1), [Smooth])
  // 行 3
  笔刷(xs.at(0), ys.at(2), [PaintVertex])
  笔刷(xs.at(1), ys.at(2), [Attract])
  笔刷(xs.at(2), ys.at(2), [BubbleSmooth])
  笔刷(xs.at(3), ys.at(2), [ShrinkSmooth])
  // 行 4（仅一个）
  笔刷(xs.at(0), ys.at(3), [RobustSmooth])
  // 行 5：Refine / Reduce / AdaptiveReduce / ZipperEdge
  笔刷(xs.at(0), ys.at(4), [Refine])
  笔刷(xs.at(1), ys.at(4), [Reduce])
  笔刷(xs.at(2), ys.at(4), [AdaptiveReduce])
  笔刷(xs.at(3), ys.at(4), [ZipperEdge])

  // 笔刷图标上的蓝色笔触示意（若干格）
  笔刷(xs.at(0), ys.at(0), "")
  pl(((xs.at(1) - 8, ys.at(0) + 4), (xs.at(1) + 4, ys.at(0) - 4)), stroke: st(accent, 1.6pt))
  pl(((xs.at(2) - 8, ys.at(0) + 2), (xs.at(2) + 6, ys.at(0) - 6)), stroke: st(accent, 1.6pt))
  pl(((xs.at(0) - 8, ys.at(1) + 3), (xs.at(0) + 5, ys.at(1) - 5)), stroke: st(accent, 1.6pt))
  pl(((xs.at(1) + 3, ys.at(1) - 7), (xs.at(1) + 7, ys.at(1) + 3)), stroke: st(accent, 1.6pt))
  pl(((xs.at(2) - 6, ys.at(1) - 4), (xs.at(2) + 6, ys.at(1) + 4)), stroke: st(accent, 1.6pt))
  pl(((xs.at(0) + 2, ys.at(2) - 8), (xs.at(0) + 6, ys.at(2) + 6)), stroke: st(accent, 1.6pt))
  pl(((xs.at(2) - 6, ys.at(2) - 6), (xs.at(2) + 6, ys.at(2) + 2)), stroke: st(accent, 1.6pt))
  pl(((xs.at(3) - 6, ys.at(2) - 7), (xs.at(3) + 5, ys.at(2) + 3)), stroke: st(accent, 1.6pt))
  pl(((xs.at(0) - 6, ys.at(3) - 8), (xs.at(0) + 4, ys.at(3) + 4)), stroke: st(accent, 1.6pt))

  // Secondary Brush
  txt(201, 398, [Secondary Brush], size: 6.6pt, fill: txtc, anchor: "west")
  txt(400, 398, [Shift+Hold], size: 4.8pt, fill: rgb("#888888"), anchor: "east")
  笔刷(xs.at(0), 438, [BubbleSmooth])
  笔刷(xs.at(1), 438, [ShrinkSmooth])
  笔刷(xs.at(2), 438, [RobustSmooth])
})
