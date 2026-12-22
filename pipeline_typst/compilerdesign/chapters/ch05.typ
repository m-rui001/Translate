#import "../template.typ": *
#import "../figures.typ": *

#chead(5)[解析实践]

本章将运用你学到的 LL(1) 与 LR(1) 文法理论，为一个简单的表达式语言构建一个能工作的解析器。这将为你下一章为 B-Minor 编写更完整的解析器打下基础。

LL(1) 解析器通常可以手写，而 LR(1) 解析器则过于繁琐，不便于手写。因此，我们依靠*解析器生成器*来接收一份文法规范，自动生成能工作的代码。本章将以 Bison 为例，它是类 C 语言中广泛使用的解析器生成器。

使用 Bison，我们将为代数表达式定义一个 LALR 文法，然后用它构造三种不同的程序：

#bullets(
  [*校验器*（validator）读入输入程序，然后只是告诉用户它是否是文法所规定语言中的合法句子。这类工具常用于判断某个程序是否符合某一标准。],
  [*解释器*（interpreter）读入输入程序，然后真正执行它以产生结果。一种解释方式是每解析完一个运算就立即计算结果；另一种方式是先把程序解析成抽象语法树，再执行它。],
  [*翻译器*（translator）读入输入程序，把它解析成抽象语法树，然后遍历抽象语法树，生成另一种格式的等价程序。],
)

#sec("5.1")[Bison 解析器生成器]

手工实现 LALR 解析器并不现实，因此我们依靠工具从文法规范自动生成表和代码。YACC（Yet Another Compiler Compiler）曾是 Unix 环境中广泛使用的解析器生成器，近来被普遍兼容的 GNU Bison 解析器所取代。Bison 设计上可以在需要时自动调用 Flex，因此很容易把二者组合成一个完整的程序。

与扫描器一样，我们必须为要解析的文法编写一份规范，其中每条规则都附有相应的动作。Bison 文件的总体结构与 Flex 类似：

#grammar([Bison 文件结构])[
  `%{`\
  #h(1.2em) `(C 前导代码)`\
  `%}`\
  #h(0.6em) `(声明)`\
  `%%`\
  #h(0.6em) `(文法规则)`\
  `%%`\
  #h(0.6em) `(C 后置代码)`
]

第一部分包含任意 C 代码，通常是 `#include` 语句和全局声明。第二部分可以包含各种 Bison 语言特有的声明；我们将使用 `%token` 关键字来声明语言中的所有终结符。文件的主体包含一系列形如下面的规则：

#raw("expr : expr TOKEN_ADD expr\n     | TOKEN_INT\n     ;", block: true)

它表示非终结符 `expr` 可以产生句子 `expr TOKEN_ADD expr`，或者单个终结符 `TOKEN_INT`。空白并不重要，因此可以为了清晰而随意安排规则。注意这里的命名惯例和通常相反：由于大写字母习惯上用于 C 常量，我们便用小写字母来表示非终结符。

生成的代码会创建一个名为 `yyparse()` 的函数，它返回一个整数：0 表示解析成功，1 表示解析错误，2 表示内存耗尽之类的内部问题。`yyparse` 假定存在一个返回整数词法单元类型的函数 `yylex`；这个函数可以手写，也可以由 Flex 自动生成。在后者的情况下，可以通过修改文件指针 `yyin` 来改变输入源。

图 5.1 给出了一个用于简单整数代数表达式的 Bison 规范。记住，Bison 接受的是 LR(1) 文法，因此在各条规则中可以有左递归。

#fig("图 5.1", [表达式校验器的 Bison 规范。], {
  raw("%{\n#include <stdio.h>\n%}\n%token TOKEN_INT\n%token TOKEN_PLUS\n%token TOKEN_MINUS\n%token TOKEN_MUL\n%token TOKEN_DIV\n%token TOKEN_LPAREN\n%token TOKEN_RPAREN\n%token TOKEN_SEMI\n%token TOKEN_ERROR\n%%\nprogram : expr TOKEN_SEMI;\nexpr : expr TOKEN_PLUS term\n     | expr TOKEN_MINUS term\n     | term\n     ;\nterm : term TOKEN_MUL factor\n     | term TOKEN_DIV factor\n     | factor\n     ;\nfactor: TOKEN_MINUS factor\n      | TOKEN_LPAREN expr TOKEN_RPAREN\n      | TOKEN_INT\n      ;\n%%\nint yyerror( char *s ) {\n  printf(\"parse error: %s\\n\",s);\n  return 1;\n}", block: true)
}, width: 94%)

