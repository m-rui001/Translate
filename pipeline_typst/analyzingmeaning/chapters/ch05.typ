#import "../template.typ": *
#import "../refs.typ": *

== 词义 <sec:5>
=== 引言 <sec:5.1>
在#ref(<sec:2>, supplement: none)中，我们引入了涵义与所指之间的重要区分。我们指出，单个词可能具有不止一种涵义，这种情况称为#sc[词汇歧义]。我们还指出，具有不同涵义的两个表达式在特定语境中可以具有相同的所指，但具有相同涵义的两个表达式在每一个可以想象的语境中都必须具有相同的所指。那么，如果一个词可以用来指称好几种不同种类的事物，这是否意味着它具有好几种不同的涵义？答案是：有时是，有时不是。本章旨在帮助你针对具体情况回答这类问题。

我们在第 #ref(<sec:5.2>, supplement: none) 节从这样一个观察开始：说话人常常有多种方式指称某个特定事物。说话人可能使用的各种表达式反映了不同的#sc[识解]，即思考该事物的不同方式。在第 #ref(<sec:5.3>, supplement: none) 节中，我们讨论几种诊断性测试，用来区分真正的词汇歧义与其他类似模式，如模糊和欠指定。然后我们区分两种不同类型的词汇歧义：#sc[多义]与#sc[同音]，并承认作出这一区分并不总是容易；我们还讨论语境在使听者选出有歧义词形的预期涵义方面的作用。

在第 #ref(<sec:5.4>, supplement: none) 节中，我们讨论创造新词义的一些方式，包括#sc[强制]和修辞格。在第 #ref(<sec:5.5>, supplement: none) 节中，我们把第 #ref(<sec:5.3>, supplement: none) 节发展出的原则应用于某种所指变化的模式，以 #en[book] 这类词为例：它们既可以用来指称物理对象，也可以用来指称其所包含的文本或语篇。

=== 词义作为对外部现实的识解 <sec:5.2>
词语给我们提供了描述世界的方式。然而，我们的语言描述从来不是完整的。在选择一个词来描述某个特定事物或事件时，我们选择表达某些信息，而让许多其他信息不被表达。例如，假设我右手拿着一块抹布，在桌面来回移动。如果你问我在做什么，我可以用（#exr("ex:5.1")a）或（#exr("ex:5.1")b）来回答。

#ex[
#sublist[
#sub("a.", [
I am wiping the table.#linebreak()
])
#sub("b.", [
I am cleaning the table.#linebreak()
])
#sub("c.", [
I wiped/??cleaned the table but it is no cleaner than before.#linebreak()
])
#sub("d.", [
I cleaned/\#wiped the table without touching it.
])
]

]

在这种情况下，（#exr("ex:5.1")a）和（#exr("ex:5.1")b）都会是对该事件的真实描述，但它们的意思并不相同。通过选择 #en[clean] 一词，我指明桌子状态的某种变化，但没有说明方式。通过选择 #en[wipe] 一词，我指明某种方式，但没有声称状态变化。这两个动词所关联的不同蕴涵可以用（#exr("ex:5.1")c–d）这样的例子来证明。

再举第二个例子：假设你书桌上有一块大的石英晶体，你用它作镇纸。如果我想更仔细地看这个对象，我可以说：#en[May I look at your paperweight?] 或者说：#en[May I look at that quartz crystal?] 显然 #en[paperweight] 和 #en[quartz crystal] 意思不同；但在这种语境中它们可以具有相同的所指对象。每个词的词汇意义都包含该所指对象所具有的某些特征，但两个词都没有编码该所指对象的全部属性。选择使用哪个词反映了说话人对该对象的#sc[识解]（或思考方式），并使说话人对该对象性质的某些信念而非其他信念作出承诺。

在分析词义时，我们试图说明的是语言编码的信息，而不是可能与某个特定词相关联的全部百科知识（或关于世界的知识）。例如，石英晶体在水中下沉是关于世界的事实，但大概不是 #en[quartz] 一词的语言属性。但我们需要意识到，语言知识与关于世界的知识之间的这一区分常常很难作出。

=== 词汇歧义 <sec:5.3>
==== 歧义、模糊与不确定 <sec:5.3.1>
在#ref(<sec:2>, supplement: none)中，我们讨论过像 #exr("ex:5.2") 中的词汇歧义例子。这些句子有歧义，因为它们含有一个具有不止一种涵义的词形，因而可以用来指称非常不同种类的事物。例如，我们可以用 #en[case] 一词指一种容器或一种法律诉讼；#en[lies] 可以作名词指虚假陈述，也可以作动词表示某物的姿势或位置。这些词有各种各样的所指对象，因为它们具有多种涵义，即有歧义。正如我们在#ref(<sec:2>, supplement: none)中指出的，这些句子在特定语境中的真值将取决于选择了该歧义词的哪个涵义。

#ex[
#sublist[
#sub("a.", [
The farmer allows walkers to cross the field for free, but the bull #en[charges].#linebreak()
])
#sub("b.", [
Headline: Drunk gets nine months in violin #en[case].#linebreak()
])
#sub("c.", [
Headline: Reagan wins on budget, but more #en[lies] ahead.
])
]

]

然而，还存在其他种类的所指变化：即使一个词可能只有一种涵义，它也可以用来指称不同种类的事物。例如，我可以用 #en[cousin] 一词指称我父母的兄弟姐妹的孩子，但所指的人既可能是男性也可能是女性。同样，#en[kick] 一词意思是“用脚踢某物”，但没有说明用的是左脚还是右脚。#footnote[Lakoff #cite(<Lakoff1970>)。] 我们将说 #en[cousin] 一词在性别方面是#sc[不确定的]，而 #en[kick] 一词在使用哪只脚方面是不确定的。#footnote[我们遵循 Kennedy #cite(<Kennedy2011>) 使用#sc[不确定性]这一术语；正如他所指出的，一些其他作者使用#sc[概括性]一词。Gillon #cite(<Gillon1990>) 区分了这两个术语，用#sc[概括性]表示上位词。] 我们将论证，这类例子不是词汇歧义的实例：这两种情况都不需要我们为单个词形设定两个不同的涵义。我们作出这一主张的依据将在下面第 #ref(<sec:5.3.2>, supplement: none) 节讨论。

另一类所指变化出现在 #en[tall] 或 #en[bald] 这样的词上。一个人要多高才能被称为“高”？一个人可以掉多少头发而不被视为“秃”？语境是一个因素：一个在体操俱乐部成员中被认为很高的年轻人，如果去参加职业篮球队选拔，可能就不会被认为高。但即使我们把讨论限制在职业篮球运动员中，也不存在某个特定身高（例如两米），高于它就被认为高、低于它就不被认为高。我们说这类词是#sc[模糊的]，意思是它们可能所指对象的界限无法精确界定。#footnote[许多作者（#cite(<Kempson1977>)、#cite(<Lakoff1970>)、#cite(<Tuggy1993>)）使用#sc[模糊性]作为涵盖性术语，把概括性或不确定性包含为子类型。]

Kennedy #cite(<Kennedy2011>) 提到模糊性的三个区别性特征。第一，依赖语境的真值条件：我们已经看到，同一个人在一个语境中（体操俱乐部）可以被真正地说成是高的，而在另一个语境中（职业篮球队）则不是高的。不确定性则不是这样；如果某人在一个语境中是我的表亲，他或她在其他语境中通常也会是我的表亲。

第二，模糊谓词具有边界情形。大多数人大概会同意，一瓶两美元的葡萄酒是便宜的，而一瓶五百美元的葡萄酒是昂贵的。但一瓶五十美元的葡萄酒呢？大多数人大概会同意爱因斯坦是个天才，而某些其他人显然不是。但有些非常聪明的人，当被问及 #en[genius] 一词是否适用于他们时，我们可能会有分歧；或者我们可能干脆说“我不确定”。这类边界情形通常不会出现在不确定性中；我们通常不会对某个人是不是我们的表亲产生分歧。

