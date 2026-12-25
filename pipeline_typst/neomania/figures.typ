// CeTZ 重绘的关键图（中文标注；依据原书图示重绘）
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#2b2b2b")
#let blue = rgb("#2e6da4")
#let lblue = rgb("#dce8f3")
#let red = rgb("#b3392e")
#let lred = rgb("#f8e3df")
#let green = rgb("#4a7c59")
#let soft = luma(105)
#let orange = rgb("#d98e32")
#let dk = rgb("#315d86")

// 折线/曲线
#let pline(pts, col: blue, thick: 0.9pt, dash: none, mark: none) = {
  let st = (paint: col, thickness: thick)
  if dash != none { st.insert("dash", dash) }
  if mark != none {
    draw.line(..pts, stroke: st, mark: (end: mark, scale: 0.55, fill: col))
  } else {
    draw.line(..pts, stroke: st)
  }
}

#let axes(x0, y0, x1, y1, xticks: (), yticks: (), col: luma(80)) = {
  draw.line((x0, y0), (x1, y0), stroke: (paint: col, thickness: 0.6pt))
  draw.line((x0, y0), (x0, y1), stroke: (paint: col, thickness: 0.6pt))
  for (x, lab) in xticks {
    draw.line((x, y0), (x, y0 - 0.12), stroke: (paint: col, thickness: 0.5pt))
    draw.content((x, y0 - 0.36), text(size: 6.6pt, fill: ink, lab), anchor: "center")
  }
  for (y, lab) in yticks {
    draw.line((x0, y), (x0 - 0.12, y), stroke: (paint: col, thickness: 0.5pt))
    draw.content((x0 - 0.22, y), text(size: 6.2pt, fill: ink, lab), anchor: "east")
  }
}

