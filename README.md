# .dotfiles

Note that if you are not me and are wanting to use my dotfiles, that before installation you will want to edit your name and email address in `git/.gitconfig` to be your own. Also note that my `flake` has the name `zen` but you can update that in the `flake` to whatever you want, then make sure to use your new name when calling `darwin-rebuild` (see below).

This repo contains my dotfiles for `zsh` (with `p10k`), Neovim ([LazyVim](https://www.lazyvim.org/)), `git`, `lsd`, Rex, my Claude Code settings and skills (`~/.claude/settings.json`, `~/.claude/CLAUDE.md`, `~/.claude/skills/`), and my Cursor settings, keybindings, skills, and rules, as well as a `nix` `flake` to fully configure my macOS system for development. You can edit the flake to install the nixpkgs, homebrew formulae, casks, or taps that you want, as well as configure your macOS system preferences.

Currently `nix` `flakes` aren't usable if they are symlinked so it is not possible to `stow` the `nix` folder. Instead my current setup is to just keep my `nix` folder in my `.dotfiles` folder and to just run the `darwin-rebuild` command on it there.

Once `nix` has installed all the prerequisites and configured the system then the dotfiles are ready to be symlinked with `stow` which can be done for all of them by running the install script.

## Install nix

I recommend installing Nix using [Determinate](https://github.com/DeterminateSystems/nix-installer) because it makes uninstalling Nix easy, something that is not true of other installation methods.

```bash
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | \
  sh -s -- install
```

When answering the questions during `nix` installation choose to only install `nix`, not `Determinate`, which is not needed.

## Use the flake

To bootstrap nix-darwin, the first time you use your flake you do:

```bash
nix run nix-darwin/master#darwin-rebuild -- switch --flake ~/.dotfiles/nix#zen
```

The result will be that nix-darwin is now installed so thereafter you can use:

```bash
darwin-rebuild switch --flake ~/.dotfiles/nix#zen
```

Or you can use the alias I added in the `~/.zshrc` file, `dr`.

### Stable update workflow (deterministic rebuilds)

Homebrew stays on the locked taps because `homebrew.onActivation.autoUpdate = false`. `homebrew.onActivation.upgrade = true` upgrades installed formulae and casks to those locked versions on activation, including a plain `dr` after the lock has moved.

1. Review current state:

   ```bash
   cd ~/.dotfiles
   git status
   ```

2. Update flake inputs only when you want:

   ```bash
   nix flake update ./nix
   ```

3. Review lockfile changes:

   ```bash
   git diff -- nix/flake.lock
   ```

4. Apply the updated system:

   ```bash
   darwin-rebuild switch --flake ~/.dotfiles/nix#zen
   ```

5. If anything looks wrong, roll back:

   ```bash
   darwin-rebuild switch --rollback
   ```

Tip: avoid running `brew update`/`brew upgrade` manually unless you intentionally want to drift from your locked state.

## Install the dotfiles

With all the dependencies installed you can now install the dotfiles with:

```bash
cd ~/.dotfiles
./install.sh
```

If a machine already has a real `~/.cursor/skills` or `~/.cursor/rules` directory, stow will refuse to replace it. Move anything worth keeping into `cursor/.cursor/skills/` or `cursor/.cursor/rules/`, delete the real directory, then run `stow cursor`.

## Neovim (LazyVim)

Neovim lives under `nvim/.config/nvim` and uses [LazyVim](https://www.lazyvim.org/) on top of [`lazy.nvim`](https://github.com/folke/lazy.nvim). Enabled extras and defaults are recorded in [`lazyvim.json`](nvim/.config/nvim/lazyvim.json) (language packs, formatting, linting, tests, and so on).

On first launch, run `nvim` and let the plugin manager finish syncing. For language servers and other tools, use `:Mason` and install what you need; LazyVim’s docs cover the [full install path](https://www.lazyvim.org/installation) if you are setting up from scratch on another machine.

## Uninstalling nix

If you ever need to uninstall `nix` it is crucial that you first uninstall `nix-darwin`, then `nix`.

```bash
nix --extra-experimental-features "nix-command flakes" run nix-darwin#darwin-uninstaller
```

```bash
/nix/nix-installer uninstall
```

## Cursor extensions

`cursor-extensions.txt` lists my Cursor extensions. To install them on a new machine:

```bash
xargs -n1 cursor --install-extension < ~/.dotfiles/cursor-extensions.txt
```

To refresh the list after adding or removing extensions:

```bash
cursor --list-extensions > ~/.dotfiles/cursor-extensions.txt
```
