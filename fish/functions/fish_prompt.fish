# Fish git prompt
set __fish_git_prompt_showdirtystate 'yes'
set __fish_git_prompt_showstashstate 'yes'
set __fish_git_prompt_showuntrackedfiles 'yes'
set __fish_git_prompt_showupstream 'yes'
set __fish_git_prompt_color_branch yellow
set __fish_git_prompt_color_upstream_ahead green
set __fish_git_prompt_color_upstream_behind red

# Status Chars
set __fish_git_prompt_char_dirtystate '✎'
set __fish_git_prompt_char_stagedstate '✔'
set __fish_git_prompt_char_untrackedfiles '+'
set __fish_git_prompt_char_stashstate '⚑'
set __fish_git_prompt_char_upstream_ahead '>'
set __fish_git_prompt_char_upstream_behind '<'

function fish_prompt
  set last_status $status
  # macOS: SIP blocks tmux from reading process cwd directly, so emit OSC 7 so tmux can track pane_current_path
  printf '\e]7;file://%s%s\a' (hostname) (pwd | string escape --style url)

  set -l nix_shell_info (
    if test -n "$IN_NIX_SHELL"
      echo -n "<nix-shell> "
    end
  )
  echo -n -s "$nix_shell_info"

  set_color $fish_color_cwd
  printf '%s' (prompt_pwd)
  set_color normal

  printf '%s ' (__fish_git_prompt)

  set -l jobcount (jobs | wc -l)
  if test "$jobcount" -ne 0
    printf '[%d] ' $jobcount
  end

  set_color normal
end