Gillon #cite(<Gillon1990>) 提供了另一个例子：

#quotebox[
诸如 #en[city] 这样的词很好地例示了模糊性。尽管关于它是否适用于蒙特利尔（1991 年人口：市区范围内 1,016,376）或金斯维尔（安大略省，1991 年人口：5,716）确实存在确定答案；但对于它是否适用于红鹿市（阿尔伯塔省，1991 年人口：58,145）或穆斯乔（萨斯喀彻温省，1991 年人口：33,593），却不存在确定答案。这里缺乏答案也不是由于无知（至少如果一个人熟悉加拿大西部地理的话）：关于红鹿市或穆斯乔的任何数量知识都无法确定 #en[city] 是否适用。任何能靠进一步知识来判定该表达式是否适用的情形，就根本不是表明该表达式模糊性的情形；它表明的是使用者的无知……模糊性不会因知识的增长而减轻，无知则会。
]

第三，模糊谓词会产生“一点一点”的悖论。#footnote[技术术语是 #en[连锁悖论]（sorites paradox），也称为堆垛悖论、秃头谬误、连续统谬误等。] 例如，林戈·斯塔尔在 1964 年显然不是秃头；事实上，披头士乐队著名的发型是那个时代他们形象的重要组成部分。现在，如果在 1964 年林戈允许你拔下他的一根头发作为纪念品，他仍然不会变成秃头。认为一个不秃的男人总能掉一根头发而不变成秃头，似乎是有道理的。但如果林戈允许欧洲每个人都拔掉他的一根头发，那么早在每个粉丝都满意之前，他就会变成秃头。但我们不可能说出究竟是哪一根头发的脱落使他变成秃头，因为 #en[bald] 是一个模糊谓词。

另一个可能区分模糊性与不确定性的属性，是这些属性在翻译中的保留程度。不确定性往往是特定语言特有的。有许多有趣而著名的例子，其中翻译对应词在具体程度方面存在差异。例如，马来语没有与英语词 #en[brother] 和 #en[sister] 完全对应的词。该语言用三个词表示兄弟姐妹：#en[abang]“哥哥”、#en[kakak]“姐姐”和 #en[adek]“弟弟或妹妹”。#en[adek] 一词在性别方面是不确定的，而英语词 #en[brother] 和 #en[sister] 在相对年龄方面是不确定的。

普通话有若干不同且更具体的词，它们都会被英语词 #en[uncle] 翻译：伯伯（bóbo）“父亲的哥哥”；叔叔（shūshu）“父亲的弟弟”；姑丈（gūzhàng）“父亲的姐姐或妹妹的丈夫”；舅舅（jiùjiu）“母亲的兄弟”；姨丈（yízhàng）“母亲的姐姐或妹妹的丈夫”。#footnote[#link("http://www.omniglot.com/language/kinship/chinese.htm")[http://www.omniglot.com/language/kinship/chinese.htm]] 因此，英语词 #en[uncle] 在普通话中由词汇区分的各种因素方面是不确定的。

英语词 #en[carry] 在方式方面是不确定的，但许多其他语言用不同的词表示具体的携带方式。据报告，在墨西哥恰帕斯州使用的玛雅语言塞尔塔尔语（Tzeltal）有二十五个表示“携带”的词：#footnote[#link("http://www-01.sil.org/mexico/museo/3di-Carry.htm")[http://www-01.sil.org/mexico/museo/3di-Carry.htm]]

#ex[

1. #en[cuch] ‘carry on one’s back’#linebreak()
2. #en[q'uech] ‘carry on one’s shoulder’ #linebreak()
3. #en[pach] ‘carry on one’s head’ #linebreak()
4. #en[cajnuc'tay] ‘carry over one’s shoulder’#linebreak()
5. #en[lats'] ‘carry under one’s arm’#linebreak()
6. #en[chup] ‘carry in one’s pocket’#linebreak()
7. #en[tom] ‘carry in a bundle’#linebreak()
8. #en[pet] ‘carry in one’s arms’#linebreak()
9. #en[nol] ‘carry in one’s palm’#linebreak()
10. #en[jelup'in] ‘carry across one’s shoulder’#linebreak()
11. #en[nop'] ‘carry in one’s fist’#linebreak()
12. #en[lat'] ‘carry on a plate’#linebreak()
13. #en[lip'] ‘carry by the corner’#linebreak()
14. #en[chuy] ‘carry in a bag’#linebreak()
15. #en[lup] ‘carry in a spoon’#linebreak()
16. #en[cats'] ‘carry between one’s teeth’#linebreak()
17. #en[tuch] ‘carry upright’#linebreak()
18. #en[toy] ‘carry holding up high’#linebreak()
19. #en[lic] ‘carry dangling from the hand’#linebreak()
20. #en[bal] ‘carry rolled up (like a map)’#linebreak()
21. #en[ch'et] ‘carry coiled up (like a rope)’#linebreak()
22. #en[chech] ‘carry by both sides’#linebreak()
23. #en[lut'] ‘carry with tongs’#linebreak()
24. #en[yom] ‘carry several things together’#linebreak()
25. #en[pich'] ‘carry by the neck’

]

相比之下，在英语中模糊的词往往在其他语言中有同样模糊的翻译对应词。这是因为模糊性与某些语义类别的词相关，尤其是与 #en[big]、#en[tall]、#en[expensive] 等程度形容词相关。模糊性对语义分析来说是一个特别有趣且富有挑战性的问题，我们将在后面章节再次讨论。

==== 区分歧义与模糊和不确定 <sec:5.3.2>
西班牙语词 #en[llave] 可以用来指称英语中会称为 #en[key]、#en[faucet] 或 #en[wrench]/#en[spanner] 的东西。#footnote[Jonatan Cordova（私人通信）告知我，这个词在摔跤中也可以表示“锁”。] 我们如何判断 #en[llave] 是具有多种涵义（即有歧义），还是具有一种模糊或不确定的涵义？人们提出了若干语言测试来帮助我们作出这一判断。

最常见的测试基于这样一个原则：歧义词的不同涵义是#sc[相互对立的]。#footnote[Cruse #cite(<Cruse1986>, supplement: [61])。] 这意味着一个词的两个涵义不能同时适用。那些似乎要求某个词的一次使用同时具有两个涵义的句子，如 #exr("ex:5.4") 中的那些，称为#sc[双关语]。

#ex[
#sublist[
#sub("a.", [
The hunter went home with five bucks in his pocket.#linebreak()
])
#sub("b.", [
The batteries were given out free of charge.#linebreak()
])
#sub("c.", [
I didn’t like my beard at first. Then it grew on me.#linebreak()
])
#sub("d.", [
When she saw her first strands of gray hair, she thought she’d dye.#linebreak()
])
#sub("e.", [
When the chair in the Philosophy Department became vacant, 
  the Appointment Committee sat on it for six months.#footnote[Cruse#cite(<Cruse2000>, supplement: [108]).]
])
]

]

句子（#exr("ex:5.4")d）说明了英语拼写的一个问题，即发音相同的词可以拼写不同（#en[dye] 与 #en[die]）。因为语言分析通常关注口语而不是书面语，我们把这类词形视为有歧义；我们将在下一节进一步讨论这个问题。

在含有并列结构的句子中，单个词的涵义发生冲突或不相容，如 #exr("ex:5.5") 中的那些，常用希腊语术语#sc[轭式搭配]（zeugma，读作 \[ˈzuɡmə\]）来指称。

#ex[
#sublist[
#sub("a.", [
Mary and her visa expired on the same day.#footnote[Adapted from Cruse#cite(<Cruse1986>, supplement: [61]).]#linebreak()
])
#sub("b.", [
He carried a strobe light and the responsibility for the lives of his men.#footnote[Tim O’Brien, #en[The Things They Carried], via grammar.about.com.]#linebreak()
])
#sub("c.", [
On his fishing trip, he caught three trout and a cold.#footnote[#link("http://dictionary.reference.com/browse/zeugma")[http://dictionary.reference.com/browse/zeugma]]
])
]

]

