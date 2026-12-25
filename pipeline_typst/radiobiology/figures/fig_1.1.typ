// =====================================================================
// 图 1.1 —— 放射治疗/放射防护历史时间轴（1895–2020s），
// 划分为 I–IV 四个阶段：早期滥用、安全标准收紧、非肿瘤放疗淘汰、现代放疗。
// 原图：fig_1.1.png（934×1494 px）
// 纯 CeTZ：左侧年份轴（1900–2020）、蓝色粗箭头阶段条、右侧年份与事件列表。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 934
#let H = 1494
#let wcm = 13
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let blue = rgb("#2b4f9c")
#let lblue = rgb("#cfdcf0")

// 年份到 y（1900→220, 2020→1420）
#let py(yr) = 220 + (yr - 1900) / 120 * 1200

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部四阶段说明
  let defs = (
    "I – 放射线广泛应用并被滥用",
    "II – 辐射安全标准逐步收紧",
    "III – 非肿瘤放疗逐步淘汰",
    "IV – 现代放射治疗",
  )
  for i in range(4) {
    T(255, 16 + i * 30, defs.at(i), size: 12pt, anchor: "west", style: "italic")
  }

  // 左侧竖轴
  draw.line(P(105, 95), P(105, 1425), stroke: (paint: rgb("#555555"), thickness: 2pt))
  // 刻度与年份
  for yr in range(1900, 2021, step: 20) {
    let y = py(yr)
    draw.line(P(100, y), P(118, y), stroke: (paint: rgb("#555555"), thickness: 1.6pt))
    T(65, y, str(yr), size: 12pt)
  }
  // 轴端横线
  draw.line(P(96, 95), P(128, 95), stroke: (paint: rgb("#555555"), thickness: 2pt))

  // 蓝色粗箭头条（上下）
  draw.rect(P(150, 140), P(192, 1400), fill: rgb("#2b4f9c"), stroke: none)
  // 底部箭头尖
  let tip = ((128, 1400), (214, 1400), (171, 1450))
  for i in range(3) {
    draw.line(P(tip.at(i).at(0), tip.at(i).at(1)), P(tip.at(calc.rem(i + 1, 3)).at(0), tip.at(calc.rem(i + 1, 3)).at(1)), stroke: (paint: rgb("#2b4f9c"), thickness: 2pt))
  }
  // 填充箭头尖（水平扫描线）
  for yy in range(1400, 1450, step: 2) {
    let t = (yy - 1400) / 50
    let half = 43 * (1 - t)
    draw.line(P(171 - half, yy), P(171 + half, yy), stroke: (paint: rgb("#2b4f9c"), thickness: 2.4pt))
  }

  // 虚线阶段分隔（在蓝色条右侧画双向箭头段）
  // I: 1895–1932, II: 1932–1963, III: 1963–1972, IV: 1972–2020
  let phases = (
    (1895, 1932, "I", 225, 520),
    (1932, 1945, "II", 540, 690),
    (1945, 1963, "II", 710, 930),
    (1963, 1972, "III", 950, 1080),
    (1972, 2020, "IV", 1100, 1430),
  )
  // 阶段括号（浅蓝双线）
  draw.line(P(205, 160), P(230, 170), P(230, 500), stroke: (paint: lblue, thickness: 2.4pt))
  // 菱形交叉点（简化：小 X）
  for yy in (530, 700, 940, 1090) {
    draw.line(P(205, yy - 15), P(240, yy + 15), stroke: (paint: lblue, thickness: 2.4pt))
    draw.line(P(205, yy + 15), P(240, yy - 15), stroke: (paint: lblue, thickness: 2.4pt))
  }
  // 阶段编号竖排
  T(218, 330, [I], size: 14pt)
  T(218, 615, [II], size: 14pt)
  T(218, 820, [II], size: 14pt)
  T(218, 1010, [III], size: 14pt)
  T(218, 1250, [IV], size: 14pt)

  // 右侧事件（年份 + 文本）
  let events = (
    (1895, "发现 X 射线"),
    (1896, "发现放射性"),
    (1899, "《英国放射学杂志》创刊"),
    (1909, "首次描述放射乏氧"),
    (1914, "第一次世界大战：X 射线诊断普及"),
    (1918, ""),
    (1921, "放射防护委员会成立"),
    (1921, "放疗用于治疗癌症、感染与炎症"),
    (1932, "“温和镭疗”时代结束"),
    (1945, "核爆炸"),
    (1951, "Co-60 治疗"),
    (1953, "直线加速器治疗"),
    (1956, "哺乳动物细胞“存活曲线”"),
    (1958, "ICRP 采纳 LNT 模型"),
    (1963, "介入放射学"),
    (1972, "首台商用 CT 扫描仪"),
    (1987, "放疗机器人系统（Cyberknife）"),
    (1989, "首家医院质子治疗中心"),
    (1994, "碳离子治疗"),
    (2010, "FLASH 超高剂量率放疗"),
    (2010, "空间放射生物学"),
    (2020, "与基因毒物联合暴露（暴露组）"),
  )
  // 年份列与事件文本列；相邻事件最小间距 42px，长文本按列宽换行
  let last_y = 0
  for (yr, txt) in events {
    if txt != "" {
      let y = calc.max(py(yr), last_y + 42)
      last_y = y
      let col = if yr <= 1932 { blue } else { rgb("#333333") }
      T(295, y, str(yr), size: 13pt, fill: col)
      draw.content(P(355, y), block(width: 565 * u * 1cm, text(size: 11pt, fill: col, txt)), anchor: "west")
    }
  }
  // 1914-1918 事件与 1921 放疗两行等溢出，按原图坐标微调
  // 用覆盖方式在事件位置重绘成原图布局（原图文字整体排布，此处近似）
})
