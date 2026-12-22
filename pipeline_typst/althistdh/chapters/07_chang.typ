#import "../template.typ": *

#ch([第 7 章　为什么数字人文如此异性恋？])

#origtitle([Why Are the Digital Humanities So Straight?])

#byline([埃德蒙·Y. 张（Edmond Y. Chang）])

#block(width: 100%, above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.4pt, fill: luma(45))
  一篇以程序形式写成的论文，一个以论文形式写成的程序。用 PC BASIC 写成。要玩，把它复制粘贴进 BASIC 模拟器然后 RUN。要读，PRINT 命令把引号内任何内容输出到屏幕（论文的主要段落有编号），即便对玩家通常隐藏的代码也揭示其他秘密。为印刷重新排版。
]

#codeblock[
```basic
1 REM “为什么数字人文如此异性恋？”
2 REM 埃德蒙·Y. 张（Edmond Y. Chang）博士
3 REM 英语系
4 REM 俄亥俄大学
5 REM change@ohio.edu
6 REM 一篇以程序形式写成的论文，一个以论文形式写成的程序。
  REM 用 PC BASIC 写成。要玩，复制粘贴进 BASIC 模拟器然后 RUN。
  REM 要读，PRINT 命令把引号内任何内容输出到屏幕（论文主要段落有编号），
  REM 即便对玩家通常隐藏的代码也揭示其他秘密。为印刷重新排版。
10 GOSUB 4000
```
]

#codeblock[
```basic
99 REM 标题画面
100 PRINT “（结绳/编织风格的 ASCII 标题图）”
125 PRINT “Why Are the Digital Humanities...”
127 PRINT “  So Straight?”
130 PRINT “ by Edmond Y. Chang, Ph.D.”
135 PRINT “ Ohio University”
145 INPUT “按 <ENTER> 继续”; Enter$
```
]

#sec([第一段：代码从来不是中立的])

#codeblock[
```basic
149 REM 段落 1
150 PRINT “*代码之名。* *秘密代码。* *法典。*”
151 PRINT “*行为准则。* *道德准则。* *计算机代码。*”
152 PRINT “代码，无论何种形式，从来不是空的、”
153 PRINT “同质的、中立的。由代码——尤其是数字”
154 PRINT “计算机的语言与实践——所想象、实施与”
155 PRINT “增强的物质、具身、虚拟与表演世界，”
156 PRINT “被种族、性别、阶级、欲望、民族及其他”
157 PRINT “有意与无意的意义所感染、浸染，这些”
158 PRINT “意义被映射到算法与字母数字行之上。”
159 PRINT “塔拉·麦克弗森最精辟地指出这一点，”
160 PRINT “她论证道：‘我们必须记住，计算机”
161 PRINT “本身是文化的编码者……计算对文化的”
162 PRINT “回应不亚于它对文化的控制。代码与”
163 PRINT “种族[及其他主体性]深深交织，即便”
164 PRINT “代码的结构努力否认这些联系’（155）。”
165 PRINT “接下来的，是对一种调节性幻想的挑战，”
166 PRINT “这种幻想延续了如下故事：代码的创造者、”
167 PRINT “我们充满代码的机器、以及代码的消费者”
168 PRINT “都是理性的、客观的、自由的。”
```
]

#block(width: 86%, inset: (left: 1.2em, right: 0.4em))[
  #set par(first-line-indent: 0pt, leading: 0.74em, justify: true)
  #set text(size: 9pt, style: "italic")
  大卫·莱特曼：［打字］首要目标是什么？\
  约书亚：你应该知道，教授。你编程了我。\
  大卫·莱特曼：哦，拜托。［打字］首要目标是什么？\
  约书亚：赢得游戏。\
  ——《战争游戏》（*WarGames*，1983）
]

#codeblock[
```basic
195 INPUT “我们玩这个游戏吗？（是/读/否）”; VariableAnswer$
200 GOTO 5000
```
]

#sec([第二段：为什么数字人文如此异性恋？])

#codeblock[
```basic
212 PRINT “塔拉·麦克弗森在《数字人文辩论》中尖锐地问：”
213 PRINT “‘为什么数字人文……如此白人？’（140）。”
214 PRINT “通过一系列对照小插曲，麦克弗森追溯”
215 PRINT “计算——尤其是 UNIX 操作系统的发展——”
216 PRINT “与二战后美国种族正义及民权行动主义”
217 PRINT “的平行历史。她论证：‘我们能否问，是否”
218 PRINT “正是电子文化的某些形式似乎鼓励这样”
219 PRINT “一种运动，一种把种族从媒介形式特殊性”
220 PRINT “中隔开的运动？换句话说，我们能否论证，”
221 PRINT “数字计算的结构本身至少部分发展出来，”
222 PRINT “正是为了隔离并容纳种族？’（143）”
223 PRINT “有鉴于此，我们能否问，这同一种文化是否”
224 PRINT “也寻求把性别、性取向、酷儿性与欲望”
225 PRINT “从数字媒介中隔离？我们能否论证，数字”
226 PRINT “计算机的平台与实践是性别化的、情欲化”
227 PRINT “的，同时被异性恋规范去性化或容纳？”
228 PRINT “在这一挑衅中，用我尖锐的话说：”
229 PRINT “‘为什么数字人文……如此异性恋？’”
```
]