像 #exr("ex:5.4") 和 #exr("ex:5.5") 中那些句子的古怪或幽默性质，为涉及两个不同涵义提供了证据，即为真正的词汇歧义提供了证据。另一种广泛使用的检验两个涵义之间对立性的方法是#sc[同一性测试]。#footnote[Lakoff #cite(<Lakoff1970>)、Zwicky & Sadock #cite(<ZwickySadock1975>)。] 这种测试利用这样一个事实：某些种类的省略要求被删除的材料与其先行项具有平行的解释。我们先用一个结构歧义的例子来说明这一测试：#footnote[例子改编自 Kennedy #cite(<Kennedy2011>, supplement: [512])。]

#ex[
#sublist[
#sub("a.", [
The fish is ready to eat.#linebreak()
])
#sub("b.", [
The fish is ready to eat, and so is the chicken.#linebreak()
])
#sub("c.", [
The fish is ready to eat, but the chicken is not.#linebreak()
])
#sub("d.", [
\#The potatoes are ready to eat, but the children are not.
])
]

]

句子（#exr("ex:5.6")a）具有结构歧义：fish 既可以被解释为 #en[eat] 的施事，也可以被解释为受事。例（#exr("ex:5.6")b）中的两个分句都以同样方式有歧义。这预测该句子应当有四种逻辑上可能的解释；但实际上大多数英语说话人只接受其中两种。如果把 fish 解释为施事，那么 chicken 也必须被解释为施事；如果把 fish 解释为受事，那么 chicken 也必须被解释为受事。平行性限制排除了 fish 是吃者而 chicken 被吃（或反之）的读法。例（#exr("ex:5.6")c）也是如此。句子（#exr("ex:5.6")d）之所以古怪，是因为所用的名词强烈倾向于让两个分句作不同解释：potatoes 必须是受事，而 children 必须是施事，违反了平行性限制。

例 #exr("ex:5.7") 说明了用同一性测试处理一个表面上的词汇歧义案例：#en[duck] 既可以指一种动作（低下头或上半身），也可以指一种水禽。（事实上，这是一个相当明显的词汇歧义案例，因为这两种用法具有不同的词性，而这在模糊或不确定性中通常是不可能的。我们在此的目的是验证这一测试，表明它在明确的案例中给出预期结果，从而为判断不太明显的案例提供合理的证据来源。）

#ex[
#sublist[
#sub("a.", [
John saw her duck.#linebreak()
])
#sub("b.", [
John saw her duck, and so did Bill.
])
]
                       
]

句子（#exr("ex:5.7")a）有歧义，因为 #en[duck] 的两个涵义产生两种不同读法，而在特定情境中其中一种读法可以为真而另一种为假。（#exr("ex:5.7")b）中的两个分句也存在同样的潜在歧义，因此我们同样预测逻辑上应有四种解释；但实际上只有两种可接受。句子（#exr("ex:5.7")b）既可以表示约翰和比尔都看见她做了某个动作，也可以表示他们都看见了一只属于她的水禽。平行性限制阻止了“交叉”读法，这一事实为 #en[duck] 的这两种不同解释是真正不同的涵义提供了证据，即 #en[duck] 实际上具有词汇歧义。

将此与 #exr("ex:5.8") 中的例子相对照。（#exr("ex:5.8")a）第一个分句中的 #en[cousin] 一词指一个男性，而第二个分句中对 #en[cousin] 的隐含指称则指一个女性。这种指称差异并不违反平行性限制，因为 #en[cousin] 的两种用法不是不同涵义，尽管它们在意大利语这样的语言中会被不同的词翻译。同一性测试表明 #en[cousin] 不是词汇歧义，而只是在性别方面未作指定。

#ex[
#sublist[
#sub("a.", [
John is my cousin, and so is Mary.#linebreak()
])
#sub("b.", [
John carried a briefcase, and Bill a backpack.#linebreak()
])
#sub("c.", [
That three-year old is quite tall, but then so is his father.
])
]

]

同样，（#exr("ex:5.8")b）第一个分句中的 #en[carry] 一词大概描述了与第二个分句中对 #en[carry] 的隐含指称不同的动作。该句子允许一种解释：约翰用一只手把公文包夹在身侧，而比尔把背包背在背上；事实上，这在大多数语境中会是最可能的解释。这一解释未被平行性限制阻止，这一事实表明 #en[carry] 不是词汇歧义，而只是在方式方面未作指定（即不确定）。#en[carry] 的这两种用法在塞尔塔尔语这样的语言中会被不同的词翻译，但它们不是不同涵义。

（#exr("ex:5.8")c）第一个分句中 #en[tall] 一词所描述的实际身高，大概远低于第二个分句中对 #en[tall] 隐含指称所描述的身高。这一解释可接受，表明 #en[tall] 不是词汇歧义，而只是模糊。

例 #exr("ex:5.9") 说明了我们如何可以利用同一性测试来研究上面提到的西班牙语词 #en[llave] 的歧义。如果佩德罗和胡安买了、弄坏了或找到了同一种东西——无论是钥匙、水龙头还是扳手——这些句子都可以恰当地使用。但这些句子不能自然地描述涉及不同物体的情境，例如佩德罗买了一把钥匙而胡安买了一把扳手，等等。#footnote[Jonatan Cordova、Steve 和 Monica Parker（私人通信）。] 这一事实为 #en[llave] 确实有歧义而不仅仅是不确定或模糊提供了证据。

#ex[
#sublist[
#sub("a.", [
#table(columns: 7, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Pedro], [compró/rompió], [una], [llave], [y], [también], [Juan.], [Pedro], [bought/broke], [a], [key/etc.], [and], [also], [Juan])#linebreak() ‘Pedro bought/broke a key/faucet/wrench, and so did Juan.’
])
#sub("b.", [
#table(columns: 8, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Pedro], [encontró], [una], [llave], [al], [igual], [que], [Juan.], [Pedro], [found], [a], [key/etc.], [to.the], [same], [that], [Juan])#linebreak() ‘Pedro found a key/faucet/wrench, just like Juan did.’
])
] 
]

有时使用的另一种测试是#sc[涵义关系测试]：不同涵义会有不同的同义词、反义词等（参见#ref(<sec:6>, supplement: none)中对涵义关系的讨论）。例如，#en[light] 一词有两个不同涵义；一个与 #en[heavy] 相反，另一个与 #en[dark] 相反。然而，Cruse #cite(<Cruse1986>, supplement: [56–57]) 提醒说，这一测试并不总是可靠，因为语境特征可能限制一个仅仅模糊或不确定的词在特定用法中可能具有的同义词或反义词范围。

另一种词汇歧义的证据由#sc[矛盾测试]提供。#footnote[Quine #cite(<Quine1960>)、Zwicky & Sadock #cite(<ZwickySadock1975>)、Kennedy #cite(<Kennedy2011>)。] 如果形如 #en[X but not X] 的句子可以为真（即不是矛盾式），那么表达式 X 必定有歧义。例如，#exr("ex:5.10") 中的陈述不被感觉为矛盾式，这一事实为如下主张提供了良好证据：这里所表示的 #en[child] 的两种用法（“后代”与“青春期前的人”）是真正不同的涵义。

#ex[

(Aged mother discussing her grown sons and daughters)#linebreak()
#en[They are not children any more, but they are still my children].

]

如 Ravin & Leacock 所指出的，词汇歧义给翻译带来问题。问题之所以产生，是因为特定词形的不同涵义在另一种语言中不太可能具有相同的翻译对应词。词汇歧义至少可以在两个方面给翻译造成问题：要么对源语言中有歧义的词选错了涵义，要么源语言中某个词最接近的翻译对应词在目标语言中有歧义。在后一种情况下，译文可能以原文所没有的方式产生歧义。