#fig("图 5.2", [表达式校验器的主程序。], {
  raw("#include <stdio.h>\nextern int yyparse();\nint main()\n{\n  if(yyparse()==0) {\n    printf(\"Parse successful!\\n\");\n  } else {\n    printf(\"Parse failed.\\n\");\n  }\n}", block: true)
}, width: 76%)

图 5.3 展示了同时使用 Bison 和 Flex 的联合程序的通用构建流程。解析器规范放在 `parser.bison` 中。我们假定你已经写好了一个合适的扫描器并放在 `scanner.flex` 中。之前我们手工编写了 `token.h`；这里我们将依靠 Bison 根据 `%token` 声明自动生成 `token.h`，使解析器和扫描器使用同一份信息。像这样调用 Bison：

#raw("bison --defines=token.h --output=parser.c parser.bison", block: true)

`--output=parser.c` 选项指示 Bison 把代码写入文件 `parser.c`，而不是那个名字隐晦的 `yy.tab.c`。然后，我们分别编译 `parser.c`、由 Flex 生成的 `scanner.c` 和 `main.c`，再把它们链接成一个完整的可执行文件。

#fig("图 5.3", [Bison 与 Flex 联合使用的构建流程。], fig5_3())

如果给 Bison 加上 `-v` 选项，它会把 LALR 自动机的文本表示输出到文件 `parser.output`。对每个状态，它给出其中的项目（用点表示解析位置），然后列出作用于该状态的动作。例如，假设我们修改上面的文法，使它产生歧义：

#raw("expr : expr TOKEN_PLUS expr", block: true)

Bison 会报告该文法有一个移进-归约冲突，`parser.output` 会描述每个状态。发生冲突时，Bison 会抑制一个或多个动作，这在下面的报告中用方括号表示：

#raw("state 9\n\n    2 expr: expr . TOKEN_PLUS expr\n         | expr TOKEN_PLUS expr .\n\n    TOKEN_PLUS    shift, and go to state 7\n\n    TOKEN_PLUS    [reduce using rule 2 (expr)]\n    $default      reduce using rule 2 (expr)", block: true)

要小心！如果你的文法存在移进-归约或归约-归约冲突，Bison 会欣然输出能工作的代码，同时抑制其中一些冲突动作。代码在简单输入上也许看起来能工作，但在完整程序上很可能产生意想不到的效果。继续之前务必检查冲突。

#sec("5.2")[表达式校验器]

按图 5.1 中写出的 Bison 规范，它只是判断输入程序是否匹配所要的文法：`yyparse()` 成功时返回零，否则返回非零。这样的程序称为校验器，常用于判断给定程序是否符合标准。

网上有各种各样的校验器，例如用于 HTML#footnote[http://validator.w3.org]、CSS#footnote[http://css-validator.org] 和 JSON#footnote[http://jsonlint.com] 等与 Web 相关的语言。把严格的语言定义与实际实现（可能包含非标准特性）分开，程序员就更容易判断自己的代码是否符合标准，因而（大概）具有可移植性。

#sec("5.3")[表达式解释器]

要做的不仅仅是校验程序，我们还必须利用嵌在文法内部的*语义动作*（semantic action）。在任意产生式规则的右部之后，你可以把任意 C 代码放在花括号中。这段代码可以引用*语义值*（semantic value），它们表示已经为其他非终结符计算出的值。语义值用美元符号给出，表示某个非终结符在产生式规则中的位置；两个美元符号表示当前规则的语义值。

例如，在加法规则中，合适的语义动作是把左值（第一个符号）加到右值（第三个符号）：

#raw("expr : expr TOKEN_PLUS term { $$ = $1 + $3; }", block: true)

语义值 `$1` 和 `$3` 是从哪里来的呢？它们只是来自定义那些非终结符的其他规则。最终，我们会到达给叶子节点赋值的规则。例如，下面这条规则表示：一个整数词法单元的语义值就是该词法单元文本的整数值：

#raw("factor : TOKEN_INT { $$ = atoi(yytext); }", block: true)

