// 图 8.11：Walther Gerlach 论文《Eine Methode zur Bestimmung der Strahlung in absolutem Maß…》首页
// （Annalen der Physik, Vierte Folge, Band 38, 1912, S. 1）
// 原图 1152×2068 px；德文期刊扫描页，含标题、正文、公式与脚注。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1152
#let H = 2068
#let w-cm = 12
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

// 正文行（按原图行距与两端对齐位置排布）
#let line(txt, x, y, size: 9pt, style: "normal", weight: "regular") = draw.content(
  P(x, y), text(size: size, font: "Times New Roman", style: style, weight: weight)[#txt]
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 页眉 ----
  line("1912.", 20, 34, size: 8pt)
  line("№ 6.", 1015, 34, size: 8pt)
  // ---- 刊名 ----
  line("ANNALEN DER PHYSIK.", 105, 122, size: 22pt)
  line("VIERTE FOLGE.   BAND 38.", 330, 188, size: 12pt)
  // 分隔细线
  draw.line(P(4, 248), P(1148, 248), stroke: 1.2pt + black)
  draw.line(P(4, 258), P(1148, 258), stroke: 0.6pt + black)

  // ---- 标题 ----
  let t = (size: 12pt, style: "italic", weight: "bold")
  line("1. Eine Methode zur Bestimmung der Strahlung", 50, 316, ..t)
  line("in absolutem Maß und die Konstante", 250, 362, ..t)
  line("des Stefan-Boltzmannschen Strahlungsgesetzes;", 55, 408, ..t)
  line("von Walther Gerlach.", 420, 470, ..t)
  draw.line(P(480, 520), P(700, 520), stroke: 0.8pt + black)

  // ---- 正文第一段 ----
  let fs = 8.8pt
  line("M. Ch. Féry¹⁾ veröffentlichte 1909 eine neue Methode zur", 40, 566, size: fs)
  line("absoluten Strahlungsmessung und fand mit dieser einen um", 40, 606, size: fs)
  line("18,4 Proz. höheren Wert für die Konstante des Strahlungs-", 40, 646, size: fs)
  line("gesetzes", 40, 686, size: fs)
  // 公式 S = σ(t + 273)^4
  line("S = σ(t + 273)⁴,", 430, 730, size: 9.5pt, style: "italic")
  line("als nach den Messungen von F. Kurlbaum²⁾ angenommen", 40, 766, size: fs)
  line("wurde. An Stelle des Kurlbaumschen Wertes", 40, 806, size: fs)
  // 公式 σ = 5,32 × 10^-12
  line("σ = 5,32 × 10⁻¹² watt cm⁻² grad⁻⁴", 260, 850, size: 9.5pt, style: "italic")
  line("erhielt er aus einer großen Reihe allerdings nicht sehr gut", 40, 886, size: fs)
  line("übereinstimmender Resultate das Mittel", 40, 926, size: fs)
  line("σ = 6,30 × 10⁻¹² watt cm⁻² grad⁻⁴.", 260, 970, size: 9.5pt, style: "italic")
  line("Während sich in der Féryschen Methode bisher kein prinzi-", 40, 1010, size: fs)
  line("pieller Fehler nachweisen ließ, konnte Hr. Prof. Paschen³⁾", 40, 1050, size: fs)
  line("zeigen, daß eine absolute Messung nach dem Kurlbaumschen", 40, 1090, size: fs)
  line("Bolometerprinzip bei Verwendung eines ungleichmäßig dicken", 40, 1130, size: fs)
  line("Bolometers⁴⁾ einen zu kleinen Wert geben muß. Ich habe", 40, 1170, size: fs)
  line("daher auf Anregung von Hrn. Prof. Paschen nach einer von", 40, 1210, size: fs)
  line("ihm angegebenen Methode, bei welcher die der Kurlbaum-", 40, 1250, size: fs)
  line("schen Messung nach Paschen anhaftende Unsicherheit ver-", 40, 1290, size: fs)
  line("mieden ist, welche aber in jeder anderen Beziehung (bestrahlte", 40, 1330, size: fs)
  line("Oberfläche, Strahlung von 100° zu 0°) der Kurlbaumschen", 40, 1370, size: fs)
  line("Messung entspricht, die Konstante σ neu bestimmt.", 40, 1410, size: fs)

  // ---- 脚注分隔线 ----
  draw.line(P(10, 1448), P(360, 1448), stroke: 0.7pt + black)

  // ---- 脚注（小号） ----
  let fz = 6.8pt
  line("1) Ch. Féry, Bull. Soc. Franc. d. Phys. (2) 4. 1909; Ann. de chim.", 40, 1490, size: fz)
  line("et phys. (VIII) 17. p. 267. 1909; Compt. rend. 148. p. 515. 1909.", 40, 1524, size: fz)
  line("2) F. Kurlbaum, Wied. Ann. 65. p. 746. 1898.", 140, 1558, size: fz)
  line("3) F. Paschen, Ann. d. Phys. 38. p. 30. 1912.", 140, 1592, size: fz)
  line("4) F. Kurlbaum, Ann. d. Phys. 2. p. 552 oben. 1900.", 140, 1626, size: fz)

  // ---- 页脚 ----
  line("Annalen der Physik. IV. Folge. 38.", 40, 2008, size: 6.5pt)
  line("1", 1015, 2008, size: 8pt)
})
