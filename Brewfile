# System packages for this machine.
#
# /opt/homebrew is owned by the `admin` account, and day-to-day work
# happens as `server`, which cannot (and should not) write to it -- the
# owner of the Homebrew prefix controls binaries that admin runs, so
# giving it to the dev account would turn a compromise of `server` into
# admin/root.  Nothing running as `server` (Emacs included) should call
# `brew install`.
#
# A Brewfile is Ruby that `brew bundle` evaluates, so admin must never run
# a copy that `server` can edit (e.g. /Users/server/dotfiles/Brewfile).
# Admin keeps its own read-only clone and reviews changes before applying:
#
#   # first time, as admin:
#   git clone https://github.com/pkwangjoo/dotfiles.git ~/dotfiles
#   less ~/dotfiles/Brewfile
#   brew bundle --file=~/dotfiles/Brewfile
#
#   # updates, as admin:
#   git -C ~/dotfiles fetch
#   git -C ~/dotfiles diff HEAD..origin/master -- Brewfile
#   git -C ~/dotfiles merge --ff-only origin/master
#   brew bundle --file=~/dotfiles/Brewfile
#
# Admin uses its clone for this file only -- never `stow` from it.

# --- Shell / dotfiles -------------------------------------------------
brew "stow"          # symlinks the dotfiles packages into ~
brew "tmux"

# --- Emacs: LaTeX (init-latex.el) --------------------------------------
cask "mactex-no-gui" # pdflatex, latexmk, latexindent
brew "texlab"        # LaTeX LSP server (eglot)
# pdf-tools builds its epdfinfo server against these; Emacs is told to
# skip installing them itself (see `pdf-tools-install' in init-latex.el).
brew "poppler"
brew "pkg-config"
brew "autoconf"
brew "automake"

# --- Emacs: other language modules -------------------------------------
brew "minimal-racket" # `racket' for geiser (init-lisp.el)
brew "opam"           # OCaml toolchain: ocaml-lsp, ocamlformat (init-ocaml.el)

# --- Containers --------------------------------------------------------
brew "colima"
brew "docker"
brew "docker-compose"

# --- Networking / misc -------------------------------------------------
brew "tailscale"
brew "exiftool"
cask "rectangle"