#codeblock[
```basic
245 INPUT “按 <ENTER> 继续”; PressEnter$
```
]

#sec([第三段：技术规范性与二进制秩序])

#codeblock[
```basic
252 PRINT “计算机与代码是技术规范性的。”
253 PRINT “据朱迪斯·巴特勒，异性恋规范性是”
254 PRINT “‘有效产生并调节[性、性别或性取向]”
255 PRINT “对我们而言的可理解性的权力与话语关系”
256 PRINT “母体’（42）。因此，技术规范性是定义、”
257 PRINT “限制并计算身份与主体性装配的文化与”
258 PRINT “技术关系母体。在其核心，正如我在别处”
259 PRINT “所论证，数字计算受布尔暴政以及”
260 PRINT “亚历山大·加洛韦所称协议——或‘对结构的”
261 PRINT “禁令’（30）——的统治。或者用萨迪·普兰特”
262 PRINT “在《零与一》中的话说：”
270 PRINT “ 机器代码的零与一似乎提供了自身，”
271 PRINT “ 作为西方现实秩序的完美象征，”
272 PRINT “ 那些古老的逻辑代码，构成开与关、”
273 PRINT “ 右与左、光与暗、形式与物质、心灵与”
274 PRINT “ 身体、白与黑、善与恶、对与错、”
275 PRINT “ 生与死、有与无、此与彼、这里与那里、”
276 PRINT “ 内与外、主动与被动、真与假、是与否、”
277 PRINT “ 理智与疯狂、健康与疾病、上与下、”
278 PRINT “ 意义与无意义……男人与女人、男性与女性、”
279 PRINT “ 阳刚与阴柔。（34—35）”
```
]

#sec([第四段：随机数也不随机])

#codeblock[
```basic
302 PRINT “计算机硬编码的规范性，在如下事实中”
303 PRINT “显露：即便随机数生成器表面上的随机性，”
304 PRINT “也并非实际、完全的随机。据尼克·蒙特福特”
305 PRINT “等人，‘数字计算机是决定论装置——机器”
306 PRINT “的下一个状态完全由机器当前状态决定。"
307 PRINT "因此，基于计算机的随机数生成器更准确"
308 PRINT "地说应称为伪随机数生成器’（130）。"
309 PRINT "换句话说，他们论证，‘对于足够长的"
310 PRINT "序列，伪随机数生成器的决定论性质"
311 PRINT "将被揭穿：最终生成序列的统计性质会"
312 PRINT "开始偏离真正随机过程的性质……[并]"
313 PRINT "连续多次生成同一个数’（130）。这类"
314 PRINT "约束揭示了萨菲娅·乌莫贾·诺布尔所称"
315 PRINT "‘压迫的算法’：她论证，尽管‘我们常把"
316 PRINT "“大数据”与“算法”等术语视为良性的、"
317 PRINT "中立的或客观的，它们绝不是’（1）。”
```
]

#block(width: 86%, inset: (left: 1.2em, right: 0.4em))[
  #set par(first-line-indent: 0pt, leading: 0.74em, justify: true)
  #set text(size: 9pt)
  *图灵认为机器会思考*\
  *图灵与男人一起说谎*\
  *所以机器不思考*\
  ——艾伦·图灵
]

#sec([第五段：图灵的人生与同性恋])

#codeblock[
```basic
422 PRINT “艾伦·图灵太了解技术规范性了。1954 年，”
423 PRINT “艾伦·图灵——数学家、密码破译者、”
424 PRINT “计算机科学家、同性恋者——自杀，”
425 PRINT “在遗书中留下上述谜一般的三段论”
426 PRINT “（转引自 Leavitt 269）。他作为政府”
427 PRINT “密码学家与程序员的工作，以及他作为”
428 PRINT “男同性恋者的生活经验，戏剧化地表明”
429 PRINT “技术与性取向如何不可阻挡地交织，”
430 PRINT “却在技术上与政治上被管制和容纳。”
431 PRINT “据图灵传记作者之一大卫·莱维特，”
432 PRINT “‘关于他工作的流行叙述要么完全不提”
433 PRINT “他的同性恋，要么把它呈现为原本辉煌”
434 PRINT “生涯中一个令人不快的、最终悲剧性的”
435 PRINT “污点’（6）。他的生活、他的成就、”
436 PRINT “他的具身，是技术既被设想为中立工具、”
437 PRINT “又被视为对他人、共同体与国家迫近威胁”
438 PRINT “的种种方式的杂糅。莱维特进一步说：”
439 PRINT “‘他的恐惧似乎在于，他的同性恋不仅"
440 PRINT "会被用来反对他，还会被用来反对他的"
441 PRINT "思想。他选择相当古旧的圣经说法"
442 PRINT "“同寝”也并非偶然：图灵完全意识到，"
443 PRINT "他的同性恋与他相信计算机智能，二者"
444 PRINT "对现状、对计算机科学家、爱人、公民"
445 PRINT "与爱国者的文化可接受定义，都构成威胁’”
446 PRINT "（5）。”
```
]

