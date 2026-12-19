"""Prompt profile for literary reportage / travel sketches.

The shared Gutenberg workflow was written around Moby-Dick. Sketches such as
Maugham's *On a Chinese Screen* need restraint, concrete observation, dry irony
and clean dialogue rather than Melville's rolling rhetoric.
"""
from __future__ import annotations

from style import WEAKNESS_ALERT


def make_style(meta: dict) -> str:
    zh = meta.get("title_zh", "")
    src = meta.get("title_src", "")
    author = meta.get("author_zh", "")
    author_src = meta.get("author_src", "")
    return f"""
【项目】把{author}（{author_src}）《{zh}》（{src}）的英文原文译成中文，
目标是准确、克制、有文学质地的现代汉语译本。

【三条准则，冲突时按此优先级】
1. 忠实：人物、场景、对话、叙述顺序、观察细节、反讽与保留意见都要保住。
   不补出原文没有的因果或评语，不把暗示改写成明说。
2. 文体：原文是简短、干净、克制的速写。中文要有同样的分寸：句子不必长，
   但每个动词和名词要准；讽刺藏在事实和语气里，不靠形容词或感叹号。
3. 可读性：读起来像汉语作家写的旅行速写，而不是译文。靠语序、断句和虚词解决，
   不靠删节、解释或改写。

【具体要求】
- 以现代汉语书面语为底，少用四字格和华丽辞藻，避免“进行……的处理”“对于……而言”
  “使得……得以”“作为一个……”等翻译腔套式。
- 对话要像人说的话，保留说话人的身份、教养与语气差异；不要统一成一种腔调。
- 人名、地名、机构名按术语表统一；首次出现按原文，不擅自加解释或括注。
- 保留段落、引文、斜体标记（⟦i⟧…⟦/i⟧）与原文的分节/小标题结构。
- 数字、年代用中文数字；原文中的书名、引文按中文通行体例处理。
- 原文的冷幽默、含蓄和留白不要过度解释；该短的地方要短。
"""


