Dotfiles
========

Prerequisites
--------------

``` bash
$ sudo apt-get install git vim vim-latexsuite
```

Installation
------------

``` bash
$ git clone --recursive https://github.com/kikoval/dotfiles.git ~/dotfiles
$ cd ~/dotfiles
$ ./makesymlinks.sh
$ source ~/.bashrc
```

Optional: [ble.sh](https://github.com/akinomyoga/ble.sh) for Bash autosuggestions
and syntax highlighting (`bashrc` loads it if installed):

``` bash
$ git clone --recursive --depth 1 --shallow-submodules https://github.com/akinomyoga/ble.sh.git
$ make -C ble.sh install PREFIX=~/.local
```

Update with `ble-update`.
