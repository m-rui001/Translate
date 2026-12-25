// ============================================================
// 图 12.7 R 输出图形：各网络估计的直接证据比例与最小并行平均路径长度
// 原图：ch12_ch12-0162_0_unnamed-chunk-367-1.png（1536×960）
// 左：直接/间接证据堆叠百分比；右：两个固定效应模型的最小并行平均路径长度。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1536
#let H = 960
#let k = kit(W, H, wcm: 13.5)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 13.5cm, height: 13.5cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

// 行：(比较, 直接证据百分比, 路径长度1, 路径长度2)
#let rows = (
  ([gsh vs wlc], 75, "1.4", "1.4"),
  ([cau vs ind], 73, "1.4", "1.5"),
  ([cau vs grp], 58, "1.7", "1.7"),
  ([grp vs wlc], 58, "1.7", "1.7"),
  ([ind vs wlc], 51, "2", "1.9"),
  ([ind vs tel], 51, "2", "1.5"),
  ([ush vs wlc], 39, "2.6", "1.9"),
  ([cau vs ush], 37, "2.8", "2.1"),
  ([cau vs tel], 35, "2.3", "1.9"),
  ([gsh vs ush], 29, "2.1", "2"),
  ([tel vs wlc], 27, "2.3", "2.2"),
  ([grp vs gsh], 24, "1.8", "2"),
  ([cau vs gsh], 22, "2", "2.3"),
  ([grp vs ush], 17, "2.7", "2"),
  ([grp vs ind], 10, "2.1", "2.1"),
  ([gsh vs ind], 5, "1.7", "2.4"),
  ([tel vs ush], 0, "2.3", "2.8"),
  ([ind vs ush], 0, "2.1", "2.4"),
  ([gsh vs tel], 0, "1.7", "2.8"),
  ([grp vs tel], 0, "2.3", "2.5"),
  ([cau vs wlc], 0, "2.8", "2.1"),
)

#let orange = rgb("#ff9900")
#let sky = rgb("#a6d8e8")
#let graybar = rgb("#bdbdbd")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(768, 26, [Direct evidence proportion for each network estimate (fixed-effect model)], size: 18pt)

  // ---- 主面板背景网格 ----
  for pct in (0, 25, 50, 75, 100) {
    let x = 393 + pct / 100 * 567
    ln((x, 57), (x, 900), stroke: st(rgb("#eeeeee"), 0.8pt))
  }

  // ---- 21 行 ----
  for i in range(rows.len()) {
    let (lab, pct, v1, v2) = rows.at(i)
    let y = 76 + i * 40.0
    let h = 32
    // 类别名
    txt(383, y, lab, size: 13pt, anchor: "east")
    // 堆叠条：直接（橙）+ 间接（蓝）
    draw.rect(P(393, y - h / 2), P(393 + pct / 100 * 567, y + h / 2), fill: orange, stroke: none)
    draw.rect(P(393 + pct / 100 * 567, y - h / 2), P(960, y + h / 2), fill: sky, stroke: none)
    // 右侧两幅灰色条形图
    for (xbase, v) in ((1025, v1), (1288, v2)) {
      let len = float(v) * 55 * (1.0 / 1.0)
      // 图中横轴 0..3 对应约 165px，即 55px/单位
      draw.rect(P(xbase, y - h / 2), P(xbase + len, y + h / 2), fill: graybar, stroke: none)
      txt(xbase + len / 2, y, v, size: 13pt, fill: ink)
    }
  }
  // 右侧蓝色参考线
  ln((1450, 57), (1450, 900), stroke: st(rgb("#1a30e0"), 2.0pt))

  // ---- 左侧图例 ----
  txt(25, 405, [Evidence], size: 18pt, anchor: "west")
  draw.rect(P(30, 440), P(68, 478), fill: sky, stroke: none)
  txt(82, 460, [indirect], size: 17pt, anchor: "west")
  draw.rect(P(30, 488), P(68, 526), fill: orange, stroke: none)
  txt(82, 508, [direct], size: 17pt, anchor: "west")

  // ---- 轴标签与刻度 ----
  txt(165, 480, [Network Estimate], size: 16pt, angle: -90deg)
  for (pct, lab) in ((0, "0%"), (25, "25%"), (50, "50%"), (75, "75%"), (100, "100%")) {
    let x = 393 + pct / 100 * 567
    txt(x, 928, lab, size: 13pt)
  }
  txt(676, 952, [Percentage], size: 17pt)
  // 右侧刻度
  for (xbase, shift) in ((1025, 0), (1288, 0)) {
    for t in (0, 1, 2, 3) {
      txt(xbase + t * 55, 928, str(t), size: 12pt)
    }
  }
  txt(1205, 952, [Minimal Parallelism Mean Path Length], size: 16pt)
})