（注意：词法单元的值来自扫描器中的 `yytext` 数组，因此只有当规则右部只有一个终结符时才能这样做。）

在非终结符展开为单个非终结符的情况下，我们只需把一个语义值赋给另一个：

#raw("term : factor { $$ = $1; }", block: true)

由于 Bison 是自底向上的解析器，它会先确定分析树中叶子节点的语义值，然后把这些值向上传给内部节点，如此继续，直到结果到达起始符号。

图 5.4 给出了一个实现完整解释器的 Bison 文法。主程序只是调用 `yyparse()`；若成功，结果就存放在全局变量 `parser_result` 中，供主程序取出使用。

#fig("图 5.4", [解释器的 Bison 规范。], {
  raw("prog : expr TOKEN_SEMI\n       { parser_result = $1; }\n       ;\nexpr : expr TOKEN_PLUS term\n       { $$ = $1 + $3; }\n     | expr TOKEN_MINUS term\n       { $$ = $1 - $3; }\n     | term\n       { $$ = $1; }\n     ;\nterm : term TOKEN_MUL factor\n       { $$ = $1 * $3; }\n     | term TOKEN_DIV factor\n       { $$ = $1 / $3; }\n     | factor\n       { $$ = $1; }\n     ;\nfactor\n     : TOKEN_MINUS factor\n       { $$ = -$2; }\n     | TOKEN_LPAREN expr TOKEN_RPAREN\n       { $$ = $2; }\n     | TOKEN_INT\n       { $$ = atoi(yytext); }\n     ;", block: true)
}, width: 100%)

#sec("5.4")[表达式树]

到目前为止，我们的表达式解释器是在解析输入的过程中计算结果。虽然这对简单表达式有效，但它有几个普遍的缺点：其一是，程序可能执行了大量计算，才在程序靠后的位置发现解析错误。通常更可取的做法是在执行之前先找出所有解析错误。

为了解决这个问题，我们要给解释器增加一个新阶段：不再直接计算值，而是构造一种称为*抽象语法树*（AST）的数据结构来表示表达式。一旦建立了 AST，我们就可以按需遍历这棵树来检查、执行和翻译程序。

图 5.5 给出了表示表达式的简单 AST 的 C 代码。`expr_t` 枚举了五类表达式节点；`struct expr` 描述树中的一个节点，由 `kind`（种类）、左右两个指针以及供叶子使用的整数值组成。函数 `expr_create` 创建任意种类的新树节点，而 `expr_create_value` 则专门创建 `EXPR_VALUE` 种类的节点。#footnote[虽然念起来有点别扭，但我们使用“种类”（kind）而不是“类型”（type），后者在后面会有非常具体的含义。]

#fig("图 5.5", [表达式解释器的 AST。], {
  block(width: 94%, stroke: 0.6pt + luma(120), inset: (x: 0.8em, y: 0.5em))[
    #set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.4em)
    #text(size: 9.2pt, weight: "bold")[文件内容：`expr.h`]
    #raw("typedef enum {\n  EXPR_ADD,\n  EXPR_SUBTRACT,\n  EXPR_DIVIDE,\n  EXPR_MULTIPLY,\n  EXPR_VALUE\n} expr_t;\nstruct expr {\n  expr_t kind;\n  struct expr *left;\n  struct expr *right;\n  int value;\n};", block: true)
    #text(size: 9.2pt, weight: "bold")[文件内容：`expr.c`]
    #raw("struct expr * expr_create( expr_t kind,\n                              struct expr *left,\n                              struct expr *right )\n{\n  struct expr *e = malloc(sizeof(*e));\n  e->kind = kind;\n  e->value = 0;\n  e->left = left;\n  e->right = right;\n  return e;\n}\n\nstruct expr * expr_create_value( int value )\n{\n  struct expr *e = expr_create(EXPR_VALUE,0,0);\n  e->value = value;\n  return e;\n}", block: true)
  ]
}, width: 100%)

利用这个表达式结构，我们可以手工构造一些简单的 AST。例如，如果想构造对应表达式 `(10+20)*30` 的 AST，可以执行下面这串操作：

#raw("struct expr *a = expr_create_value(10);\nstruct expr *b = expr_create_value(20);\nstruct expr *c = expr_create(EXPR_ADD,a,b);\nstruct expr *d = expr_create_value(30);\nstruct expr *e = expr_create(EXPR_MULTIPLY,c,d);", block: true)