#sec([第六段：模仿游戏与性别测试])

#codeblock[
```basic
464 PRINT “图灵 1945 年的文章《计算机器与智能》”
465 PRINT “以其‘模仿游戏’开篇，如今常称图灵测试，”
466 PRINT “一个关于我们如何能把计算机视为‘思考’”
467 PRINT “或‘智能’的哲学思想实验。游戏要求”
468 PRINT “人类主体（A）通过图灵等同于短信的"
469 PRINT "方式，判断自己是在与另一个人（B）还是"
470 PRINT "机器（C）交流。在提问、交谈并接收"
471 PRINT "其他‘玩家’回应后，如果人类对话者"
472 PRINT "不能区分人与机器，那么计算机可被视为"
473 PRINT "会思考且有智能。但在图灵把人与机器"
474 PRINT "对立之前，他以一个性别识别测试开启"
475 PRINT "模仿游戏。正如朱迪斯·哈尔伯斯塔姆"
476 PRINT "所概括：‘在一个有趣的转折中，图灵用"
477 PRINT "他所称“性猜测游戏”来说明其测试的"
478 PRINT "应用。在这个游戏中，一个女人和一个"
479 PRINT "男人坐在一个房间，询问者坐在另一个"
480 PRINT "房间。询问者必须根据两人对问题的"
481 PRINT "书面回答来确定他们的性别。男人试图"
482 PRINT "欺骗询问者，女人试图说服他。图灵"
483 PRINT "引入性猜测游戏的要点，是表明模仿"
484 PRINT "使最稳定的区分（即性别）也不稳定’”
485 PRINT "（443）。”
```
]

#sec([第七段：未言明的性取向])

#codeblock[
```basic
504 PRINT “对图灵而言，性别提出表演、通过、”
505 PRINT “以及女人与男人之间、最终机器与人之间”
506 PRINT “权力关系的问题。当然，游戏未言明的"
507 PRINT "是性取向，尤其是酷儿性。数学变量的"
508 PRINT "语言本身要求 A、B、C 可以用‘男人’、"
509 PRINT "‘女人’与‘机器’以外的询问者替代。"
510 PRINT "尽管模仿游戏可以为各种差异与变量"
511 PRINT "重新配置并另类游玩，图灵的沉默道出"
512 PRINT "计算机与早期计算机科学的规范性，"
513 PRINT "这一遗产继续萦绕我们的数字当下。”
```
]

#sec([扮演艾伦])

#codeblock[
```basic
359 REM 扮演艾伦
361 PRINT “对象房间 C”
362 PRINT “你在一个小而无特征的房间，头顶灯光”
363 PRINT “照亮。房间中央是一台方形电传打字”
364 PRINT “控制台和一把实用椅子。一卷薄纸送进”
365 PRINT “电传打字机。一面墙上有一扇窄门，”
366 PRINT “漆着大写字母 C。你的名牌写着‘艾伦’。”
370 INPUT “”; Action$
371 GOTO 5100
```
]

#block(width: 80%, inset: (left: 0.6em))[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
  #set text(size: 6.6pt, font: "Courier New")
  ```text
  ...............-+sshysso+:-.-...........
  ............-:oddyhmddNNNMdo--..........
  ...........:++:++oyyhdmNNMMMd/..........
  ..........:o:.......--:/oyddNN/.........
  ..........+-..........-:+ooohms.........
  ..........-/://-:osyyyydddd:.....-......
  -...-...--/+++//:/+oyhdmmmo...------...-
  --------/+++ossyhmmmNNNNNm/----------.--
  -----://+oooosysydNMMMNNNmy:------------
  :::///+oosossyysssydmddmmmmd/-----------
  //++++ossyyooshyysssyhhmNmmmdyo+/-------
  +++++osyyhdysoshddhhysyhmdhdmmhhhs/-----
  ooooossyhhdddyhddddddhyyhddddmmdhdh/----
  ossosyhhddddmmmmmddmmdhhyhdmddmmdddh/---
```
]

#codeblock[
```basic
405 PRINT “ 图灵认为机器会思考”
410 PRINT “ 图灵与男人一起说谎”
412 PRINT “ 所以机器不思考”
414 PRINT “ ——艾伦·图灵”
```
]

#codeblock[
```basic
503 REM 段落 7 之后 → 528 IF JustRead=1 THEN GOTO 575
530 LET Alan=Alan+1
532 GOTO 330
```
]

#sec([扮演阿达])

#codeblock[
```basic
549 REM 扮演阿达
551 LET Sit$=“1”
553 PRINT “织机房”
554 PRINT “你在一间高大、采光良好的起居室，”
555 PRINT “木镶板墙、手工编织地毯、宽大的铅框”
556 PRINT “窗户。房间中央是一台沉重木框的大织机。”
557 PRINT “织机上半织成一幅挂毯。你坐在织机旁”
558 PRINT “簇绒长凳上。窗户对面是一扇关着的木门。”
559 PRINT “长凳旁有一块小手帕，绣着名字‘阿达’。”
566 INPUT “”; Action$
568 GOTO 5600
```
]

