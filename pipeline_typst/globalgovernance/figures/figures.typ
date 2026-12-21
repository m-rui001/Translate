// 全书插图（CeTZ 重绘与紧裁剪位图）
#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#242424")
#let blue = rgb("#1f4e5f")
#let blue2 = rgb("#2f7183")
#let soft = luma(105)
#let graybar = rgb("#bdbdbd")
#let blackbar = rgb("#232323")

// ---------- 通用图框 ----------
#let box(x, y, w, h, body, fill: white, stroke-col: ink, dashed: false, size: 7.8pt) = {
  draw.rect(
    (x - w / 2, y - h / 2), (x + w / 2, y + h / 2),
    fill: fill,
    stroke: if dashed {
      (paint: stroke-col, thickness: 0.75pt, dash: "dashed")
    } else {
      (paint: stroke-col, thickness: 0.75pt)
    },
    radius: 0.04,
  )
  draw.content((x, y), text(size: size, fill: ink, body), anchor: "center")
}

#let arrow(a, b, col: blue, dashed: false, double: false) = {
  let st = if dashed { (paint: col, thickness: 0.7pt, dash: "dashed") } else { (paint: col, thickness: 0.7pt) }
  let marks = if double { (start: "stealth", end: "stealth", scale: 0.4, fill: col) } else { (end: "stealth", scale: 0.4, fill: col) }
  draw.line(a, b, stroke: st, mark: marks)
}

// ---------- 图 I.1：新组织类型的创建，1945—2005 ----------
#let fig-i1() = fig-block(
  "I.1", [新组织类型的创建，1945—2005 年],
  [#image("../figures/fig-i1.png", width: 100%) <fig-i1>],
  note: [原图注：数据为各年度新创建的国际政府间组织（IGO）、非政府组织（NGO）、跨政府倡议（TGI）与网络数量。],
)

// ---------- 图 6.1：作为外交枢纽的 FIGO ----------
#let fig-6-1() = fig-block(
  "6.1", [作为外交枢纽的政府间论坛型组织（FIGOs）],
  [#canvas(length: 1.15cm, {
      let c = (0, 0)
      let fms = (
        ("外交部 A", 0, 1.75), ("外交部 B", 1.55, 1.15), ("外交部 C", 2.05, 0),
        ("外交部 D", 1.45, -1.15), ("外交部 E", 0, -1.65),
        ("外交部 F", -1.55, -1.1), ("外交部 G", -2.05, 0.15), ("外交部 H", -1.35, 1.25),
      )
      for (lab, x, y) in fms {
        box(x, y, 1.05, 0.42, lab, fill: rgb("#eef4f6"), stroke-col: blue2, size: 7.4pt)
        arrow((x * 0.72, y * 0.72), (x * 0.25, y * 0.25), col: soft)
        arrow((x * 0.25, y * 0.25), (x * 0.72, y * 0.72), col: soft)
      }
      draw.circle(c, radius: 0.58, fill: rgb("#dcebf0"), stroke: 0.9pt + blue)
      draw.content(c, text(size: 8.2pt, fill: blue, weight: "bold")[FIGO], anchor: "center")
      draw.content((0, -0.22), text(size: 6.6pt, fill: blue)[政府间论坛], anchor: "center")
      draw.content((0, -2.18), text(size: 7.3pt, fill: soft)[注：双向箭头表示外交部与 FIGO 之间的信息与协调联系。], anchor: "center")
    }) <fig-6-1>],
)

// ---------- 图 6.2：作为国内枢纽的外交部 ----------
#let fig-6-2() = fig-block(
  "6.2", [作为国内枢纽的外交部],
  [#canvas(length: 1.15cm, {
      let c = (0, 0)
      let mins = (
        ("环境部", 0, 1.75), ("劳工部", 1.65, 1.15), ("卫生部", 2.1, 0),
        ("国防部", 1.45, -1.15), ("交通部", 0, -1.65),
        ("农业部", -1.55, -1.1), ("财政部", -2.1, 0.15), ("贸易部", -1.35, 1.25),
      )
      for (lab, x, y) in mins {
        box(x, y, 1.0, 0.42, lab, fill: rgb("#eef4f6"), stroke-col: blue2, size: 7.4pt)
        arrow((x * 0.74, y * 0.74), (x * 0.27, y * 0.27), col: blue2)
      }
      draw.rect((-0.78, -0.42), (0.78, 0.42), fill: rgb("#dcebf0"), stroke: 0.9pt + blue, radius: 0.06)
      draw.content(c, text(size: 8.4pt, fill: blue, weight: "bold")[外交部], anchor: "center")
      draw.content((0, -2.18), text(size: 7.3pt, fill: soft)[注：外交部在横向上连接并协调各职能部门。], anchor: "center")
    }) <fig-6-2>],
)

