#import "@preview/cetz:0.5.3": draw
// 图 4.4　法文手稿第 1 页（原图 948×664，矢量重绘）
// 语义：泛黄对折纸页，左半为印刷正文与脚注，右半及页边密布修改手迹；
//       内容论「自然人」的体质完美与所谓野蛮人的痛觉迟钝。
#import "_kit_pp.typ": *

#fig(948, 664, wcm: 14.0, h => {
  let (rect, ellipse, circle, pl, ln, txt, curve, P) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.txt, h.curve, h.P)
  rect(0, 0, 948, 664, fill: rgb("#efeae2"))
  // 纸页中缝与边缘
  ln((566, 0), (562, 664), stroke: st(rgb("#d9d2c8"), 3pt))
  rect(0, 0, 18, 664, fill: rgb("#e4ddd3"))
  rect(930, 0, 948, 664, fill: rgb("#e6dfd6"))
  rect(0, 648, 948, 664, fill: rgb("#e7e0d7"))

  let inkc = rgb("#24242a")
  let serif = "Times New Roman"
  let hand = "Segoe Script"

  // 顶部页码（对应原图右页的「( 1 )」，图中被手迹覆盖，仅保留淡痕）
  txt(618, 56, [( 1 )], size: 15pt, fill: rgb("#5c5c60"), anchor: "center", font: serif)

  // 左栏印刷正文
  let rows = (
    [A Dieu ne plaise que je prétende ici déclamer],
    [contre la civilisation; mais cette courte digression],
    [m'a semblé nécessaire pour prouver l'étroite con-],
    [nexion de la médecine, même pratique, avec la],
    [philosophie morale; elle m'a paru indispensable],
    [pour prouver qu'il étoit impossible de parvenir],
    [jamais à bien faire l'histoire naturelle de l'homme,],
    [tant qu'on se borneroit à étudier l'homme dégé-],
    [néré et avili de la société. N'est-ce pas parmi ces],
    [peuples qui s'éloignent le plus de notre civilisa-],
    [tion, et qui conséquemment sont encore plus],
    [près de la nature, n'est-ce pas chez eux qu'il],
    [faut aller puiser les élémens de cette histoire.]
  )
  for (i, r) in rows.enumerate() {
    draw.content(P(76, 74 + i * 25.5), anchor: "west", text(size: 8.6pt, fill: inkc, font: serif, r))
  }
  // 段落缩进续行
  let rows2 = (
    [N'est-ce pas dans le sauvage seul qu'on peut],
    [retrouver encore les traces de la robuste majesté],
  )
  for (i, r) in rows2.enumerate() {
    draw.content(P(76, 74 + (rows.len() + i) * 25.5 + 6), anchor: "west", text(size: 8.6pt, fill: inkc, font: serif, r))
  }
  // 分隔线与下方笔记
  ln((74, 438), (446, 438), stroke: st(rgb("#aa9f90"), 0.6pt))
  // 脚注 (1) 正文
  let fn = (
    [(1) Il seroit peut-être assez difficile de déterminer lequel],
    [nous étonne le plus ou l'insensibilité physique du sauvage qui, du],
    [sein même des flammes qui le dévorent tout vivant, insulte à la rage],
    [impuissante de ses bourreaux, et meurt sans pousser un seul cri de],
    [douleur, ou bien l'insensibilité morale de ses bourreaux eux-mêmes, qui],
    [pendant ce sacrifice épouvantable chantent joyeusement et dansent],
    [autour du bucher, attendant avec impatience le repas de ces],
    [cannibales dans lequel ils vont dévorer les membres encore],
    [palpitans de leurs malheureuses victimes.... L'une et l'autre],
    [répugnent tellement à notre manière de sentir et de juger],
  )
  for (i, r) in fn.enumerate() {
    draw.content(P(74, 448 + i * 19.5), anchor: "west", text(size: 6.9pt, fill: inkc, font: serif, r))
  }

  // 左页边与行间手写修改（模拟手稿墨迹）
  let hc = rgb("#4b403c")
  let hnotes = (
    (8, 62, [civilisa-], 8pt, -14deg),
    (10, 76, [tion], 8pt, -14deg),
    (10, 90, [pratique], 8pt, -12deg),
    (8, 106, [morale], 8pt, -10deg),
    (10, 122, [sociale], 8pt, -10deg),
    (10, 142, [le], 8pt, -8deg),
    (10, 156, [sauvage], 8pt, -6deg),
    (14, 186, [pourroit-on], 7pt, -8deg),
    (8, 202, [douter], 8pt, -10deg),
    (12, 220, [que ce], 8pt, -6deg),
    (10, 236, [qui est], 8pt, -4deg),
    (14, 254, [d'un usage], 7pt, -4deg),
    (10, 274, [journalier], 7pt, -6deg),
    (12, 294, [parmi], 8pt, -4deg),
    (10, 312, [eux], 8pt, -2deg),
  )
  for (x, y, t, sz, ang) in hnotes {
    txt(x, y, t, size: sz, fill: hc, anchor: "west", font: hand, angle: ang)
  }
  // 行间插写短标记（横线）
  for (x0, y0, x1, y1) in ((62, 150, 96, 148), (44, 250, 88, 250), (56, 300, 94, 302), (48, 334, 90, 336), (420, 480, 446, 482)) {
    ln((x0, y0), (x1, y1), stroke: st(hc, 1.2pt))
  }

  // 右半页手写长注（自右页左上斜向下排列，多行草书）
  let right = (
    (592, 54, [Pourquoi l'homme naturel], 11pt, -6deg),
    (590, 78, [tant ce que les Voyageurs], 11pt, -4deg),
    (590, 102, [et les Médecins nous racontent du développement de la], 10pt, -3deg),
    (596, 126, [force physique des peuples non civilisés, et des ac-], 10pt, -2deg),
    (596, 150, [croissemens qui en dérivent, tient vraiment du prodige.....], 10pt, -2deg),
    (600, 180, [La perfection de leurs organes des sens est admi-], 10pt, -2deg),
    (600, 204, [rable...... Par quels moyens parviennent-ils à ce], 10pt, -2deg),
    (600, 228, [haut degré de perfection physique...? Ne pourroit-on], 10pt, -2deg),
    (600, 252, [pas faire l'application heureuse de quelqu'uns de ces], 10pt, -2deg),
    (600, 276, [moyens à nos établissemens sociaux...? De], 10pt, -2deg),
    (600, 300, [telles recherches, qui ne peuvent être faites avec], 10pt, -2deg),
    (600, 324, [fruit que par des Médecins, mais des Médecins], 10pt, -2deg),
    (600, 348, [philosophes, deviendroient sans doute utiles;], 10pt, -2deg),
    (600, 372, [du moins devroit-on le tenter, et rien encore n'est], 10pt, -2deg),
    (600, 396, [fait à cet égard.], 11pt, -2deg),
    (600, 430, [Ce que nous savons de l'insensibilité physique et], 10pt, -2deg),
    (600, 454, [morale de ces peuples sauvages (1), ne seroit-il pas], 10pt, -2deg),
    (600, 478, [bien digne aussi de fixer l'attention des Philosophes], 10pt, -2deg),
    (600, 502, [....], 10pt, 0deg),
  )
  for (x, y, t, sz, ang) in right {
    txt(x, y, t, size: sz, fill: hc, anchor: "west", font: hand, angle: ang)
  }
  // 右页底部手写补充两行
  txt(590, 566, [L'autre répugnent tellement à notre manière de sentir et de juger], size: 8pt, fill: hc, anchor: "west", font: hand, angle: -1deg)
  txt(590, 592, [que l'on ne peut se défendre d'un sentiment d'admiration...], size: 8pt, fill: hc, anchor: "west", font: hand, angle: -1deg)
  // 右页左缘竖列手写小字（模拟原图密集的旁注）
  for i in range(0, 12) {
    let y = 80 + i * 42
    curve(((574, y), (600, y - 4), (626, y + 2)), stroke: st(rgb("#5a4d47"), 0.9pt))
  }
})
