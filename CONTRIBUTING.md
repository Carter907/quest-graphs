# Add a graph

**Everything in your pull request becomes public.** It stays in the repository's history even if the graph is removed later. Send only work that you made or have the right to share. A Creative Commons license can't be withdrawn from people who already have a copy.

If you haven't made a graph yet, start with [Quest](https://github.com/Carter907/quest#use-quest).

## Prepare it

1. **Fork this repository,** and put your graph in `graphs/<name>/`. Use lowercase letters, numbers and single hyphens, such as `linear-algebra`. The name becomes the address, so choose one you can keep.

2. **Fill in `manifest.yaml`.** Keep your `scopes` and other settings, and add these:

   ```yaml
   format: 4
   title: Linear Algebra Foundations
   description: Vectors, matrices and linear maps, for a first course.
   subjects: [Mathematics]
   authors: [Ada Park]
   license: CC-BY-4.0
   sources:
     - title: A First Course in Matrices
       by: Ben Ruiz
       note: Used to check facts.
   ```

   - **Subjects:** up to three, with the main one first. Use one that is already on [the hub](https://graphs.qstweb.org) if it fits.
   - **Authors:** everyone who made the graph, by the name they want shown in public.
   - **Sources:** the main works you based it on. Leave this out if there are none.

   The [format guide](https://github.com/Carter907/qst/blob/main/docs/format.md#knowledge-graph-metadata-and-configuration) explains every field.

3. **Choose one license:**

   | License | Others may |
   |---|---|
   | `CC0-1.0` | Do anything, without naming you |
   | `CC-BY-4.0` | Do anything, if they name you |
   | `CC-BY-SA-4.0` | The same, if they share changed versions under this license |
   | `CC-BY-ND-4.0` | Share it unchanged, if they name you |
   | `CC-BY-NC-4.0` | Use and change it, but not commercially, if they name you |
   | `CC-BY-NC-SA-4.0` | The same, if they share changed versions under this license |
   | `CC-BY-NC-ND-4.0` | Share it unchanged, but not commercially, if they name you |

   This is a summary. Read the [full licenses](https://creativecommons.org/share-your-work/cclicenses/) before you choose.

   You contribute your graph only under the license in its `manifest.yaml`. The [AGPL-3.0](./scripts/LICENSE) in this repository covers only the scripts and workflows, in `scripts/` and `.github/`, and never a graph.

4. **Leave out course files and private notes,** such as textbook PDFs. The website never includes course files, but this repository would make them public. Quest keeps course files, your notes and your progress in hidden files, whose names start with a dot. Git ignores those here, unless you add them by force or upload them on GitHub's website.

5. **Save images in the graph's folder,** and show them with `![description](file)`. Images from other websites are refused, and HTML shows as text. Keep each file under 5 MB and the whole graph under 50 MB.

## Check it

Download the release of `quest` named in [QUEST_VERSION](./QUEST_VERSION) from [its releases](https://github.com/Carter907/quest/releases), and unpack it. In this repository's folder, run these. If `quest` isn't on your `PATH`, type the path to the program instead, such as `~/Downloads/quest`.

```bash
quest check --publish graphs/<name>   # fix every error, and read every warning
quest serve graphs                    # then read your graph as a learner would
```

An error stops your graph from being published. A warning doesn't, but the reviewer will ask about it. `quest` can't tell whether an answer is right, so check those yourself.

`quest serve` saves your answers and notes in the graph's folder, in hidden files that Git ignores here.

## Send it

Open a pull request that changes only your graph's folder, and fill in the template. The same checks run on it, after a maintainer allows them to start. If they fail, open the failed check to see the message, fix it, and push to the same branch.

Then a maintainer reviews it against [these criteria](./REVIEWING.md), and aims to reply within seven days. Merging it publishes the graph.

## Change or remove a graph

- **To update your graph,** send another pull request the same way. Readers keep their progress.
- **Keep the folder's name.** Renaming it breaks links, and readers lose their progress. The checks refuse a pull request that renames one.
- **To fix someone else's graph,** open an issue first, or send a small pull request. Its author has to agree to the change.
- **To remove your graph,** send a pull request that deletes its folder, or email [speers.carter@gmail.com](mailto:speers.carter@gmail.com). It leaves the website, but stays in this repository's history.
- **To change anything outside `graphs/`,** open an issue. The checks refuse those changes from a fork.
