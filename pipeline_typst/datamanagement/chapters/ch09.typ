#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(9, "关系数据库与多张表", "Relational Databases and Multiple Tables")

上一章介绍了关系数据库系统以及我们用来与之交互的 SQL 语言。我们定义了一张新表，用数据填充它，并提取和汇总了其中的信息。为便于说明，那个导论只用了单张表；然而我一再强调，关系数据库的强大之处在于能同时管理许多相互关联的表。因此本章向数据库添加更多表。

现在让我们快速回顾为什么要把数据分散到多张表。第 3 章讨论过好设计与坏设计：理想情况下，你应当这样设计表，使其避免数据冗余——每条信息在数据库中只应存储一次。在关于选举及参选政党的例子中，冗余会如何出现？设想把选举和政党存到一张表中：

#code-block("country_name  election_date  vote_share  party_name_short  family_name
Austria       1919-02-16     40.75       SPÖ               Social dem.
Austria       1920-10-17     35.99       SPÖ               Social dem.
Austria       1923-10-21     39.60       SPÖ               Social dem.")

该表前三列包含选举结果信息：举行选举的国家、日期以及该政党的选票份额。其余两列包含政党信息：简称以及政党家族。这个简短例子表明我们存在冗余数据：每当一个政党——本例中是奥地利社会民主党（SPÖ）——参加选举时，简称和政党家族都会被重复。这就是为什么 ParlGov 项目把整个数据库拆分为多张表。通过把选举结果数据与政党数据分开，我们可以减少数据库中的冗余。上面的例子在实际 ParlGov 数据库中是这样的：一张关于选举结果的表（上一章使用的那张）：

#code-block("country_name  election_date  vote_share  party_id
Austria       1919-02-16     40.75       973
Austria       1920-10-17     35.99       973
Austria       1923-10-21     39.60       973")

以及第二张关于政党的表（都为展示目的作了精简）：

#code-block("party_id  party_name_short  family_name
973       SPÖ               Social dem.")

把政党信息存放在单独的表中，每个政党只有一条记录，而不必为该党参加的每次选举重复这些信息。如果想为政党添加新变量（例如是否被编码为民粹主义），只需为每个政党更新一行。这大大方便了数据管理并减少了错误。上面的例子还展示了如何跨表链接条目：政党结果表有 `party_id` 列，我们在 `elections` 表中用它识别给定结果属于哪个政党。这些引用的使用至关重要，因为我们处理的是条目相互关联的不同表。在关系数据库世界里，为此常用整数。表中记录的唯一标识符——如 `parties` 表中的 `party_id`——称为主键（primary key）。表中指向另一张表某条记录的引用——如 `elections` 表中的 `party_id`——称为外键（foreign key）。下面的大部分工作都与这些键打交道。

== 应用：欧洲民粹主义的兴起

本章继续处理选举结果，但把它扩展到一个新方向。近十年来，西方世界——尤其是欧洲——民粹主义强劲抬头。卡斯·穆德（Cas Mudde）把民粹主义定义为一种基于“人民（善）与精英（恶）之间的关系”的政治话语甚至意识形态（Mudde, 2004）。本章我们要追踪民粹主义随时间的兴起。具体来说，我们测量被界定为“民粹主义”的政党的选举成功。本例不区分不同类型的民粹主义，例如右翼和左翼民粹主义——只关心其中之一的读者可以轻松修改例子。

本练习除上一章的选举结果外，还需要两张表。到目前为止，我们只用了 ParlGov 的选举数据来计算加拉格尔不成比例指数。然而在 `elections` 表中，政党只用内部标识符（`party_id`）引用，因此需要引入一张单独的政党表来获得政党名称及其他信息。由于我们的目标是用民粹主义政党的选票份额衡量民粹主义的成功，我们需要知道某政党是否被视为民粹主义政党。为此我们依赖 PopuList 数据库，一份欧洲民粹主义政党的列表（Rooduijn et al., 2019）。从 2.0 版起，PopuList 数据集可以轻松与 ParlGov 中的政党链接：PopuList 中的每个政党都有一个 `parlgov_id`，对应于 ParlGov 中的 `party_id`。结合 ParlGov 与 PopuList 的数据，最终使我们能追踪民粹主义政党在议会选举中随时间的成功。

== 添加表

现在做一些实际工作，看看表及其引用如何运作。别忘了按第 2 章说明创建新数据库。本章使用 `dbadvanced` 数据库并连接它：

