if test -x /Applications/Tailscale.app/Contents/MacOS/Tailscale && ! test -x /opt/homebrew/bin/tailscale
  function tailscale --wraps=/Applications/Tailscale.app/Contents/MacOS/Tailscale --description 'alias tailscale /Applications/Tailscale.app/Contents/MacOS/Tailscale'
    /Applications/Tailscale.app/Contents/MacOS/Tailscale $argv
  end
end
