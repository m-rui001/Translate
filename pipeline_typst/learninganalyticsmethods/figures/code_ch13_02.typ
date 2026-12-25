// 原图：code/ch13_02.png（888×99px）；人工逐行录入的 R 代码/控制台输出。
// 页面按原图尺寸 × 0.36pt/px 还原；行距 26.0px、字号 9.3pt；RStudio 配色。
#set page(width: 319.68pt, height: 35.64pt, margin: 0pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 9.30pt, lang: "en")
#let tk(s, col: rgb("#003a4f")) = text(fill: col)[#raw(s)]
#place(top + left, dx: 2.16pt, dy: -0.78pt)[#tk("URL <- ", col: rgb("#003a4f"))#tk("\"https://github.com/sonsoleslp/labook-data/raw/main/\"", col: rgb("#20784d"))]
#place(top + left, dx: 2.52pt, dy: 8.58pt)[#tk("fileName <- ", col: rgb("#003a4f"))#tk("\"9_longitudinalEngagement/SequenceEngagementAchievement.xlsx\"", col: rgb("#20784d"))]
#place(top + left, dx: 2.16pt, dy: 17.94pt)[#tk("df <- ", col: rgb("#003a4f"))#tk("import", col: rgb("#4658ab"))#tk("(", col: rgb("#003a4f"))#tk("paste0", col: rgb("#4658ab"))#tk("(URL, fileName))", col: rgb("#003a4f"))]
#place(top + left, dx: 2.16pt, dy: 27.30pt)[#tk("df", col: rgb("#003a4f"))]
