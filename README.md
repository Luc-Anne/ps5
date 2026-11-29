# PS5

This zsh'plugin lets you directly reuse (a part of) previous shell command.

The name PS5 is a reference to [Shell Command Language](https://pubs.opengroup.org/onlinepubs/9799919799/utilities/V3_chap02.html#tag_19_05_03), considering PS5 as a particular part of the prompt.

## Usage

Press <kbd>Ctrl</kbd>+<kbd>J</kbd> to lock text before cursor and make it a PS5.

Press <kbd>Ctrl</kbd>+<kbd>J</kbd> to unlock text and empty PS5.

Text in PS5 :
- can't be deleted.
- is redisplayed in the next prompt.

## Some use cases

### Don't repeat yourself

Avoid unfortunate deletes by locking the first part of a prompt and go on to write or delete.

![Example (see examples folder)](examples/sure-unsure.gif)

### Dedicated shell on the fly

Avoid tapping again and again the same first part of a prompt.

![Example (see examples folder)](examples/reuse.gif)

### <kbd>Enter</kbd>  becomes a command

Executing several times the same command just by pressing <kbd>Enter</kbd>.

![Example (see examples folder)](examples/repeat.gif)

### Alternative to shell aliases

No need to create and remember non-universal and non-exhaustive aliases for your favorite CLIs.

![Example (see examples folder)](examples/versus-alias.gif)

### Make a prank

![Example (see examples folder)](examples/shortcut.gif)

## Installation

Requirements: Zsh 5.9 or later

### By Zsh

```sh
git clone https://github.com/Luc-Anne/ps5.git $ZSH/path/to/ps5
```

Add this line in your `~/.zshrc` file:

```sh
source $ZSH/path/to/ps5/ps5.plugin.zsh
```

Start a new terminal session.

### By [Oh My Zsh](https://ohmyz.sh/)

```sh
git clone https://github.com/Luc-Anne/ps5.git ~/.oh-my-zsh/custom/plugins/ps5
omz plugin enable ps5
```

Start a new terminal session.

## Update

Go where you cloned ps5, then:

```sh
git pull
```

Start a new terminal session.

## Configuration

### Shortcut

There is no way to personalise the shortcut.

Although <kbd>Ctrl</kbd>+<kbd>J</kbd> is already a shell shortcut, I choose it because :
- it is quick to execute.
- it has an alternative shortcut (<kbd>Ctrl</kbd>+<kbd>M</kbd> or <kbd>Enter</kbd>)

### Permanent PS5

Optionally and not recommanded, set `PS5` in `~/.zshrc` to configure a default PS5 for all new sessions.
The default is ``.

### Style PS5

Optionally, set `PS5_STYLE` in `~/.zshrc` to configure the style that the PS5 is shown with, such as `PS5_STYLE=bold`. The default is `underline`.

If you have another plugin styling your prompt (like zsh-syntax-highlighting, see [issue](https://github.com/zsh-users/zsh-syntax-highlighting/commit/810c2dcedebcfef5458c0bbd5e2e01d63adc7059#diff-3fe57e6ce936329987bd8079f30ea1e6d5ddbda169a04e599a20982049d55d9aR130-R134)), set `PS5_STYLE=''`.

## Troubleshooting & Contributing

Feel free to open issue for help or to contribute.

## Licence

[GNU General Public License v3.0](LICENCE)