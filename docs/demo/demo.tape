# The README hero: add two sources, set the machine up, check it. `vhs docs/demo/demo.tape`
Output docs/images/demo.gif

Require node
Require claude
Require sd

Set Shell bash
Set FontSize 16
Set Width 1300
Set Height 760
Set Padding 28
Set Theme "Catppuccin Mocha"
Set TypingSpeed 35ms
Set WindowBar Colorful
Set PlaybackSpeed 1.5

Hide
Type "source docs/demo/sandbox.sh" Enter
Sleep 2s
Show

Type "rigup add anthropics/claude-code --plugins commit-commands,code-review,pr-review-toolkit"
Sleep 400ms Enter
Sleep 2s
Type "rigup add ~/my-skills" Sleep 400ms Enter
Sleep 2s
Type "rigup setup" Sleep 400ms Enter
Wait+Screen@180s /Restart open Claude/
Sleep 4s

Type "clear" Enter
Type "rigup doctor" Sleep 400ms Enter
Wait+Screen@60s /all good/
Sleep 6s
