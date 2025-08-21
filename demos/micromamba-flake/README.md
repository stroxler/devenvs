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

## Example session from pytorch

On August 21 2025 I tested this against pytorch trunk. I cloned into `~/kode/devenvs`
and then, from the pytorch root (with internet access via a forward proxy), ran:
```bash
# activate the flake, get micromamba
nix develop ~/kode/devenvs/demo/micromamba-flake
# make sure micromamba is configured
micromamba config append channels conda-forge
# set up the shell session for micromamba
eval "$(micromamba shell hook --shell "${SHELL##*/}")"

# create the environment and activate it
micromamba env create --yes --name pytorch-2025-08-21 python=3.12
micromamba activate pytorch-2025-08-21

# Manually: modify .ci/docker/requirements-ci.txt to unpin
# the pandas version, which didn't work on 3.12... next time, try
# using a 3.13 environment?
#
# In general there's still an unsolved problem where the GLIBC
# versions aren't fully sandboxed in the setup I have now.
#
# I ran into a mismatch trying to install an older pandas and I'm not
# sure where exactly the issue came from (was it from a downloaded
# wheel, from my nix flake vs my system default, or something else?
#
# I might have just needed to use `--no-binary :all`, unclear.
#
# Alternatively, I might be able to use micromamba to install; the
# problem there is I'm not 100% sure it will accept the same
# requirements file. Try the `--file` flag next time?
#
# Some reading that may help me understand the proper solution to this:
# - https://discourse.nixos.org/t/the-micromamba-nix-recipe-does-not-work-as-expected-looking-for-help-to-make-a-workarounds/35017
# - https://web.archive.org/web/20230603021441/https://www.jaakkoluttinen.fi/blog/conda-on-nixos/

# Run conda install logic
pip install -r requirements.txt
pip install mkl-static mkl-include
micromamba install -y -c pytorch magma-cuda126
pip install -r .ci/docker/requirements-ci.txt


# Set up the repo (configure CI tools, generate some extra sources)
python3 setup.py develop --cmake --cmake-only
ninja -C build torch_python_stubs gen_torch_version
lintrunner init
```

I pulled this session from the Pyrefly team's internal scripts to set up
type checking with Pyrefly; I think from skimming Pytorch docs that there
may now be a more streamlined setup using uv that I can try some other time.