当然，也可以用一整个嵌套的表达式来完成同样的事：

#raw("struct expr *e =\n  expr_create(EXPR_MULTIPLY,\n    expr_create(EXPR_ADD,\n      expr_create_value(10),\n      expr_create_value(20)\n    ),\n    expr_create_value(30)\n  );", block: true)

无论用哪种方式，结果都是如下数据结构：

#diagram({
  canvas(length: 0.85cm, {
    import draw: *
    let r = (2.0, 1.75); let l = (1.0, 0.9); let rr = (3.0, 0.9)
    let l1 = (0.35, 0.05); let l2 = (1.65, 0.05)
    ebox(r, [MULTIPLY], width: 1.5cm, bg: boxfill)
    ebox(l, [ADD], width: 1.2cm, bg: boxfill)
    ebox(rr, [VALUE: 30], width: 1.7cm)
    ebox(l1, [VALUE: 10], width: 1.7cm)
    ebox(l2, [VALUE: 20], width: 1.7cm)
    arrow(r, l); arrow(r, rr); arrow(l, l1); arrow(l, l2)
    content((2.0, 2.25), text(size: 8pt)[$e$])
  })
})

与其手工构造 AST 的每个节点，我们更希望让 Bison 自动完成同样的工作。每识别出表达式的一个元素，就应创建一个新的树节点并向上传递，以便把它链接到合适的位置。通过自底向上的解析，Bison 会先创建树的叶子，再把它们链接到父节点中。

为此，我们必须为每条规则编写语义动作：要么在树中创建节点，要么把下面节点的指针向上传递。图 5.6 展示了具体做法：

#fig("图 5.6", [为表达式文法构建 AST。], {
  raw("%{\n#include \"expr.h\"\n#define YYSTYPE struct expr *\nstruct expr * parser_result = 0;\n%}\n/* 为简洁起见省略了词法单元定义 */\nprog : expr TOKEN_SEMI\n       { parser_result = $1; }\n       ;\nexpr : expr TOKEN_PLUS term\n       { $$ = expr_create(EXPR_ADD,$1,$3); }\n     | expr TOKEN_MINUS term\n       { $$ = expr_create(EXPR_SUBTRACT,$1,$3); }\n     | term\n       { $$ = $1; }\n     ;\nterm : term TOKEN_MUL factor\n       { $$ = expr_create(EXPR_MULTIPLY,$1,$3); }\n     | term TOKEN_DIV factor\n       { $$ = expr_create(EXPR_DIVIDE,$1,$3); }\n     | factor\n       { $$ = $1; }\n     ;\nfactor\n     : TOKEN_MINUS factor\n       { $$ = expr_create(EXPR_SUBTRACT,\nexpr_create_value(0),$2); }\n     | TOKEN_LPAREN expr TOKEN_RPAREN\n       { $$ = $2; }\n     | TOKEN_INT\n       { $$ = expr_create_value(atoi(yytext)); }\n     ;", block: true)
}, width: 100%)

仔细研究图 5.6，并注意以下几点：

#bullets(
  [在前导部分，我们必须通过把宏 `YYSTYPE` 设为 `struct expr *` 来显式定义语义类型。这使 Bison 在所有使用 `$$` 或 `$1` 这类语义值的地方，都以 `struct expr *` 作为内部类型。当然，最终的 `parser_result` 也必须具有相同的语义类型。],
  [AST 并不总是与分析树直接对应。例如，当 `expr` 产生 `factor` 时，我们只是用 `{$$ = $1;}` 把底层节点的指针向上传递。另一方面，当我们在 `term` 中遇到一元负号时，返回的子树实际上实现的是左边的零值减去右边的表达式。],
  [括号并不直接在 AST 中表示，它们的作用是调整树中节点的顺序，以达到所期望的求值顺序。例如，考虑下面两个句子所生成的 AST：],
)

#diagram(fig5_minus20())

#diagram(fig5_parens())

既然已经构造好了 AST，我们就可以把它作为计算和许多其他操作的基础。

按图 5.7 所示调用 `expr_evaluate`，就可以对 AST 进行算术求值。该函数通过递归调用节点的左右指针，对树做一次后序遍历。（注意函数开头对空指针的检查。）这些调用返回 `l` 和 `r`，它们包含左右子树的整数结果。然后根据当前节点的种类，用 `switch` 计算本节点的结果。（还要注意，我们必须显式检查除零，否则当 `r` 为零时 `expr_evaluate` 会崩溃。）

