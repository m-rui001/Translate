#import "../template.typ": *

// ===== 成员机构致谢 =====
#front-heading("成员机构致谢")

Lever Press 是一项联合事业。本书得以出版，有赖于以下机构的 Lever Press 成员图书馆的慷慨资助：

#{
  set par(first-line-indent: 0pt, leading: 0.75em)
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
  let names = (
    "Amherst College", "Berea College", "Bowdoin College", "Carleton College",
    "Central Washington University", "Claremont Graduate University", "Claremont McKenna College",
    "Clark Atlanta University", "College of Saint Benedict & Saint John’s University",
    "The College of Wooster", "Davidson College", "Denison University", "DePauw University",
    "Grinnell College", "Hamilton College", "Harvey Mudd College", "Hollins University",
    "Iowa State University", "Keck Graduate Institute", "Knox College", "Lafayette College",
    "Macalester College", "Middlebury College", "Morehouse College", "Norwich University",
    "Penn State University", "Pitzer College", "Pomona College", "Randolph-Macon College",
    "Rollins College", "Santa Clara University", "Scripps College", "Skidmore College",
    "Smith College", "Spelman College", "Susquehanna University", "Swarthmore College",
    "Trinity University", "UCLA Library", "Union College", "University of Idaho",
    "University of Northern Colorado", "University of Puget Sound", "University of San Francisco",
    "University of Vermont", "Ursinus College", "Vassar College", "Washington and Lee University",
    "Whitman College", "Whittier College", "Whitworth University", "Willamette University",
    "Williams College",
  )
  let half = calc.ceil(names.len() / 2)
  grid(
    columns: (1fr, 1fr),
    column-gutter: 1.4em,
    row-gutter: 0.38em,
    ..range(half).map(i => names.at(i)) +
      range(half).map(i => if i + half < names.len() { names.at(i + half) } else { [] }).flatten()
  )
}

// ===== 前言 =====
#front-heading("前言")

在我们任教的文理学院，我们有幸与一群“音乐杂食者”学生共处：他们既迷恋古典音乐，也热爱 K-pop、蓝草、嘻哈、重金属和雷鬼。他们从未生活在一个可以把新音乐或不熟悉的音乐斥为“不是音乐”的世界里——尽管曾有人这样贬低爵士和嘻哈。我们很幸运能教这样的学生，因为他们的音乐胃口塑造着我们的教学。仅仅用我们当年被教的方式来教他们是不够的；相反，我们一边探索对自己而言尚属新鲜的音乐与教学法，一边从学生不断变化的兴趣、广泛的品味，以及他们对那些研究生讨论课从未承认过的音乐的崭新视角中学习。受音乐史教学法近期趋势的启发，也受我们所服务的学生的启发，我们帮助改写了院系的课程设置，以打破音乐研究内部的传统边界。在高等教育的音乐院系中，古典音乐不再是那个不被特别标记的默认研究对象，而只是我们所处理的众多曲目之一。同样重要的是，在全国各地的院系中，新近的学术研究日益模糊了历史、理论、民族志、声音研究与表演之间的界限。我们的课程和指定阅读材料也应当体现这种同样杂食的、跨学科的音乐研究路径。

我们创办《开放获取音乐学》（Open Access Musicology，简称 OAM），是为了向学生、学者和公众提供易于获取的学术成果，以体现我们对那种杂食式思考方式的承诺——我们在学生身上，也日益在课程设置中，如此欣赏这种思考方式。OAM 的论文拥抱复杂性，提出并不总有简单答案的难题。它们以透明的方式提出令人信服的论证，因此我们可以用它们来示范良好的写作。它们汲取多样化的来源与方法，因此我们的学生得以向站在领域前沿的学者学习如何做音乐学。它们还跨越学科与地理的边界，因此学生能够遭遇音乐世界的广阔，更不用说理解这个世界的众多路径。简言之，我们创办 OAM，是为了给自己的课堂——也希望给更多人的课堂——积累一套教学材料。