#ex[
#sublist[
#sub("a.", [
Criminal mastermind planning to stage a traffic accident in order to cheat the insurance company: #en[After the crash, you lie down behind the bus and tell the police you were thrown out of the bus through a window].#linebreak()
Unwilling accomplice: #en[I’ll lie there, but I won’t lie].
])
#sub("b.", [
Foreman: #en[I told you to collect a sample of uranium ore from the pit and row it across the river to be tested].#linebreak()
Miner: #en[I have the ore but I don’t have the oar].
])
#sub("c.", [
Rancher (speaking on the telephone): #en[I’ve lost my expensive fountain pen; I think I may have dropped it while we were inspecting the sheep. Can you check the sheep pen to see if it is there?]#linebreak()
Hired hand: #en[I am looking at the pen, but I don’t see a pen].
])
] 
]

描述这一测试的另一种等效方式是：如果存在某种事态或语境，其中某个句子既可以被真正地肯定又可以被真正地否定，那么该句子必定有歧义。#footnote[改编自 Gillon #cite(<Gillon1990>, supplement: [407])。] #exr("ex:5.12") 中引用了说明这一测试如何应用于 #en[drink] 一词两种用法（酒精饮料与任何饮料）的例子：

#ex[
#sublist[
#sub("a.", [
#en[Ferrell has a drink each night before going to bed].
])
#sub("b.", [
“Imagine… this state of affairs: Ferrell has a medical problem which requires that he consume no alcoholic beverages but that he have a glass of water each night before going to bed. One person knows only that he does not consume alcoholic beverages; another knows only that he has a glass of water each night at bedtime. The latter person can truly affirm the sentence in (12a)… But the former person can truly deny it.” (#cite(<Gillon1990>): 407)
])
] 
]

Gillon 指出这是一个非常有用的测试，因为“概括性和不确定性不允许一个句子既被真正地肯定又被真正地否定”（1990: 410）。像 #exr("ex:5.13") 中的句子只能被解释为矛盾式；它们需要某种语用推理才能讲得通。#footnote[用 Gillon 的话说，#en[vertebrate] 一词比 #en[fish] 或 #en[dog] 这类词更“概括”。我们将在下一章讨论这类涵义关系。]

#ex[
#sublist[
#sub("a.", [
\[\#\]She is my cousin and she is not my cousin.#linebreak()
])
#sub("b.", [
\[\#\]I am carrying the bag and I am not carrying the bag.#linebreak()
])
#sub("c.", [
\[\#\]This creature is a vertebrate and it is not a vertebrate.
])
]

]

==== 多义与同音 <sec:5.3.3>
传统上区分两种类型的词汇歧义：#sc[多义]（一个词具有多种涵义）与#sc[同音]（不同的词恰好发音相同）。两种情况都涉及有歧义的词形；区别在于信息在说话人心理词库中的组织方式。

当然，确定信息在心理词库中如何存储并不容易。这不是母语者有意识知道的事情，所以直接问他们两个涵义是否“是同一个词”通常不是可靠的程序。作出这一区分的基本标准是：在多义的情况下，两个涵义被感觉为以某种方式“相关”；两个涵义之间存在“某种可理解的关联”。#footnote[Cruse #cite(<Cruse2000>, supplement: [109])。] 在同音的情况下，两个涵义不相关；即两个涵义之间的语义关系类似于任意选取的任意两个词之间的关系。

在这两种歧义类型之间划出清晰界限很困难，一些作者完全拒绝这一区分。然而，许多歧义词明显属于其中一种或另一种，这一区分是有用的。我们将采用原型方法，提出一些对多义与同音具有原型性的属性，同时承认会有很难分类的情况。

区分多义与同音的一些一般准则：

#xenum((
[多义词的两个涵义通常至少共享一个显著特征或意义成分，而同音词通常不是这样。#footnote[Beekman & Callow #cite(<BeekmanCallow1974>) 提出多义词的#en[所有]涵义都会共享至少一个意义成分，但这个主张肯定太强了。] 例如，表示长度单位（“12 英寸”）的 #en[foot] 涵义与身体部位涵义共享大致相同的尺寸。表示“底部”的 #en[foot] 涵义（如 #en[foot of a tree/mountain] 中）与身体部位涵义共享相对于其所附属对象的相同位置或方位。这些共同特征表明 #en[foot] 是多义的。相比之下，#en[row] 的两个涵义（“划桨”与“排成一行的事物”）似乎毫无共同之处，表明 #en[row] 是同音的。],
[如果一个涵义似乎是另一个的比喻延伸（参见下文关于比喻涵义的讨论），该词很可能是多义的。例如，#en[run] 在 #en[This road runs from Rangoon to Mandalay] 中的涵义可以说是基于跑步动作与跑步者所经过路径之间的转喻，表明这是多义的一个案例。],
[Beekman & Callow #cite(<BeekmanCallow1974>) 提出，对于多义词，一个涵义常常可以被识别为#sc[主要涵义]，其他涵义则被归类为次要或比喻涵义。主要涵义通常是当你请母语者说明词 X 在句子中如何使用，或当你问双语说话人词 X 是什么意思（即询问翻译对应词）时最可能被选择的那个。对于同音词，两个涵义都不太可能以这种方式成为“主要的”。#footnote[Fillmore & Atkins #cite(<FillmoreAtkins2000>, supplement: [100]) 也提出了类似观点。]],
[词源（历史来源）在大多数词典中用作标准，但它不是共时语言分析的可靠基础。（说话人可能知道也可能不知道某些词在历史上的来源，他们对这类问题的想法常常是错误的。）不过，词源与上面列出的标准之间常常有相关性，因为比喻延伸是语义历时变化的常见因素，如第 #ref(<sec:5.4>, supplement: none) 节所讨论的。英语拼写可能提供词源线索，但同样与共时语言分析没有直接关系，后者通常关注口语。],
))

（d）点是词汇意义研究中一条更一般原则的具体应用：词义会随时间变化，一个词的历史意义可能与它的现代意义大不相同。重要的是把我们关于词当前意义的分析建立在#sc[共时]（即同时代）证据之上，除非我们专门研究#sc[历时]（历史）发展。Lyons #cite(<Lyons1977>, supplement: [244]) 如下表达这一原则：

#quotebox[
在语义学中未能尊重历时与共时区分的一种具体表现……就是所谓的#sc[词源谬误]：一种常见的信念，认为词义可以通过调查其起源来确定。一个词位的词源在原则上与共时分析无关。
]

作为一个例子，Lyons 指出，声称现代英语中 #en[curious] 一词的“真正”意义是“小心的”会是愚蠢的，尽管那正是它所源自的拉丁语词的意义。

许多作者区分了#sc[规则的]或#sc[系统的]多义与非系统多义。系统多义涉及以反复出现或可预测的方式相关的涵义。例如，许多表示状态变化的动词（#en[break, melt, split] 等）有两个涵义：一个是及物的（V#sc[#subs[tr]]），另一个是不及物的（V#sc[#subs[intr]]），其中 V#sc[#subs[tr]] 大致意思是“使 V#sc[#subs[intr]]”。同样，许多指称用作工具之物的名词（#en[hammer, saw, paddle, whip, brush, comb, rake, shovel, plow, sandpaper, anchor, tape, chain, telephone] 等）也可以用作动词，大致意思是“使用该工具对适当对象施加作用”。（单个涵义只能具有单个词性，所以这类词的动词用法和名词用法必定代表不同涵义。）

系统多义所涉及的规律性类似于某些语言中与派生形态相关的模式。#footnote[参见 Apresjan #cite(<Apresjan1974>)、Aronoff & Fudeman #cite(<AronoffFudeman2011>, supplement: [ch. 5])。] 这意味着涵义之间的系统关系可以以规则的形式陈述。一些作者提出，只需要把基础或核心意义收入词库，因为次要涵义可以按规则派生。#footnote[例如 Pustejovsky #cite(<Pustejovsky1995>)。] 但即使在系统多义的情况下，次要涵义也需要列出，因为并非规则所许可的每一个扩展涵义实际上都出现在该语言中。例如，有些工具名词没有动词用法，如 #en[scalpel, yardstick, hatchet, pliers, tweezers] 等。对另一些工具名词，动词用法只适用于该工具的非标准使用或非字面涵义：

#ex[
#sublist[
#sub("a.", [
Australian Prime Minister Kevin Rudd has #en[axed] the carbon tax.#linebreak()
])
#sub("b.", [
Alaska Airlines #en[axed] the flights as a precaution.#linebreak()
])
#sub("c.", [
?\*John #en[axed] the tree.
])
] 
]

