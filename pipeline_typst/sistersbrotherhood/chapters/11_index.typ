#import "../template.typ": *

#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[索引]

#block(width: 100%, above: 0.2em, below: 1.0em, inset: (left: 0.85em), stroke: (left: 1.8pt + c-line))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em)
  #set text(size: 9pt, fill: luma(70))
  说明：本索引保留原书词条的字母顺序，中文译名后附原英文词条，以便对照与检索；条目后所列页码为原书页码。
]

#let idx-letter(l) = block(above: 0.85em, below: 0.3em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
  #text(size: 11pt, weight: "bold", fill: c-blue, font: "Times New Roman")[#l]
  #h(0.5em)
  #line(length: 96%, stroke: 0.5pt + c-line)
]

#let idx-entry(term, pages) = (
  text(size: 9.2pt)[#term],
  text(size: 9.0pt, fill: luma(55), font: "Times New Roman")[#pages],
)

#let idx-block(rows) = block(width: 100%, above: 0.1em, below: 0.35em)[
  #set par(first-line-indent: 0pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.8em,
    row-gutter: 0.34em,
    align: (left + top, right + top),
    ..rows.flatten(),
  )
]

#idx-letter("A")
#idx-block((
  idx-entry([身体健全（Able-bodiedness）], [21]),
  idx-entry([学术庇护（Academic patronage）], [75]),
  idx-entry([埃萨拉（Aesara）], [30]),
  idx-entry([喜爱（Affection）], [75, 80]),
  idx-entry([疏离（Alienation）], [3, 4, 13–15, 19, 22–25, 34, 49, 52, 55–57, 60, 61, 64, 83, 88, 89]),
  idx-entry([分析哲学（Analytic philosophy）], [3, 7]),
  idx-entry([汉娜·阿伦特（Arendt, Hannah）], [35]),
  idx-entry([亚里士多德（Aristotle）], [37, 40, 44, 45, 49, 50, 79]),
  idx-entry([米利都的阿斯帕西娅（Aspasia of Miletus）], [31]),
  idx-entry([玛丽·阿斯特尔（Astell, Mary）], [43, 44]),
  idx-entry([专注倾听（Attentive listening）], [66, 76]),
))

#idx-letter("B")
#idx-block((
  idx-entry([普兰·德·拉·巴尔（Barre, Poulain de la）], [44]),
  idx-entry([乔治·巴塔耶（Bataille, Georges）], [79]),
  idx-entry([克里斯汀·巴特斯比（Battersby, Christine）], [36]),
  idx-entry([西蒙娜·德·波伏娃（Beauvoir, Simone de）], [4, 45, 78, 79]),
  idx-entry([桑德琳·贝尔热斯（Bergès, Sandrine）], [44]),
  idx-entry([黛布拉·贝尔戈芬（Bergoffen, Debra）], [78]),
  idx-entry([黑人女性主义（Black feminism）], [58]),
  idx-entry([朱迪丝·巴特勒（Butler, Judith）], [40]),
))

#idx-letter("C")
#idx-block((
  idx-entry([哲学正典（Canon, philosophical）], [13, 23, 34, 36, 37, 41, 43, 44]),
  idx-entry([资本主义（Capitalism）], [68, 75]),
  idx-entry([关怀（Care）], []),
  idx-entry([　伦理（ethics）], [14, 23, 73, 79–82]),
  idx-entry([　成熟关怀（mature）], [80, 81, 88]),
  idx-entry([　自我关怀（of the self）], [81]),
  idx-entry([玛格丽特·卡文迪什（Cavendish, Margaret）], [43]),
  idx-entry([埃米莉·杜·夏特莱（Châtelet, Émilie du）], [43]),
  idx-entry([克里斯蒂娜·德·皮桑（Christine de Pizan）], [19, 33, 44]),
  idx-entry([顺性别（Cisgender）], [15]),
  idx-entry([意识提升（Consciousness raising）], [20]),
  idx-entry([安妮·康威（Conway, Anne）], [43]),
  idx-entry([布里奇特·库珀（Cooper, Bridget）], [75]),
  idx-entry([克拉特斯（Crates）], [30–33]),
  idx-entry([金伯利·克伦肖（Crenshaw, Kimberlé）], [20]),
  idx-entry([达玛丽斯·卡德沃思·马沙姆（Cudworth Masham, Damaris）], [43]),
  idx-entry([犬儒学派（Cynics）], [30, 31]),
))

