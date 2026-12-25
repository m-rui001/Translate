// =====================================================================
// 图 8.19 —— 纳米压痕 pop-in 载荷与 excursion 深度关系散点图
// 原图：figures/fig_8_19.png（410×375）
// 三组材料：Present alloy（实心圆）、IF steel（空心圆）、Fe-33Ni（空心方）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 410
#let H = 375
#let wcm = 9.0
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm)

// 坐标映射：绘图框 x 94–379（0–60 nm），y 21–303（0–0.6 mN）
#let px(v) = 94 + v / 60 * 285
#let py(v) = 303 - v / 0.6 * 282

// ---- 原图逐点量取的数据（nm, mN） ----
// Present alloy（实心圆，陡峭上升）
#let present = (
  (1.6, 0.05), (2.2, 0.09), (2.4, 0.14), (2.5, 0.19), (2.7, 0.23),
  (2.8, 0.17), (2.9, 0.13), (3.0, 0.21), (3.1, 0.30), (3.2, 0.16),
  (3.4, 0.11), (3.6, 0.18), (3.8, 0.13), (4.0, 0.22), (4.2, 0.10),
  (4.4, 0.15), (4.6, 0.12), (4.8, 0.17), (5.0, 0.14), (5.2, 0.33),
  (5.5, 0.23), (5.8, 0.17), (6.2, 0.47),
)
// IF steel（空心圆，缓坡上升）
#let ifsteel = (
  (7.8, 0.185), (17.9, 0.190), (20.5, 0.185), (23.0, 0.193), (25.3, 0.196),
  (20.9, 0.282), (26.6, 0.376), (28.1, 0.280), (30.4, 0.279),
  (37.1, 0.333), (39.2, 0.397), (38.8, 0.447),
)
// Fe-33Ni（空心方，低载荷平台）
#let fe33 = (
  (0.7, 0.04), (1.3, 0.055), (2.0, 0.070), (2.6, 0.085), (3.0, 0.095),
  (3.4, 0.110), (3.8, 0.120), (4.2, 0.105), (4.8, 0.135), (5.2, 0.150),
  (5.8, 0.170), (6.4, 0.130), (7.0, 0.175), (8.0, 0.145), (9.0, 0.180),
  (10.0, 0.181), (11.3, 0.153), (12.5, 0.175), (14.3, 0.174),
  (16.0, 0.191), (17.0, 0.184), (18.4, 0.187), (21.0, 0.195), (22.2, 0.203),
)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 12pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标框与刻度 ----------------
  rect(94, 21, 379, 303, stroke: black + 1.0pt)
  let ts = 13pt
  // x 轴：0,10,…,60（小刻度 5）
  for i in range(0, 13) {
    let v = i * 5
    let len = if calc.rem(i, 2) == 0 { 7 } else { 4 }
    draw.line(P(px(v), 303), P(px(v), 303 - len), stroke: black + 1.0pt)
  }
  for i in range(0, 4) {
    let v = i * 20
    txt(px(v), 333, str(v), size: ts)
  }
  // y 轴：0,0.1,…,0.6（小刻度 0.05）
  for i in range(0, 13) {
    let v = i * 0.05
    let len = if calc.rem(i, 2) == 0 { 7 } else { 4 }
    draw.line(P(94, py(v)), P(94 + len, py(v)), stroke: black + 1.0pt)
  }
  let ylab = ("0", "0.2", "0.4", "0.6")
  for i in range(0, 4) {
    let v = i * 0.2
    txt(86, py(v), ylab.at(i), size: ts, anchor: "east")
  }

  // ---------------- 轴标题 ----------------
  txt(22, 162, [弹出载荷（mN）], size: ts, rot: -90deg)
  txt(236, 356, [突进深度（nm）], size: ts)

  // ---------------- 趋势线 ----------------
  // Present alloy：很陡的实线
  draw.line(P(px(1.4), py(0.02)), P(px(5.9), py(0.525)), stroke: black + 1.6pt)
  // IF steel：虚线
  draw.line(P(px(17.8), py(0.245)), P(px(39.8), py(0.404)), stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))
  // Fe-33Ni：短实线穿过低载荷方框群
  draw.line(P(px(1.0), py(0.03)), P(px(21.5), py(0.205)), stroke: black + 1.8pt)
  // 灰色箭头：指示 Fe-33Ni 数据带的上移
  draw.line(P(px(13.5), py(0.172)), P(px(17.0), py(0.245)), stroke: rgb("#9a9a9a") + 3.2pt)
  draw.line(P(px(17.2), py(0.246)), P(px(15.4), py(0.236)), P(px(16.4), py(0.214)), close: true, fill: rgb("#9a9a9a"), stroke: none)

  // ---------------- 灰色背景散点（原图其余压痕测试点） ----------------
  let grey-cloud = (
    (0.8, 0.085), (1.2, 0.06), (1.6, 0.11), (2.0, 0.07), (2.3, 0.15), (2.7, 0.10),
    (3.0, 0.19), (3.4, 0.07), (3.7, 0.14), (4.0, 0.21), (4.4, 0.09), (4.8, 0.17),
    (5.1, 0.12), (5.5, 0.23), (5.9, 0.15), (6.4, 0.20), (6.9, 0.13), (7.4, 0.18),
    (8.0, 0.11), (8.6, 0.17), (9.2, 0.14), (9.8, 0.20), (10.6, 0.16), (11.4, 0.21),
    (12.3, 0.18), (13.2, 0.22), (14.2, 0.19), (15.3, 0.23), (16.4, 0.20), (17.5, 0.24),
    (18.8, 0.22), (20.0, 0.25), (6.2, 0.25), (7.2, 0.28), (8.4, 0.24), (9.6, 0.27),
    (10.8, 0.29), (12.0, 0.26), (13.4, 0.30), (14.8, 0.28), (16.0, 0.31), (17.4, 0.29),
    (3.2, 0.31), (4.2, 0.35), (4.9, 0.28), (5.8, 0.32), (4.6, 0.40), (3.6, 0.27),
    (6.6, 0.36), (7.8, 0.33), (9.0, 0.35), (10.4, 0.32), (11.8, 0.34), (13.0, 0.31),
  )
  for p in grey-cloud {
    circ(px(p.at(0)), py(p.at(1)), 2.5, fill: rgb("#8c8c8c"), stroke: none)
  }
  // ---------------- 数据点（先画底层次序） ----------------
  for p in fe33 {
    marker("square", px(p.at(0)), py(p.at(1)), r: 4.0, fill: white, stroke: black + 1.3pt)
  }
  for p in ifsteel {
    marker("circle", px(p.at(0)), py(p.at(1)), r: 5.2, fill: white, stroke: black + 1.5pt)
  }
  for p in present {
    marker("circle", px(p.at(0)), py(p.at(1)), r: 4.0, fill: black, stroke: black + 0.8pt)
  }

  // ---------------- 图例（右下，框内） ----------------
  rect(202, 208, 398, 298, fill: white, stroke: black + 1.0pt)
  let leg = ((226, "本合金", "circle", black), (256, "IF 钢", "circle", white), (284, "Fe-33Ni", "square", white))
  for (ly, label, kind, fill) in leg {
    // 图例符号带一小段水平线
    draw.line(P(206, ly), P(228, ly), stroke: black + 1.2pt)
    if kind == "circle" {
      if fill == black {
        marker("circle", 216, ly, r: 4.5, fill: black, stroke: black + 0.8pt)
      } else {
        marker("circle", 216, ly, r: 4.5, fill: white, stroke: black + 1.4pt)
      }
    } else {
      marker("square", 216, ly, r: 4.5, fill: white, stroke: black + 1.4pt)
    }
    txt(236, ly, label, size: 12pt, anchor: "west")
  }
})