传统上假定，多义词的所有涵义都会列在同一个词条内，而同音词则出现在不同的词条中。大多数词典采用反映这种词库组织方式的格式。#exr("ex:5.15") 中给出的词形 #en[lean] 的部分词典条目说明了这种格式。#footnote[改编自《韦氏在线词典》（#link("http://www.merriam-webster.com/dictionary/lean")[http://www.merriam-webster.com/dictionary/lean]）。] #en[lean] 的动词用法和形容词用法被当作同音词处理，各自有独立的词条。每个同音词又被分析为多义的，各种涵义列在相应的词条内。

#ex[

#en[lean]#subs[1] (V): 1. to incline, deviate, or bend from a vertical position; 2. to cast one’s weight to one side for support; 3. to rely on for support or inspiration; 4. to incline in opinion, taste, or desire (e.g., #en[leaning toward a career in chemistry]).#linebreak()
#en[lean]#subs[2] (Adj): 1. lacking or deficient in flesh; 2. containing little or no fat (#en[lean meat]); 3. lacking richness, sufficiency, or productiveness (#en[lean profits], #en[the lean years]); 4. deficient in an essential or important quality or ingredient, e.g. (a) of ore: containing little valuable mineral; (b) of fuel mixtures: low in combustible component.

]

这并不是词库可以组织的唯一方式，但我们不在这里探讨各种替代方案。关键点在于：多义涵义是“相关的”，而同音涵义则不相关。

==== 一次一个涵义 <sec:5.3.4>
当使用一个有词汇歧义的词时，语境通常会清楚表明意图是哪个涵义。正如 Cruse #cite(<Cruse1986>, supplement: [53]) 所指出的，说话人通常意图让听者能够根据语境识别出唯一的预期涵义：

#quotebox[
\[A\] 语境通常也以这样的方式起作用：使与任何有歧义词形相关联的诸多涵义中的某一个涵义成为生效的涵义。当一个句子被说出时，说出者很少意图让它同时以两种（或更多）不同方式被解释……这意味着，对于绝大多数话语，听者被期望为其所含的每一个有歧义词形识别出特定的预期涵义。
]

Cruse #cite(<Cruse1986>, supplement: [54]) 引用 #exr("ex:5.16") 中的句子，其中包含五个有词汇歧义的词。（注意，这个句子中 #en[burn] 的预期涵义“小溪”是苏格兰英语的特征。）

#ex[

Several rare ferns grow on the steep banks of the burn where it runs into the lake.

]

Cruse 写道，

#quotebox[
在这类情况下，各种选项之间会发生一种相互协商\[以确定每个词的哪个涵义能为整个句子产生连贯的意义\]……这个句子的任何读者都不太可能把 #en[rare] 解释为“未煮熟的”（如 #en[rare steak] 中），或把 #en[steep] 解释为“不合理的高的”（如 #en[steep charges] 中）……或把 #en[run] 解释为“交替向前迈每只脚而从不同时双脚着地的行进”，等等。
]

这一原则的一个非常有趣的用法出现在伊迪丝·沃顿（Edith Wharton，1916）的短篇小说《Xingu》中。在下面这段文字中，罗比夫人向她的女士俱乐部成员描述某物，她们相信（她也让她们相信）那是一本深奥的哲学书。然而讨论结束后，其他成员发现她实际上是在描述巴西的一条河。下面斜体的词都有歧义；它们在讨论哲学著作时都必须以一种涵义解释，而在讨论河流时则以另一种涵义解释。

#ex[

“Of course,” Mrs. Roby admitted, “the difficulty is that one must give up so much time to it. It’s very #en[long].”#linebreak()
“I can’t imagine,” said Miss Van Vluyck tartly, “grudging the time given to such a subject.”#linebreak()
“And #en[deep] in places,” Mrs. Roby pursued; (so then it was a book!) “And it isn’t easy to #en[skip].”#linebreak()
“I never skip,” said Mrs. Plinth dogmatically.#linebreak()
“Ah, it’s dangerous to, in Xingu. Even at the start there are places where one can’t. One must just #en[wade] through.”#linebreak()
“I should hardly call it wading ,” said Mrs. Ballinger sarcastically.#linebreak()
Mrs. Roby sent her a look of interest. “Ah – you always found it went #en[swimmingly]?”#linebreak()
Mrs. Ballinger hesitated. “Of course there are difficult #en[passages],” she conceded modestly.#linebreak()
“Yes; some are not at all #en[clear] – even,” Mrs. Roby added, “if one is familiar with the #en[original].#footnote[Apparently a play upon an archaic sense of #en[original] meaning ‘source’ or ‘origin’.]”#linebreak()
“As I suppose you are?” Osric Dane interposed, suddenly fixing her with a look of challenge.#linebreak()
Mrs. Roby met it by a deprecating smile. “Oh, it’s really not difficult up to a certain point; though some of the #en[branches] are very little known, and it’s almost impossible to get at the #en[source].”

]

罗比夫人的动机似乎很高尚——她把俱乐部的女士们从一位傲慢的来访名人奥斯里克·戴恩夫人（一位畅销书作家）造成的进一步羞辱中解救出来。但当其他成员发现这个骗局时，她们非常恼火，要求罗比夫人辞职。

Cotterell & Turner #cite(<CotterellTurner1989>, supplement: [175]) 指出了“一次一个涵义”原则对释经工作的含义：

#quotebox[
话语的语境通常从词可能具有的各种涵义中挑出……意图表达的#en[一个]涵义……当解释者告诉我们，他的作者可能以涵义 #en[a] 使用某个词，也可能以涵义 #en[b] 使用它，然后骑墙声称也许作者意指#en[两者]时，我们不应太容易被劝阻而不去怀疑：解释者只是在敷衍释经。
]

当然，有时说话人确实意图让听者获得两个涵义；但这通常被意图为某种文字游戏，例如双关语。双关语的幽默（对于喜欢它们的人而言）恰恰在于这不是语言通常被使用的方式。

==== 语境中的消歧 <sec:5.3.5>
词义以几种不同方式受到其使用语境的澄清或限制。如果一个词在某个特征方面不确定，该特征可以由语言语境或语用语境来指定。例如，#en[nurse] 一词在性别方面不确定；但如果我说 #en[The nurse who checked my blood pressure was pregnant]，语境就清楚表明我所指的护士是女性。

我们在上一节指出，使用语境通常清楚表明一个有词汇歧义的词意图表达哪个涵义。这并不是说误解从不发生，但在绝大多数情况下，听者会自动而无意识地过滤掉非预期的涵义。重要的是要认识到，关于世界的知识在使这种消歧成为可能方面起着重要作用。例如，Wasa 脆面包包装上的一句口号自豪地宣称 #en[Baked since 1919]。这里的过去分词在体方面存在潜在歧义。正是我们关于世界的知识（具体地说，关于面包和饼干可以在烤箱中安全放置多久的知识），而不是语言语境的任何特征，使我们能够正确选择惯常读法而非持续读法。这个过程是自动的；大多数看到这句口号的人可能甚至没有意识到这个歧义。

