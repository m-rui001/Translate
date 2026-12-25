// =====================================================================
// 图 49.4 —— 灾后恢复行动的时间线（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_49_4.png（1500×523 px）
//
// 顶部三阶段：Assistance and relief / Mid-term recovery / Long-term recovery；
// 中部为 7 列 × 3 行的灰色行动卡片；下方蓝色时间轴在第 1、2 年末设刻度，
// 分别标注 YEAR 1、YEAR 2。
// 英文（含原图拼写 responsabilites / Restauration / committe）照录。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let pw = 1500
#let ph = 523
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 5.4pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb("#4472C4")
#let c-navy = rgb("#2E5597")
#let c-gray = rgb("#D9D9D9")
#let c-ink = rgb("#141414")

// 灰色卡片（逐行居中排字）
#let card(x0, x1, y0, y1, lines) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: c-gray, stroke: none)
  let n = lines.len()
  let step = 11.5
  let yc = (y0 + y1) / 2 - (n - 1) * step / 2
  for (i, body) in lines.enumerate() {
    draw.content(
      P((x0 + x1) / 2, yc + i * step),
      text(font: ("Calibri", "Arial"), size: 5.4pt, fill: c-ink, body),
      anchor: "center",
    )
  }
}

// 阶段标题框
#let phase(x0, x1, body) = {
  draw.rect(P(x0, 1), P(x1, 62), fill: white, stroke: stroke(paint: c-navy, thickness: 1.4pt))
  draw.content(
    P((x0 + x1) / 2, 31.5),
    text(font: ("Calibri", "Arial"), size: 6.2pt, weight: "bold", fill: c-ink, body),
    anchor: "center",
  )
}

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 顶部三阶段 ----
  phase(197, 437, [援助和救济])
  phase(625, 866, [中期复苏])
  phase(1055, 1295, [长期康复])

  // ---- 7 列卡片（3 行）----
  let xs = (
    (0, 205), (215, 420), (430, 635), (645, 850),
    (860, 1066), (1076, 1281), (1291, 1496),
  )
  let rows = (
    (117, 199, (
      ([危机中心],),
      ([连续红色], [交叉支撑]),
      ([一年], [纪念]),
      ([集体艺术], [创作]),
      ([社区体育], [活动挑战]),
      ([集体诉讼],),
      ([重建], [局]),
    )),
    (213, 295, (
      ([恢复小组],),
      ([定义的角色/], [责任]),
      ([文化与], [历史漫步]),
      ([恢复], [商业报价]),
      ([校本], [干预措施]),
      ([文化活动],),
      ([社会心理], [服务]),
    )),
    (308, 390, (
      ([户外音乐会],),
      ([合作表],),
      ([公民参与], [“重塑城市”]),
      ([重新开放], [中央桥]),
      ([重新开放], [公共空间]),
      ([照明], [教堂]),
      ([2025年振兴], [委员会]),
    )),
  )
  for (y0, y1, texts) in rows {
    for (i, lines) in texts.enumerate() {
      let (x0, x1) = xs.at(i)
      card(x0, x1, y0, y1, lines)
    }
  }

  // ---- 蓝色时间轴与右向箭头 ----
  draw.line(P(0, 410), P(1455, 410), stroke: stroke(paint: c-blue, thickness: 10.5pt))
  draw.line(P(1450, 390), P(1498, 410), P(1450, 430), close: true, fill: c-blue, stroke: none)

  // ---- 年份刻度与 YEAR 框 ----
  draw.rect(P(526, 390), P(540, 473), fill: c-blue, stroke: none)
  draw.rect(P(952, 390), P(966, 473), fill: c-blue, stroke: none)
  let yearbox(x0, x1, body) = {
    draw.rect(P(x0, 473), P(x1, 522), fill: white, stroke: stroke(paint: c-navy, thickness: 1.4pt))
    draw.content(
      P((x0 + x1) / 2, 497.5),
      text(font: ("Calibri", "Arial"), size: 6.8pt, weight: "bold", fill: c-ink, body),
      anchor: "center",
    )
  }
  yearbox(471, 583, [第一年])
  yearbox(898, 1010, [第二年])
})
