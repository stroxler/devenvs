# Using micromamba

This directory has a flake for installing micromamba with nix.

The micromamba thus installed is unconfigured, in order to actually use it
you'll also need to add one or more channels; the main one you need for
practical purposes is conda-forge:
```
micromamba config append channels conda-forge
```
which I think is something you do once per machine versus once per project.

You also need to - once per dev shell - mimic the conda shell integration
by running:
```
eval "$(micromamba shell hook --shell "${SHELL##*/}")"
```

After that, micromamba should behave almost the same as conda.