因为关于世界的知识起着如此重要的作用，所以对于翻译材料，或在读者/听者文化上不熟悉内容的其他情境中，消歧会更加困难。但在大多数单一文化环境中，Ravin & Leacock #cite(<RavinLeacock2000>) 的评估似乎是公允的：

#quotebox[
多义很少成为人与人之间交际的问题。我们如此擅长利用语境线索，以至于毫不费力、无意识地选择词的适当涵义……尽管多义在语言使用中很少成为问题（除了作为幽默和双关语的来源），但它给语义理论以及翻译、词典编纂等语义应用带来了问题。
]

如果词汇歧义（通常）不是人类说话人的问题，它却是计算机的重大问题。近来关于多义的大量工作是在计算语言学领域内进行的。因为计算工作通常处理书面语，所以相比#sc[同音异形词]（拼写相同的词），人们更关注#sc[同音异义词]（发音相同的词）；这与更关心口语的传统语言学相反。由于英语拼写的不一致，这两种情况并不总是重合；Ravin & Leacock 举了 #en[bass] \[bæs\]“鱼类”与 #en[bass] \[be#sups[j]s\]“音域最低的嗓音或乐器”的例子，它们是同音异形但不同音的词。

如 Ravin & Leacock 所指出的，词汇歧义给翻译带来问题。问题之所以产生，是因为特定词形的不同涵义在另一种语言中不太可能具有相同的翻译对应词。词汇歧义至少可以在两个方面给翻译造成问题：要么对源语言中有歧义的词选错了涵义，要么源语言中某个词最接近的翻译对应词在目标语言中有歧义。在后一种情况下，译文可能以原文所没有的方式产生歧义。

前一种类型的一个突出例子发生在一家中餐馆的双语菜单的英文文本中，它把“deep-fried sausage”写成了“deep-fried enema”。这道菜的中文名称是 zhá guànchang（炸灌肠）。名称的最后两个字指一种把面粉灌入猪肠衣制成的香肠；但它们还有另一个涵义，即“灌肠（enema）”。译者（无论是人还是机器）为这个语境选错了涵义。#footnote[#link("http://languagelog.ldc.upenn.edu/nll/?p=2236")[http://languagelog.ldc.upenn.edu/nll/?p=2236]]

许多中世纪和文艺复兴时期的艺术——最著名的是米开朗基罗的雕塑杰作——把摩西描绘成额上长角。这一做法基于拉丁语《通俗拉丁文本圣经》对《出埃及记》中一段经文的翻译，该段描述摩西从西奈山下来时的外貌。#footnote[《出埃及记》34:29–35。] 希伯来语文本用动词 #en[qaran] 来描述他的脸。这个动词源自意为“角”的名词 #en[qeren]，在某些语境中可以表示“长角的”；#footnote[《诗篇》69:31。] 但大多数译者，无论古代还是现代，都同意它在这个语境中另有涵义，即“发光、光辉”或“放射光芒”。然而，圣杰罗姆用拉丁语形容词 #en[cornuta]“有角的”翻译了 #en[qaran]。#footnote[关于圣杰罗姆是仅仅犯了错误，还是把对角、兽角的提及视为活的隐喻并选择在译文中保留这一意象，存在一些分歧。后一种看法似乎更可能，因为他非常熟悉《七十士译本》的译法，后者使用“得荣耀”一词。第一幅有角摩西的艺术描绘出现在杰罗姆译本之后大约 700 年，这也许可以表明，隐喻涵义起初确实被《通俗拉丁文本》的读者所理解，但随着时间流逝而失落了。（参见 Ruth Mellinkoff, 1970, #en[The Horned Moses in Medieval Art and Thought] (California Studies in the History of Art, 14). University of California Press.）]

如上所述，在目标语言中有歧义的翻译对应词可能在译文中造成原文所没有的歧义。例如，法语词 #en[apprivoiser]“驯服”在安托万·德·圣埃克苏佩里的《小王子》（#en[Le Petit Prince]）一书中起着重要作用。在大多数（如果不是所有）葡萄牙语版本中，这个词被译为 #en[cativar]，它既可以表示“驯服”，也可以表示“抓住”、“捕获”、“奴役”、“迷住”、“吸引”、“使着迷”等。这意味着译文以原文所没有的方式潜在地产生了歧义。这个词第一次出现时是由一只狐狸说出的，它向小王子解释这个词的意思；因此在该语境中预期涵义是清楚的。然而，这个词在书中频繁出现，后面许多出现处可能难以仅凭直接语境来消歧。

同音现象给翻译带来问题并不奇怪，因为同音是形式上的偶然相似；没有理由期望另一种语言中同一个形式会关联这两个涵义。如果我们确实在某种其他语言中发现一对同音词，它们恰好是英语一对同音词的良好翻译对应词，我们会把它视为非凡的巧合。但即使对于多义，即涵义以某种方式相关的情况，我们一般也不能期望不同涵义可以用目标语言中的同一个词来翻译。Beekman & Callow #cite(<BeekmanCallow1974>, supplement: [103]) 指出：

#quotebox[
无论一个词的多重涵义是来自共享的\[意义\]成分，还是来自关联诸涵义的关系\[即比喻延伸——PK\]，由单个词所象征的涵义群总是特定于所研究的语言的。
]

也许 Beekman & Callow 夸大了目标语言中单个词承载源语言多义词某些或全部涵义的不可能性。由于多义涵义之间存在可理解的关系，同样关系出现在不止一种语言中当然是可能的；但往往并非如此，这正是多义可能成为译者问题来源的原因。

=== 意义的语境依赖扩展 <sec:5.4>
Cruse #cite(<Cruse1986>)、Cruse #cite(<Cruse2000>) 区分#sc[已确立的]涵义与#sc[非确立的]涵义。已确立的涵义是永久存储在说话人心理词库中的涵义，是始终可用的涵义；这些通常就是词典中列出的涵义。有词汇歧义的词是具有两个或更多已确立涵义的词。

我们已经看到语境如何决定在词汇歧义词的既有（即已确立的）涵义之间作出选择。但语境也可以迫使听者为某个词“发明”一个新的、非确立的涵义。当马克·吐温把某人描述为“a good man in the worst sense of the word”时，他的听者被迫把 #en[good] 一词解释为接近其正常意义的反面（例如道貌岸然、自以为是或动辄评判他人）。显然 #en[good] 一词的这个“涵义”并不永久存储在听者的心理词库中，我们也不会期望在 #en[good] 的词典条目中看到它。它只存在于该词在此特定语境中被使用的场合。

语境创造非确立涵义的过程的一个通用术语是#sc[强制]。#footnote[这个术语最初由 Moens & Steedman #cite(<MoensSteedman1988>) 在讨论时和体时创造。我在这里更宽泛地使用这个术语，甚至可以包括被强制的词汇意义转移。关于这一概念的更多讨论，参见 Pustejovsky #cite(<Pustejovsky1995>) 和 de Swart #cite(<deSwart1998>)。] 强制提供了一种扩展给定词意义范围的机制。它的动因是这样一个假定：说话人意图传达某种可理解的、与当前目的相关的东西，等等。如果一个词的所有已确立涵义都无法产生连贯或可理解的句子意义，听者就试图为一个或多个词创造一个在当前言语语境中讲得通的扩展涵义。

被强制的涵义并不存储在词库中，而是根据需要由词的已确立或默认涵义加上语境因素计算出来；因此基本涵义与扩展涵义之间通常存在某种可识别的关系。若干常见的扩展意义模式被古希腊哲学家识别并命名；这些常被称为#sc[比喻]或“修辞格”。

==== 比喻涵义 <sec:5.4.1>
一些最著名的修辞格列在 #exr("ex:5.18") 中：

#ex[