// ---------- 图 1.1：是否尝试发表复现研究 ----------
#let fig-1-1() = {
  block(width: 100%, {
    align(center, text(size: 10.5pt, weight: "bold")[你曾尝试发表复现研究吗？])
    v(0.15em)
    align(center, text(size: 8.2pt, fill: luma(70))[尽管只有少数受访者尝试发表复现研究，但许多人成功发表了论文。])
    v(0.35em)
    align(center, canvas(length: 1cm, {
      // legend
      draw.rect((8.6, 6.55), (8.9, 6.85), fill: blue, stroke: none)
      draw.content((9.0, 6.7), text(size: 7.6pt)[已发表], anchor: "west")
      draw.rect((10.6, 6.55), (10.9, 6.85), fill: orange, stroke: none)
      draw.content((11.0, 6.7), text(size: 7.6pt)[未能发表], anchor: "west")
      // axis baseline and grid
      for v in (0, 10, 20, 30) {
        let x = 1.6 + v * 0.28
        draw.line((x, 1.0), (x, 5.9), stroke: (paint: luma(220), thickness: 0.4pt))
        draw.content((x, 0.72), text(size: 6.8pt, fill: soft)[#v%], anchor: "center")
      }
      draw.line((1.6, 1.0), (1.6, 5.9), stroke: (paint: luma(70), thickness: 0.6pt))
      // group labels
      draw.content((0.2, 4.55), text(size: 8.4pt)[*成功复现*], anchor: "west")
      draw.content((0.2, 2.35), text(size: 8.4pt)[*未成功复现*], anchor: "west")
      // bars: 24, 12 ; 13, 10
      draw.rect((1.6, 4.65), (1.6 + 24 * 0.28, 4.95), fill: blue, stroke: none)
      draw.content((1.6 + 24 * 0.28 + 0.12, 4.8), text(size: 7.2pt)[24%], anchor: "west")
      draw.rect((1.6, 4.25), (1.6 + 12 * 0.28, 4.55), fill: orange, stroke: none)
      draw.content((1.6 + 12 * 0.28 + 0.12, 4.4), text(size: 7.2pt)[12%], anchor: "west")
      draw.rect((1.6, 2.45), (1.6 + 13 * 0.28, 2.75), fill: blue, stroke: none)
      draw.content((1.6 + 13 * 0.28 + 0.12, 2.6), text(size: 7.2pt)[13%], anchor: "west")
      draw.rect((1.6, 2.05), (1.6 + 10 * 0.28, 2.35), fill: orange, stroke: none)
      draw.content((1.6 + 10 * 0.28 + 0.12, 2.2), text(size: 7.2pt)[10%], anchor: "west")
      draw.content((5.4, 0.1), text(size: 7.4pt, fill: soft)[受访者比例], anchor: "center")
    }))
  })
}

// ---------- 图 1.2：四阶段科学活动模型 ----------
#let fig-1-2() = canvas(length: 1cm, {
  // red area
  draw.rect((4.35, 0.55), (12.6, 6.55), fill: lred, stroke: (paint: red, thickness: 0.8pt))
  draw.content((11.6, 6.18), text(size: 8pt, fill: red, weight: "bold")[红区：提升知识稳健性的活动], anchor: "east")
  // arrow
  let pts = ((0.75, 1.15), (2.2, 1.05), (4.4, 1.4), (6.8, 2.15), (9.2, 3.35), (11.1, 4.95), (12.25, 6.0))
  draw.line(..pts, stroke: (paint: ink, thickness: 1.5pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  draw.content((9.6, 5.55), text(size: 7.8pt, fill: ink)[知识稳健性递增], anchor: "center")
  // stage 1
  draw.circle((0.75, 1.15), radius: 0.28, fill: blue, stroke: none)
  draw.content((0.75, 0.55), text(size: 7.8pt)[观察与识别新的经验现象], anchor: "center")
  // stage 2
  draw.circle((5.05, 1.55), radius: 0.28, fill: blue, stroke: none)
  draw.content((6.1, 2.75), text(size: 8pt, weight: "bold")[信度与内部效度评估], anchor: "center")
  draw.content((6.1, 0.85), text(size: 7.2pt, fill: red)[复现危机；方法论与测量危机], anchor: "center")
  // stage 3
  draw.circle((8.35, 2.95), radius: 0.28, fill: blue, stroke: none)
  draw.content((8.35, 4.1), text(size: 8pt, weight: "bold")[外部效度评估], anchor: "center")
  draw.content((9.1, 1.55), text(size: 7.2pt, fill: red)[可推广性危机；适用性危机], anchor: "center")
  // stage 4
  draw.circle((11.55, 5.0), radius: 0.28, fill: blue, stroke: none)
  draw.content((11.55, 4.25), text(size: 8pt, weight: "bold")[理论发展], anchor: "center")
  draw.content((11.55, 3.65), text(size: 7.2pt, fill: red)[理论危机], anchor: "center")
})

// ---------- 图 2.1：新颖性词汇相对频率（四联图） ----------
#let panel-line(title, ymax, xmax, pts, col: blue) = canvas(length: 1cm, {
  draw.content((3.2, 4.35), text(size: 8.4pt, weight: "bold")[#title], anchor: "center")
  axes(0.75, 0.55, 6.1, 3.85,
    xticks: ((0.75, "1975"), (2.3, "1990"), (3.9, "2005"), (5.55, "2014")),
    yticks: ((0.55, "0"), (2.2, str(calc.round(ymax / 2)), ), (3.85, str(ymax))))
  let mapped = pts.map(((x, y)) => (0.75 + (x - 1975) / (2014 - 1975) * (xmax - 0.75), 0.55 + y / ymax * 3.3))
  draw.line(..mapped, stroke: (paint: col, thickness: 0.9pt))
  draw.content((3.4, 0.08), text(size: 6.6pt, fill: soft)[年份], anchor: "center")
  draw.content((-0.14, 2.2), text(size: 6.4pt, fill: soft)[相对频率], anchor: "center", angle: 90deg)
})

#let fig-2-1() = {
  let d1 = ((1975, 0), (1980, 70), (1985, 160), (1990, 240), (1995, 430), (2000, 640), (2005, 880), (2010, 1320), (2014, 2380))
  let d2 = ((1975, 10), (1980, 25), (1985, 35), (1990, 95), (1995, 150), (2000, 390), (2002, 760), (2004, 1380), (2006, 620), (2008, 1480), (2010, 1880), (2012, 2240), (2014, 2440))
  let d3 = ((1975, 0), (1980, 70), (1985, 140), (1990, 290), (1995, 680), (2000, 1260), (2005, 2150), (2010, 3080), (2014, 3700))
  let d4 = ((1975, 15), (1980, 45), (1985, 95), (1990, 190), (1995, 390), (2000, 880), (2003, 1950), (2006, 2580), (2009, 2980), (2012, 4260), (2014, 4780))
  block(width: 100%, {
    grid(columns: (1fr, 1fr), column-gutter: 0.2em, row-gutter: 0.1em,
      panel-line([创新（innovative）], 2600, 6.1, d1),
      panel-line([突破性（groundbreaking）], 2600, 6.1, d2),
      panel-line([新颖（novel）], 4000, 6.1, d3),
      panel-line([前所未有（unprecedented）], 5000, 6.1, d4),
    )
  })
}

