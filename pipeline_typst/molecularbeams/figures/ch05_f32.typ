// 图 5.32：瑞典皇家科学院授予奥托·施特恩 1943 年诺贝尔物理学奖的正式通知信（1944 年 11 月 11 日）
// 原图 1360×1059 px；左右两页信纸，打字机正文 + 手写日期与签名。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1360
#let H = 1059
#let w-cm = 15
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Courier New", "Noto Serif SC"), size: 6.2pt, lang: "zh", region: "cn")

#let paper1 = rgb("#f3f1e6")
#let paper2 = rgb("#f4f2df")
#let ink = rgb("#2a2a2a")

// 逐行文字辅助：在 (x, y0) 起按行距 lh 排印
#let lines(rows, x, y0, lh, size: 6.2pt, col: ink, style: "normal") = {
  for (i, row) in rows.enumerate() {
    if row != "" {
      draw.content(P(x, y0 + i * lh), text(size: size, fill: col, font: "Courier New", style: style)[#row])
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 两页信纸
  draw.rect(P(0, 0), P(706, H), fill: paper1, stroke: none)
  draw.rect(P(738, 0), P(W, H), fill: paper2, stroke: none)
  // 中间装订阴影
  draw.rect(P(706, 0), P(738, H), fill: rgb("#e8e5d5"), stroke: none)
  // 纸面轻微斑驳（少量浅色小点）
  for k in range(0, 40) {
    let x = calc.rem(k * 137, 1330) + 10
    let y = calc.rem(k * 211 + 37, 1030) + 10
    draw.circle(P(x, y), radius: 2.4 * u, fill: rgb("#e9e5d0"), stroke: none)
  }

  // ================= 左页 =================
  // 信头
  draw.content(P(45, 36), text(size: 6.4pt, font: "Courier New", weight: "bold", fill: ink)[K. VETENSKAPS AKADEMIEN])
  draw.content(P(90, 53), text(size: 6.4pt, font: "Courier New", weight: "bold", fill: ink)[SEKRETERARE])
  draw.line(P(42, 66), P(185, 66), stroke: 0.5pt + ink)
  draw.content(P(48, 73), text(size: 4.6pt, font: "Courier New", fill: ink)[Postadress: Stockholm 50])
  draw.content(P(62, 85), text(size: 4.6pt, font: "Courier New", fill: ink)[Telefon 116343])
  // 手写地点与日期（斜体近似）
  draw.content(P(375, 95), text(size: 8.6pt, font: "Times New Roman", style: "italic", fill: ink)[Stockholm den 11th November 1944.])

  // 收信人
  lines((
    "Dr. Otto Stern",
    "    Carnegie Institute of Technology",
    "        Institute for Physics",
    "Pittsburgh, Pa.    U.S.A.",
  ), 108, 206, 24, size: 6.6pt)
  draw.line(P(120, 294), P(410, 294), stroke: 0.7pt + ink)

  draw.content(P(108, 372), text(size: 6.6pt, font: "Courier New", fill: ink)[Dear Dr. Stern,])

  // 正文第一段
  lines((
    "    I beg to confirm my telegram informing you that the",
    "Royal Swedish Academy of Sciences at its meeting November 9th has",
    "decided to award you last year's Nobel Prize for Physics for your",
    "contributions to the development of the molecule radiation method",
    "and your discovery of the magnetic moment of the proton.",
  ), 108, 432, 23.4, size: 6.5pt)

  // 第二段
  lines((
    "    Under normal conditions the anniversary of the decease",
    "of Alfred Nobel is celebrated on December 10th and in connection with",
    "that occasion the Prizes as well as the diplomas and the gold medals",
    "are generally delivered to the prize-winners. The war makes it,",
    "however, impossible to keep up this tradition and I much regret to",
    "have to inform you that the festivities will be suspended this year.",
  ), 108, 572, 23.4, size: 6.5pt)

  // 第三段
  lines((
    "    According to the Statutes of the Nobel Foundation a public",
    "lecture should if possible be delivered here by each prize-winner",
    "within six months of the day of commemoration (December 10th). This",
    "time, it may, however, be postponed to a later date if that would be",
    "more convenient to you. I should be much obliged to you if you",
    "would kindly inform me concerning your intention in this respect.",
  ), 108, 734, 23.4, size: 6.5pt)

  // ================= 右页 =================
  // 右上角淡色戳记
  draw.content(P(1080, 42), text(size: 3.6pt, font: "Courier New", fill: rgb("#9a9680"))[STOCKHOLM 50 / 11. 11. 44])
  // 第一段（续）
  lines((
    "    An assignation of the Prize will be remitted to you",
    "through The National City Bank of New York which will be payable",
    "on Dec. 10th. You will receive further information on this matter",
    "through our Legation in Washington. The diploma and the Nobel gold",
    "medal will be sent by air mail on Dec. 10th to our Legation which",
    "will be suggested to cooperate with the authorities of the Carnegie",
    "Institute of Technology in arranging a solemn presentation of them",
    "to you.",
  ), 766, 86, 23.6, size: 6.5pt)

  // 第二段
  lines((
    "    Finally I beg you kindly to send your photograph as well",
    "as your biography (1-2 pages) to Nobelstiftelsen, Sturegatan 14,",
    "Stockholm. They will be reproduced in the publication \"Les Prix Nobel",
    "en 1944\".",
  ), 766, 310, 23.6, size: 6.5pt)

  // 第三段
  lines((
    "    When the war soon will be over the communication across",
    "the Atlantic will be normal again and I hope you will then feel in-",
    "clined to make a voyage to Sweden. It will be a great pleasure to",
    "meet you. In the meantime I extend to you the warmest congratulations",
    "of our Academy and I am",
  ), 766, 452, 23.6, size: 6.5pt)

  // 结尾与签名
  draw.content(P(1090, 612), text(size: 6.8pt, font: "Courier New", fill: ink)[Yours sincerely])
  // 手写签名（斜体近似）
  draw.content(P(1088, 668), text(size: 13pt, font: "Times New Roman", style: "italic", fill: ink)[Arne Westgren])
})