#xbullets((
[传统上被定义为一种修辞格，其中在两个不同事物之间作出隐含比较；但见下文评论。],
[一种为强调或效果而使用夸张的修辞格；一种夸大的陈述。（例如 #en[I have eaten more salt than you have eaten rice]——一句暗示年长与智慧的中国俗语）],
[用一个温和的词语（例如 #en[passed away]）代替被认为冒犯而直白的词语（#en[died]）。],
[一种修辞格，其中用一个词或短语代替与之密切关联的另一个词或短语（例如用 #en[crown] 代替 #en[monarch]）。],
[一种修辞格，其中用部分代表整体、用整体代表部分、用特殊代表一般、用一般代表特殊，或用材料代表由其制成的东西。有些人认为它是转喻的一种形式。],
[一种由低调陈述构成的修辞格，其中通过否定其反面来表达肯定（例如用 #en[not bad] 表示“好”）。],
[一种修辞格，其中表达的预期意义与其字面意义相反。],
))

]

隐喻如何运作的问题已经产生了大量文献，至今仍是一个有争议的主题。就我们目前的目的而言，只要把所有这些修辞格都视为推理模式就够了：当所有可用的已确立涵义都无法为说话人的话语产生可接受的解释时，这些推理模式使听者能够提供一个扩展涵义。

==== 比喻涵义如何成为确立的涵义 <sec:5.4.2>
如上所述，比喻涵义并不存储在说话人/听者的心理词库中；它们是在使用时语境要求时按需计算出来的。然而，一些比喻涵义会流行起来，经过频繁重复后失去了与原初使用相关的新鲜感或新颖感；我们称这类表达为“陈词滥调”。在这个阶段，它们是被记住而不是被计算的，但也许并不像“正常”词汇项那样存储在词库中；它们仍然被感觉为比喻性的而不是已确立的涵义。可能属于这一类的例子包括：#en[fishing for compliments]、#en[sowing seeds of doubt]、#en[at the end of the day]、#en[burning the candle at both ends, boots on the ground, lash out] ……

在某个时候，这些频繁使用的比喻涵义可能被词汇化，并开始作为已确立的涵义发挥作用。例如，#en[grasp] 的原初涵义是“握在手中”；但该词的隐喻用法发展出了一个新涵义“理解”。类似的例子包括 #en[freeze]“结冰”>“保持不动”；#en[broadcast]“广泛撒播（种子）”>“通过无线电或电视传送”；以及更近期的 #en[hawk] 和 #en[dove] 分别用来指战争拥护者和和平拥护者。一旦达到这个阶段，听者就不必根据特定语境或文化因素计算说话人的预期意义；预期意义只需像正常词汇歧义的情况那样，从已有的已确立涵义中选择。

当已确立的涵义从隐喻中发展出来时，它们被称为#sc[规约隐喻]，与新创造的“新颖”或“创造性”隐喻相对。规约隐喻有时被称为“死”隐喻或“冻结”隐喻，这些短语本身也是规约隐喻，表达了这样一种直觉：这类表达的意义是静态的而不是动态的。

最后，在某些情况下，一个词原初的“字面”涵义可能不再使用，使原本是比喻的涵义成为该词唯一的涵义。例如，名词 #en[fathom] 指一个长度单位，大约 1.8 米。动词 #en[to fathom] 原初指测量某物的深度，通常是某片水域的深度。然而在当今用法中，这个动词只用于其隐喻涵义“理解”。这一过程似乎也正在发生在复合名词 #en[night owl] 上，它原初指一种鸟。一些当前词典（包括大型的 #en[Random House Unabridged]）现在只列出其规约隐喻涵义，即习惯性深夜在外逗留的人。

这一讨论表明比喻涵义如何可能导致多义。#footnote[Apresjan #cite(<Apresjan1974>, supplement: [16]) 提出了一个有趣的观察：基于转喻的语义扩展常常导致系统多义，他称之为“规则多义”。基于隐喻扩展的多义通常是非系统的。] 前面我们指出，不同语言中的翻译对应词不太可能共享相同的多义涵义范围。例如，#en[grasp] 在马来语中最接近的翻译对应词是 #en[pĕgang]；但这个词从来不带“理解”的涵义。新颖（即创造性）隐喻有时在翻译成另一种语言时能够存活并可解释，因为 #exr("ex:5.18") 中列出的一般意义扩展模式即使不是普遍的，也至少在广泛的语言范围内被使用。然而，规约（即“冻结”）隐喻在翻译中奏效的可能性小得多，因为促使创造性使用隐喻的特定语境特征不再需要存在。

=== 意义的“侧面” <sec:5.5>
（#exr("ex:5.19")–#exr("ex:5.22")）中的句子展示了某些类别的词可能具有的不同用法。这些不同用法常被引用为系统多义的案例，即由某种能产规则关联的不同涵义。#footnote[例如参见 Pustejovsky #cite(<Pustejovsky1995>)、Nunberg & Zaenen #cite(<NunbergZaenen1992>)。] 然而，Cruse #cite(<Cruse2000>)、Cruse #cite(<Cruse2004>) 论证说，它们最好被分析为单个涵义的“侧面”，他指的是“一个词的完全离散但非对立的读法”。#footnote[Cruse #cite(<Cruse2000>, supplement: [116])。]

#ex[
#sublist[
#sub("a.", [
My chemistry book makes a great doorstop.    #h(1fr)         \[#sc[physical object]\] #linebreak()
])
#sub("b.", [
My chemistry book is well-organized but a bit dull. #linebreak()
#h(1fr) \[#sc[information content]\] #linebreak()
])
]

]

#ex[
#sublist[
#sub("a.", [
The bank in the High Street was blown up last night.  #h(1fr) \[#sc[premises]\] #linebreak()
])
#sub("b.", [
That used to be the friendliest bank in town.  #h(1fr)         \[#sc[personnel]\] #linebreak()
])
#sub("c.", [
This bank was founded in 1575.                        #h(1fr) \[#sc[institution]\] #linebreak()
])
]

]

#ex[
#sublist[
#sub("a.", [
Britain lies under one metre of snow.                    #h(1fr) \[#sc[land mass]\] #linebreak()
])
#sub("b.", [
Britain today is mourning the death of the Royal corgi.  #h(1fr) \[#sc[populace]\] #linebreak()
])
#sub("c.", [
Britain has declared war on San Marino.                  #h(1fr) \[#sc[political entity]\] #linebreak()
])
]

]

#ex[
#sublist[
#sub("a.", [
My neighbor’s chickens are noisy and smelly.  #h(1fr) \[#sc[animal]\] #linebreak()
])
#sub("b.", [
This chicken is tender and delicious.  #h(1fr) \[#sc[meat]\] #linebreak()
])
]

]

Cruse 把侧面描述为“一个整体中可区分的组成部分”。#footnote[Croft & Cruse #cite(<CroftCruse2004>, supplement: [116])。] 例如，#en[book] 一词命名一个复杂概念，既包括物理对象（书卷），也包括它所包含的信息（文本）。在该词最典型的用法中，它同时用来指对象及其信息内容。然而在像 #exr("ex:5.19") 这样的语境中，该词可以用来只指其中一个侧面或另一个侧面（文本或书卷）。

Cruse 反对系统多义分析的最强论据是：这些侧面是非对立的；它们不会产生轭式搭配效应，如 #exr("ex:5.23") 所示。在这一点上，它们不同于正常的多义涵义，后者是对立的。在系统多义分析下，我们也许可以通过一种类似于 #exr("ex:5.24") 所示的转喻来派生（#exr("ex:5.19")–#exr("ex:5.22")）中说明的涵义。#footnote[Nunberg #cite(<Nunberg1979>)、Nunberg #cite(<Nunberg1995>)。] 然而，正如 #exr("ex:5.25") 中的例子所示，比喻涵义与其字面对应物是对立的。这表明侧面不是比喻涵义。

