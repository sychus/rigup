# The README stills: list (with token cost), search, changes. `vhs docs/demo/screens.tape`
# The GIF it writes is a by-product; only the PNGs are used.
Output docs/demo/screens.gif

Require node
Require claude
Require sd

Set Shell bash
Set FontSize 15
Set Width 1560
Set Height 820
Set Padding 28
Set Theme "Catppuccin Mocha"
Set TypingSpeed 20ms
Set WindowBar Colorful

Hide
Type "source docs/demo/sandbox.sh" Enter
Sleep 2s
Type "rigup add anthropics/claude-code --plugins commit-commands,code-review,pr-review-toolkit >/dev/null && rigup add ~/my-skills >/dev/null && rigup setup" Enter
Wait+Screen@180s /Restart open Claude/
Type "clear && demo_new_skill && rigup update" Enter
Wait+Screen@180s /use the new versions/
Type "clear" Enter
Sleep 1s
Show

Type "rigup list" Enter
Wait+Screen@30s /Plugins you do not use/
Sleep 1s
Screenshot docs/images/list.png
Sleep 1s

Hide
Type "clear" Enter
Sleep 1.5s
Show
Type "rigup search pull request" Enter
Wait+Screen@30s /use: \/commit-commands/
Sleep 1s
Screenshot docs/images/search.png
Sleep 1s

Hide
Type "clear" Enter
Sleep 1.5s
Show
Type "rigup changes" Enter
Wait+Screen@30s /updated  commit-message/
Sleep 1s
Screenshot docs/images/changes.png
Sleep 1s