#idx-letter("D")
#idx-block((
  idx-entry([雅克·德里达（Derrida, Jacques）], [25]),
  idx-entry([勒内·笛卡尔（Descartes, René）], [43]),
  idx-entry([玛格丽特·德洛里耶（Deslauriers, Marguerite）], [44]),
  idx-entry([克里斯蒂·多特森（Dotson, Kristie）], [12, 56]),
  idx-entry([W. E. B. 杜波依斯（Du Bois, W. E. B.）], [24]),
))

#idx-letter("E")
#idx-block((
  idx-entry([早期女性哲学家（Early women philosophers）], [41, 42]),
  idx-entry([波希米亚的伊丽莎白（Elisabeth of Bohemia）], [43]),
  idx-entry([具身性（Embodiment）], []),
  idx-entry([　去具身化（disembodiment）], [59, 60]),
  idx-entry([　驯顺的身体（docile bodies）], [91]),
  idx-entry([　被体验的身体（lived body）], [65]),
  idx-entry([爱比克泰德（Epictetus）], [30]),
  idx-entry([伊壁鸠鲁（Epicurus）], [30]),
  idx-entry([欧洲中心主义（Eurocentrism）], [46]),
  idx-entry([存在主义（Existentialism）], [24]),
))

#idx-letter("F")
#idx-block((
  idx-entry([弗朗茨·法农（Fanon, Franz）], [50]),
  idx-entry([女性主义教育学（Feminist pedagogy）], [13, 15, 19–22, 49, 67, 69]),
  idx-entry([聚焦（Focusing）], [3, 14, 64–66]),
  idx-entry([米歇尔·福柯（Foucault, Michel）], [60]),
  idx-entry([保罗·弗莱雷（Freire, Paolo）], [19]),
))

#idx-letter("G")
#idx-block((
  idx-entry([性别流动（Genderfluid）], [15]),
  idx-entry([性别均等（Gender parity）], [3, 5]),
  idx-entry([慷慨（Generosity）], [12, 14, 73, 75, 77–79, 88, 93]),
  idx-entry([天才崇拜（Genius, cult of）], [13, 29, 34, 38, 39]),
  idx-entry([卡罗尔·吉利根（Gilligan, Carol）], [80]),
  idx-entry([安特耶·吉姆勒（Gimmler, Antje）], [66]),
  idx-entry([全球危机（Global crises）], [93]),
  idx-entry([奥兰普·德·古热（Gouges, Olympe de）], [44]),
  idx-entry([玛丽·德·古尔奈（Gournay, Mari de）], [44]),
))

#idx-letter("H")
#idx-block((
  idx-entry([骚扰（Harassment）], [7–10, 14, 53, 90]),
  idx-entry([桑德拉·哈丁（Harding, Sandra）], [24]),
  idx-entry([南希·哈特索克（Hartsock, Nancy）], [24]),
  idx-entry([弗里加·豪格（Haug, Frigga）], [20]),
  idx-entry([帕特里夏·海恩斯（Haynes, Patricia）], [56]),
  idx-entry([G. W. F. 黑格尔（Hegel, G. W. F.）], [24]),
  idx-entry([马丁·海德格尔（Heidegger, Martin）], [37]),
  idx-entry([埃洛伊兹（Héloïse）], [32, 44]),
  idx-entry([等级（Hierarchy）], [20, 39, 74, 75, 77]),
  idx-entry([帕特里夏·希尔·柯林斯（Hill-Collins, Patricia）], [10, 20]),
  idx-entry([希帕基娅（Hipparchia）], [30–33]),
  idx-entry([历史性（Historicity）], [59]),
  idx-entry([同性社交性（Homosociality）], [33, 34, 89]),
  idx-entry([阿克塞尔·霍耐特（Honneth, Axel）], [78]),
  idx-entry([贝尔·胡克斯（hooks, bell）], [19, 21]),
  idx-entry([希帕提娅（Hypatia）], [31, 33]),
))