#code-block("library(RPostgres)
db <- dbConnect(Postgres(),
dbname = \"dbadvanced\",
user = \"postgres\",
password = \"pgpasswd\")")

首先添加上一章的 `elections` 表，使用 R 的 DBI 接口中的相应函数 `dbWriteTable()`。该函数简化了导入，因为它自动为我们创建表结构。这很方便，但必须确保初始 R 数据框中的列类型正确，因为它们将用于指定数据库表中的列（见上一章）。我们再次把年份添加为单独一列：

#code-block("elections <- read.csv(file.path(\"ch09\", \"elections.csv\"))
elections$election_date <- as.Date(elections$election_date)
dbWriteTable(db, \"elections\", elections)
dbExecute(db,
\"ALTER TABLE elections ADD COLUMN year integer\")
dbExecute(db,
\"UPDATE elections SET year = extract(year from election_date)\")")

下一步是向数据库添加带有政党的 ParlGov 表，再次使用 R 的 DBI 扩展提供的功能：

#code-block("parties <- read.csv(file.path(\"ch09\", \"parties.csv\"))
dbWriteTable(db, \"parties\", parties)")

由于 ParlGov 不提供政党是否被视为民粹主义的信息，我们依赖上面描述的 PopuList 数据。在日后把它合并到 `parties` 表之前，还需要用本章仓库中的 `populist.csv` 文件把它作为表导入：

#code-block("populist <- read.csv(file.path(\"ch09\", \"populist.csv\"))
dbWriteTable(db, \"populist\", populist)")

现在数据库中应有三张表：上一章的 `elections` 表，以及刚创建的 `parties` 和 `populist` 表。让我们检查是否如此：

#code-block("dbListTables(db)
[1] \"elections\" \"parties\" \"populist\"")

`parties` 表的结构应当显而易见。最重要的是，如上面所述，每个政党有一个 `party_id`，对应于 `elections` 表中的 `party_id`，帮助我们使每条选举结果关联到所属政党。PopuList 表（更确切地说，是我为本章准备的精简版）类似，每个政党有一个 `parlgov_id`，并附带信息说明根据 PopuList 数据集它是否符合“民粹主义”政党的条件，以及它是否被视为极左或极右政党：

#code-block("dbGetQuery(db, \"SELECT * FROM populist LIMIT 3\")
parlgov_id populist farleft farright
1 1536 1 0 1
2 50 1 0 1
3 669 1 0 0")

== 连接表

在使用全部三张表之前，让我先用 ParlGov 的两张表演示表的连接。简要重复一下：我们有一张带选举结果数据的表（`elections`），以及一张带政党数据的 `parties` 表。`elections` 中的每个条目都通过政党标识符（两张表中都叫 `party_id`）引用 `parties` 中的一个政党。在数据库世界里，这称为两张表之间的“一对多”关系，因为每个政党对应若干条选举结果——它通常参加过多次选举。把包含对应数据的两张表组合起来称为“连接”（join）。连接两张表是临时操作——与合并操作不同，我们最终不会得到一张包含链接记录的新持久表；相反，连接创建一个带对应记录的临时数据集，可用于进一步数据操作或导出供日后分析。不过数据的存储仍由单独的表完成，这有助于避免数据库中的冗余数据。

那么如何在 SQL 中连接表？我们再次使用 `SELECT` 语句。只需修改语句的 `FROM` 部分，使其不从单张表选择，而从一组连接的两张表选择。这由 `JOIN` 关键字表示：

#code-block("dbGetQuery(db,
\"SELECT
elections.country_name, election_date, party_name_short, family_name
FROM elections JOIN parties ON elections.party_id = parties.party_id
LIMIT 3\")
country_name election_date party_name_short family_name
1 Denmark 1915-05-07 RV Liberal
2 Denmark 1953-09-22 GrFa no family
3 Greece 1977-11-20 EDA Communist/Socialist")

不难理解这条语句做什么：`elections` 应与 `parties` 连接，把 `elections` 中的 `party_id`（外键）等于 `parties` 中的 `party_id`（主键）的条目链接起来。两张表的连接属性不必同名，但我们常遵循这一约定使关系更明显。我们选择的变量——国家名、选举日期等——在 `SELECT` 语句第一部分指定。由于 `country_name` 同时出现在 `elections` 和 `parties` 表中，需要通过在字段名前指定表名（`elections.country_name`）来告诉 SQL 要哪一个。

用简单 `JOIN` 关键字执行的连接类型称为内连接——事实上，写 `INNER JOIN` 会得到完全相同的结果。内连接链接两张表中连接属性取值相同的所有条目对。这正是在绝大多数情况下我们想要的。虽然用得少得多，还有其他类型的连接会保留一张表的全部记录，而只保留另一张表的匹配记录（`LEFT JOIN` 和 `RIGHT JOIN`）。尽管两张表的连接只是临时的，我们可以在 `SELECT` 语句中像使用一张新的、大表那样使用它。例如，可以统计记录数：

#code-block("dbGetQuery(db,
\"SELECT count(*)
FROM elections JOIN parties ON elections.party_id = parties.party_id\")
count
1 5247")

或者可以对它运行汇总。下面例子利用 ParlGov 中的 `family_name` 变量：我们计算社会民主党每年的平均选票份额，以观察其选举成功的起伏：

#code-block("dbGetQuery(db,
\"SELECT year, avg(vote_share)
FROM elections JOIN parties ON elections.party_id = parties.party_id
WHERE family_name = \'Social democracy\'
GROUP BY year
ORDER BY year
LIMIT 3\")
year avg
1 1900 12.7500
2 1901 17.0600
3 1902 9.4025")

这条语句中可以看到上一章介绍的数据汇总的各个部分：分组变量 `year`（通过从选举日期提取年份计算），以及汇总函数（对给定年份的 `vote_share` 值取平均）。重要的是，我们用 `WHERE` 关键字筛选出社会民主党，因为这是我们感兴趣的政党。最后，我们按年份排序，并用 `LIMIT` 关键字截断输出以供展示——如果想看完整时间序列，只需删除语句最后这部分。

== 合并 PopuList 的数据

上一节连接了 `elections` 和 `parties` 表。连接意味着两张表在查询中动态组合，而原始数据仍留在单独表中。把 ParlGov 的政党与 PopuList 的民粹主义政党数据链接时，是否也应当这样做？我们可以按政党标识符做简单连接：

#code-block("test <- dbGetQuery(db,
\"SELECT *
FROM parties JOIN populist ON parties.party_id = populist.parlgov_id\")
nrow(test)
[1] 199")

按照内连接的逻辑，我们只得到两张表的匹配记录——所以连接结果只有 199 个条目，是 ParlGov 将近 1,300 个政党中的一小部分。原因很容易看出：与可追溯到一百多年前的 ParlGov 不同，PopuList 只覆盖近年；而且它只识别民粹主义和疑欧政党，因此只包含近期政党的一部分。

我们的 `parties` 表与 PopuList 数据恰好编码在同一层面——两者都包含以政党为观测单位的信息。换言之，两者之间是一对一关系，而不是 `parties` 与 `elections` 之间的一对多关系。虽然每当想组合两张表的信息时，技术上都可以用 SQL 连接，但本例中把 PopuList 的变量合并到 `parties` 表可能更有用。再次说明，合并意味着修改 `parties` 表，使其持久保存来自 PopuList 的额外变量。这样我们就可以直接在 `parties` 表中访问政党是否被视为民粹主义的信息，而不必每次都把它与 `populist` 连接。

为把 PopuList 的编码合并到现有 `parties` 表，先添加一个新列：

#code-block("dbExecute(db, \"ALTER TABLE parties ADD COLUMN populist integer\")")

该新列的默认值是 `NULL`（SQL 的缺失数据值）。然后使用 `UPDATE` 语句的修改版本，它利用第二张表来更新给定表中的值。更准确地说，它像连接那样链接两张表，并把 `populist` 变量的值从 `populist` 表复制到 `parties` 表：

#code-block("dbExecute(db,
\"UPDATE parties
SET populist = populist.populist
FROM populist
WHERE parties.party_id = populist.parlgov_id\")")