在这本 OAM 的第二卷中，我们与五位新作者和一位第一卷的回归作者合作，为读者提供多条穿行于丰富材料之间的路径。例如，古尔明德·博加尔（Gurminder Bhogal）的论文批判了在贝多芬交响曲、二十世纪初法国音乐和北印度古典表演实践中对待“结构”与“装饰”的传统方式。她论证说，装饰绝非单纯的华丽点缀；把音乐设想为从表面到某个想象内核的“层次”，暴露出某些音乐分析其实深陷于种族等级制之中。从这一论证出发，读者很容易连接到丹尼尔·巴罗尔斯基对表演批评中种族化美学的讨论，或连接到丽贝卡·赛佩斯（Rebecca Cypess）对十八世纪音乐沙龙中女性的研究——这些有影响力的人物的强大能动性长期被历史书写抹去。赛佩斯对不同历史如何被书写的关注，又连接到爱德华多·埃雷拉（Eduardo Herrera）提出的史学问题：他考察了拉丁美洲古典音乐去殖民化在制度上的成功与失败。读者还可以把博加尔对另类教学法的思考，与梅根·凯斯·朗（Megan Kaes Long）关于调式理论的论文并置，或者与詹妮弗·弗雷泽（Jennifer Fraser）和加布里埃拉·利纳雷斯（Gabriela Linares）关于用数字地图呈现民族志研究成果之益处的论文并置。

《开放获取音乐学》第二卷还继续冲击那些长期限制音乐与声音研究方法和问题的学科边界。两卷中的许多论文（第一卷的巴库姆、希博夫斯基和多夫；第二卷的巴罗尔斯基、博加尔和赛佩斯）把表演者引入此前以作曲家为中心的历史叙事，促使读者就具身、再现与再创造提出新问题。另一些论文（第一卷的巴库姆、赛佩斯和威廉斯；第二卷的埃雷拉）则围绕乐器、录音技术和赞助制度所体现的声音与音乐的物质起源之影响展开。我们的作者对事件或空间（希博夫斯基、多夫以及弗雷泽/利纳雷斯）或乐谱（博加尔、布利姆、格拉纳德和朗）进行细读。他们几乎所有人——尤其是本卷中博加尔和埃雷拉的论文——都提请注意知识生产中的政治。这些作者表明，音乐与声音的研究建立在历史路径与传统之上，无论好坏。正如每篇论文自传式的导言所表明的，音乐研究始终反映着拥有独特视角与经历的个人作者的优先关切。

在选择你自己的阅读路径时，我们希望你会思考《开放获取音乐学》究竟以哪些方式真正实现了开放获取。这些论文是为广泛的读者而写的；得益于资助 Lever Press 的机构之慷慨，本卷的数字版本可免费获取；这本论文集也开放给不同的使用方式。但正如任何形式的文化的（或烹饪的）杂食一样，我们承认我们对食材和菜肴的选择仍然有限。《开放获取音乐学》从不假装呈现完整的历史、涵盖一个主题的所有要素，或满足每位读者的议程。相反，每篇论文都提供一个入口，引向进一步的沉思与研究。我们邀请你循着论文之间的主题联系，追索注释或作者提供的其他在线资源，或者干脆把论文中的问题改造成新的、令人兴奋的研究与创造形式。这些论文已经为我们的学生和他们的老师提供了丰富的学习机会。我们很高兴能与你们分享它们。

#align(right)[——丹尼尔·巴罗尔斯基、路易斯·爱泼斯坦]

// ===== 致谢 =====
#front-heading("致谢")

《开放获取音乐学》在很大程度上是一项出于爱的工作。作者、编者和出版者并不从这项工作中获利，尽管我们中的许多人很幸运能获得机构对我们时间与精力的支持。我们要深切感谢作者们的辛勤工作与耐心，感谢编委会，也感谢所有审阅本文集论文的人。我们还要感谢 Lever Press 董事会认可 OAM 这样一件奇特的事业，感谢支持我们工作的 Lever 编辑、文字编辑、排版人员和后端技术专家。我们也永远感谢数十位审阅、阅读、讲授并学习我们论文的教师和学生。我们向所有作者提出挑战：带着目的写作，并保持相关性。你们的回应让我们希望，这些论文能继续在未来促成积极的改变。

丹尼尔·巴罗尔斯基，编者

路易斯·爱泼斯坦，编者

2022 年 5 月
