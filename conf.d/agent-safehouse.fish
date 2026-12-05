if test -x /opt/homebrew/bin/safehouse
  set -gx SAFEHOUSE_APPEND_PROFILE "$HOME/.config/agent-safehouse/local-overrides.sb"
  set -gx PI_CLIPBOARD_OSC52 1

  function safe
    safehouse --append-profile="$SAFEHOUSE_APPEND_PROFILE" $argv
  end
  function safeenv
    safe --env $argv
  end
  function safekeys
    safe --env-pass=OPENAI_API_KEY,ANTHROPIC_API_KEY,GEMINI_API_KEY $argv
  end

  function pi
    safe --env-pass=PI_CLIPBOARD_OSC52 pi $argv
  end
end