这条语句的逻辑同样不难理解。我们更新 `parties` 表，想把 `populist` 字段的值设为 `populist` 表中对应的值。在 `WHERE` 子句中，需要像上面的连接那样指定两张表应按什么属性链接。重要的是，这只为 PopuList 数据中包含的政党更新值，因为只有它们能匹配。对所有其他政党，默认值（缺失，或用数据库术语说 `NULL`）保留。

现在 `populist` 新变量已成为政党表的一部分，我们可以修改上面的汇总查询，例如统计每年参加选举的民粹主义政党数量：

#code-block("dbGetQuery(db,
\"SELECT year, count(*) AS num_parties
FROM elections JOIN parties ON elections.party_id = parties.party_id
WHERE populist = 1 AND year >= 1998
GROUP BY year
ORDER BY year DESC
LIMIT 5\")
year num_parties
1 2017 19
2 2016 18
3 2015 23
4 2014 13
5 2013 18")

这条语句与上面按年份计算社会民主党平均选票份额的语句非常相似。我们把汇总函数改为输出选举计数，像上面那样连接两张表，并把组合结果限制为民粹主义政党（`populist = 1`）且 1998 年及以后的选举，因为这是 PopuList 有数据的第一年。

== 维护参照完整性

介绍关系数据库时，我们讨论过它们在数据管理与处理方面的一些优势。其中之一是数据库能帮助我们避免数据冗余，同时确保数据保持一致。例如，把选举结果数据和参选政党的数据分开，可以避免每当政党参加选举时重复存储政党信息。把数据拆成多张表对消除冗余可能很有用，但同时会带来其他问题。如上面所见，`elections` 表中的每一行都有一个指针指向 `parties` 表中相应的行。这是通过整数实现的——`elections` 中的 `party_id` 指向 `parties` 中相应的 `party_id`。后者是 `parties` 表中的主键——唯一标识一个条目的字段；前者是 `elections` 表中的外键——引用另一张表中条目的字段。

