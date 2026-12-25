// =====================================================================
// 图 5.17 —— Altair Inspire 中的拓扑优化结果与 PolyNURBS 拟合面板
// 原图：figures/fig5.17.jpg（510×318）。左侧为 拓扑 面板（含
// 平滑结果、分析、拟合 PolyNURBS、比较结果 按钮，
// 其中 拟合 PolyNURBS 被红圈标出）；右侧为灰色镂空支架模型，右下
// 带载荷/约束标记；左下为 Altair® Inspire™ 标识。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 318
#let kit = kit(W, H, wcm: 11.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 11.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let red = rgb("#c0392b")
#let pgrey = rgb("#d8d8d8")
#let dgrey = rgb("#8a8a8a")
#let mgrey = rgb("#a8a8a8")
#let lgrey = rgb("#c8c8c8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f4f4f4"), stroke: none)

  // ================= 左侧 拓扑 面板 =================
  rect(8, 68, 182, 208, fill: rgb("#e8e8e8"), stroke: st(rgb("#c0c0c0"), 0.6pt))
  txt(95, 76, [拓扑], size: 6.4pt, fill: rgb("#2a2a2a"), anchor: "north")
  // 三个小图标示意（拓扑百分比）
  for k in range(3) {
    let cx = 35 + k * 60
    pl(((cx - 12, 102), (cx - 8, 92), (cx, 88), (cx + 8, 92), (cx + 12, 102)), stroke: st(rgb("#4a7a4a"), 1.2pt))
    ln((cx - 12, 102), (cx + 12, 102), stroke: st(rgb("#4a7a4a"), 1.0pt))
  }
  // 滑块（拓扑 百分比条）
  pl(((28, 110), (150, 98), (150, 112), (28, 124)), close: true, fill: rgb("#7a9ab8"), stroke: none)
  ln((18, 116), (160, 116), stroke: st(rgb("#3a5a7a"), 1.0pt))
  // 滑块手柄
  ell(95, 108, 4, 9, fill: rgb("#f0f0f0"), stroke: st(rgb("#3a5a7a"), 0.9pt))
  // 刻度小竖线
  for k in range(7) {
    ln((22 + k * 22, 122), (22 + k * 22, 128), stroke: st(rgb("#7a7a7a"), 0.6pt))
  }
  // 平滑结果 复选框（已勾选）
  rect(22, 132, 32, 142, fill: rgb("#3a6ea5"), stroke: none, radius: 1pt)
  ln((24, 137), (27, 140), stroke: st(white, 1.1pt))
  ln((27, 140), (31, 134), stroke: st(white, 1.1pt))
  txt(37, 137, [平滑结果], size: 6.0pt, fill: rgb("#333333"), anchor: "west")
  // 右侧列表小按钮
  rect(166, 132, 178, 142, fill: rgb("#f4f4f4"), stroke: st(rgb("#b0b0b0"), 0.5pt))
  for k in range(3) {
    ln((168, 135 + k * 2.4), (176, 135 + k * 2.4), stroke: st(rgb("#555555"), 0.5pt))
  }
  // 按钮行
  let btn(x0, y0, x1, y1, label) = {
    rect(x0, y0, x1, y1, fill: rgb("#f0f0f0"), stroke: st(rgb("#c0c0c0"), 0.5pt), radius: 1.5pt)
    txt((x0 + x1) / 2, (y0 + y1) / 2, label, size: 5.8pt, fill: rgb("#2a2a2a"))
  }
  btn(22, 152, 76, 168, [分析])
  // 小三角（展开）
  pl(((24, 158), (30, 158), (27, 163)), close: true, fill: rgb("#444444"), stroke: none)
  btn(80, 152, 176, 168, [拟合 PolyNURBS])
  btn(22, 172, 176, 188, [比较结果])

  // 红色椭圆标记 拟合 PolyNURBS
  ell(132, 160, 56, 20, ang: -4, fill: none, stroke: st(red, 1.8pt))

  // 左下品牌标识
  txt(12, 256, [Altair#super[®] Inspire#super[™]], size: 13pt, fill: rgb("#1a1a1a"), anchor: "west", weight: "bold")

  // ================= 右侧镂空支架 =================
  // 主轮廓：从左下到右上的拓扑优化支架（灰色实体）
  // 左上弦杆
  pl(((200, 8), (360, 34), (510, 96), (510, 124), (360, 62), (204, 38)), close: true, fill: mgrey, stroke: st(dgrey, 0.7pt))
  // 中间镂空大孔（背景色挖空）
  pl(((282, 84), (350, 118), (442, 150), (410, 96), (360, 60)), close: true, fill: rgb("#f4f4f4"), stroke: st(dgrey, 0.7pt))
  // 斜撑（左中到右下）
  pl(((200, 80), (230, 70), (430, 250), (508, 300), (508, 320), (420, 280), (206, 100)), close: true, fill: mgrey, stroke: st(dgrey, 0.7pt))
  // 中央斜向镂空
  pl(((238, 112), (290, 100), (400, 210), (360, 240)), close: true, fill: rgb("#f4f4f4"), stroke: st(dgrey, 0.7pt))
  // 右下部实体块（带圆孔）
  pl(((360, 240), (420, 180), (510, 200), (510, 260), (470, 270), (420, 280)), close: true, fill: mgrey, stroke: st(dgrey, 0.7pt))
  // 右侧小孔
  circle(430, 230, 16, fill: rgb("#e4e4e4"), stroke: st(dgrey, 0.7pt))
  // 右下支撑腿（两个向下的支脚）
  pl(((378, 282), (410, 292), (430, 316), (400, 318)), close: true, fill: dgrey, stroke: st(rgb("#5a5a5a"), 0.6pt))
  pl(((440, 280), (468, 270), (486, 300), (458, 308)), close: true, fill: dgrey, stroke: st(rgb("#5a5a5a"), 0.6pt))
  // 细节高光
  ln((212, 24), (352, 46), stroke: st(lgrey, 1.2pt))

  // 右下约束/载荷标记（绿色圆环 + 红色圆点）
  circle(492, 286, 13, fill: rgb("#3a9a4a"), stroke: st(rgb("#2a7a3a"), 0.8pt))
  circle(492, 286, 6, fill: rgb("#e05050"), stroke: none)
  circle(430, 308, 11, fill: rgb("#3a9a4a"), stroke: st(rgb("#2a7a3a"), 0.8pt))
  circle(430, 308, 5, fill: rgb("#e05050"), stroke: none)
})
