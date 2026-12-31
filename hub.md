# AOP Hub

The list of lists: every central index in the AdventureOutdoorsProductions org, one click away. Bookmark this page. Rule: [Project Organization](project-organization.md) section 7.

## Start here (picking back up)

Open these first, in this order, whenever you come back after a break. Row 0 is a private page: only org members can open it.

| | What it answers | Link |
|---|---|---|
| 0. Needs Chris soon | What needs me in the next 1 to 2 weeks? (private) | [Needs Chris soon](https://github.com/AdventureOutdoorsProductions/greenhouse/issues/22) |
| 1. Open pull requests | What is waiting for my review or merge? | [All open PRs in the org](https://github.com/pulls?q=is%3Aopen+is%3Apr+org%3AAdventureOutdoorsProductions+sort%3Acreated-desc) |
| 2. Idea board | Which ideas are in which stage, and what's next? | Coming soon |
| 3. Start a new project | Where do I create a new GitHub project board? | [Org projects](https://github.com/orgs/AdventureOutdoorsProductions/projects) |

Then, if you are about to make something: the [output index](outputs/README.md) for the latest files, and the [cheat sheet index](cheat-sheets/README.md) for how to do it again.

## Find a thing

| List | What it answers | Link |
|---|---|---|
| **Output index** | Where is the file to print, cut or flash? (newest first) | [outputs/README.md](outputs/README.md) |
| **Cheat sheet index** | How do I do X again? | [cheat-sheets/README.md](cheat-sheets/README.md) |
| **Approved languages** | What does this word mean? How do I say a change? | [languages/README.md](languages/README.md) |
| Capabilities | Which technologies and tools do we use, and their cheat sheets? | Coming soon |
| Processes and procedures | What are the steps for a repeatable process? | [Processes](cheat-sheets/README.md#processes-and-procedures) and the [procedures folder](processes-and-procedures/) |
| Preflights | Am I ready to start? | [Preflights](cheat-sheets/README.md#preflights) |
| Printed and posted copies | Which wall cards, labels and laminated sheets exist, and which need a reprint? | [All lists of copies](https://github.com/search?q=org%3AAdventureOutdoorsProductions+%22Printed+and+posted+copies%22&type=code), [waiting for a reprint](https://github.com/search?q=org%3AAdventureOutdoorsProductions+%22Reprint+due+since%22&type=code) |
| Governed systems | Which systems have a process for adding, changing, storing and retiring their things? | [Governed systems](lifecycle-governance.md#governed-systems) |
| Setting up a new project | Which type of project is it, and how do I set one up? | [Set Up a New Project](processes-and-procedures/new-project-setup.md) |
| Troubleshooting | Something is broken; what usually causes it? | Coming soon |
| Decisions (org-wide ADRs) | Why is it done this way? | [decisions/README.md](decisions/README.md); each repo also has its own `decisions/` |
| Discussion records | What were we thinking, and what led to this? | [This repo's records](docs/discussions/README.md); each repo also has its own `docs/discussions/` ([standard](knowledge-preservation.md)) |
| Lessons learned (org-wide) | What surprised us before? | [Lessons learned log](lessons-learned.md#log); each repo also has its own `lessons-learned/` |
| Standards | What are the rules? | [Standards list](README.md#standards) and [The AOP Way](the-aop-way.md) |
| Build sheets | Cut lists, fabrication sheets and build lists, each with Safety, Preflight and Pro Tips | Coming soon |
| Bringing a Claude up to speed | How does another Claude pick up where this one left off? | [AI Sessions and Handover](ai-sessions-and-handover.md) and the [handover template](templates/handover-template.md) |
| Claude roles and tools | Which Claude do I give this to, and what would it take to switch? | [Roles and today's tools](ai-sessions-and-handover.md#roles-and-todays-tools) |
| Templates | What do I start a brief, ADR, test plan or README from? | [Templates](https://github.com/AdventureOutdoorsProductions/.github/tree/main/templates) |

## Device and part lists

| List | Link |
|---|---|
| Zigbee devices (XIAO ESP32-C5) | [zigbee-devices folders](https://github.com/AdventureOutdoorsProductions/zigbee-devices) (one folder per device) |
| Shop devices in Home Assistant | [devices.csv](https://github.com/AdventureOutdoorsProductions/ha-config/blob/main/docs/shop-dashboard/plan/devices.csv) (private) |
| ESPHome nodes (ESP32-WROOM) | [esphome-devices projects](https://github.com/AdventureOutdoorsProductions/esphome-devices/tree/main/projects) |
| Shared hardware, by spec | [imagination-forge/inventory](https://github.com/AdventureOutdoorsProductions/imagination-forge/blob/main/inventory/README.md) (private) |
| Greenhouse systems | [greenhouse README](https://github.com/AdventureOutdoorsProductions/greenhouse#major-systems) |
| Fabrication: remixes | [fabrication/remixes](https://github.com/AdventureOutdoorsProductions/fabrication/tree/main/remixes) |
| Fabrication: machine profiles | [fabrication/profiles](https://github.com/AdventureOutdoorsProductions/fabrication/tree/main/profiles) |
| Fabrication: general parts | Coming soon |
| All repositories | [Org repositories](https://github.com/AdventureOutdoorsProductions?tab=repositories) |

## Keeping it current

- A PR that creates, renames or removes a central list adds, changes or removes its row here **in the same PR** (or a one-line PR here when the list lives in another repo).
- **No links to things that don't exist yet.** A planned list, or one with no entries, shows **Coming soon** with no link. The PR that adds its first entry replaces "Coming soon" with the link.
- A list belongs here when Chris would otherwise have to remember where it is. A single repo's README sections do not need a row unless they are the only list of something.
