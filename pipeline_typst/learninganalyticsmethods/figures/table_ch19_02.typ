// 表 19.2：可预测性数据框（Var / R2 / RMSE，表格位于页面右侧）
// 原图 935×390 px；左侧为空白（保留原版截图排版与左下浅灰条）。
#let W = 935
#let H = 390
#let u = 13.6cm / W
#set page(width: W * u, height: H * u, margin: 0pt, fill: white)
#set text(font: "Arial", size: 7.8pt, fill: rgb("#1a1a1a"))
#let ROWS = (
  ("Relatedness", "0.139", "0.928"),
  ("Competence", "0.518", "0.694"),
  ("Autonomy", "0.442", "0.747"),
  ("Emotion", "0.315", "0.828"),
  ("Motivation", "0.458", "0.736"),
  ("SRL", "0.126", "0.935"),
)
// 原图左下角浅灰块（截图残留的原表行底色）
#place(top + left)[#rect(width: 0.22cm, height: 1.95cm, fill: rgb("#efefef"), stroke: none)]
#place(top + right, dx: -0.05cm, dy: 0.18cm, table(
  columns: (2.15cm, 1.45cm, 1.55cm),
  stroke: 0.35pt + rgb("#bdbdbd"),
  inset: (x: 4pt, y: 3.4pt),
  align: (left, left, left),
  table.header(..("Var", "R2", "RMSE").map(c => text(c))),
  ..ROWS.flatten().map(c => text(c)),
))
