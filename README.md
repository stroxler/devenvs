# Dev Enviornment configs

I have a hard time remembering how to set up dev environments, and as a Python
developer who likes sandboxing things I often need environments set up in
nonstandard ways.

I'm generally trying to use direnv to make low-friction integration with explicit
opt-in to sandboxed tool environments, and when practical (but not always!) I
prefer the entrypoint into the setup to be a nix flake, even if I wind up doing
most of the environment setup using some other tool - for example, I usually don't
use nix for python but I'll try to bootstrap either `uv` or `micromabmba` with nix.

This repo is intended to be a combination of a reference on how to set up certain
kinds of things, and possibly a dump of flakes to actually work on specific projects.

## Nix flake learning

Some really useful intros to nix flakes:
- [Hello Flake](https://github.com/sbellem/hello-flake) has a nice minimal flake,
  shows how the parts of it get used by the command-line invocations, and how
  you use a flake in another flake.
- [Practical Nix Flakes](https://serokell.io/blog/practical-nix-flakes) is a frequently
  cited tutorial; it covers a lot of the basics really well, including conventions for
  where nix tries to find something to run given a command-line invocation, and also
  some simple examples of haskell and rust usage.
- [A Gentle Introduction to Nix Flakes](https://ebzzry.com/en/flakes/) is nice
  because it shows you the raw data structure, and easies you into the simple
  patterns seen in practice.
- I've also seen [Nix Flakes: an introduction](https://xeiaso.net/blog/nix-flakes-1-2022-02-21/)
  seen recommended. It uses a Go example bootstrapped from a template (see below),
  which likely imitates how a lot of real-world flakes get created.


A few more highly recommended and more advanced or in depth references I haven't yet
gotten to:
- [Flakes aren't real and can't hurt
  you](https://jade.fyi/blog/flakes-arent-real/) talks about how flakes work in
  a less flake-centric way, which is good for building a more complete mental
  model. It also discusses lots of specific topics that can be confusing and
  important, like patterns that break cross-compilation and how overlays work.
- the [AI Campground Blog](https://blog.aicampground.com/) has quite a lot of
  articles on why they like nix in general, and how to use it in production (e.g.
  in CI, for building containers, etc). At least some of the blogs are good
  introductory material, and at least some of them discuss nix with Python.

Finally, some repos of example flakes:
- [NixOs/templates](https://github.com/NixOS/templates) has a bunch of starter
  templates mainly geared around how to get a stack for various languages.
