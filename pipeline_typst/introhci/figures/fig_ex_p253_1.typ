// ============================================================
// 练习题图(p253 第 1 题)-- 游戏体验问卷(GEQ-33)的两张统计表
// 上:Table 5 七因子旋转后模式矩阵(33 个题项 × 7 因子 + 共同度 h2),
// 每行加粗数值为该题项所属因子的最高载荷;
// 含"After rotation Sums of Squares"与"% of variance explained"两行。
// 下:Table 7 七个量表的信度分析(ω、95% CI、Cronbach's α、AVE、MSV)。
// 原图:figures/fig_ex_p253_1.png(1485×1732 px);坐标系沿用原图像素(y 向下)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1485
#let H = 1732
#let wcm = 15
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let serif = ("Times New Roman", "Liberation Serif", "Noto Serif SC")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: serif, lang: "en", size: 9.5pt)

// 带粗体标记的数值单元格
#let cell(x, y, s, bold: false, size: 11.5pt, anchor: "center") = {
  draw.content(P(x, y), anchor: anchor,
    text(size: size, fill: ink, weight: if bold { "bold" } else { "regular" }, s))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rule(xa, xb, y, th: 1.4pt) = draw.line(P(xa, y), P(xb, y), stroke: (paint: ink, thickness: th))

  // ==================== Table 5 ====================
  // 列位置:题项文本 x=16;Component 中心 700;MR2..MR7, h2 中心
  let xitem = 16
  let xcomp = 650
  let cx = (772, 862, 952, 1042, 1132, 1222, 1312, 1396)
  let heads = ("MR2", "MR1", "MR5", "MR3", "MR4", "MR6", "MR7", "h2")
  rule(12, 1470, 44, th: 1.5pt)
  // 表头
  cell(xcomp, 28, "Component", bold: true, size: 8pt)
  for (k, h) in heads.enumerate() {
    cell(cx.at(k), 28, h, bold: true, size: 8pt)
  }
  rule(12, 1470, 58, th: 0.8pt)

  // 数据: (题项, 因子, MR2, MR1, MR5, MR3, MR4, MR6, MR7, h2) 其中 "*x" 表示粗体
  let rows = (
    ("15 I was good at it", "Competence", "-.030", ".060", "-.026", "*.798", "-.006", "-.111", ".030", ".739"),
    ("02 I felt skillful", "Competence", "-.043", ".058", ".063", "*.701", "-.019", ".240", "-.051", ".451"),
    ("17 I felt successful", "Competence", "-.073", ".096", ".035", "*.604", ".102", ".011", "-.092", ".697"),
    ("21 I was fast at reaching the game’s targets", "Competence", ".114", ".042", ".122", "*.593", ".005", "-.090", ".067", ".399"),
    ("10 I felt competent", "Competence", ".016", ".170", ".105", "*.491", ".076", "-.042", ".115", ".650"),
    ("19 I felt that I could explore things", "Immersion", "-.025", "-.074", "*.751", ".004", ".030", "-.065", ".032", ".697"),
    ("03 I was interested in the game’s story", "Immersion", ".002", ".050", "*.722", "-.037", "-.045", "-.049", "-.017", ".668"),
    ("18 I felt imaginative", "Immersion", "-.037", "-.027", "*.680", ".023", ".068", ".080", "-.107", ".426"),
    ("27 I found it impressive", "Immersion", ".017", ".177", "*.613", ".025", ".015", ".111", ".005", ".546"),
    ("30 It felt like a rich experience", "Immersion", ".037", ".152", "*.489", ".070", ".136", ".088", ".115", ".518"),
    ("12 It was aesthetically pleasing", "Immersion", "-.050", ".269", "*.337", ".094", ".009", ".018", ".071", ".521"),
    ("31 I lost connection with the outside world", "Flow", ".069", ".047", "-.010", "-.070", "*.850", "-.077", "-.023", ".529"),
    ("13 I forgot everything around me", "Flow", "-.086", "-.128", ".065", ".110", "*.724", ".090", "-.042", ".631"),
    ("25 I lost track of time", "Flow", ".068", ".086", ".033", "-.037", "*.696", "-.023", ".004", ".598"),
    ("05 I was fully occupied with the game", "Flow", ".018", ".069", ".101", ".150", "*.451", ".140", "*.315", ".685"),
    ("28 I was deeply concentrated in the game", "Flow", "-.008", ".066", ".159", ".171", "*.345", ".240", ".282", ".639"),
    ("24 I felt irritable", "Tension", "*.806", ".013", "-.012", "-.014", ".054", "-.011", "-.009", ".595"),
    ("22 I felt annoyed", "Tension", "*.800", "-.004", "-.007", "-.071", ".004", ".048", "-.015", ".693"),
    ("29 I felt frustrated", "Tension", "*.656", ".089", "-.126", "-.131", ".035", ".275", "-.013", ".780"),
    ("23 I felt pressured", "Tension", "*.393", "-.111", "-.044", ".104", ".088", "*.339", ".046", ".597"),
    ("32 I felt time pressure", "Challenge", "*.338", "-.040", "-.007", ".119", ".000", ".253", ".041", ".283"),
    ("11 I thought it was hard", "Challenge", ".116", ".005", ".005", "-.151", ".001", "*.679", "-.088", ".583"),
    ("26 I felt challenged", "Challenge", "-.032", ".134", ".049", ".081", ".059", "*.661", ".085", ".658"),
    ("33 I had to put a lot of effort in to it", "Challenge", ".107", "-.066", ".137", ".109", ".034", "*.563", ".094", ".253"),
    ("07 It gave me a bad mood", "Negative Affect", "*.782", "-.074", ".009", ".059", ".012", "-.078", ".075", ".470"),
    ("09 I found it tiresome", "Negative Affect", "*.505", "-.240", ".113", ".063", "-.043", ".013", "-.114", ".692"),
    ("16 I felt bored", "Negative Affect", "*.455", "-.213", ".015", ".089", "-.043", "-.208", "-.212", ".732"),
    ("08 I thought about other things", "Negative Affect", ".278", ".011", ".102", ".066", "-.241", "-.118", "*-.327", ".467"),
    ("06 I felt happy", "Positive Affect", "-.011", "*.734", ".096", ".097", ".049", ".049", "-.184", ".401"),
    ("04 I thought it was fun", "Positive Affect", "-.041", "*.703", ".111", "-.006", "-.012", ".003", ".273", ".517"),
    ("20 I enjoyed it", "Positive Affect", "-.073", "*.653", ".095", ".073", ".020", ".026", ".184", ".499"),
    ("14 I felt good", "Positive Affect", "-.090", "*.607", ".018", ".213", ".110", ".049", "-.097", ".407"),
    ("01 I felt content", "Positive Affect", "-.088", "*.575", ".003", ".217", ".089", "-.117", "-.115", ".596"),
  )
  let y0 = 88
  let dy = 29.5
  for (i, r) in rows.enumerate() {
    let yy = y0 + i * dy
    cell(xitem, yy, r.at(0), anchor: "west", size: 7.6pt)
    cell(xcomp, yy, r.at(1), size: 7.4pt)
    for k in range(0, 8) {
      let v = r.at(2 + k)
      let b = v.starts-with("*")
      let s = if b { v.slice(1) } else { v }
      cell(cx.at(k), yy, s, bold: b, size: 8pt)
    }
  }
  // 表尾:Sum of Squares 与方差解释率
  let yend = y0 + rows.len() * dy + 4
  rule(12, 1470, yend, th: 0.8pt)
  let sums = ("3.17", "3.70", "3.03", "2.90", "2.61", "2.07", "1.44")
  let vars = ("9.7", "11.2", "9.2", "8.8", "7.9", "6.3", "4.4")
  let ysum = yend + 28
  cell(xitem, ysum, "After rotation Sums of Squares", anchor: "west", size: 7.8pt)
  cell(xitem, ysum + 36, "% of variance explained", anchor: "west", size: 7.8pt)
  for k in range(0, 7) {
    cell(cx.at(k), ysum, sums.at(k), size: 8pt)
    cell(cx.at(k), ysum + 36, vars.at(k), size: 8pt)
  }
  rule(12, 1470, ysum + 60, th: 0.8pt)
  // 表 5 标题
  draw.content(P(W / 2, ysum + 92), anchor: "center",
    text(size: 8.2pt, weight: "bold")[
      Table 5. Rotated pattern matrix of the EFA with 33 items loading on seven factors.
    ])

  // ==================== Table 7 ====================
  let t7 = ysum + 136
  rule(12, 900, t7, th: 1.4pt)
  // 列:名称左,ω, 95% CI, α, AVE, MSV
  let c7 = (430, 585, 780, 940, 1070)
  // 表头(带希腊字母)
  let h7 = ($omega$, "95% CI", [Cronbach’s $alpha$], "AVE", "MSV")
  cell(c7.at(0), t7 + 30, h7.at(0), size: 8.4pt)
  cell(c7.at(1), t7 + 30, h7.at(1), size: 8.4pt)
  cell(c7.at(2), t7 + 30, h7.at(2), size: 8.4pt)
  cell(c7.at(3), t7 + 30, h7.at(3), size: 8.4pt)
  cell(c7.at(4), t7 + 30, h7.at(4), size: 8.4pt)
  rule(12, 1140, t7 + 48, th: 0.8pt)
  let rows7 = (
    ("Immersion", ".85", "[.83,.87]", ".85", ".48", ".54"),
    ("Flow", ".86", "[.84,.88]", ".86", ".54", ".51"),
    ("Competence", ".86", "[.83,.86]", ".85", ".54", ".60"),
    ("Tension", ".82", "[.79,.85]", ".82", ".55", ".75"),
    ("Challenge", ".71", "[.67,.74]", ".57", ".38", ".42"),
    ("Positive affect", ".91", "[.89,.92]", ".91", ".66", ".60"),
    ("Negative affect", ".69", "[.64,.74]", ".68", ".31", ".75"),
  )
  let y70 = t7 + 80
  let dy7 = 31
  for (i, r) in rows7.enumerate() {
    let yy = y70 + i * dy7
    cell(xitem, yy, r.at(0), anchor: "west", size: 8pt)
    for k in range(0, 5) {
      cell(c7.at(k), yy, r.at(1 + k), size: 8pt)
    }
  }
  let y7end = y70 + rows7.len() * dy7
  rule(12, 900, y7end, th: 0.8pt)
  // 表 7 标题(三行粗体)
  let ycap = y7end + 22
  draw.content(P(26, ycap), anchor: "west",
    text(size: 8.0pt, weight: "bold")[
      Table 7. GEQ-33 reliability analysis. Reliability coefficient $omega$ with bias-
    ])
  draw.content(P(26, ycap + 26), anchor: "west",
    text(size: 8.0pt, weight: "bold")[
      corrected and accelerated bootstrap (1000 iterations) 95%-confidence
    ])
  draw.content(P(26, ycap + 52), anchor: "west",
    text(size: 8.0pt, weight: "bold")[
      intervals as implemented in [35].
    ])
}, length: 1cm)