如果指向另一张表条目的指针无效，问题就会出现——在我们的例子中，这意味着 `elections` 中有一行的 `party_id = 1556`，但 `parties` 表中没有对应的 `party_id = 1556` 条目。换言之，我们有一条数据库中不存在的政党的选举结果，数据因此不一致。在数据库术语中，这称为违反参照完整性（referential integrity）。当表间每个引用都有效，即指向相应表中存在的条目时，参照完整性得到满足。当然，我们希望始终具有参照完整性，否则数据会有重大缺口——本例中是一条无法关联到政党的选举结果。如何确保此类错误不发生？

目前数据库没有任何机制帮我们应对这一挑战。例如，我们可以从 `parties` 表删除任意政党，却在 `elections` 表中留下一批无效的外键。为什么？原因是数据库还“不知道”一张表中的一个字段引用了另一张表中的条目。让我们一步步在 SQL 中定义这一关系。首先，需要在 `parties` 表中把 `party_id` 引入为主键。再次说明，主键是唯一标识表中每一行的字段（某些情况下是两个或多个字段的组合）。通常用正整数作为主键——幸运的是我们表中已有这样的字段，只需把它定义为主键。我们再次使用 `ALTER TABLE` 语句，但这次不添加新字段：

#code-block("dbExecute(db, \"ALTER TABLE parties ADD PRIMARY KEY (party_id)\")")

定义主键时，数据库会做不同的事。最重要的是引入逻辑检查，例如确保主键的任何值都不会出现超过一次。例如，尝试添加一条主键值为 1739 的新记录：

#code-block("dbExecute(db,
\"INSERT INTO parties (party_id, party_name_short)
VALUES (1739, 'New Party')\")")

该值已在表中存在，因此 PostgreSQL 拒绝添加新条目，并给出错误信息告诉我们值 1739 已作为主键存在。

除了使用现有字段作主键，也可以让数据库为你创建并维护一个。只需添加一个 `serial` 类型的新字段，就会得到一个整数变量，在向表添加新记录时自动递增（无需为其提供值）。如果把该字段定义为主键，就再也不必担心主键值重复。

现在 `parties` 表有了主键，PostgreSQL 确保主键发挥应有作用：唯一标识数据库中的政党。让数据库检查并维护数据参照完整性的第二步，是把 `elections` 中的 `party_id` 字段定义为外键。我们再次用 `ALTER TABLE` 语句来做：

#code-block("dbExecute(db,
\"ALTER TABLE elections
ADD FOREIGN KEY (party_id) REFERENCES parties (party_id)\")")

用这条语句，我们告诉数据库 `elections` 中的 `party_id` 指向 `parties` 中的 `party_id`。这意味着 `elections` 表中使用的所有政党 ID 都必须存在于 `parties` 表中的某处。由于 PostgreSQL 创建外键时没有任何错误信息，我们知道情况确实如此。不过，一旦我们试图从 `parties` 删除某个政党，如果该政党被 `elections` 引用，数据库就会阻止该操作。试试这条语句：

#code-block("dbExecute(db, \"DELETE FROM parties WHERE party_id = 1739\")")

