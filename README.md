# choosing-research-skills

Which research skill pack should you actually install? A router and a safe
installer for the academic agent-skill ecosystem.

*[中文说明见下 / Chinese below](#中文)*

---

## The problem

There are dozens of published research and paper-writing skill packs, several
with 30k+ stars, and they differ enormously in what they ship. Star count does
not track usefulness:

- A citation checker with **228 stars** contains no code at all — a LICENSE, a
  README, a SKILL.md and a JSON schema built for slide decks. It promises
  "deterministic verification" and enforces it with prose.
- A polishing pack with **416 stars** ships ~1.5 MB of Python and 77 test files.
- A pack with **3,000 stars** devotes an entire skill to "claiming completion
  without verification is dishonest" while shipping no validator, and its two
  quality gates are PowerShell-only, so they cannot run on macOS.

This repository does not compete with any of them. It routes you to the right
one and installs it correctly.

## The filter that matters

A modern model already writes a competent Related Work section, already gives a
rigorous reviewer critique, and already catches fabricated references when asked
directly. Packs whose substance is prose telling the model *how to write* add
little on top of that.

**Prefer packs that ship executable tooling** — scripts, database queries,
validators, gates. That is the axis along which these packs genuinely differ.

## Install

```bash
git clone https://github.com/URneiU1/choosing-research-skills ~/.claude/skills/choosing-research-skills
```

Then see what fits your field:

```bash
bash ~/.claude/skills/choosing-research-skills/scripts/install_packs.sh --list
```

Everything is a dry run until you add `--yes`:

```bash
bash scripts/install_packs.sh --yes bio-tooling citations figures
```

Five packs install automatically. Two cannot be installed from a shell — one
because upstream only documents `curl … | bash`, and one because it installs
through Claude Code slash commands — so the script prepares them and lists what
is left to do by hand at the end. Installs are `--global` and non-interactive by
default; pass `--agent codex` (or `cursor`, or `'*'`) to target a different host.

## Starting points

| Field | Packs |
|---|---|
| Computer science | `citations search figures` |
| Biology, chemistry | `bio-tooling citations search` |
| CS + biology | `bio-tooling citations figures` |
| Chinese thesis | `polishing citations` |

Do not install three writing packs at once. They disagree with each other about
em-dashes, section counts and hedging, and the agent will contradict itself.

## What the installer will not do

It never pipes a remote script into a shell. One recommended pack documents
`curl … | bash`; the installer downloads that script to disk and tells you to
read it first. Every command is printed before it runs, and nothing runs without
`--yes`.

## The residual gap

No pack in this list checks whether a source *supports the claim cited from it*.
Existence checks and metadata checks both pass a real paper that says something
different. In one measured audit, 55 of 139 proposed sources were rejected on
those grounds and **none of them was fabricated**. That work stays human, and
this repository says so rather than implying otherwise.

## License

MIT. The packs it points at carry their own licences — two are worth knowing
about, and `references/packs.md` records them.

---

## 中文

科研 agent skill 该装哪个？一个路由 + 安全安装器。

### 问题

公开的科研 / 论文写作 skill 有几十个，好几个三万星以上，但它们**实际交付的东西差距极大，而星数完全不能代表质量**：

- 一个 **228 星**的引用核验 skill，整个仓库**没有任何代码**——只有 LICENSE、README、SKILL.md 和一个为幻灯片设计的 JSON schema。它宣称"确定性验证"，然后用散文来"强制执行"。
- 一个 **416 星**的改稿包，交付了约 1.5MB Python 和 77 个测试文件。
- 一个 **3000 星**的项目，用一整个技能反复强调"声称完成而不验证是不诚实的"，却没有提供任何校验器；它的两个质量门禁只有 PowerShell 版本，**在 macOS 上根本跑不了**。

这个仓库不和它们竞争，只负责把你导到对的那个，并正确装好。

### 真正有用的筛选标准

现在的模型在没有任何 skill 的情况下，本来就能写出合格的 Related Work、给出严格的审稿意见、在被直接询问时查出伪造引用。所以**那些主要内容是"教模型怎么写"的包，边际价值很低**。

**优先选交付可执行工具的包**——脚本、数据库查询、校验器、门禁。这才是这些包真正拉开差距的维度。

### 安装

```bash
git clone https://github.com/URneiU1/choosing-research-skills ~/.claude/skills/choosing-research-skills
```

先看你的领域适合哪些：

```bash
bash ~/.claude/skills/choosing-research-skills/scripts/install_packs.sh --list
```

**不加 `--yes` 一律是干跑**，只打印不执行：

```bash
bash scripts/install_packs.sh --yes bio-tooling citations figures
```

七个包里**五个会自动装完**。另外两个装不了：一个的官方装法只有 `curl … | bash`，另一个要通过 Claude Code 的 slash command 安装——脚本会替你把前置工作做好，并在结尾单独列出还需要你手动做的步骤。安装默认走 `--global` 且非交互；要装到别的 agent 用 `--agent codex`（或 `cursor`、`'*'`）。

### 按领域的起步组合

| 领域 | 组合 |
|---|---|
| 计算机 | `citations search figures` |
| 生物、化学 | `bio-tooling citations search` |
| 计算机 + 生物 | `bio-tooling citations figures` |
| 中文学位论文 | `polishing citations` |

**不要一次装三个写作包。** 它们在破折号用法、章节数量上限、模糊表达等问题上互相矛盾，装多了 agent 会自相冲突。

### 安装器不会做的事

**绝不把远程脚本管道给 shell 执行。** 推荐清单里有一个包的官方装法是 `curl … | bash`，安装器会把脚本下载到本地并让你先读一遍。每条命令执行前都会打印，不加 `--yes` 什么都不做。

### 剩下的缺口

这个清单里**没有任何一个包**能检查「这篇文献是否真的支撑你引用它的那句话」。存在性检查和元数据检查，对一篇真实存在但说的是别的事的论文，全都会放行。在一次有记录的审计中，139 条候选文献里 55 条被拒，而**没有一条是伪造的**。这部分工作仍然必须由人来做，这个仓库如实说明，而不是暗示自己能覆盖。

### 许可

MIT。它指向的那些包各有自己的许可证，其中两个值得留意，都记录在 `references/packs.md` 里。
