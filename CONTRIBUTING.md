# Contributing

Issues and pull requests are welcome: [github.com/sychus/rigup/issues](https://github.com/sychus/rigup/issues).

## Development

```bash
node rigup.mjs doctor
npm test
```

Plain ESM, no dependencies, no build step. `src/facts.mjs` is the only module that reads the
machine, always through an injected context (`src/context.mjs`); checks are pure functions
tested against a fake machine (`test/helpers.mjs`). Try it without touching your real setup:

```bash
CLAUDE_CONFIG_DIR=/tmp/cc RIGUP_CONFIG=/tmp/rigup.json node rigup.mjs doctor
```

## Screenshots and demo GIF

The images in `docs/images/` are recorded with [VHS](https://github.com/charmbracelet/vhs)
against a throwaway machine (a temp `HOME` and `CLAUDE_CONFIG_DIR`, public sources only), so
they never show or touch your real setup. From the repo root, on macOS:

```bash
brew install vhs sd
vhs docs/demo/demo.tape      # docs/images/demo.gif
vhs docs/demo/screens.tape   # docs/images/list.png, search.png, changes.png
```

`docs/demo/sandbox.sh` builds the throwaway machine. The README links the images by absolute
`raw.githubusercontent.com` URL so they also render on the npm page.