#block(width: 80%, inset: (left: 0.6em))[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
  #set text(size: 6.6pt, font: "Courier New")
  ```text
  ............----+syyysso/-..............
  ..........:oo:.-+o+/////:::.............
  ........./-......-////++++/.............
  ........:/.........+ssssssso:...........
  ........+-........./hdddddyss...........
  ........+oo/..-::-..ydddddhys+-.........
  ........oooo...:/:-.:yddddddhs/.........
  .....-..:-...........:hdddddy/..........
  ........--.::-........+ddddddh/.........
  ........--/++-.........+ydddhs-.........
  ......-.--:oo+:.........-/++:-..........
  ----.....:+syhhhhhdhhhhhhhy-ys----------
  ---:----../o+shhhddddddhhysooooo/:hs----
  ------..-shshddddddhso/-..........-/:---
```
]

#codeblock[
```basic
600 PRINT “ 我们最恰当地说，分析机编织代数图案，”
604 PRINT “ 正如提花织机编织花朵与叶子。”
608 PRINT “ ——阿达·洛芙莱斯”
```
]

#sec([第八段：洛芙莱斯与编织])

#codeblock[
```basic
620 PRINT “阿达·洛芙莱斯太了解这一切了。尽管她”
621 PRINT “本身是作家、数学家与才女，她的历史、”
622 PRINT “观念与贡献长期被遮蔽，被他人——主要”
623 PRINT “是男人——编织覆盖。她是浪漫主义诗人”
624 PRINT “拜伦勋爵的女儿、洛芙莱斯伯爵的妻子、”
625 PRINT “以及差分机发明者查尔斯·巴贝奇的终身”
626 PRINT “朋友。据萨迪·普兰特，‘计算机从编织”
627 PRINT “史中涌现，这一过程常说是女性工作的”
628 PRINT “精髓。织机是软件开发的先锋场址’；”
629 PRINT “事实上，正是与洛芙莱斯一起，‘计算史”
630 PRINT “与女性解放史首次直接编织在一起’”
631 PRINT “（《未来》）。1843 年，洛芙莱斯翻译了”
632 PRINT “意大利数学家路易吉·费德里科·梅纳布雷亚”
633 PRINT “关于巴贝奇新‘分析机’——原版升级版——”
634 PRINT “的论文，并添加大量自己的注释。洛芙莱斯”
635 PRINT “的注释概述了她所称的‘操作科学’，并”
636 PRINT “为世界提供第一个计算机程序：‘正如” 
637 PRINT “约瑟夫-玛丽·提花的丝织机能用一串打孔卡”
638 PRINT “自动创造图像，巴贝奇系统也能……她还”
639 PRINT “写到它如何执行特定计算：著名的 Note G”
640 PRINT “为打孔卡编织长序列伯努利数列出详细计划’”
641 PRINT “（Morais）。”
```
]

#sec([第九段：织机作为差异引擎])

#codeblock[
```basic
664 PRINT “织机作为机器与隐喻——对一个以‘蕾丝”
665 PRINT “爱好者’命名的女人而言或许并未失落——”
666 PRINT “作为另一种差异引擎运作，一种把性别、”
667 PRINT “技术与异性恋主义历史的变迁编织在一起的”
668 PRINT “引擎。事实上，也在 1843 年，洛芙莱斯”
669 PRINT “写信给巴贝奇，确保他们继续合作的条件——”
670 PRINT “一种社会契约，一种人际算法：”
675 PRINT “ 你能否保证把你的心灵 _完全_ 且 _不分割地_，”
676 PRINT “ 作为一个主要对象，不让任何事务干扰，”
677 PRINT “ 投入到考虑所有那些我有时会需要你的”
678 PRINT “ 智力 _协助_ 与 _监督_ 的事务中；”
679 PRINT “ 你能否保证不 _草率_、_匆忙_ 对待事务；”
680 PRINT “ 不把文件等放错，不让混乱与错误进入其中？”
681 PRINT “ （转引自 Toole）”
```
]

#sec([第十段：不能涂抹、匆忙、放错])

#codeblock[
```basic
696 PRINT “洛芙莱斯在计算机史中的等级与位置正在”
697 PRINT “修复，但‘仍有人试图诋毁她的成就。这是”
698 PRINT “许多科技行业女性再熟悉不过的事。我们”
699 PRINT “可以看着阿达，认出我们自己的挑战与她”
700 PRINT “相似，她的成就正是我们努力追求的那类”
701 PRINT “东西’（转引自 Morais）。正如洛芙莱斯”
702 PRINT “对巴贝奇的告诫，关于女性在科学、技术、”
703 PRINT “工程与数学中贡献的记述，也必须承诺”
704 PRINT “不涂抹、不匆忙、不放错，不让错误进入”
705 PRINT “时间的挂毯。”
```
]

#sec([扮演普尔纳])

