---
name: present-pr
description: Pulls a PR and present it in HTML for human comsuption.
disable-model-invocation: true
---

# Present PR

Interacting with github is really anoying. This skill pulls the provided PR and presents it in HTML for human reviewer.

## Steps

- Pull the PR
- Create a worktree for analyzing the PR and work from the worktree.
- Analyze extensively the PR's commits and diffs extracting context for the review.
- Create an HTML page for a human to easily review the PR.
- Provide a link to the HTML page for the user to review.

## Design of the HTML page

- The page should be self contained.
- Provide links to usefull resources on the PR, like the PR itself, the branch,
  commits.
- Provide a summary of the PR, using the unslop skill to write the summary.
- Optimize the navigation of the code changes and the visualization of the hunks,
  if needed, adding tooltips or explanation boxes for the changes.
- Include a blast radius diagram of other affected components, methods, files or
  classes that might be affected by the diffs. Use svg to create the diagram and
  explain in details the relationship and the impact.

## Javascript and CSS

- You can use as much javascript you need to make the page interactive, but MUST avoid external libraries, should be autocontained.
- Do not install anything from CDN or other places that may compromise the security of my machine.
  The only exception for this is tailwindcss <https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4> and pierre <https://cdn.jsdelivr.net/npm/@pierre/diffs@1.3.5/dist/index.min.js> from the cdn,
  that you can use it for styling the page and for presenting the diffs using a good library.

## Theme

Use Vesper as the theme for the page: <https://github.com/vladzima/vesper-theme>