#fig("图 5.7", [对表达式求值。], {
  raw("int expr_evaluate( struct expr *e )\n{\n  if(!e) return 0;\n  int l = expr_evaluate(e->left);\n  int r = expr_evaluate(e->right);\n  switch(e->kind) {\n  case EXPR_VALUE:\n    return e->value;\n  case EXPR_ADD:\n    return l+r;\n  case EXPR_SUBTRACT: return l-r;\n  case EXPR_MULTIPLY: return l*r;\n  case EXPR_DIVIDE:\n    if(r==0) {\n      printf(\"error: divide by zero\\n\");\n      exit(1);\n    }\n    return l/r;\n  }\n  return 0;\n}", block: true)
}, width: 92%)

类似地，按图 5.8 所示调用 `expr_print`，就可以把 AST 转换回文本。该函数通过对节点左侧递归调用 `expr_print`、显示当前节点、再对右侧递归调用 `expr_print`，对表达式树做一次中序遍历。同样要注意函数开头对空的检查。

如前所述，括号并不直接反映在 AST 中。为了稳妥起见，这个函数在每一个值外面都显示一对括号。这样虽然正确，却会产生大量括号！更好的做法是只在子树包含优先级更低的运算符时才打印括号。

#fig("图 5.8", [打印表达式。], {
  raw("void expr_print( struct expr *e )\n{\n  if(!e) return;\n  printf(\"(\");\n  expr_print(e->left);\n  switch(e->kind) {\n  case EXPR_VALUE:\n    printf(\"%d\",e->value);\n    break;\n  case EXPR_ADD:\n    printf(\"+\"); break;\n  case EXPR_SUBTRACT: printf(\"-\"); break;\n  case EXPR_MULTIPLY: printf(\"*\"); break;\n  case EXPR_DIVIDE:\n    printf(\"/\"); break;\n  }\n  expr_print(e->right);\n  printf(\")\");\n}", block: true)
}, width: 88%)

#sec("5.5")[习题]

#numbers(
  [查阅 Bison 手册，弄清如何从你的文法自动生成 LALR 自动机的图。把 Bison 的输出与你手绘的版本进行比较。],
  [修改 `expr_evaluate()`（以及任何其他需要的地方），使其能处理浮点值而不是整数。],
  [修改 `expr_print()`，使其只显示为保证正确性所必需的最少数量的括号。],
  [扩展解析器和解释器，使其允许调用若干内置数学函数，如 `sin(x)`、`sqrt(x)` 等。在编码之前，先想一想应该把函数名放在哪里：它们应该是语言中的关键字吗？还是应该把任何函数名都简单地当作标识符，然后在 `expr_evaluate()` 中检查？],
  [扩展解析器和解释器，使其允许变量的赋值与使用，这样你就可以写出若干条赋值语句，后跟一个要求值的表达式，例如：\
    #raw("g = 9.8;\nt = 5;\ng*t*t - 7*t + 10;", block: true)],
)

#sec("5.6")[延伸阅读]

正如其名字所暗示的，YACC 并不是第一个编译器构造工具，但它在今天仍然被广泛使用，并催生了许多用不同语言编写、面向不同文法类别的类似工具。下面只是其中一小部分：

#numbers(
  [S. C. Johnson，“YACC: Yet Another Compiler-Compiler”（《YACC：又一个编译器编译器》），Bell Laboratories Technical Journal，1975 年。],
  [D. Grune 和 C.J.H. Jacobs，“A programmer-friendly LL(1) parser generator”（《一个对程序员友好的 LL(1) 解析器生成器》），Software: Practice and Experience，第 18 卷第 1 期。],
  [T.J. Parr 和 R.W. Quong，“ANTLR: A predicated LL(k) Parser Generator”（《ANTLR：一个带谓词的 LL(k) 解析器生成器》），Software: Practice and Experience，1995 年。],
  [S. McPeak 和 G.C. Necula，“Elkhound: A Fast, Practical GLR Parser Generator”（《Elkhound：一个快速实用的 GLR 解析器生成器》），International Conference on Compiler Construction，2004 年。],
)