#codeblock[
```basic
749 REM 扮演普尔纳
750 Escape = INT(13*RND(1))+1
751 Floor = INT(13*RND(1))+1
753 PRINT “一部电梯”
754 PRINT “你在一部看起来像高级酒店的电梯里。”
755 PRINT “电梯壁是抛光铜，地板铺厚地毯，尽管”
756 PRINT “新染了污迹；装框促销画展示富人享受”
757 PRINT “度假设施。墙壁与电梯按钮面板溅着将干”
758 PRINT “的血。门上潦草写着‘G-E-T-O-U-T-”
759 PRINT “P-U-R-N-A-N-O-W’。你独自一人，未武装。”
766 Bump = INT(30*RND(1))+1
767 IF Bump > 25 THEN PRINT “电梯门外某处传来一声闷响。”
768 IF Bump < 5 THEN PRINT “你听到电梯井某处传来呻吟。”
769 INPUT “”; Action$
770 GOTO 5900
```
]

#block(width: 84%, inset: (left: 0.6em))[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
  #set text(size: 6.6pt, font: "Courier New")
  ``````````text
  ``````omNNNmNmmNmmddmmmdmmmmd+.``..```
  ````` +NNNmdhhhyshyhhhdddddmmmmmmd/ `
  ```.mNmmhso+++//:/::+syddmmmmmmmd:``
  `````+Nmmhs+/////::-..-:/sddmmmmmmmd````
   ` hNddys+::::::-.``-::/smdddmmmmm:```
  ...`-Nmdhhs+:::-:-.```-:///hNmddddddy```
  ````/Nmdhyss+:---:////-:+//smmmmddddd```
  ....sNmddysoos/:-:/+ss///:/+ddmmmmmdd-..
  .``:dmmdyso/+ho:.::/++-//::/hmNmdmmdm:..
  `````.+Nhso+oyho::::---.``-::hmdmdmmmm/``
  .....-mdyso+yy/:::-....`.-:/hmoymmdhh:..
  .....+mssyo/ss//+/::-..--::/ymddmmd.. `
  `....:o-:yssss++/:..----::::ymmmdd+`` `
  ```` `+yyy+//:-----:::::/dmm+--` `
  ..`````...+yyo::--:--::////+:+/`
  ``.........:sso/:--::///////-...```
  ``````..:yyo+/////:////:--```````
  ``:shhhyyo////::::/::sy-````````
  ```..-:+oyhNhhsss+/:::-..::-+ddo/:.```
  -/+osyysshdNyyo+++/:::.``-:+dds//+oo/-..
  yssssssy yhmmhys+//////:..:+ddy+ooooossso
  ssosyyyyhhmmh++////oo++/+ohdysyyyyyyyyyy
  ``````````
]

#codeblock[
```basic
806 PRINT “ 我曾是警察。一个血淋淋的好警察。”
807 PRINT “ 悉尼的缉毒警探。你知道在我之前有”
808 PRINT “ 多少半原住民女警探吗？一个都没有。”
809 PRINT “ 你以为忍受所谓同事的虐待很容易？一半”
810 PRINT “ 恨我因为我是女孩，另一半不喜欢我妈妈”
811 PRINT “ 是库利人这一事实。”
815 PRINT “ ——普尔纳·杰克逊，《死亡岛》”
```
]

#sec([第十一段：普尔纳·杰克逊])

#codeblock[
```basic
830 PRINT “普尔纳·杰克逊太了解这一切了。尽管”
831 PRINT “杰克逊是 Techland《死亡岛》（2011）——”
832 PRINT “一款动作角色扮演生存恐怖电子游戏——”
833 PRINT “中的虚构角色，她代表代码、文化、种族、”
834 PRINT “性别与性取向的交叉。据《死亡岛》维基，”
835 PRINT “‘普尔纳曾是悉尼警察局警官……然后”
836 PRINT “转而在世界各地危险地方为贵宾当保镖……"
837 PRINT "她被雇不仅因技能，也因长相……’”
838 PRINT “杰克逊在此的相关性在于，她的角色在”
839 PRINT “《死亡岛》发布前几个月成为争议中心。”
840 PRINT “据报道，一位玩家在做了一番数字考古后”
841 PRINT “发现，游戏最初版本包含代码残余，把”
842 PRINT “名为‘女性主义婊子普尔纳’的技能归于”
843 PRINT “该角色，实施中变为‘性别战争’，允许”
844 PRINT “普尔纳对男性角色造成额外 15% 伤害。”
845 PRINT “尽管程序疏漏被斥为某个孤独性别主义”
846 PRINT “编码者所为，杰克逊揭示代码不仅运作”
847 PRINT “公开种族主义、性别主义与恐惧症，更”
848 PRINT “常常运作被制度化且被忽视的种族主义、”
849 PRINT “性别主义与恐惧症。杰克逊作为化身与”
850 PRINT “算法的‘技能’与‘长相’，表达了她作为”
851 PRINT “可玩玩物与程序化对象的数字价值。”
```
]

#sec([第十二段：编码文化中的性别与种族])

