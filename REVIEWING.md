# Review a graph

The checks cover format, sizes, licenses, links and image safety. You cover what they can't.

## Before you allow the checks to run

Look at the list of changed files. A pull request can change the workflow that checks it, so a green check isn't proof on its own. Allow the run only if every change is inside one `graphs/<name>/` folder, or the sender is a maintainer.

## What to look at

| Look at | Accept when | Otherwise |
|---|---|---|
| Changed files | Only one graph's folder changed, or the sender is a maintainer | Close it or ask to split it, before allowing the checks |
| Rights | The author confirmed them, and nothing looks copied from a textbook, course or website | Ask for the source, and don't merge until it's settled |
| Other files | Each file the check warns about belongs in public | Ask to remove it. If it's private, ask for a new pull request with a clean history. |
| Accuracy | A sample of five guides and ten questions has no wrong answers or explanations | Ask for fixes, then sample again |
| Substance | It teaches its topic from start to finish. A graph with fewer than five guides has a good reason. | Suggest what to add |
| Learning order | Prerequisites make sense, and questions match their guides | Ask for changes |
| Details | The title and description are accurate, and subjects match ones already on [the hub](https://graphs.qstweb.org) | Suggest the existing name |
| Address | The folder's name suits the topic, and can stay for good | Ask for another name before merging |
| Conduct | No hate, harassment, personal information, advertising or malicious links | Decline with a reason |
| Overlap | A second graph on a topic differs in level or approach | Ask the author to explain the difference |
| Updates | The change comes from the graph's author, or the author agrees to it | Ask the author in the pull request |

To read the graph as a learner would, check out the pull request and run `quest serve graphs`. Aim for a first reply within seven days.

**Squash when you merge,** so that files the author removed during the review don't end up in the history of `main`. They can still be seen in the pull request.

## Complaints

If a copyright or safety complaint looks credible, remove the graph first and then discuss it. Delete its folder in a pull request, and merge that.

Removing a graph takes it off the website, but not out of Git's history. Erasing it completely means rewriting the history, so do that only when it's required.

## Update Quest

1. In a pull request of its own, change the version and checksum in [QUEST_VERSION](./QUEST_VERSION). The checksum is the one for `quest-linux-amd64.tar.gz` in the release's `SHA256SUMS.txt`.
2. The checks then run on every graph. If a new rule refuses one, fix that graph first.
3. Merging it publishes every graph again with the new viewer.
