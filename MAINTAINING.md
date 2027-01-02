# Maintain the archive

For reviewing pull requests, see [REVIEWING.md](./REVIEWING.md). This page covers what happens after a merge, and the settings behind it.

## How a merge goes live

1. A pull request is merged into `main`.
2. [Deploy study.qstweb.org](https://github.com/Carter907/quest-graphs/actions/workflows/deploy.yml) checks every graph again and builds the whole website, with the release of `quest` in [QUEST_VERSION](./QUEST_VERSION).
3. It uploads the website to Cloudflare.
4. [The hub](https://graphs.qstweb.org) reads the new list of graphs from `study.qstweb.org/graphs.json` the next time someone opens it. It doesn't need a deploy.

If a check or the build fails, nothing is uploaded, and the site stays as it was.

**The catalog at qstweb.org/catalog is separate.** If a graph in it gets a new title, description or subjects, [refresh the catalog](https://github.com/Carter907/quest/blob/main/docs/WEB_PLATFORM.md#catalog) too. If the graph is going to be removed, take it off the catalog first.

## Check a deploy

Open the newest run of the workflow. **A green run isn't enough:** if the `deploy` job was skipped, only the build ran. Then open the graph at `study.qstweb.org/<name>/`. The bare address, `study.qstweb.org`, shows "not found", because the site has no home page.

## Undo or stop a deploy

- **Undo a change:** revert its pull request, and merge the revert. That deploys the earlier version.
- **Take a graph offline:** delete its folder in a pull request, and merge that.
- **Stop all deploys:** delete the `PUBLISH` variable. The site stays online as it is.
- **Deploy again without a change:** run the workflow by hand, on `main`.

## Update Quest

The site keeps the viewer of the release in [QUEST_VERSION](./QUEST_VERSION), so a new release of `quest` reaches readers only after this:

1. In a pull request of its own, change the version and checksum in `QUEST_VERSION`. The checksum is the one for `quest-linux-amd64.tar.gz` in the release's `SHA256SUMS.txt`.
2. The checks then run on every graph. If a new rule refuses one, fix that graph first.
3. Merging it publishes every graph again with the new viewer.

## Test on a temporary address

Use this for a change to the headers, the scripts or Quest that you want to see online first. It needs Node.js, `quest` on your `PATH`, and Linux, macOS or WSL:

```bash
npx wrangler@4.177.0 login                 # once, in your browser
bash scripts/build-site.sh quest
npx wrangler@4.177.0 deploy --env preview  # prints a workers.dev address
npx wrangler@4.177.0 delete --env preview  # when you're done
```

## Settings

These are kept on GitHub and Cloudflare, not in this repository.

| Where | Setting |
|---|---|
| GitHub, [repository variables](https://github.com/Carter907/quest-graphs/settings/variables/actions) | `PUBLISH` is `true`. It has to be a repository variable, because the workflow can't see the `study` environment's variables when it decides whether to deploy. |
| GitHub, [`study` environment](https://github.com/Carter907/quest-graphs/settings/environments) | The secrets `CLOUDFLARE_ACCOUNT_ID` and `CLOUDFLARE_API_TOKEN`. Only `main` can use them. |
| GitHub, Actions > General | Runs from outside contributors need approval, and workflows have read-only permissions |
| GitHub, rules for `main` | Needs a pull request and the check named `check`. Only squash merges, and no force pushes. |
| Cloudflare, DNS | `study` has its own proxied record |

**The Cloudflare token** needs Workers Scripts: Edit for the account, and Workers Routes: Edit for the `qstweb.org` zone. Don't give it more.

**If the site's Worker, `qst-study`, is ever deleted,** create it again from your own computer, because that token can update a Worker but couldn't create one:

```bash
bash scripts/build-site.sh quest
npx wrangler@4.177.0 deploy --env=""
```
