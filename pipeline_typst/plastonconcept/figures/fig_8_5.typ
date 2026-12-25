// =====================================================================
// 图 8.5 —— pop-in 深度 Δh 与载荷的关系（晶界 vs 晶粒内部）
// 原图：figures/fig_8_5.png（610×638）
// +：晶界；■：晶粒内部 Grain 1；□：晶粒内部 Grain 2；
// 两条点线为线性趋势；右下角为压痕形貌示意图（原图标签拼写 “Grain bonudary”）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 610
#let H = 638
#let wcm = 10.5
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm)

// 坐标映射：x 68–582（0–60 nm），y 536（0）–23（600 µN）
#let px(v) = 68 + v / 60 * 514
#let py(v) = 536 - v / 600 * 513

// ---- 原图量取的数据（Δh / nm, P / µN） ----
#let gb = (
  (4.8, 185), (5.5, 135), (6.0, 150), (6.5, 162), (7.5, 160), (8.2, 170),
  (9.5, 170), (10.5, 165), (12.0, 160), (12.3, 150), (13.2, 170), (14.2, 170),
  (15.5, 172), (16.2, 160), (18.0, 160), (22.0, 222),
)
#let grain1 = (
  (17.0, 150), (21.8, 170), (26.2, 205), (31.4, 265), (31.6, 295),
  (35.5, 295), (41.2, 312), (41.6, 420), (45.0, 372), (50.5, 555),
)
#let grain2 = (
  (13.2, 163), (15.5, 172), (18.0, 168), (20.0, 230), (21.5, 225),
  (22.2, 215), (22.8, 260), (24.5, 258), (26.2, 262), (27.2, 268), (34.5, 340),
)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 13pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标框与刻度 ----------------
  rect(68, 23, 582, 536, stroke: black + 1.4pt)
  for i in range(0, 7) {
    let v = i * 10
    draw.line(P(px(v), 536), P(px(v), 536 - 14), stroke: black + 1.3pt)
    txt(px(v), 572, str(v), size: 14pt)
  }
  for i in range(0, 7) {
    let v = i * 100
    draw.line(P(68, py(v)), P(68 + 14, py(v)), stroke: black + 1.3pt)
    txt(56, py(v), str(v), size: 14pt, anchor: "east")
  }

  // ---------------- 轴标题 ----------------
  txt(98, 280, [载荷，$P$ / µN], size: 15pt, rot: -90deg)
  txt(325, 604, [弹出深度，$Delta h$ / nm], size: 15pt)

  // ---------------- 两条点线趋势 ----------------
  let dot = (paint: black, thickness: 1.7pt, dash: (array: (3pt, 3pt)))
  draw.line(P(px(9.5), py(125)), P(px(37.2), py(418)), stroke: dot)
  draw.line(P(px(15.5), py(160)), P(px(50.8), py(508)), stroke: dot)

  // ---------------- 散点数据 ----------------
  for p in gb {
    let (h, pl) = p
    draw.line(P(px(h) - 5 * u, py(pl) - 5 * u), P(px(h) + 5 * u, py(pl) + 5 * u), stroke: black + 1.8pt)
    draw.line(P(px(h) - 5 * u, py(pl) + 5 * u), P(px(h) + 5 * u, py(pl) - 5 * u), stroke: black + 1.8pt)
  }
  for p in grain1 {
    marker("square", px(p.at(0)), py(p.at(1)), r: 5.0, fill: black, stroke: black + 0.8pt)
  }
  for p in grain2 {
    marker("square", px(p.at(0)), py(p.at(1)), r: 5.0, fill: white, stroke: black + 1.5pt)
  }

  // ---------------- 左上角图例 ----------------
  let lx = 125
  draw.line(P(lx - 5 * u, 73 - 5 * u), P(lx + 5 * u, 73 + 5 * u), stroke: black + 1.8pt)
  draw.line(P(lx - 5 * u, 73 + 5 * u), P(lx + 5 * u, 73 - 5 * u), stroke: black + 1.8pt)
  txt(147, 73, [晶界], size: 14pt, anchor: "west")
  marker("square", lx, 103, r: 5.5, fill: black, stroke: black + 0.8pt)
  txt(147, 103, [晶粒内部（晶粒 1）], size: 14pt, anchor: "west")
  marker("square", lx, 134, r: 5.5, fill: white, stroke: black + 1.5pt)
  txt(147, 134, [晶粒内部（晶粒 2）], size: 14pt, anchor: "west")

  // ---------------- 右下角压痕形貌示意图 ----------------
  // 灰色背景
  rect(393, 350, 562, 520, fill: rgb("#8c8c8c"), stroke: none)
  // 斜向晶界亮带
  ln(((399, 360), (409, 355), (559, 490), (552, 507), (399, 360)), fill: rgb("#bdbdbd"), stroke: none)
  // 晶界上的亮斑（示意）
  ell(440, 394, 7, 3.2, fill: rgb("#ececec"), stroke: none)
  ell(523, 456, 8, 3.5, fill: rgb("#eeeeee"), stroke: none)
  ell(548, 482, 5, 2.5, fill: rgb("#e6e6e6"), stroke: none)
  // 压痕黑斑
  ell(475, 421, 5.5, 4.5, fill: rgb("#202020"), stroke: none)
  // 两个晶粒标签（浅灰底框）
  rect(455, 353, 548, 389, fill: rgb("#a9a9a9"), stroke: none)
  txt(501, 371, [晶粒 2], size: 14.5pt)
  rect(405, 445, 488, 482, fill: rgb("#a9a9a9"), stroke: none)
  txt(446, 464, [晶粒 1], size: 14.5pt)
  // 压痕标注
  txt(424, 421, [压痕], size: 12.5pt)
  draw.line(P(445, 421), P(465, 421), stroke: black + 1.4pt)
  // 比例尺
  draw.line(P(521, 490), P(554, 490), stroke: black + 3.0pt)
  txt(537, 509, [2 µm], size: 11.5pt)

  // 晶界标注文字与箭头
  txt(385, 338, [晶界], size: 13.5pt)
  arrow((383, 353), (399, 377), stroke: black + 1.5pt, head: 11, wing: 5)
  // 右下角指示晶界的小箭头
  arrow((580, 472), (560, 454), stroke: black + 1.4pt, head: 10, wing: 4.5)
})