#idx-letter("I")
#idx-block((
  idx-entry([克努兹·伊勒里斯（Illeris, Knud）], [67]),
  idx-entry([隐性偏见（Implicit bias）], [2, 10, 11, 44, 76, 90, 92]),
  idx-entry([内部言语（Inner speech）], [35]),
  idx-entry([交叉性（Intersectionality）], [14, 20, 68]),
  idx-entry([露丝·伊利格瑞（Irigaray, Luce）], [32, 40]),
))

#idx-letter("K")
#idx-block((
  idx-entry([伊曼努尔·康德（Kant, Immanuel）], [36, 43]),
  idx-entry([知（Knowing）], []),
  idx-entry([　不知（not-knowing）], [3, 56]),
  idx-entry([　知识所有权（ownership of knowledge）], [32, 51]),
))

#idx-letter("L")
#idx-block((
  idx-entry([雅克·拉康（Lacan, Jacques）], [25]),
  idx-entry([讲座（Lectures）], [20, 21, 45, 65, 66, 68, 69, 77, 82, 91]),
  idx-entry([米歇尔·勒·德夫（Le Dœuff, Michèle）], [13]),
  idx-entry([伊曼纽尔·列维纳斯（Levinas, Emmanuel）], [79]),
))

#idx-letter("M")
#idx-block((
  idx-entry([凯瑟琳·麦考利（Macaulay, Catharine）], [19]),
  idx-entry([卢克雷齐娅·马里内拉（Marinella, Lucrezia）], [33, 44]),
  idx-entry([卡尔·马克思（Marx, Karl）], [25]),
  idx-entry([马塞尔·莫斯（Mauss, Marcel）], [79]),
  idx-entry([梅利莎（Melissa）], [30, 31]),
  idx-entry([记忆工作（Memory work）], [20, 21]),
  idx-entry([功绩主义（Meritocracy）], [92, 93]),
  idx-entry([莫里斯·梅洛-庞蒂（Merleau-Ponty, Maurice）], [35, 62]),
  idx-entry([\#MeToo 运动（MeToo, \#）], [8, 14, 20]),
  idx-entry([微不平等（Micro-inequity）], [10, 90, 92]),
  idx-entry([查尔斯·W·米尔斯（Mills, Charles W.）], [56]),
  idx-entry([正念（Mindfulness）], [20]),
  idx-entry([厌女（Misogyny）], [93]),
  idx-entry([米娅（Myia）], [30, 31]),
  idx-entry([穆斯（Mys）], [30]),
))

#idx-letter("N")
#idx-block((
  idx-entry([新自由主义（Neoliberalism）], [93]),
  idx-entry([弗里德里希·尼采（Nietzsche, Friedrich）], [37, 38, 79]),
  idx-entry([内尔·诺丁斯（Noddings, Nel）], [80]),
  idx-entry([非二元（Nonbinary）], [15]),
  idx-entry([玛莎·努斯鲍姆（Nussbaum, Martha）], [40]),
))

#idx-letter("O")
#idx-block((
  idx-entry([退出（Opting out）], [1, 5, 6, 34]),
))