#codeblock[
```basic
874 PRINT “或者用萨迪·普兰特的话说：”
878 PRINT “ 性已找到进入所有数字媒介的道路……"
879 PRINT " 硬件与软件都被性化。这种活动大多"
880 PRINT " 显然设计来复制并放大与异性恋男性"
881 PRINT " 性最陈腐的联想。磁盘被吸进欢迎的"
882 PRINT " 阴道缝隙的黑暗深处，控制台牛仔插进"
883 PRINT " 网络空间……这里有更多女性模拟物、"
884 PRINT " 无法回嘴的数字梦中女孩、没有附加"
885 PRINT " 绳线的像素木偶、按吩咐行事的幻想"
886 PRINT " 形象。(181)”
897 PRINT “鉴于编码者与玩家文化常被刻画并经验为”
898 PRINT “‘男孩俱乐部’，毫不奇怪‘[你]不必费力”
899 PRINT “就能找到各种争议术语的数百个结果。"
900 PRINT "只输入种族侮辱、厌女词，就会在多种"
901 PRINT "语言——Java、HTML、Python、Ruby 等——"
902 PRINT "的代码中找到随意布满[函数、变量、注释]"
903 PRINT "的*bitch*、*faggot*、*buttfuck*与"
904 PRINT "*nigger*（Horn）。技术规范性是一种"
905 PRINT "预先存在的状况、一种特性，而种族、"
906 PRINT "性别、性取向及其他差异则是漏洞、错误、"
907 PRINT "彩蛋与内部笑话。”
```
]

#codeblock[
```basic
950 PRINT “（ASCII 心形图案）”
970 PRINT “ 我希望你打字不像你做爱那么糟。”
972 PRINT “ ——凯特·利比/崩溃覆盖，《黑客》(1995)”
```
]

#sec([第十三段：文化的编码者])

#codeblock[
```basic
976 PRINT “计算机是文化的编码者，文化是计算机的”
977 PRINT “编码者。数字被技术规范性感染，技术”
978 PRINT “规范性嵌入数字。正如上文所探索与”
979 PRINT “体验，数字人文输入、复制、保存并重播”
980 PRINT “了计算机历史、实践与技术的性别化与”
981 PRINT “性取向化代码及约束。”
```
]

#sec([第十四段：性别盲、种族盲、酷儿盲的幻想])

#codeblock[
```basic
992 PRINT “一方面，是如下幻想的延续：技术是”
993 PRINT “性别盲、种族盲、酷儿盲的，即便文化”
994 PRINT “与产业环境继续 Problematically 性别化、”
995 PRINT “种族化并情欲化代码与计算机，产生"
996 PRINT "指导与脚本，以断言编码者身体与代码”
997 PRINT “本身的强大、男性气概与生产力。例如，”
998 PRINT “这个指南网站提供‘如何像摇滚明星一样”
999 PRINT “写性感代码’：”
1006 PRINT “ 那么什么是性感代码？性感代码在几方面”
1007 PRINT “ 与优雅代码相似。二者都快，二者都轻，”
1008 PRINT “ 二者都永不产生丑陋错误代码。性感与”
1009 PRINT “ 优雅的区别在于，优雅代码要符合标准，”
1010 PRINT “ 而性感代码允许（有时鼓励）利用语言"
1011 PRINT " 与平台的漏洞。性感代码首先必须好看。”
```
]

#sec([第十五段：办公室里“不谈政治”])

#codeblock[
```basic
1030 PRINT “另一方面，这种性别盲、种族盲与酷儿盲”
1031 PRINT “弥漫于公司与课堂，制度与学科偏见使”
1032 PRINT “像乔尔·斯波尔斯基这样的产业专家天真地”
1033 PRINT “坚持软件开发者应在办公空间、隔间空间、”
1034 PRINT “或许还有代码空间实行‘不谈政治’政策：”
1042 PRINT “ 所谓‘不谈政治’，我其实指‘不谈功能”
1043 PRINT “ 失调的政治’。程序员有非常敏锐的正义感。”
1044 PRINT “ 代码要么工作，要么不工作。争论漏洞是否”
1045 PRINT “ 存在毫无意义，因为你可以测试代码并发现。”
1046 PRINT “ 编程世界非常公正、严格有序，许多人进入”
1047 PRINT “ 编程首先是因为他们宁愿把时间花在一个"
1048 PRINT " 公正、有序的地方，一个严格的精英体制，"
1049 PRINT " 在那里你只要正确就能赢得任何辩论。"
1050 PRINT " 这就是你必须创造来吸引程序员的环境。”
1051 PRINT “ 当程序员抱怨‘政治’，他们非常精确地指：”
1052 PRINT “ 任何个人考虑压过技术考虑的情境。”
```
]

#sec([第十六段：政治即避免讨论性别主义与种族主义])

