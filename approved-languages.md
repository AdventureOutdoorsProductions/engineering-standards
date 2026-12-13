# Approved Languages

| | |
|---|---|
| Status | Draft v0.1 |
| Last reviewed | 2026-12-13 |
| Applies to | Every AOP capability, and every document, diagram and conversation about it |
| Works with | [Cheat sheets](cheat-sheets.md), [Build sheets](build-sheets.md) rule 5, [Naming conventions](naming-conventions.md), [Working Agreement](working-agreement.md) section 7 |

## Purpose

Words cost rework when two people mean different things by them. In Chris's words (2026-12-13), after a slab question went back and forth because "the 5 ft end" meant west to him and east in the conversation:

> why a labeled diagram to talk to with established "language" is always superior.

An **approved language** is a short, agreed vocabulary for one capability: the words, what each one means, how a change is said, and how it is drawn. Docs, diagrams and conversations about that capability all use it, so a sentence means the same thing to Chris, to every Claude, and to a helper on site.

It is how Chris runs every system at work, and now the AOP Way (2026-12-13):

> This is something I do on all of my projects at work, because it always pays off to have everyone on the same foot when talking about a system (troubleshooting, implementing, scaling, changing, etc). I use the "community" (aka the people/stakeholders of that project and/or system) to establish what the agreed version of definitions are, acronyms, etc. ALWAYS pays off in dividends

This standard applies [The AOP Way](the-aop-way.md) principle 13.

## Rules

### 1. What a language holds

Start from the [language template](templates/language-template.md). It is a patterned document ([Documentation](documentation.md) rule 1):

1. **What it covers:** the capability, in one line, and what it does not cover.
2. **Terms:** a table of **Term | Means | Say instead of** (the vague words it replaces, such as "this end" or "the long side").
3. **Acronyms:** a table of **Acronym | Stands for | Means**, for every abbreviation the capability uses.
4. **How a change is said:** the fixed sentence pattern for asking for a change, with an example.
5. **How it is drawn:** the diagram conventions that go with the words (view, labels, line styles, units).
6. **Change log:** version, date, what changed, and the PR.

Keep it to what has actually caused, or would cause, a misunderstanding. A v0.1 with five terms is a good language.

### 2. Not a show-stopper

- Work never waits for a language. If a term is missing, use plain words, say them twice if needed, and propose the term.
- Start a language **as soon as a capability is in use**: at its first misunderstanding, or when its first document or cheat sheet is written, whichever comes first.
- A language grows from real use. Add a term when a conversation needed it, not in advance.

### 3. Everyone uses it

- **Documents and diagrams** about the capability use the language's terms and drawing conventions, and link to the language once near the top.
- **Conversations** use it too. When Chris or Claude uses a word the language replaces, Claude restates the sentence in the language and confirms before acting on it ("You mean the W form board?").
- A **change** to something physical (a board, a part, a layout) is said in the language's change pattern, and comes with its diagram whenever the language defines one.

### 4. Changes follow the standards path

A language belongs to the capability's community: everyone who works on it (Chris, every Claude, helpers on site). Anyone in it can propose a term or acronym. Terms and definitions are adjusted over time, and new ones added, the same way as any standard ([Working Agreement](working-agreement.md) section 7): **propose > discuss > Chris approves > the language is updated and merged > the new words are used.**

- A term proposed in a conversation can be used in that conversation marked *(proposed)*. It is not part of the language until its PR is merged.
- Every change raises the language's version and adds a row to its change log.
- Changing what an existing term means is a breaking change: say so in the PR, and fix the documents that use it in the same PR or list them in the PR.

### 5. Where languages live

- All languages live here, in [`languages/`](languages/README.md), one file per capability: `languages/<capability>.md`, lowercase kebab-case.
- **Project repositories link to them; they never copy them.** A project's own names (a pit called CB1, a probe called CB4COREA) stay in the project's docs, and those docs link to the language they speak.
- The [language index](languages/README.md) lists every language. A new language adds its row in the same PR.
- A capability's [cheat sheet](cheat-sheets.md) links to its language under "What it is".

### 6. What a language is not

- Not a naming scheme for identifiers. Entity IDs, file names, branches and labels follow [Naming conventions](naming-conventions.md) and each repo's naming doc.
- Not a procedure. How to do the work is in the procedure, build sheet or cheat sheet; the language is the words they use.

## Checkpoints

| # | Expect | Fail | Recover |
|---|---|---|---|
| L1 | A document or diagram about a capability with a language links to it and uses its terms | Vague words the language replaces ("this end", "the long side") | Fix in the same PR |
| L2 | A physical change is said in the language's change pattern, with its diagram | A change in loose words, or a diagram without before and after | Restate it in the pattern and draw it before anyone acts on it |
| L3 | A new or changed term arrives by a merged PR | A term used as settled that was only agreed in chat | Mark it *(proposed)* and open the PR |
