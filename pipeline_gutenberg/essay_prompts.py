"""Non-fiction prompt profile for the shared whale/Gutenberg translation workflow.

The shared workflow was written for Moby-Dick. Novels tolerated its named
characters and whaling examples; expository prose does not. This module swaps
the system prompts and prompt builders on the workflow module while leaving the
chunking, caching, validation, post-processing and resume machinery untouched.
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
目标是准确、可读、有出版水准的学术散文译本。

【三条准则，冲突时按此优先级】
1. 忠实：论证的每一步、限定语、转折、条件、让步、举例、反讽与保留意见都要保住。
   不能为了顺口而补出原文没有的因果，也不能略去看似重复的限定。
2. 精确：术语、概念区分与指代必须准确；同一术语全书统一，不与近义概念混用。
   原文的限定词（some, all, may, must, only, merely, not necessarily）一个都不能省。
3. 可读性：中文要像学者写的汉语论述，不像逐词对译。靠语序、断句与虚词解决，
   不靠删减、改写论证或把长句切成互不相关的小句。

【文体要求】
- 以现代汉语学术书面语为底，句子可以长，但逻辑连接必须清楚；少用“进行……的处理”
  “对于……而言”“使得……得以”“作为一个……”等翻译腔套式。
- 原文的段落、序号、引文、斜体强调（⟦i⟧…⟦/i⟧）与括号说明必须保留。
- 原文引用他人著作或提出术语时，按中文通行学术译名处理；首次出现如原文没有括注，
  不得自行添加英文或解释。
- 数字、年代按全书体例使用中文数字；精确的章节号、书目编号如原文如此，照原文。
- 原文的破折号、分号与插入语是论证节奏的一部分，不要一律改成短句。
"""


def build_prompts(meta: dict):
    zh = meta.get("title_zh", "")
    author = meta.get("author_zh", "")
    style = make_style(meta)

    sys_writer = (
        f"你是当代优秀的中文译者与学术写作者，长期翻译哲学、心理学与思想史著作，"
        f"汉语准确、克制、有逻辑。你正在与编辑合作，逐段打磨《{zh}》的新译本。\n\n"
        + style + "\n\n" + WEAKNESS_ALERT
    )
    sys_auditor = (
        f"你是资深学术编辑与翻译批评家，中英文俱精，熟悉{author}的论证方式与术语。"
        "你的职责是挑错：漏译、增译、误译、限定语丢失、逻辑关系被改写、术语漂移、"
        "指代含混、翻译腔、长句被拍平。你只提具体问题，每条都指出原文片段与译文片段，"
        "不做泛泛的赞美，不必重写全文。"
    )
    sys_polisher = (
        f"你是顶尖的译者与学术写作者，正在为《{zh}》做出版前的最后一轮精校。"
        "你的任务是让译文读起来像汉语学术散文，而不是像译文。\n\n" + style
    )

    def p_analysis(title_en, title_zh, source):
        return f"""这是《{zh}》第「{title_zh}」（{title_en}）一节的一段原文。译文将由你与编辑
逐步打磨，先做一次整体分析。全部用中文回答，条目清楚，不要客套。

<source>
{source}
</source>

1. 内容与论证：这一段在讨论什么，核心主张与推理步骤是什么。
2. 文体与语气：说明、论辩、举例、让步、反驳还是总结；语气是冷静、讽刺、谨慎还是强调。
3. 难点：长句的句法骨架、嵌套从句、限定语、否定范围、代词指代、术语区分。
4. 关键概念：列出本段出现的术语与专名，给出原文与建议中译，注意与全书统一。
5. 译文要领：给这一段三五条具体建议，尤其指出哪些限定不能省、哪些连接不能改。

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

- 不要添加原文没有的解释、标题、注释、序号或过渡句。
- 原文用 <verse> 或分行块标出的内容保留分行，不加额外标记。
- 原文的逻辑连接词、限定语、否定范围必须逐一落实。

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
1. 漏译：原文有而译文没有的句子、分句、限定语、举例、让步、插入语。
2. 增译：译文有而原文没有的解释、因果、评语或补充说明。
3. 误译：词义、句法归属、指代关系、否定范围、条件与让步关系、术语区分。
4. 逻辑：论证连接（因为、所以、然而、如果、除非、尽管、仅仅）是否被削弱或替换。
5. 腔调：是否读起来像生硬译文；是否有“进行……的处理”“对于……而言”等套式。
6. 术语：与术语表不一致的专名或概念；同一术语前后换了说法。
7. 数字、年代与引文：是否误用阿拉伯数字、误译书目或引文。
8. 结构：段落是否合并、拆分或丢失。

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
不是小修小补，而是以学术译者的身份把整段重新锤炼，同时严格保住已有的正确内容。

<source>
{source}
</source>

<current_translation>
{current}
</current_translation>

精校目标（按优先级）：
1. 消灭翻译腔。“进行……的处理”“对于……而言”“使……得以”“作为一个……”这类句型改掉；
   “的”字连缀要拆；“被”字句尽量还原为主动；“一个”“一种”这类垫字删掉。
2. 保住论证：条件、让步、因果、限定、否定范围与指代必须清楚，不能为了顺畅而改写逻辑。
3. 长句按原文的层次组织，不要切成互不相关的等长短句；该用分号、冒号、破折号的地方用出来。
4. 术语严格照术语表，全书一致；概念区分不混用。
5. 段落数量与顺序不得改变，不漏译不增译。结构：{extra}
6. 只改必要处：内容与原文一致的地方尽量保留现有措辞，不追求炫技式重写。

把精校后的完整译文放在 <polished> 与 </polished> 之间，不要写任何说明。"""

    def p_expression(source, gl, extra):
        return f"""{gl}

这是《{zh}》里最难的一段。先不要翻译全文，只做表达探索：挑出其中最难处理的
五到十处（嵌套长句、限定语、否定范围、术语区分、反讽、举例），每一处给出两到三种
不同的中文处理方案，并说明各自的得失。判断标准是：哪一种既准确保住论证，又在汉语里立得住。

<source>
{source}
</source>

把内容放在 <expression> 与 </expression> 之间。"""

    def p_proof(text, gl):
        return f"""{gl}

下面是《{zh}》一节中文译稿的一段。请只做机械校对，不做内容改写。

<current_translation>
{text}
</current_translation>

只查这些：错别字、标点误用（中文标点是否齐全、引号是否配对、破折号是否为“——”）、
阿拉伯数字是否残留（应改中文数字）、词语重复、漏字。不改句子风格，不改论证内容。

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