#idx-letter("P")
#idx-block((
  idx-entry([激情（Passion）], [14, 45, 49, 78, 87]),
  idx-entry([解放的教育学（Pedagogy of liberation）], [19]),
  idx-entry([佩里克提奥涅（Perictione）], [30]),
  idx-entry([托芙·彼得森（Pettersen, Tove）], [80, 82, 88]),
  idx-entry([现象学（Phenomenology）], [3, 4, 7, 62, 65, 68]),
  idx-entry([芬提斯（Phintys）], [29–32, 41, 42]),
  idx-entry([柏拉图（Plato）], [19, 29–31, 40, 41, 44, 50, 51, 75, 78]),
  idx-entry([积极歧视（Positive discrimination）], [12, 13]),
  idx-entry([后人类主义（Posthumanism）], [20]),
  idx-entry([权力斗争（Power struggles）], [14, 22, 73, 76, 87]),
  idx-entry([特权漫步（Privilege walk）], [22]),
  idx-entry([基于问题的学习（Problem-based learning）], []),
  idx-entry([　项目导向的基于问题的学习（project-oriented—problem-based learning）], [23, 67]),
  idx-entry([精神分析理论（Psychoanalytic theory）], [3]),
  idx-entry([哲学作为解谜（Puzzle solving, philosophy as）], [61]),
  idx-entry([毕达哥拉斯学派（Pythagoreans）], [30, 63]),
))

#idx-letter("R")
#idx-block((
  idx-entry([种族（Race）], [2, 3, 5, 11, 20, 21, 40, 49, 53, 56, 59, 87, 89, 90]),
  idx-entry([承认（Recognition）], [3, 32, 35, 39, 52, 73, 78, 79]),
  idx-entry([反思性（Reflectivity）], [76]),
  idx-entry([远程学习（Remote learning）], [15, 62]),
  idx-entry([玛蒂娜·罗伊特（Reuter, Martina）], [44]),
  idx-entry([罗兰夫人（Roland, Madame）], [44]),
  idx-entry([让-雅克·卢梭（Rousseau, Jean-Jacques）], [44, 45]),
))

#idx-letter("S")
#idx-block((
  idx-entry([让-保罗·萨特（Sartre, Jean-Paul）], [24]),
  idx-entry([阿图尔·叔本华（Schopenhauer, Arthur）], [37, 38]),
  idx-entry([研讨班（Seminars）], [37, 45, 55, 61–63, 66, 75]),
  idx-entry([感官（Senses）], [3, 14, 24, 25, 39, 41, 42, 49–51, 53, 54, 61, 62, 64, 65, 67, 76, 80, 82, 88, 89]),
  idx-entry([性取向（Sexual orientation）], [2, 3, 21, 49, 56]),
  idx-entry([处境（Situation）], [2–5, 7, 8, 10, 11, 13–15, 19–24, 29, 33, 34, 37, 40, 45, 49, 53–58, 60–62, 73, 74, 76–79, 81, 88–90, 92, 93]),
  idx-entry([社会阶级（Social class）], [3, 21, 49, 83, 87]),
  idx-entry([苏格拉底（Socrates）], [30, 31, 39, 41, 75]),
  idx-entry([声音漫步（Sound walk）], [62]),
  idx-entry([刻板印象威胁（Stereotype threat）], [2, 10, 11, 90, 92]),
  idx-entry([暑期学校（Summer school）], [4, 13, 14, 19, 21, 23, 29, 44–46, 49, 63–68, 73, 81–83, 88]),
))

#idx-letter("T")
#idx-block((
  idx-entry([泰阿诺（Theano）], [30]),
  idx-entry([西格丽德·托尔盖尔斯多蒂尔（Thorgeirsdottir, Sigridur）], [64]),
  idx-entry([跨性别（Transgender）], [10]),
  idx-entry([触发警告（Trigger warning）], [21, 91]),
  idx-entry([琼·特朗托（Tronto, Joan）], [80]),
  idx-entry([暴政（Tyranny）], [80]),
))

#idx-letter("U")
#idx-block((
  idx-entry([代表性不足（Underrepresentation）], [1, 2, 4, 7, 11, 13, 14, 56, 58, 87, 89]),
))

#idx-letter("W")
#idx-block((
  idx-entry([路德维希·维特根斯坦（Wittgenstein, Ludwig）], [38]),
  idx-entry([玛丽·沃斯通克拉夫特（Wollstonecraft, Mary）], [19, 43, 45]),
  idx-entry([理查德·赖特（Wright, Richard）], [24]),
))