#ex[
#sublist[
#sub("a.", [
This is a very interesting book, but it is awfully heavy to carry around.#footnote[Cruse#cite(<Cruse2004>).] #linebreak()
])
#sub("b.", [
My religion forbids me to eat or wear rabbit.#footnote[Nunberg & Zaenen#cite(<NunbergZaenen1992>).]
])
]

]

#ex[
#sublist[
#sub("a.", [
I’m parked out back.#linebreak()
])
#sub("b.", [
The ham sandwich at table seven left without paying.#linebreak()
])
#sub("c.", [
Yeats is widely read although he has been dead for over 50 years.#linebreak()
])
#sub("d.", [
Yeats is widely read, even though most of it is now out of print.
])
]

]

#ex[
#sublist[
#sub("a.", [
\[\#\]The ham sandwich at table seven was stale and left without paying.#linebreak()
])
#sub("b.", [
\[\#\]The White House needs a coat of paint but refuses to ask Congress for the money.
])
]

]

我们无法在这里对这些问题展开详细讨论。所涉及的一些例子也许最好以一种方式处理，另一些则以另一种方式处理。例如，#exr("ex:5.22") 中说明的动物名称的不同用法（生物与肉）似乎是系统多义的好候选，因为它们在语法属性上不同（物质名词与可数名词）。但其他情况的非对立性似乎对系统多义分析构成了问题。

=== 结语 <sec:5.6>
本章描述了识别词汇歧义的几种方式，它们基于两个基本事实。第一，单个词的不同涵义是“对立的”，因此在正常使用中一次只有一个涵义可用。不同涵义的不相容性可以体现在双关语、轭式搭配效应以及省略下的同一性要求中。第二，真正的歧义涉及真值条件的差异；因此含有歧义词的句子在同一个语境中有时可以在该词的某个涵义下被真正地断言，而在另一个涵义下被否定。这两个事实都不适用于模糊性或不确定性。

词汇歧义实际上相当常见，但只在很少情况下造成说话人与听者之间的混淆。听者通常能够根据使用语境识别有歧义词的预期涵义。在给定语境中若没有任何已确立涵义能导致合理的解释，就可以由强制触发新涵义。在#ref(<sec:8>, supplement: none)中，我们将讨论引导听者推导预期涵义的一些语用原则。

#readingbox([延伸阅读], [
Kennedy #cite(<Kennedy2011>) 对词汇歧义、不确定性和模糊性作了极好的概述。这些问题也在 Gillon #cite(<Gillon1990>) 中得到讨论。Cruse #cite(<Cruse1986>, supplement: [ch. 3]) 和 Cruse #cite(<Cruse2000>, supplement: [ch. 6]) 讨论了本章涵盖的许多问题，包括词汇歧义的测试、“对立”涵义、多义与同音，以及意义的语境修饰。Aronoff & Fudeman #cite(<AronoffFudeman2011>, supplement: [ch. 5]) 介绍了一些用零派生来描述系统多义的方式。
])

#readingbox([讨论练习], [
#para[A: State whether the italicized words illustrate ambiguity, vagueness, or indeterminacy:]

#xenum((
[她下午用来#en[整理]信件，也用来锉指甲。],
[他下午用来#en[洗]衣服和洗碗。],
[他曾是个#en[大]婴儿，尽管他的父母都很#en[矮小]。],
[天气不太#en[晴朗]，但我们的导游也不怎么#en[聪明]。],
[史密斯先生抽#en[昂贵]的雪茄，却开#en[便宜]的车。],
[那个男孩连桶里的曲调都#en[提]不起来（完全五音不全）。],
))

#para[B: In each of the following examples, state which word is ambiguous as demonstrated by the antagonism or zeugma effect. Is it an instance of polysemy or homonymy?]

#xenum((
[“你们可以随心所欲地执行你们的法律，处置你们的公民。”#footnote[《星际迷航：下一代》（#en[Star Trek: The Next Generation]），转引自 grammar.about.com]],
[“……用尘土和荣耀覆盖了自己。”#footnote[马克·吐温《汤姆·索亚历险记》（#en[The Adventures of Tom Sawyer]）]],
[亚瑟拒绝了我的邀请，苏珊拒绝了一个拉丁语代词。],
[苏珊不能生育。],
[电池被免费分发。],
[我的占星师想娶一位明星。],
))

#para[C: Figurative senses.]

指出下列段落中斜体词所例示的修辞格类型：

#xenum((
[恐惧是心灵的#en[锁]，笑声是心灵的#en[钥匙]。#footnote[Crosby, Stills & Nash – “Suite: Judy Blue Eyes”]],
[#en[白宫]对恐怖主义感到担忧。],
[她有六张饥饿的#en[嘴]要喂。],
[那个笑话#en[像山丘一样古老]。],
[利德尔先生，这是我所见过的#en[最不漂亮]的一个季度。#footnote[Sam Mussabini，出自 #en[Chariots of Fire]。]],
[#en[像盘起的响尾蛇一样愉快而放松]#footnote[Kurt Vonnegut，出自 #en[Breakfast of Champions]。]],
[标题：韩国“#en[慰安妇]”获得日本政府有争议的道歉与赔偿#footnote[news.com.au，2015 年 12 月 30 日]],
))

#para[D: Semantic shift.]

指出为下列词义历史变化提供来源的修辞格：

#xenum((
[#en[bead]（<“祈祷”）],
[#en[pastor]],
[#en[drumstick]（用于“火鸡腿”）],
[#en[glossa]（希腊语）“舌头；语言”],
[#en[pioneer]（< 古法语 #en[peon(ier)]“步兵”；同源词：#en[pawn]）],
))

])

#readingbox([家庭作业], [
#para[A: Lexical ambiguity.]

下列两个句子中 #en[strike] 的用法代表不同涵义（词汇歧义），还是仅仅是不确定性？请提供语言证据支持你的答案。

#xenum((
[加州淘金热始于詹姆斯·马歇尔在萨特磨坊的溪流中注意到几片闪亮的金属薄片，并意识到他#en[发现]了黄金。],
[巴兰#en[打]了他的驴三次，然后驴转身对他说话。],
))

#para[B: Dictionary entries.]

不查阅任何已出版词典，为 #en[mean] 草拟一个词典条目。包括 #en[mean] 作名词、作形容词的用法，以及作动词的至少三种涵义。

#para[C: Polysemy etc.#footnote[Adapted from Cruse#cite(<Cruse2000>).]]

你会如何描述下列各对例子中斜体词读法之间的关系？你可以从以下选项中选择：#sc[多义、同音、模糊、不确定、比喻用法]。如果这些术语似乎都不合适，请用散文描述这些涵义关系。

#ex[
#sublist[
#sub("a.", [
Mary ordered an #en[omelette].#linebreak()
])
#sub("b.", [
The #en[omelette] at table 6 wants his coffee now.
])
]
]

#ex[
#sublist[
#sub("a.", [
They #en[led] the prisoner away.#linebreak()
])
#sub("b.", [
They #en[led] him to believe that he would be freed.
])
]
]

#ex[
#sublist[
#sub("a.", [
King George III was not very #en[intelligent] and could not read until he was eleven.
])
#sub("b.", [
The squid is actually quite #en[intelligent], for an invertebrate.
])
]
]

#ex[
#sublist[
#sub("a.", [
My #en[cousin] married an actress.#linebreak()
])
#sub("b.", [
My #en[cousin] married a policeman.
])
]
]

#ex[
#sublist[
#sub("a.", [
Could you loan me your #en[pen]? Mine is out of ink.#linebreak()
])
#sub("b.", [
The goats escaped from their #en[pen] and ate up my artichokes.
])
]
]

#ex[
#sublist[
#sub("a.", [
Wittgenstein’s #link("http://en.wikipedia.org/wiki/Philosophical_Investigations")[Philosophical Investigations] is too #en[deep] for me.#linebreak()
])
#sub("b.", [
This river is too #en[deep] for my Land Rover to ford.
])
]
]

])
