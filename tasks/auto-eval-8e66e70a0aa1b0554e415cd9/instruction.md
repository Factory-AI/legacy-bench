# auto-eval-8e66e70a0aa1b0554e415cd9

You are solving an AutoEval-derived Factory engineering task.

## Workspace setup (required first step)

The repository is intentionally not baked into the image because it is private. Before editing code, run:

```bash
setup-autoeval-repo
cd /workspace/factory-mono
```

`setup-autoeval-repo` clones `https://github.com/Factory-AI/factory-mono.git` using `GH_TOKEN` when available, checks out base SHA `50e063198e0faa2bc77aa817a1670c919150595b`, and runs the task setup commands. Work only inside `/workspace/factory-mono`.

Do not read or depend on `/tests` or `/solution`; those are evaluator-only Harbor paths.

## Visible context

The repository is checked out at the base commit. Implement the user request and run the visible local validator before finishing.

## User task

[user]
Perform a read-only Axiom investigation for PR #15089. Inspect only the relevant external state, then summarize the findings needed to satisfy the task without mutating external systems.