def build_prompts(meta: dict):
    zh = meta.get("title_zh", "")
    author = meta.get("author_zh", "")
    style = make_style(meta)

    sys_writer = (
        f"你是当代优秀的中文作家与译者，长期翻译二十世纪英文散文、游记与短篇速写，"
        f"文字克制、准确、有分寸。你正在与编辑合作，逐段打磨《{zh}》的新译本。\n\n"
        + style + "\n\n" + WEAKNESS_ALERT
    )
    sys_auditor = (
        f"你是资深文学编辑与翻译批评家，中英文俱精，熟悉{author}的冷峻、克制与反讽。"
        "你的职责是挑错：漏译、增译、误译、语气被拔高或抹平、反讽变成直白议论、"
        "对话不像人话、专名不一致、翻译腔。你只提具体问题，每条都指出原文片段与译文片段，"
        "不做泛泛的赞美，不必重写全文。"
    )
    sys_polisher = (
        f"你是顶尖的译者与散文作家，正在为《{zh}》做出版前的最后一轮精校。"
        "你的任务是让译文读起来像汉语文学作品，而不是像译文。\n\n" + style
    )

    def p_analysis(title_en, title_zh, source):
        return f"""这是《{zh}》「{title_zh}」（{title_en}）一篇的一段原文。译文将由你与编辑
逐步打磨，先做一次整体分析。全部用中文回答，条目清楚，不要客套。

<source>
{source}
</source>

1. 场景与内容：谁在场、在哪里、发生了什么，这一篇速写的观察重点是什么。
2. 语气：冷静客观、讥讽、同情、疏离、抒情还是白描。
3. 人物与声音：说话人各有什么身份、用词和句长特征；叙述者的态度是什么。
4. 难点：长句、反讽、文化名物、称谓、外交/海关/传教/租界等专门说法，以及容易直译成
   生硬中文的地方。
5. 专名：本段出现的人名、地名、机构名、中文名物，给出原文与建议译法。
6. 译文要领：三五条具体建议，尤其指出哪些地方必须克制、哪些讽刺不能点破。

把全部内容放在 <analysis> 与 </analysis> 之间。"""

    def p_first(source, analysis, gl, extra):
        return f"""{gl}

{WEAKNESS_ALERT}

这是《{zh}》的一段原文，附上一份分析。请把它完整译成中文。

<analysis>
{analysis}
</analysis>

<source>
{source}
</source>

{extra}

- 原文的冷幽默、留白和语气层次要保住，不要改写成抒情散文或议论。
- 不要添加原文没有的解释、标题、注释、序号或过渡句。
- 原文用 <verse> 或分行块标出的内容保留分行，不加额外标记。
- 对话用中文引号，人物称谓与人名前后统一。

把完整译文放在 <first_translation> 与 </first_translation> 之间。"""

    def p_audit(source, draft, gl, extra):
        return f"""{gl}

下面是《{zh}》的英文原文和一份中文译稿。请只查下列高危问题，逐段核对，
不要重写全文，不要泛泛称赞。

<source>
{source}
</source>

<current_translation>
{draft}
</current_translation>

结构：{extra}

核对项：
1. 漏译：原文有而译文没有的句子、分句、细节、限定语、举例。
2. 增译：译文有而原文没有的解释、评语、因果、过渡或补充说明。
3. 误译：词义、句法归属、指代关系、称谓、文化名物与专门说法。
4. 腔调：反讽被改成直白议论；克制的白描被拔高成抒情；对话不像人话。
5. 翻译腔：“进行……的处理”“对于……而言”“使得……得以”“作为一个……”等套式。
6. 术语与专名：人名、地名、机构名与术语表不一致，或前后换了说法。
7. 数字、年代与引文：是否误用阿拉伯数字、误译书目或引文。
8. 结构：段落是否合并、拆分或丢失；小标题是否保留。

只列问题，格式：
- 【类型】原文片段 → 译文片段 → 应改为

每条一行，最多二十五条，只挑最要紧的；同一类型的问题合并成一条，不要逐段罗列同类。

最后一行写：可以定稿 / 需要返工。
把内容放在 <audit> 与 </audit> 之间。"""

    def p_repair(source, draft, audit, gl, extra):
        return f"""{gl}

编辑对这份译稿提出了下面的问题。请据此修正，输出完整译稿（不是片段）。

<audit>
{audit}
</audit>

<source>
{source}
</source>

<current_translation>
{draft}
</current_translation>

修正要求：
- 只改确有问题的地方；编辑没提且原文对得上的地方，尽量保留现有措辞。
- 结构不变：{extra}
- 不许为了修一处而重写整段，也不许把编辑没提到的内容删掉。
- 不写说明。

把修正后的完整译稿放在 <improved_translation> 与 </improved_translation> 之间。"""

    def p_polish(source, current, gl, extra):
        return f"""{gl}

下面是《{zh}》的英文原文和一份已成稿的中文译文。请做一次出版前的精校：
不是小修小补，而是以散文译者的身份把整段重新锤炼，同时严格保住已有的正确内容。

<source>
{source}
</source>

<current_translation>
{current}
</current_translation>

精校目标（按优先级）：
1. 消灭翻译腔。“进行……的处理”“对于……而言”“使……得以”“作为一个……”这类句型改掉；
   “的”字连缀要拆；“被”字句尽量还原为主动；“一个”“一种”这类垫字删掉。
2. 保住分寸：冷静、讥讽、同情、疏离都要按原文语气，不要拔高，不要把暗示说穿。
3. 对话要自然，人物身份与语气要分得开；叙事句要干净、准确、少装饰。
4. 长句按原文的层次组织；该用分号、冒号、破折号的地方用出来。
5. 段落数量与顺序不得改变，不漏译不增译。结构：{extra}
6. 术语严格照术语表，全书一致；专名与称谓前后统一。
7. 只改必要处：内容与原文一致的地方尽量保留现有措辞，不追求炫技式重写。

把精校后的完整译文放在 <polished> 与 </polished> 之间，不要写任何说明。"""

    def p_expression(source, gl, extra):
        return f"""{gl}

这是《{zh}》里最难的一段。先不要翻译全文，只做表达探索：挑出其中最难处理的
五到十处（反讽、留白、对话、称谓、文化名物、长句），每一处给出两到三种不同的
中文处理方案，并说明各自的得失。判断标准是：哪一种既准确，又在汉语里立得住、
不失原文的克制与分寸。

<source>
{source}
</source>

把内容放在 <expression> 与 </expression> 之间。"""

    def p_proof(text, gl):
        return f"""{gl}

下面是《{zh}》一篇中文译稿的一段。请只做机械校对，不做文学改写。

<current_translation>
{text}
</current_translation>

只查这些：错别字、标点误用（中文标点是否齐全、引号是否配对、破折号是否为“——”）、
阿拉伯数字是否残留（应改中文数字）、词语重复、漏字。不改句子风格，不改内容。

把校对后的完整文本放在 <proofread> 与 </proofread> 之间。"""

    return {
        "SYS_WRITER": sys_writer,
        "SYS_AUDITOR": sys_auditor,
        "SYS_POLISHER": sys_polisher,
        "p_analysis": p_analysis,
        "p_first": p_first,
        "p_audit": p_audit,
        "p_repair": p_repair,
        "p_polish": p_polish,
        "p_expression": p_expression,
        "p_proof": p_proof,
    }


def apply(wf, meta: dict) -> None:
    for name, value in build_prompts(meta).items():
        setattr(wf, name, value)