// ---------- 图 2.2：Google Ngram 中“innovation”的频率 ----------
#let fig-2-2() = canvas(length: 1cm, {
  let pts = ((1800, 0.00045), (1810, 0.00052), (1820, 0.00058), (1830, 0.00045), (1840, 0.00040), (1850, 0.00033), (1860, 0.00025), (1870, 0.00020), (1880, 0.00017), (1890, 0.00015), (1900, 0.00014), (1910, 0.00015), (1920, 0.00016), (1930, 0.00017), (1940, 0.00019), (1950, 0.00021), (1960, 0.00032), (1970, 0.00048), (1980, 0.00070), (1990, 0.00092), (2000, 0.00112), (2005, 0.00175), (2010, 0.00265), (2015, 0.00328), (2019, 0.00340))
  let mx = 15.2; let my = 6.4
  axes(1.1, 0.9, mx, my,
    xticks: ((1.1, "1800"), (4.1, "1850"), (7.1, "1900"), (10.1, "1950"), (13.1, "2000"), (15.0, "2019")),
    yticks: ((0.9, "0.00000%"), (2.28, "0.00100%"), (3.65, "0.00200%"), (5.03, "0.00300%"), (6.4, "0.00400%")))
  let mapped = pts.map(((x, y)) => (1.1 + (x - 1800) / 219 * (mx - 1.1), 0.9 + y / 0.004 * (my - 0.9)))
  draw.line(..mapped, stroke: (paint: blue, thickness: 1.0pt))
  draw.content(((mx + 1.1) / 2, 0.28), text(size: 7.4pt, fill: soft)[年份], anchor: "center")
})

// ---------- 图 3.1：美国大学获授专利数量 ----------
#let fig-3-1() = canvas(length: 1cm, {
  let x0 = 0.9; let y0 = 0.8; let x1 = 15.6; let y1 = 7.0
  axes(x0, y0, x1, y1,
    xticks: ((1.37, "1960"), (3.84, "1965"), (6.32, "1970"), (8.79, "1975"), (11.27, "1980"), (13.74, "1985"), (16.0, "1990")),
    yticks: ((0.8, "0"), (2.84, "1000"), (4.89, "2000"), (6.93, "3000")))
  // draw to 1997 only but axis to 2000
  let xp(y) = 1.37 + (y - 1960) / 40 * (x1 - 1.37)
  let yp(v) = y0 + v / 3500 * (y1 - y0)
  let c1 = ((1963, 5), (1964, 18), (1965, 28), (1966, 38), (1967, 52), (1968, 62), (1969, 75), (1970, 88), (1971, 100), (1972, 112), (1973, 122), (1974, 145), (1975, 165), (1976, 185), (1977, 205), (1978, 225), (1979, 140), (1980, 290), (1981, 315), (1982, 350), (1983, 390), (1984, 440))
  let c2 = ((1985, 510), (1986, 730), (1987, 790), (1988, 830), (1989, 1170), (1990, 1210), (1991, 1400), (1992, 1540), (1993, 1660), (1994, 1780), (1995, 1960), (1996, 2180), (1997, 2420))
  // fits
  draw.line((xp(1963), yp(0)), (xp(1986), yp(470)), stroke: (paint: red, thickness: 0.8pt, dash: "dashed"))
  draw.line((xp(1985), yp(430)), (xp(1999), yp(2750)), stroke: (paint: red, thickness: 0.8pt, dash: "dashed"))
  for (yr, v) in c1 {
    draw.circle((xp(yr), yp(v)), radius: 0.10, fill: ink, stroke: none)
  }
  for (yr, v) in c2 {
    let p = (xp(yr), yp(v))
    draw.rect((p.at(0) - 0.10, p.at(1) - 0.10), (p.at(0) + 0.10, p.at(1) + 0.10), fill: red, stroke: none)
  }
  draw.content(((x0 + x1) / 2, 0.18), text(size: 7.4pt, fill: soft)[年份], anchor: "center")
  draw.content((0.12, (y0 + y1) / 2), text(size: 7.4pt, fill: soft)[美国大学每年获授专利数], anchor: "center", angle: 90deg)
})

