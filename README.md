# Quest graphs

A public archive of knowledge graphs for [Quest](https://qstweb.org). Each graph teaches one topic with linked guides, practice questions and quizzes.

**To study one,** go to [graphs.qstweb.org](https://graphs.qstweb.org). It's free, with no account, and your progress stays in your browser.

**To add or fix one,** read [CONTRIBUTING.md](./CONTRIBUTING.md). Graphs arrive as pull requests. After automatic checks and a review, merging one publishes it at `study.qstweb.org/<name>/`.

**To report a problem,** such as a wrong answer, [open an issue](https://github.com/Carter907/quest-graphs/issues).

**To report a copyright or safety problem,** email [speers.carter@gmail.com](mailto:speers.carter@gmail.com) or open an issue. Name the graph, and say what is wrong and how to reach you. Issues are public, so use email for anything private.

## Licenses

Each graph has its own license, named in its `manifest.yaml` and on its page. Check it before you reuse a graph, because some don't allow commercial use or changed versions.

The [AGPL-3.0](./scripts/LICENSE) covers only the scripts and workflows, in `scripts/` and `.github/`. It doesn't cover any graph.

## What is here

| Path | What it is |
|---|---|
| `graphs/` | One folder per graph. The folder's name is its address. |
| [CONTRIBUTING.md](./CONTRIBUTING.md) | How to add, update or remove a graph |
| [REVIEWING.md](./REVIEWING.md) | What a reviewer looks for |
| [MAINTAINING.md](./MAINTAINING.md) | How the website is deployed, and how to update Quest |
| [QUEST_VERSION](./QUEST_VERSION) | The release of [`quest`](https://github.com/Carter907/quest) that checks the graphs and builds the website |
| `_headers`, `wrangler.toml` | Settings of `study.qstweb.org` |
| `scripts/`, `.github/` | The checks, and the publishing that follows a merge |