// ---------- 图 6.3：HpN 模型 ----------
#let fig-6-3() = fig-block(
  "6.3", [层级加网络（HpN）模型：国际政府间组织治理跨国治理网络（TGN）],
  [#canvas(length: 1.15cm, {
      // 上层：IIGO 政治决定
      draw.rect((-2.65, 0.55), (2.65, 2.05), fill: none, stroke: (paint: blue2, thickness: 0.75pt, dash: "dashed"), radius: 0.05)
      draw.content((0, 1.78), text(size: 8pt, fill: blue, weight: "bold")[国际政府间组织（IIGO）层面：政治决定], anchor: "center")
      let xs = (-1.9, 0, 1.9)
      for (i, x) in xs.enumerate() {
        box(x, 1.05, 1.25, 0.5, [政府首脑 #(i + 1)], fill: rgb("#eef4f6"), stroke-col: blue)
      }
      arrow((-1.27, 1.05), (-0.63, 1.05), col: blue)
      arrow((0.63, 1.05), (1.27, 1.05), col: blue)
      draw.line((-2.35, 1.45), (0, 1.68), (2.35, 1.45), stroke: (paint: blue2, thickness: 0.7pt), mark: (end: "stealth", scale: 0.4))
      // 下层：TGN 技术实施
      draw.rect((-2.65, -2.05), (2.65, -0.55), fill: none, stroke: (paint: blue2, thickness: 0.75pt, dash: "dashed"), radius: 0.05)
      draw.content((0, -1.78), text(size: 8pt, fill: blue, weight: "bold")[跨国治理网络（TGN）：技术实施], anchor: "center")
      for (i, x) in xs.enumerate() {
        box(x, -1.05, 1.25, 0.5, [职能部门 #(i + 1)], fill: rgb("#f3f0e8"), stroke-col: accent3)
      }
      arrow((-1.27, -1.05), (-0.63, -1.05), col: accent3)
      arrow((0.63, -1.05), (1.27, -1.05), col: accent3)
      // 层间双向联系
      for x in xs {
        arrow((x, 0.78), (x, -0.78), col: soft, double: true)
      }
      draw.content((0, -2.32), text(size: 7.1pt, fill: soft)[注：纵向双向箭头表示政治授权与技术反馈；上层为政治决定，下层为技术实施。], anchor: "center")
    }) <fig-6-3>],
)

// ---------- 图 10.1：清洁能源治理模式的演进 ----------
#let fig-10-1() = fig-block(
  "10.1", [清洁能源治理模式的演进],
  [#canvas(length: 0.4cm, {
      let total = (0, 0.3, 1.0, 1.5, 1.8, 2.2, 2.6, 3.2, 3.7, 4.2, 4.8, 5.5, 6.3, 7.0, 7.8, 8.8, 10.0, 11.4, 13.0, 15.0, 19.0, 22.5, 25.0, 26.5, 28.5, 31.0, 45.0, 60.0)
      let x0 = 3.2
      let y0 = 1.2
      let sy = 0.32
      let w = 24.0
      // 网格与纵轴刻度
      for v in (0, 10, 20, 30, 40, 50, 60) {
        draw.line((x0, y0 + v * sy), (x0 + w, y0 + v * sy), stroke: (paint: luma(215), thickness: 0.45pt))
        draw.content((x0 - 0.3, y0 + v * sy), text(size: 6.2pt, fill: soft)[#v], anchor: "east")
      }
      // 堆叠柱（近似复现原图走势）
      for (i, tot) in total.enumerate() {
        let pub = calc.round(tot * 0.35, digits: 2)
        let priv = calc.round(tot * 0.20, digits: 2)
        let part = calc.max(0, tot - pub - priv)
        let x = x0 + i * 0.86
        if pub > 0 {
          draw.rect((x, y0), (x + 0.80, y0 + pub * sy), fill: rgb("#7f7f7f"), stroke: none)
        }
        if priv > 0 {
          draw.rect((x, y0 + pub * sy), (x + 0.80, y0 + (pub + priv) * sy), fill: rgb("#c9c9c9"), stroke: none)
        }
        if part > 0 {
          draw.rect((x, y0 + (pub + priv) * sy), (x + 0.80, y0 + tot * sy), fill: rgb("#8f8f8f"), stroke: none)
        }
      }
      // 坐标轴
      draw.line((x0, y0), (x0 + w, y0), stroke: 0.7pt + ink)
      draw.line((x0, y0), (x0, y0 + 60 * sy + 0.4), stroke: 0.7pt + ink)
      draw.content((x0 + w + 1.15, y0 + 30 * sy), text(size: 6.8pt, fill: ink)[累计倡议数量], anchor: "center")
      draw.content((x0 + 4.3, y0 - 0.55), text(size: 6.4pt, fill: soft)[1990—2000], anchor: "center")
      draw.content((x0 + 12.9, y0 - 0.55), text(size: 6.4pt, fill: soft)[2001—2010], anchor: "center")
      draw.content((x0 + 20.5, y0 - 0.55), text(size: 6.4pt, fill: soft)[2011—2017], anchor: "center")
      // 左侧类别标签
      draw.content((1.35, y0 + 20.3), text(size: 7pt, fill: blue, weight: "bold")[国际制度], anchor: "center")
      draw.content((1.35, y0 + 17.4), text(size: 7pt, fill: blue, weight: "bold")[混合安排], anchor: "center")
      draw.content((1.35, y0 + 8.5), text(size: 7pt, fill: blue, weight: "bold")[跨国网络], anchor: "center")
      // 国际制度里程碑
      let top-ms = (
        (2.2, [1992：#linebreak()UNFCCC／GEF]),
        (6.9, [1997：#linebreak()京都议定书]),
        (11.6, [1999：#linebreak()IEA 可再生小组]),
        (16.8, [2009：#linebreak()IRENA]),
        (22.1, [2015：#linebreak()巴黎协定]),
      )
      for (xx, t) in top-ms {
        box(x0 + xx, y0 + 20.3, 4.35, 1.65, t, fill: white, stroke-col: soft, size: 5.7pt)
      }
      // 混合安排里程碑
      let mid-ms = (
        (8.45, [2008：#linebreak()世行 CIF]),
        (11.25, [2009：#linebreak()IPEEC]),
        (14.05, [2010：#linebreak()GCF]),
        (16.85, [2011：#linebreak()SEforALL]),
        (19.65, [2013：#linebreak()CTCN]),
        (22.45, [2015：#linebreak()SDG7]),
      )
      for (xx, t) in mid-ms {
        box(x0 + xx, y0 + 17.4, 2.7, 1.65, t, fill: white, stroke-col: blue2, size: 5.4pt)
      }
    }) <fig-10-1>],
  note: [资料来源：作者根据“跨国清洁能源数据库”（1990—2018 年）绘制。图例：深灰＝公共，浅灰＝私人，中灰＝伙伴关系。],
)

// ---------- 图 11.1：对联合国的信心 ----------
#let fig-11-1() = fig-block(
  "11.1", [对联合国的信心，1994—2019 年],
  [#image("../figures/fig-11-1.png", width: 100%) <fig-11-1>],
  note: [说明：作者根据世界价值观调查（WVS）第 3—7 波数据绘制。],
)

// ---------- 图 11.2：对欧盟的信任 ----------
#let fig-11-2() = fig-block(
  "11.2", [对欧盟的信任，2003—2019 年],
  [#image("../figures/fig-11-2.png", width: 100%) <fig-11-2>],
  note: [说明：作者根据欧盟委员会《欧洲晴雨表》第 59—91 期数据绘制。],
)

// ---------- 图 11.3–11.5：柱状图助手 ----------
#let bar-single(cats, vals, colors, label-map: ()) = {
  let n = cats.len()
  let step = 1.15
  let x0 = 0.75
  let y0 = 1.1
  let sy = 1.55
  for v in (0, 0.5, 1, 1.5, 2, 2.5, 3) {
    draw.line((x0 - 0.25, y0 + v * sy), (x0 + n * step, y0 + v * sy), stroke: (paint: luma(215), thickness: 0.45pt))
    draw.content((x0 - 0.45, y0 + v * sy), text(size: 6.3pt, fill: soft)[#v], anchor: "east")
  }
  for (i, v) in vals.enumerate() {
    let x = x0 + i * step + 0.28
    draw.rect((x, y0), (x + 0.55, y0 + v * sy), fill: colors.at(i), stroke: none)
    draw.content((x + 0.275, y0 - 0.32), text(size: 6.2pt, fill: ink, rotate(-38deg)[#cats.at(i)]), anchor: "center")
  }
  draw.line((x0 - 0.25, y0), (x0 + n * step, y0), stroke: 0.6pt + ink)
  draw.line((x0 - 0.25, y0), (x0 - 0.25, y0 + 3 * sy + 0.15), stroke: 0.6pt + ink)
}

#let bar-double(cats, v1, v2, rotate: 0deg) = {
  let n = cats.len()
  let step = 1.65
  let x0 = 0.75
  let y0 = 1.1
  let sy = 1.35
  for v in (0, 0.5, 1, 1.5, 2, 2.5, 3) {
    draw.line((x0 - 0.25, y0 + v * sy), (x0 + n * step, y0 + v * sy), stroke: (paint: luma(215), thickness: 0.45pt))
    draw.content((x0 - 0.45, y0 + v * sy), text(size: 6.1pt, fill: soft)[#v], anchor: "east")
  }
  for (i, a) in v1.enumerate() {
    let x = x0 + i * step + 0.15
    let b = v2.at(i)
    draw.rect((x, y0), (x + 0.52, y0 + a * sy), fill: graybar, stroke: none)
    draw.rect((x + 0.55, y0), (x + 1.07, y0 + b * sy), fill: blackbar, stroke: none)
    draw.content((x + 0.53, y0 - 0.3), text(size: 5.9pt, fill: ink)[#cats.at(i)], anchor: "center")
  }
  draw.line((x0 - 0.25, y0), (x0 + n * step, y0), stroke: 0.6pt + ink)
  draw.line((x0 - 0.25, y0), (x0 - 0.25, y0 + 3 * sy + 0.15), stroke: 0.6pt + ink)
}

#let fig-11-3() = fig-block(
  "11.3", [精英对国际组织与新型治理形式的信心],
  [#canvas(length: 0.85cm, {
      let cats = ("KP", "G20", "UNSC", "IMF", "FSC", "WTO", "WB", "ICANN", "UN", "UNFCCC", "ICC", "WHO")
      let vals = (1.40, 1.48, 1.50, 1.50, 1.60, 1.58, 1.58, 1.70, 1.80, 1.80, 1.80, 2.10)
      let cols = (blackbar, blackbar, graybar, graybar, blackbar, graybar, graybar, blackbar, graybar, graybar, graybar, graybar)
      bar-single(cats, vals, cols)
    }) <fig-11-3>],
  note: [资料来源：LegGov 精英调查。灰色柱表示国际组织，黑色柱表示非国际组织；量表从“非常有信心”（3）到“相当有信心”（2）、“不太有信心”（1）和“完全没有信心”（0）。总样本 N = 860。],
)

#let fig-11-4() = fig-block(
  "11.4", [按国家分列的精英信心：国际组织对新型治理形式],
  [#canvas(length: 0.85cm, {
      let cats = ("全样本", "巴西", "德国", "菲律宾", "俄罗斯", "南非", "美国", "全球")
      let io = (1.70, 1.85, 1.80, 1.77, 1.60, 1.42, 1.70, 1.80)
      let nio = (1.50, 1.76, 1.50, 1.32, 1.62, 1.20, 1.57, 1.68)
      bar-double(cats, io, nio)
    }) <fig-11-4>],
  note: [资料来源：LegGov 精英调查。灰色柱表示国际组织，黑色柱表示非国际组织；量表含义同图 11.3。总样本 N = 860；各国样本量从 108 到 138 不等。],
)

#let fig-11-5() = fig-block(
  "11.5", [按部门分列的精英信心：国际组织对新型治理形式],
  [#canvas(length: 0.85cm, {
      let cats = ("全样本", "党派政治", "官僚", "公民社会", "媒体", "商界", "研究界", "GGI 官员")
      let io = (1.70, 1.65, 1.85, 1.55, 1.66, 1.78, 1.70, 1.90)
      let nio = (1.50, 1.40, 1.56, 1.48, 1.62, 1.42, 1.52, 1.85)
      bar-double(cats, io, nio)
    }) <fig-11-5>],
  note: [资料来源：LegGov 精英调查。灰色柱表示国际组织，黑色柱表示非国际组织；量表含义同图 11.3。],
)