// ---------- 图 4.1：各学科数据集下载量分布（21 个小图） ----------
#let mini-panel(name) = canvas(length: 1cm, {
  draw.content((1.95, 2.18), text(size: 6.4pt, weight: "bold")[#name], anchor: "center")
  draw.line((0.32, 0.28), (3.55, 0.28), stroke: (paint: soft, thickness: 0.45pt))
  draw.line((0.32, 0.28), (0.32, 1.92), stroke: (paint: soft, thickness: 0.45pt))
  // heavy-tailed decay polyline
  let pts = range(0, 28).map(i => {
    let u = i / 27
    let yv = 0.02 + 1.52 * calc.pow(1 - u, 6) + 0.12 * calc.pow(1 - u, 2)
    (0.32 + u * 3.2, 0.28 + yv)
  })
  draw.line(..pts, stroke: (paint: blue, thickness: 0.55pt))
})

#let fig-4-1() = {
  let names = (
    "工程学", "物理学", "心理学",
    "社会科学", "未分类", "地球与环境科学",
    "化学", "元科学", "天文学、天体物理与空间科学",
    "生物科学", "人文学科", "信息与计算科学",
    "数学", "健康科学", "创意艺术与写作研究",
    "技术", "建筑环境与设计", "商业、管理与旅游服务",
    "人类社会研究", "语言、传播与文化", "农业与兽医科学",
  )
  block(width: 100%, {
    grid(columns: (1fr, 1fr, 1fr), column-gutter: 0.15em, row-gutter: 0.05em,
      ..names.map(n => mini-panel(n))
    )
    v(0.2em)
    align(center, text(size: 7.2pt, fill: soft)[每个小图的横轴为数据集标识，纵轴为下载量（原图纵轴标注为“views”）；曲线均为重尾分布，多数数据集几乎无人下载。])
  })
}

// ---------- 图 5.1：库恩的科学循环 ----------
#let fig-5-1() = canvas(length: 1cm, {
  // left normal science
  draw.content((0.2, 4.3), text(size: 11pt, weight: "bold")[常规科学], anchor: "west")
  draw.content((0.2, 3.35), text(size: 8pt)[缓慢、新颖性少，是科学工作的大宗], anchor: "west")
  // right revolutionary science
  draw.content((7.7, 4.55), text(size: 10.5pt, weight: "bold")[革命科学], anchor: "center")
  draw.content((7.7, 3.65), text(size: 8pt)[快速、依赖新颖性，且较为罕见], anchor: "center")
  // top arc arrow left->right
  let top = range(0, 21).map(i => {
    let u = i / 20
    (3.4 + u * 3.6, 5.25 + 0.62 * calc.sin(u * calc.pi))
  })
  draw.line(..top, stroke: (paint: ink, thickness: 1.5pt), mark: (end: "stealth", scale: 0.75, fill: ink))
  // bottom arc arrow right->left
  let bot = range(0, 21).map(i => {
    let u = i / 20
    (8.0 - u * 3.6, 2.75 - 0.55 * calc.sin(u * calc.pi))
  })
  draw.line(..bot, stroke: (paint: ink, thickness: 1.5pt), mark: (end: "stealth", scale: 0.75, fill: ink))
})

// ---------- 图 6.1：OMERACT 方法论的三个阶段 ----------
#let fig-6-1() = canvas(length: 1cm, {
  let sb = rgb("#9dbfe3"); let lb = rgb("#cfe0f1"); let dk = rgb("#315d86")
  // stage 1: generating
  draw.circle((1.55, 4.05), radius: 0.62, fill: lb, stroke: none)
  draw.content((1.55, 4.05), text(size: 6.8pt)[既有实践], anchor: "center")
  draw.circle((0.85, 2.95), radius: 0.32, fill: lb, stroke: none)
  draw.circle((2.55, 3.25), radius: 0.6, fill: lb, stroke: none)
  draw.content((2.55, 3.25), text(size: 6.8pt)[焦点小组], anchor: "center")
  draw.circle((1.55, 2.25), radius: 0.62, fill: lb, stroke: none)
  draw.content((1.55, 2.25), text(size: 6.8pt)[定性研究], anchor: "center")
  // stage 2: agreeing
  draw.circle((5.68, 3.35), radius: 0.82, fill: lb, stroke: none)
  draw.circle((7.02, 3.35), radius: 0.82, fill: sb, stroke: none)
  draw.content((5.58, 3.35), text(size: 7.0pt)[工作组], anchor: "center")
  draw.content((7.18, 3.35), text(size: 7.0pt)[德尔菲法], anchor: "center")
  // stage 3: voting onion
  draw.circle((10.8, 3.35), radius: 1.08, fill: dk, stroke: none)
  draw.circle((10.8, 3.35), radius: 0.83, fill: rgb("#8fbd5a"), stroke: none)
  draw.circle((10.8, 3.35), radius: 0.58, fill: lb, stroke: none)
  draw.content((10.8, 3.50), text(size: 6.6pt, weight: "bold")[OMERACT], anchor: "center")
  draw.content((10.8, 3.12), text(size: 6.4pt)[洋葱模型], anchor: "center")
  // separators
  draw.line((3.95, 5.4), (4.6, 3.35), (3.95, 1.3), stroke: (paint: sb, thickness: 2pt))
  draw.line((8.9, 5.4), (9.55, 3.35), (8.9, 1.3), stroke: (paint: sb, thickness: 2pt))
  // labels
  draw.content((1.7, 0.85), text(size: 9.5pt, weight: "bold")[生成], anchor: "center")
  draw.content((6.0, 0.85), text(size: 9.5pt, weight: "bold")[达成一致], anchor: "center")
  draw.content((10.8, 0.85), text(size: 9.5pt, weight: "bold")[投票], anchor: "center")
})