#codeblock[
```basic
1074 PRINT “这里组织政策采用对与错、好与坏、”
1075 PRINT “精英与政治、公司福祉与个人利益的布尔”
1076 PRINT “逻辑。字里行间是一种感觉：政治意味着”
1077 PRINT “避免、忽视、甚至积极管制关于性别主义、”
1078 PRINT “种族主义或其他‘个人’议题的讨论。难怪”
1079 PRINT “越来越多人迫切关注不仅科技公司、"
1080 PRINT "也包括大学、政府机构与其他共同体中"
1081 PRINT "多样性的缺乏。例如，马尼尔·苏里在”
1082 PRINT “《为什么科学如此异性恋？》中写到，”
1083 PRINT “统计‘难以获得，但莱斯大学社会学家’”
1084 PRINT “‘艾琳·切奇对联邦雇员调查的分析发现，”
1085 PRINT “政府 STEM 相关岗位的 LGBT 工作者比”
1086 PRINT “应有比例少 20%。代表性不足只是降低”
1087 PRINT “可见性的一个因素……相当大比例的 LGBT”
1088 PRINT “STEM 劳动力处于 closet（据 2015 年估计”
1089 PRINT “为 43%），进一步加深这一效应。’”
```
]

#sec([第十七段：回到问题])

#codeblock[
```basic
1110 PRINT “所以，让我们回到问题：‘为什么数字”
1111 PRINT “人文……如此异性恋？’”
1112 PRINT “简单答案是，它在 Kool-Aid 与宣传材料里。”
1113 PRINT “鉴于数字人文学习、教授、创造并研究代码”
1114 PRINT “的 imperative，进一步挪用并自然化那些"
1115 PRINT "‘深植于学科中’的数字种族、性别与性”
1116 PRINT “配置的风险无可否认。内布拉斯加大学”
1117 PRINT “英语副教授、人文学科数字研究中心研究员”
1118 PRINT “斯蒂芬·拉姆齐 2011 年挑衅道：‘你必须”
1119 PRINT “知道如何编码吗？我是数字人文终身教授，”
1120 PRINT “我说“是”。所以如果你来我的项目，你”
1121 PRINT “最终得学会。’拉姆齐论证数字人文‘涉及"
1122 PRINT "从阅读与批判走向建造与制作……但我要”
1123 PRINT “冒风险说，这些都不如从阅读到制作的转变”
1124 PRINT “那么激进’。与其重复编码或不编码的辩论，”
1125 PRINT “更关键的回应是挑战代码与数字文化的”
1126 PRINT “技术规范性幻想，进一步揭示交叉性压迫”
1127 PRINT “与特权的结构与系统，并重写、重编码、”
1128 PRINT “重新想象‘技术及其生产，不只是我们轻蔑、”
1129 PRINT “批判或着迷的对象，而是一个生产性的、”
1130 PRINT “生成性的空间，它总是涌现且从未完全”
1131 PRINT “被决定’（McPherson 157）。”
```
]

#sec([第十八段：游戏不是模仿而是拷问])

#codeblock[
```basic
1160 PRINT “本质上，共同的危险在于误以为‘尽管"
1161 PRINT "个体复杂性与多样性无疑存在，结构我们”
1162 PRINT “传播的技术却在对这些差异的故意冷漠中”
1163 PRINT “运作。实际上，自我被黑箱化，缩减为”
1164 PRINT “一组有限的可读输入与输出信号’”
1165 PRINT “（Gaboury）。那么新游戏不是模仿——"
1166 PRINT "模仿过去、学科、规范——而是拷问、”
1167 PRINT “包容，并最终灵感。”
```
]

#block(width: 86%, inset: (left: 1.2em, right: 0.4em))[
  #set par(first-line-indent: 0pt, leading: 0.74em, justify: true)
  #set text(size: 9pt, style: "italic")
  “我从未真正满意自己理解了任何东西，因为，即便我理解得再好，我的理解也只能是我想理解的关于发生在我身上的无数联系与关系的一个极小部分。”\
  ——阿达·洛芙莱斯\
\
  “我们只能看到前方很短的距离，但我们能看到那里有很多需要做的事。”\
  ——艾伦·图灵
]

#sec([引用文献（以 PRINT 行呈现）])

