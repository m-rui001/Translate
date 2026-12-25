// 图 9.4：Max Volmer 的汞扩散泵专利说明书（DE 340446，1918 年 5 月 1 日起生效）
// 原图 1362×1296 px；左侧 Fig. 1 剖面示意图（γ、Δ、L、l、f、k、W 标注），右侧专利正文两栏 + 权利要求。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1362
#let H = 1296
#let w-cm = 14.5
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")

// 右栏小字正文
#let para(rows, x, y0, size: 3.2pt, lh: 11.2) = {
  for (i, line) in rows.enumerate() {
    if line != "" {
      draw.content(P(x, y0 + i * lh), text(size: size, font: "Times New Roman", fill: ink)[#line])
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧 Fig. 1 剖面示意图 =================
  let cx = 214
  // 玻璃泵体轮廓（竖长圆筒 + 顶部弯曲管 + 底部球形沸腾室）
  let body = (
    (120, 64), (150, 50), (138, 86), (126, 120), (124, 300), (130, 510),
    (140, 660), (154, 740), (150, 790), (160, 850), (162, 1000), (158, 1120),
    (164, 1180), (176, 1210), (220, 1218), (262, 1210), (274, 1180), (280, 1120),
    (276, 1000), (278, 850), (288, 790), (284, 740), (298, 660), (308, 510),
    (314, 300), (312, 120), (316, 80), (336, 80), (380, 122), (416, 144),
    (388, 152), (352, 132), (322, 100), (322, 300), (318, 480), (322, 600),
    (360, 600), (360, 576), (410, 552), (442, 548), (444, 660), (380, 670),
    (330, 686), (322, 760), (306, 760), (304, 700), (290, 690), (284, 760),
    (280, 880), (276, 1010), (280, 1130), (274, 1190), (262, 1222), (220, 1232),
    (176, 1222), (166, 1190), (160, 1130), (162, 1010), (164, 880), (160, 760),
    (154, 700), (146, 690), (140, 760), (128, 760), (122, 686), (70, 670),
    (0, 668), (0, 648), (70, 650), (142, 656), (150, 600), (150, 480),
    (146, 300), (142, 120), (130, 86), (120, 64),
  )
  // 主体外轮廓：用折线逐段描画
  draw.line(..body.map(p => P(p.at(0), p.at(1))), close: false, stroke: 1.6pt + ink)
  // 内部细管（上升管）
  draw.line(P(196, 180), P(196, 640), stroke: 1.4pt + ink)
  draw.line(P(240, 180), P(240, 640), stroke: 1.4pt + ink)
  draw.line(P(196, 180), P(204, 164), P(232, 164), P(240, 180), stroke: 1.4pt + ink)
  // 顶部弯管
  draw.line(P(200, 64), P(200, 20), P(214, 14), P(222, 22), P(222, 64), stroke: 1.4pt + ink)
  // 中部套管与喷口
  draw.line(P(180, 640), P(180, 730), P(196, 745), P(212, 730), P(212, 640), stroke: 1.3pt + ink)
  draw.line(P(226, 640), P(226, 760), P(240, 780), P(254, 760), P(254, 640), stroke: 1.3pt + ink)
  // 侧面旁路管（l）
  draw.line(P(90, 600), P(90, 790), P(128, 810), stroke: 1.3pt + ink)
  draw.line(P(110, 600), P(110, 770), P(140, 790), stroke: 1.3pt + ink)
  // 底部汞液面（斜线阴影）
  draw.line(P(166, 1170), P(272, 1168), P(266, 1192), P(172, 1194), close: true, fill: rgb("#999999"), stroke: ink + 1pt)
  for k in range(0, 12) {
    draw.line(P(176 + k * 8, 1176), P(182 + k * 8, 1166), stroke: 0.4pt + ink)
  }
  // 出气管（右侧横向）
  draw.line(P(322, 560), P(370, 548), P(440, 548), P(470, 530), P(520, 500), P(540, 500), stroke: 1.4pt + ink)
  draw.line(P(322, 600), P(380, 588), P(448, 588), P(480, 568), P(524, 540), P(540, 540), stroke: 1.4pt + ink)
  draw.line(P(540, 500), P(540, 540), stroke: 1.4pt + ink)
  // 右侧弯曲细管（通向 W）
  draw.line(P(500, 480), P(548, 448), P(548, 460), P(500, 496), stroke: 1.2pt + ink)
  // 标注与引线
  draw.line(P(150, 30), P(150, 64), stroke: 0.9pt + ink)
  draw.content(P(128, 20), text(size: 10pt, style: "italic")[γ])
  draw.content(P(300, 260), text(size: 11pt, font: "Times New Roman", style: "italic")[Fig. 1.])
  draw.line(P(318, 390), P(358, 384), stroke: 0.9pt + ink)
  draw.content(P(362, 374), text(size: 10pt, style: "italic")[l])
  draw.line(P(330, 470), P(366, 464), stroke: 0.9pt + ink)
  draw.content(P(372, 452), text(size: 10pt, style: "italic")[l])
  draw.line(P(70, 700), P(40, 700), stroke: 0.9pt + ink)
  draw.content(P(26, 690), text(size: 10pt, style: "italic")[L])
  draw.line(P(128, 660), P(110, 668), stroke: 0.9pt + ink)
  draw.content(P(96, 662), text(size: 10pt, style: "italic")[k])
  draw.line(P(154, 760), P(136, 770), stroke: 0.9pt + ink)
  draw.content(P(120, 766), text(size: 10pt, style: "italic")[f])
  draw.line(P(278, 1010), P(330, 1030), stroke: 0.9pt + ink)
  draw.content(P(336, 1020), text(size: 10pt, style: "italic")[a])
  draw.line(P(540, 500), P(560, 480), stroke: 0.9pt + ink)
  draw.content(P(566, 468), text(size: 10pt, style: "italic")[W])
  // 图左上题注
  draw.content(P(340, 100), text(size: 8pt, font: "Times New Roman")[Zu der Patentschrift 340446])
  draw.content(P(360, 122), text(size: 8pt, font: "Times New Roman")[Kl. 27d  Gr. 4])

  // ================= 右侧专利头 =================
  draw.content(P(1060, 14), text(size: 8pt, font: "Times New Roman")[DEUTSCHES REICH])
  // 国徽（简化：盾形 + 鹰轮廓）
  draw.line(P(1000, 30), P(1108, 30), P(1108, 120), P(1054, 150), P(1000, 120), close: true, stroke: ink + 1.2pt, fill: none)
  draw.line(P(1020, 54), P(1088, 54), P(1080, 96), P(1054, 120), P(1028, 96), close: true, fill: ink, stroke: none)
  draw.line(P(1054, 44), P(1054, 110), stroke: 2pt + white)
  draw.content(P(1060, 166), text(size: 8pt, font: "Times New Roman")[REICHSPATENTAMT])
  draw.content(P(1060, 214), text(size: 20pt, font: "Times New Roman")[PATENTSCHRIFT])
  // 编号行与下划线
  draw.content(P(1060, 270), text(size: 11pt, font: "Times New Roman")[— Nr 340446 —])
  draw.line(P(1054, 292), P(1352, 292), stroke: 1.2pt + ink)
  draw.content(P(1060, 316), text(size: 8pt, font: "Times New Roman")[KLASSE 27d  GRUPPE 4])
  draw.line(P(890, 342), P(1354, 342), stroke: 1.2pt + ink)
  draw.content(P(1080, 366), text(size: 8pt, font: "Times New Roman")[Dr. Max Volmer in Berlin.])
  draw.content(P(1080, 396), text(size: 9pt, font: "Times New Roman", style: "italic", weight: "bold")[Quecksilberdampfstrahlpumpe.])
  draw.content(P(1080, 422), text(size: 6pt, font: "Times New Roman", style: "italic")[Patentiert im Deutschen Reiche vom 1. Mai 1918 ab.])

  // ================= 专利正文两栏 =================
  let colL = (
    "Die Dampfstrahlvakuumpumpen, welche",
    "auch gegen höhere Drucke der Vorvakuums-",
    "drucke von 1 bis 20 mm Quecksilbersäule zu",
    "arbeiten imstande sind, besitzen den Übel-",
    "stand, daß sie sich bald verstopfen und in-",
    "folgedessen unwirksam werden, weil in den",
    "Raum, aus dem die Luft durch den aus einer",
    "Düse austretenden Dampfstrahl abgesaugt",
    "wird, Dämpfe der benutzten Siedeflüssigkeit",
    "hinüberdiffundieren und dort nach erfolgter",
    "Kondensation als Tröpfchen in den Zwischen-",
    "raum zwischen Düse und umgebendes Rohr",
    "fließen. Dort bleiben sie infolge der natur-",
    "gemäßen Enge des Zwischenraumes, der weniger",
    "als 0,5 mm beträgt, sitzen und versperren der",
    "abzusaugenden Luft den Weg. Die Pumpe",
    "versagt dann.",
    "    Die vorliegende Erfindung beseitigt diesen",
    "Fehler dadurch, daß die Düse nicht wie bisher",
    "bei Pumpen mit engem Spalt an der tiefst-",
    "gelegenen Stelle des Absaugeraumes durchge-",
    "blasen wird. Erreicht wird dies dadurch, daß",
    "man den Dampfstrahl senkrecht oder schräg",
    "nach oben bzw. wagerecht in den Kühler aus-",
    "treten läßt. Dann schleudert der Queck-",
    "silberdampfstrahl Quecksilbertröpfchen, die",
    "sich beim Eintritt des Strahles in den die",
    "Düse umgebenden rohrförmigen Kühlertopf",
    "bilden, aus letzterem heraus in den anschlie-",
    "ßenden Kondensraum, aus dem das konden-",
    "sierte Quecksilber durch eine besondere",
    "Leitung in das Siedegefäß zurückspeisen",
    "wird. Die Tröpfchen können also nicht in",
    "den erwähnten Zwischenraum hineinfallen",
    "und diesen verstopfen.",
    "    Die beiden Figuren stellen Ausführungs-",
  )
  para(colL, 886, 456, size: 3.3pt, lh: 10.6)
  // 行号（5,10,...）
  for k in range(0, 8) {
    draw.content(P(880, 456 + (4 + k * 5) * 10.6), text(size: 2.8pt, font: "Times New Roman")[#(5 + k * 5)])
  }

  let colR = (
    "formen der Erfindung dar. Das Rohr b führt",
    "zum Vorvakuum, c zum Hauptvakuum. In",
    "der Kugel a wird Quecksilber zum Sieden er-",
    "hitzt. Der Dampf steigt in der Düse d hoch",
    "und reißt aus dem Ende derselben, bereits zum",
    "Kühler gebildeten Rohre l der Luft des Ab-",
    "saugeraumes c mit. In dem weiten Kühler-",
    "topf f findet die Abscheidung des Quecksilbers",
    "statt, welches durch das Rohr g in das Siede-",
    "gefäß zurückgelangt, während die Luft an das",
    "Vorvakuum abgegeben wird. Die kleinen",
    "Quecksilbertröpfchen, welche dampfförmig nach",
    "rechts durch den Zwischenraum zwischen",
    "der Düse b und dem engen Kühlertopf nach c",
    "gelangen und sich kondensieren, dürfen durch",
    "das Rohr l ebenfalls in das Siedegefäß zurück.",
    "",
    "                    PATENT-ANSPRUCH:",
    "    Quecksilberdampfstrahlpumpe zum Ar-",
    "beiten gegen Drucke von 1 bis 20 mm",
    "Quecksilbersäule mit der Düse umgeben-",
    "dem Luftabsaugespalt von höchstens",
    "0,5 mm Spaltbreite, dadurch gekennzeich-",
    "net, daß der senkrecht oder schräg nach",
    "oben oder wagerecht gerichtete Treib-",
    "strahl nach seinem Austritt aus der Treib-",
    "düse zunächst einen zylindrischen Teil des",
    "Kondensraumes, der einen Durchmesser",
    "gleich dem äußeren Durchmesser des",
    "Kühlertopfes hat, durchströmt und sodann",
    "in einen erweiterten Teil des Kondens-",
    "raumes eintritt, aus welchem der konden-",
    "sierte Dampf dem Siedegefäß durch",
    "eine besondere Leitung wieder zugeführt",
    "wird.",
  )
  para(colR, 1126, 456, size: 3.3pt, lh: 10.6)
  for k in range(0, 9) {
    draw.content(P(1120, 456 + (1 + k * 5) * 10.6), text(size: 2.8pt, font: "Times New Roman")[#(5 + k * 5)])
  }
})