// ---------- 图 6.2：资助者方案示意 ----------
#let fig-6-2() = {
  block(width: 100%, {
    align(center, canvas(length: 1cm, {
      draw.rect((1.4, 3.55), (11.6, 4.85), fill: lblue, stroke: (paint: blue, thickness: 0.8pt), radius: 0.08)
      draw.content((6.5, 4.2), text(size: 8.4pt, weight: "bold")[共识会议（自下而上）：研究者与利益相关者确定并发展研究纲领], anchor: "center")
      // small flow dots
      for (i, t) in ("观察新现象", "稳健性检验", "外部效度", "理论发展").enumerate() {
        draw.circle((3.1 + i * 2.3, 2.75), radius: 0.12, fill: blue, stroke: none)
        draw.content((3.1 + i * 2.3, 2.38), text(size: 6.4pt)[#t], anchor: "center")
      }
      draw.line((2.4, 2.75), (10.7, 2.75), stroke: (paint: soft, thickness: 0.7pt), mark: (end: "stealth", scale: 0.5, fill: soft))
      // big downward arrow
      draw.line((6.5, 1.95), (6.5, 1.35), stroke: (paint: dk, thickness: 2.0pt), mark: (end: "stealth", scale: 0.9, fill: dk))
      draw.content((9.1, 1.65), text(size: 7.4pt, fill: dk)[资助者支持被选中的研究纲领（方案 1–4）], anchor: "center")
    }))
    v(0.25em)
    align(center, {
      set text(size: 7.8pt)
      set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0.3em)
      table(
        columns: (0.95fr, 1.5fr, 1.15fr, 1.05fr, 1.05fr),
        stroke: (x, y) => if y == 0 or y == 5 { (top: 0.7pt + luma(60), bottom: 0.7pt + luma(60)) } else { (bottom: 0.35pt + luma(190)) },
        inset: 4pt,
        align: left + top,
        fill: (x, y) => if y == 0 { rgb("#e8eef5") } else { white },
        table.header(
          [*方案*], [*说明*], [*关键差异*], [*优势*], [*劣势*],
        ),
        [*方案 1* — 整合优先], [沿用现有申报渠道；与选定研究纲领相符的申请获得优先或优待。], [不设单独预算；沿用标准竞争性项目。], [风险低、易于实施、灵活。], [影响有限；对纲领对齐的激励较弱。],
        [*方案 2* — 单独预算（全部纲领）], [为全部选定纲领设立一个单独预算，统一分配；独立小团队申请。], [单独资助渠道，但各纲领共享。], [激励强于方案 1；风险仍相对较低。], [纲领之间相互竞争；每个纲领所得资金有限。],
        [*方案 3* — 每个纲领专属预算], [为每个选定纲领提供长期、充足的专属预算；独立团队可持续申请。], [每个纲领一个资助渠道；持续资助。], [灵活性高；模块化；必要时可中止。], [需要大量资源；行政复杂度上升。],
        [*方案 4* — 大团队联盟], [长期资助研究联盟，由联盟执行纲领的重要部分。], [集中执行；高度协调。], [可承担大规模、相互依赖的项目；承诺强。], [协调成本高、灵活性低；出问题后难以叫停。],
      )
    })
  })
}
