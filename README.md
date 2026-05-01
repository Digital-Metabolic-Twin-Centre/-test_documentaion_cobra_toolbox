# autodocToyCobra

This folder is a small COBRA Toolbox-style fixture for testing automatic
function-header generation.

The `.m` functions intentionally do not include function headers. They provide
small, self-contained examples that resemble common COBRA Toolbox tasks:
checking model fields, editing bounds, adding or removing reactions, summarising
fluxes, and comparing model outputs.

Use `cobraHeaderTemplate.m` as the reference header format for autodoc tools.
It follows the COBRA Toolbox documentation conventions used in
`documentation/source/guides/functionTemplate.m` and the style guide.

Suggested test workflow:

1. Point the autodoc tool at this folder.
2. Ask it to generate headers for the headerless `.m` functions.
3. Compare the generated headers with `cobraHeaderTemplate.m`.
4. Check that the function bodies remain unchanged.

