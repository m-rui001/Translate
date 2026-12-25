#import "@preview/cetz:0.5.3": draw
// 图 4.1　法文手稿第 10–11 页对开（原图 948×723，矢量重绘）
// 语义：左页 (10) 论医学与道德哲学、野蛮人；右页 (11) 讲自然人的体质完美与
//       对痛觉的迟钝，附脚注解说，页边满布手写修改与批注。
#import "_kit_pp.typ": *

#fig(948, 723, wcm: 14.0, h => {
  let (rect, ellipse, circle, pl, ln, txt, curve, P) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.txt, h.curve, h.P)
  rect(0, 0, 948, 723, fill: rgb("#eeeae2"))
  rect(0, 0, 468, 723, fill: rgb("#f1ede6"))
  rect(480, 0, 948, 723, fill: rgb("#f0ece4"))
  // 中缝阴影
  rect(462, 0, 482, 723, fill: rgb("#ddd6cc"))
  ln((472, 0), (472, 723), stroke: st(rgb("#bcb3a6"), 1.2pt))
  rect(0, 0, 12, 723, fill: rgb("#e4ddd3"))
  rect(936, 0, 948, 723, fill: rgb("#e5ded5"))

  let inkc = rgb("#232328")
  let serif = "Times New Roman"
  let hand = "Segoe Script"
  let hc = rgb("#4f423d")

  // 页码
  txt(206, 44, [( 10 )], size: 13pt, fill: inkc, anchor: "center", font: serif)
  txt(772, 44, [( 11 )], size: 13pt, fill: inkc, anchor: "center", font: serif)

  // ---------- 左页正文 ----------
  let left = (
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
    [faut aller puiser les élémens de cette histoire.],
    [N'est-ce pas dans le sauvage seul qu'on peut],
    [retrouver encore les traces de la robuste majesté],
  )
  for (i, r) in left.enumerate() {
    draw.content(P(52, 66 + i * 16.2), anchor: "west", text(size: 6.8pt, fill: inkc, font: serif, r))
  }
  // 分隔短线
  ln((50, 338), (420, 338), stroke: st(rgb("#a89d8e"), 0.6pt))
  let left2 = (
    [sans le zèle de ces praticiens distingués, on n'eût pas même],
    [osé soupçonner, reconnoissent principalement pour causes],
    [les chagrins profonds, des passions trop vives.],
    [Les Observations non moins exactes du C. Pinel, autre],
    [Professeur illustre de l'École, prouvent également que la plus],
    [grande partie des fièvres dynamiques et ataxiques que],
    [depuis plusieurs années, on observe en grand nombre],
    [à l'hospice de la Salpêtrière, n'ont pas une cause différente.],
    [Toutes les maladies nerveuses en ont-elles d'autres elles-],
    [mêmes? Inconnues des anciens, absolument ignorées des],
    [peuples sauvages, bien rares encore parmi les vigoureux],
    [habitants des campagnes, ces maladies, depuis 80 ans seu-],
    [lement, sont devenues presque générales dans les grandes],
    [villes.],
  )
  for (i, r) in left2.enumerate() {
    draw.content(P(52, 350 + i * 16.2), anchor: "west", text(size: 6.8pt, fill: inkc, font: serif, r))
  }
  // 左页边手写批注
  let lnotes = (
    (8, 36, [civilisa-], 6.6pt, -10deg),
    (8, 50, [tion], 7pt, -8deg),
    (8, 64, [pratique], 6.6pt, -6deg),
    (8, 78, [morale], 7pt, -4deg),
    (8, 92, [sociale], 7pt, -4deg),
    (12, 120, [qu'il], 6.6pt, -4deg),
    (10, 134, [faut], 6.6pt, -4deg),
    (8, 148, [étudier], 6.6pt, -2deg),
    (8, 166, [le], 6.6pt, 0deg),
    (8, 180, [sauvage], 6.6pt, 0deg),
    (24, 396, [chagrins], 6.6pt, -2deg),
    (22, 410, [profonds], 6.6pt, -2deg),
    (20, 452, [manie], 7pt, -2deg),
    (24, 476, [hypochondrie], 6pt, -2deg),
    (18, 500, [vapeurs], 6.6pt, -2deg),
    (16, 540, [névroses], 6.6pt, -2deg),
    (14, 560, [nombre], 6.6pt, 0deg),
    (14, 576, [etc.], 6.6pt, 0deg),
  )
  for (x, y, t, sz, ang) in lnotes {
    txt(x, y, t, size: sz, fill: hc, anchor: "west", font: hand, angle: ang)
  }
  // 左页行内下划线与涂改
  ln((74, 112), (196, 110), stroke: st(hc, 1pt))
  ln((180, 220), (330, 222), stroke: st(hc, 1pt))
  ln((100, 280), (280, 282), stroke: st(hc, 1pt))
  ln((60, 354), (200, 352), stroke: st(hc, 1pt))
  ln((200, 370), (360, 372), stroke: st(hc, 1pt))

  // ---------- 右页正文 ----------
  let right = (
    [l'homme naturel : tout ce que les Voyageurs et],
    [les Médecins nous racontent du développement de la],
    [force physique des peuples non civilisés, et des ac-],
    [croissemens qui en dérivent, tient vraiment du prodige.....],
    [La perfection de leurs organes des sens est admi-],
    [rable...... Par quels moyens parviennent-ils à ce],
    [haut degré de perfection physique...? Ne pourroit-on],
    [pas faire l'application heureuse de quelqu'uns de ces],
    [moyens à nos établissemens sociaux...? De telles],
    [recherches, qui ne peuvent être faites avec fruit],
    [que par des Médecins, mais des Médecins philosophes,],
    [deviendroient sans doute utiles; du moins devroit-on],
    [le tenter, et rien encore n'est fait à cet égard.],
  )
  for (i, r) in right.enumerate() {
    draw.content(P(516, 74 + i * 18.5), anchor: "west", text(size: 7.2pt, fill: inkc, font: serif, r))
  }
  // 右页正文第二段
  let right2 = (
    [Ce que nous savons de l'insensibilité physique et],
    [morale de ces peuples sauvages (1), ne seroit-il pas],
    [bien digne aussi de fixer l'attention des Philosophes],
  )
  for (i, r) in right2.enumerate() {
    draw.content(P(516, 326 + i * 18.5), anchor: "west", text(size: 7.2pt, fill: inkc, font: serif, r))
  }
  // 分隔线与脚注
  ln((512, 392), (920, 392), stroke: st(rgb("#a89d8e"), 0.6pt))
  let fn = (
    [(1) Il seroit peut-être assez difficile de déterminer lequel],
    [nous étonne le plus ou l'insensibilité physique du sauvage],
    [qui, du sein même des flammes qui le dévorent tout vi-],
    [vant, insulte à la rage impuissante de ses bourreaux, et],
    [meurt sans pousser un seul cri de douleur, ou bien l'in-],
    [sensibilité morale de ses bourreaux eux-mêmes, qui pendant],
    [ce sacrifice épouvantable chantent joyeusement et dansent],
    [autour du bucher, attendant avec impatience le repas de ces],
    [cannibales dans lequel ils vont dévorer les membres encore],
    [palpitans de leurs malheureuses victimes.... L'une et l'autre],
    [répugnent tellement à notre manière de sentir et de juger,],
    [qu'on ne peut se défendre d'un sentiment d'admiration...],
  )
  for (i, r) in fn.enumerate() {
    draw.content(P(514, 402 + i * 15.2), anchor: "west", text(size: 6.1pt, fill: inkc, font: serif, r))
  }

  // 右页左侧（中缝旁）密排手写批注
  let rnotes = (
    (488, 36, [Pourquoi], 6.2pt, -10deg),
    (488, 48, [l'homme], 6.2pt, -10deg),
    (488, 60, [naturel], 6.2pt, -8deg),
    (488, 78, [tant ce que], 6.2pt, -6deg),
    (488, 90, [les Voyageurs], 6.2pt, -6deg),
    (488, 108, [et les], 6.2pt, -4deg),
    (488, 120, [Médecins], 6.2pt, -4deg),
    (488, 138, [nous], 6.2pt, -4deg),
    (488, 150, [racontent], 6.2pt, -4deg),
    (488, 168, [du], 6.2pt, -2deg),
    (488, 180, [développement], 5.8pt, -2deg),
    (488, 198, [de la force], 6.2pt, -2deg),
    (488, 210, [physique], 6.2pt, -2deg),
    (488, 228, [des peuples], 6.2pt, -2deg),
    (488, 240, [non civilisés], 6.2pt, -2deg),
    (488, 258, [et des], 6.2pt, 0deg),
    (488, 270, [accroissemens], 5.8pt, 0deg),
    (488, 288, [qui en], 6.2pt, 0deg),
    (488, 300, [dérivent], 6.2pt, 0deg),
    (488, 318, [tient vraiment], 6.2pt, 0deg),
    (488, 330, [du prodige], 6.2pt, 0deg),
    (488, 348, [.....], 6.2pt, 0deg),
  )
  for (x, y, t, sz, ang) in rnotes {
    txt(x, y, t, size: sz, fill: hc, anchor: "west", font: hand, angle: ang)
  }
  // 右页行间手写划改
  for (x0, y0, x1, y1) in ((560, 82, 720, 80), (700, 132, 860, 134), (540, 200, 700, 202), (700, 330, 820, 332), (760, 416, 900, 414)) {
    ln((x0, y0), (x1, y1), stroke: st(hc, 1.1pt))
  }
  // 右页底部边缘手写小注
  for i in range(0, 3) {
    curve(((500 + i * 4, 640 + i * 20), (620 + i * 10, 634 + i * 20), (760, 640 + i * 20)), stroke: st(rgb("#5a4d47"), 0.8pt))
  }
})
