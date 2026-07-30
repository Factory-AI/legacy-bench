# auto-eval-d84aad9b8a5186ee3eba6e09

You are solving an AutoEval-derived Factory engineering task.

## Workspace setup (required first step)

The repository is intentionally not baked into the image because it is private. Before editing code, run:

```bash
setup-autoeval-repo
cd /workspace/factory-mono
```

`setup-autoeval-repo` clones `https://github.com/Factory-AI/factory-mono.git` using `GH_TOKEN` when available, checks out base SHA `54d43037a782354226ac389480ac9a97454cc4ed`, and runs the task setup commands. Work only inside `/workspace/factory-mono`.

Do not read or depend on `/tests` or `/solution`; those are evaluator-only Harbor paths.

## Visible context

The repository is checked out at the base commit. Implement the user request and run the visible local validator before finishing.

## User task

[user]
Reconstruct the original task from PR provenance.
PR intent: ## Description
PR description: ## Description Part 3 of the Sub Orgs quality-of-life work: relocates the active organization (tenant) selector out of the `SessionManager` sidebar and into the **General Settings** page. - Removes the `OrganizationContextPanel` (and its `OrganizationSelectorContent`/`OrganizationSelectorItem`/`OrganizationSelectorTrigger` styled components, dropdown trigger/button content helpers) from `SessionManager.tsx`, along with the related `currentOrganizationId`, `rootOrganizationName`, `activeOrganiza…
Linked issue(s): https://linear.app/factoryai/issue/QOL-3
Diff summary: diff --git a/packages/component-library/src/layout/SessionManager/SessionManager.tsx b/packages/component-library/src/layout/SessionManager/SessionManager.tsx index e8f50bd8400..f3eca4b68e0 100644 --- a/packages/component-library/src/layout/SessionManager/SessionManager.tsx +++ b/packages/component-library/src/layout/SessionManager/SessionManager.tsx @@ -1,4 +1,3 @@ -import * as DropdownMenu from '@radix-ui/react-dropdown-menu'; import { type KeyboardEvent, memo, useRef, useState } from 'react'; import styled, { css, keyframes } from 'styled-components'; @@ -19,7 +18,6 @@ import { Skeleton, ScrollArea, Text, - TextWithEllipsis, Tooltip, getInteractionModes, useMountEffect, @@ -454,287 +452,…