现在数据库拒绝删除政党 1739，因为这会留下一些没有对应政党的选举结果。所以本质上，通过在数据库中指定哪些属性是主键和外键，数据库帮助我们保持数据一致性，确保参照完整性不被违反。利用这些机制，把数据分布到多张表就变得容易管理得多。

== 结果：欧洲民粹主义的兴起

我们终于可以把数据放在一起，为分析欧洲民粹主义随时间的兴起创建数据集。在下面的代码示例中，我们再次连接 `parties` 和 `elections` 表，后者现在已加入 PopuList 编码。我们按国家和选举日期对连接后的表汇总，从而可以绘制各国民粹主义政党的成功，以相应选举中的选票份额衡量：

#code-block("populism_ds <- dbGetQuery(db,
\"SELECT
elections.country_name,
election_date,
sum(vote_share) AS total_vote_share
FROM elections JOIN parties USING (party_id)
WHERE populist = 1 AND year >= 1998
GROUP BY elections.country_name, election_date
ORDER BY country_name, election_date\")")

图 9.1 的图显示，特别是在东欧，民粹主义政党近十年来不断取得进展。在若干国家，它们的选票份额现已达到 50% 甚至更高。

#fig-box("9.1", image("../figures/fig9-1.png", width: 82%), [不同国家民粹主义政党的选票份额。])

最后一步，需要关闭数据库连接：

#code-block("dbDisconnect(db)")

== 小结与展望

与关系数据库打交道的艺术必然涉及多张表。本章把上一章的单表示例扩展为使用两张表。更准确地说，我们向现有 `elections` 表添加了第二张带政党数据的表，从而获得更多关于政党本身的信息。我们用来自 PopuList 项目的数据补充了后者，该项目识别欧洲的民粹主义政党。利用这些数据，我们能够绘制近年来欧洲民粹主义政党的选举收益。

在关系数据库中把信息分散到多张表会带来不同挑战。首先需要思考数据的结构：我们需要哪些表，它们应包含哪些变量？这些是关于数据库的概念问题，直接关系到本书前面讨论的内容（例如设计数据库以避免存储冗余数据）。使用现有数据集时，我们往往没有选择，只能按提供的方式使用数据。但为自己项目设计数据库时，花些时间思考数据结构很重要。数据库设计者甚至为此发展出一整套建模方法，基于定义现实世界实体及其之间的关系。这些“实体—关系”模型随后可用于定义关系数据库中的实际表。不过对社会科学中的大多数应用，这一概念步骤并非必需，因为数据的复杂性有限。

其次，处理多张表时还有技术挑战需要克服。我们讨论的第一个挑战是不同表数据的动态组合。虽然数据存储在多个表中，但可以 SQL 中连接它们的匹配条目以执行汇总等任务，或导出供分析。重要的是，连接是动态的，原始数据仍保留在其原表中。数据库能为我们解决的第二个挑战是保持数据跨表一致。例如，如果一张表有指向另一张表主键的外键，数据库可以确保后者的对应条目存在于第二张表中。这样就能自动确保数据库的参照完整性，并阻止会违反它的操作。

虽然我们已经了解了很多关于数据库的知识，但还有两个特性需要探索，它们对我们的工作非常有用：多个贡献者共同处理数据集的能力，以及快速搜索大量数据的能力。下一章讨论这两个问题，并为本书的关系数据库基础介绍收尾。在继续之前，以下是本章的一些建议：

- *思考数据结构：* 这在书中反复出现，这里又来了。为数据库选择良好结构，首先需要充分理解数据中有什么：描述了哪些现实世界实体，它们的特征是什么？这些实体如何相互关联？回答这些问题后，为数据设计结构就容易了。
- *所有表都需要主键：* 为使关系数据库平稳运行，所有表都必须有合理的主键。单个整数是很好的选择。有些数据集已有主键，其他则可以在数据库中用 `serial` 字段轻松创建。
- *利用数据库的完整性检查：* 本章看到 PostgreSQL 如何帮助你维护参照完整性并确保跨表数据一致。我建议使用这些特性，尤其是当数据库变得更复杂时。没有这些检查，错误和缺失数据可能在你毫无察觉的情况下发生。
- *只在必要时合并：* 虽然连接是关系数据库中组合不同表数据的标准操作，但也可以通过把数据从一张表复制到另一张表来合并表。只有确实必要时才应这样做，因为它会违反避免冗余数据的原则。
