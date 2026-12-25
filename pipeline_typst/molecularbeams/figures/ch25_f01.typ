// 图 25.1：F. Knauer 与 O. Stern《Über die Reflexion von Molekularstrahlen》论文首页（1928/1929）
// 原图 1452×737 px；德文期刊排版：眉题、标题、作者、收稿日期与摘要首段。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1452
#let H = 737
#let w-cm = 15
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 眉题（两行居中，Fraktur/衬线体） ----
  draw.content(P(726, 72), anchor: "center", text(size: 8.5pt, font: "Times New Roman")[(Untersuchungen zur Molekularstrahlmethode aus dem Institut für])
  draw.content(P(726, 108), anchor: "center", text(size: 8.5pt, font: "Times New Roman")[physikalische Chemie der Hamburgischen Universität.  Nr. 11.)])

  // ---- 标题（加粗大号） ----
  draw.content(P(726, 206), anchor: "center", text(size: 13.5pt, font: "Times New Roman", weight: "bold")[Über die Reflexion von Molekularstrahlen\*.])
  // ---- 作者 ----
  draw.content(P(726, 278), anchor: "center", text(size: 10pt, font: "Times New Roman")[Von F. Knauer und O. Stern in Hamburg.])
  // ---- 收稿信息 ----
  draw.content(P(726, 342), anchor: "center", text(size: 8.5pt, font: "Times New Roman")[Mit 7 Abbildungen.    (Eingegangen am 24. Dezember 1928.)])

  // ---- 摘要正文（两端对齐的德文段落，逐行） ----
  let lines = (
    "Molekularstrahlen aus H₂ und He werden an hochpolierten Flächen bei nahezu",
    "streifendem Einfall spiegelnd reflektiert.  Das Verhalten des Reflexionsvermögens ist",
    "in Übereinstimmung mit der de Broglieschen Wellentheorie.  Die Versuche, Beu-",
    "gung an Strichgittern nachzuweisen, gaben noch kein Resultat.  Auch bei Steinsalz-",
    "spaltflächen wurde (bei steilerem Einfall) spiegelnde Reflexion gefunden.  Die an",
    "Kristallspaltflächen beobachteten Erscheinungen sind wahrscheinlich als Beugung",
    "aufzufassen, wenngleich ihre vollständige Deutung noch aussteht.",
  )
  for (i, line) in lines.enumerate() {
    let yy = 391 + i * 44
    if i == 6 {
      // 最后一行缩进（原图末行居中偏右）
      draw.content(P(250, yy), anchor: "north-west", text(size: 8.6pt, font: "Times New Roman")[#line])
    } else {
      draw.content(P(44, yy), anchor: "north-west", text(size: 8.6pt, font: "Times New Roman")[#line])
    }
  }
})