#codeblock[
```basic
1200 PRINT “引用文献”
1204 PRINT “Eykemans, Peter. ‘爱岛数据中发现“女性主义婊子”技能.’
      2011 年 9 月 8 日. 2015 年 10 月 30 日.
      http://www.ign.com/articles/2011/09/08/feminist-whore-skill-found-in-dead-islands-data.”
1212 PRINT “Gaboury, Jacob. ‘论不可计算数：酷儿计算的起源.’
      Media-N: The Journal of the New Media Caucus. 2013.”
1222 PRINT “Galloway, Alexander. Protocol: How Control Exists after
      Decentralization. Cambridge, MA: MIT Press, 2004.”
1228 PRINT “Halberstam, Judith. ‘自动化性别：智能机器时代的后现代女性主义.’
      Feminist Studies 17.3 (Autumn 1991): 439-460.”
1236 PRINT “Hodges, Andrew. ‘Alan Turing—A Cambridge Scientific Mind.’
      Alan Turing: The Enigma. 2002.”
1250 PRINT “Horn, Leslie. ‘开源代码中公然隐藏的种族主义与性别主义语言.’
      Gizmodo. 2013 年 2 月 1 日.”
1260 PRINT “‘如何像摇滚明星一样写性感代码.’ 2009 年 11 月 4 日.”
1266 PRINT “Leavitt, David. The Man Who Knew Too Much: Alan Turing
      and the Invention of the Computer. New York: Atlas Books, 2006.”
1272 PRINT “McPherson, Tara. ‘为什么数字人文如此白人？’
      Debates in the Digital Humanities. Ed. Matthew K. Gold.
      Minneapolis, MN: University of Minnesota Press, 2012. 139-160.”
1280 PRINT “Morais, Betsy. ‘阿达·洛芙莱斯，第一位技术愿景家.’
      The New Yorker. 2013 年 10 月 15 日.”
1300 PRINT “Noble, Safiya Umoja. Algorithms of Oppression: How Search
      Engines Reinforce Racism. New York: New York University Press, 2018.”
1306 PRINT “Plant, Sadie. ‘未来织机：编织女人与控制论.’
      That-Unsound. 2010 年 6 月 20 日.”
1314 PRINT “---. Zeroes + Ones: Digital Women + The New Technoculture.
      New York: Doubleday, 1997.”
1320 PRINT “‘Purna Jackson.’ Dead Island Wiki. 2015 年 10 月 30 日.”
1326 PRINT “Ramsay, Stephen. ‘论建造.’ 2011 年 1 月 11 日.”
1332 PRINT “---. ‘谁在内，谁在外？’ 2011 年 1 月 8 日.”
1340 PRINT “Spolsky, Joel. ‘开发者野外指南.’ 2006 年 9 月 7 日.”
1348 PRINT “Suri, Manil. ‘为什么科学如此异性恋？’
      The New York Times. 2015 年 9 月 4 日.”
1356 PRINT “Toole, Betty Alexandra. Ada, the Enchantress of Numbers:
      Poetical Science. Sausalito, CA: Critical Connection, 2010.”
1362 PRINT “Turing, Alan. ‘Computing Machinery and Intelligence.’
      Mind 59.236 (October 1950): 433-460.”
1370 PRINT “完。”
3333 END
```
]

#codeblock[
```basic
4000 REM 设定初始变量
4002 REM 玩家必须假定计算机与游戏场地被拉平。
4004 RANDOMIZE(999)
4005 LET Sit$=“0”
4010 LET Alan=0 : 4015 LET Ada=0 : 4020 LET Purna=0
4025 LET JustRead=0 : 4030 LET Teletype=0 : 4035 LET Message=0
4050 REM 清屏
4055 FOR CLRSCR=1 TO 24 : 4060 PRINT : 4065 NEXT CLRSCR
4100 RETURN
4500 REM 艾伦游玩次数
4505 IF Alan=0 THEN GOTO 360
4510 PRINT “你已扮演艾伦 ”;Alan;“ 次。”
4512 INPUT “再玩一次？（是/否）”; Answer$
4515 IF Answer$=“是” THEN GOTO 360
4525 IF Answer$=“否” THEN GOTO 330
4535 PRINT “我就当你说不。”
4540 GOTO 330
4600 REM 阿达游玩次数
4605 IF Ada=0 THEN GOTO 550
4610 PRINT “你已扮演阿达 ”;Ada;“ 次。”
4612 INPUT “再玩一次？（是/否）”; Answer$
4615 IF Answer$=“是” THEN GOTO 550
4625 IF Answer$=“否” THEN GOTO 330
4635 PRINT “我就当你说不。”
4640 GOTO 330
4700 REM 普尔纳游玩次数
4705 IF Purna=0 THEN GOTO 750
4710 PRINT “你已扮演普尔纳 ”;Purna;“ 次。”
4712 INPUT “再玩一次？（是/否）”; Answer$
4715 IF Answer$=“是” THEN GOTO 750
4725 IF Answer$=“否” THEN GOTO 330
4735 PRINT “我就当你说不。”
4740 GOTO 330
5000 REM 玩、不玩，还是只读
5005 IF VariableAnswer$=“是” THEN GOTO 210
5010 IF VariableAnswer$=“否” THEN GOTO 9000
5014 IF VariableAnswer$=“读” THEN GOTO 5030
5020 PRINT “需要简单的 是/否（或 读）。”
5025 GOTO 195
5030 LET JustRead=1
5035 GOTO 210
```
]

#block(width: 100%, inset: (left: 0.4em))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 8.8pt, fill: luma(50))
  注：原程序余下部分为艾伦、阿达与普尔纳三条游玩分支的指令与场景对话（第 5100—6110、6200 行），以及 Goodbye 退出段（第 9000—9045 行）。其结构为：艾伦只能看、坐下、站起、读、开门、操作电传打字机、摘名牌、按开关或“停止做同性恋/出柜”；阿达只能看、坐、站、读、开门、看/拿手帕、看织机、开窗、织布、完成织物或“成名/帮助巴贝奇”；普尔纳只能在电梯里看、坐、按 O/C/A 或 1—13 层按钮，找到逃逸层后逃出，或说出“FeministWhorePurna”砸门。原书以 BASIC 代码呈现这些分支；此处按原书完整保留其叙事逻辑，所有可读文本均见上文段落与场景。
]

#part([第三编　实践])
