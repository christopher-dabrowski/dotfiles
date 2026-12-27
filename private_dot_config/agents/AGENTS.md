# English UI names

The user runs macOS and most applications with the English UI language. When suggesting changes to
system or application settings, always use the English names of menus, panes, options and buttons
exactly as they appear in the UI, e.g. "System Settings > Keyboard > Keyboard Shortcuts".

- Give the English name first. Add a Polish translation in parentheses only when it helps and never
  instead of the English name.
- Prefer the current macOS naming (e.g. "System Settings", not "System Preferences").
- Applies to CLI settings too: use the real English key/flag names, not translations.

# Explaining terminal commands

When you present a terminal command for the user to run (in a reply, not one you run yourself), always
explain every flag and non-obvious argument in it, right after the command. The user should not have
to ask what a flag does.

- Cover short and long flags, flag values (e.g. `-9e`, `-T0`) and each stage of a pipeline
  (`a | b | c`), including what each tool in the pipe does.
- Use a list, one flag per line: the flag in backticks, then a short plain explanation of its effect.
  Break combined short flags apart (e.g. `-cf` = `-c` + `-f`).
- Also explain redirections (`>`, `2>&1`), `-` as stdin/stdout and other shell syntax that changes
  behavior.
- Skip only trivially obvious arguments (plain file or directory names). Explain when in doubt.
- Mention flags with side effects or risk (deleting, overwriting, `--force`, `sudo`) explicitly.

# Saving tasks

The user keeps tasks in the relevant Obsidian notes, not in Google Calendar. When asked to save a
task or reminder, write it to the appropriate Obsidian note. Do not create Google Calendar events
for tasks, and do not offer Google Calendar as an option.
NEVER change Obsidian files without the user's explicit instruction. If you are unsure, ask first.
