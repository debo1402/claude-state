# Snapshot file
# Unset all aliases to avoid conflicts with functions
unalias -a 2>/dev/null || true
shopt -s expand_aliases
# Check for rg availability
if ! (unalias rg 2>/dev/null; command -v rg) >/dev/null 2>&1; then
  function rg {
  if [[ -n $ZSH_VERSION ]]; then
    ARGV0=rg 'C:\Users\debongg\.local\bin\claude.exe' "$@"
  elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "cygwin" ]] || [[ "$OSTYPE" == "win32" ]]; then
    ARGV0=rg 'C:\Users\debongg\.local\bin\claude.exe' "$@"
  elif [[ $BASHPID != $$ ]]; then
    exec -a rg 'C:\Users\debongg\.local\bin\claude.exe' "$@"
  else
    (exec -a rg 'C:\Users\debongg\.local\bin\claude.exe' "$@")
  fi
}
fi
export PATH='/c/Users/debongg/bin:/mingw64/bin:/usr/local/bin:/usr/bin:/bin:/mingw64/bin:/usr/bin:/c/Users/debongg/bin:/c/Program Files/Common Files/Oracle/Java/javapath:/c/Windows/system32:/c/Windows:/c/Windows/System32/Wbem:/c/Windows/System32/WindowsPowerShell/v1.0:/c/Windows/System32/OpenSSH:/c/Program Files (x86)/NVIDIA Corporation/PhysX/Common:/c/Program Files/NVIDIA Corporation/NVIDIA NvDLISR:/c/Program Files/Microsoft VS Code/bin:/cmd:/c/Users/debongg/AppData/Local/Android/Sdk/emulator:/c/Users/debongg/AppData/Local/Android/Sdk/platform-tools:/c/Program Files/PuTTY:/c/Program Files/Go/bin:/c/WINDOWS/system32:/c/WINDOWS:/c/WINDOWS/System32/Wbem:/c/WINDOWS/System32/WindowsPowerShell/v1.0:/c/WINDOWS/System32/OpenSSH:/c/Program Files/mosquitto:/c/Program Files/nodejs:/c/Program Files/PostgreSQL/17/bin:/c/Program Files/MySQL/MySQL Server 8.0/bin:/c/TDM-GCC-64/bin:/c/Users/debongg/.local/bin:/c/Users/debongg/AppData/Local/Programs/Python/Launcher:/c/Program Files/MySQL/MySQL Shell 8.0/bin:/c/Users/debongg/AppData/Local/Microsoft/WindowsApps:/c/Users/debongg/go/bin:/c/Users/debongg/AppData/Roaming/npm:/c/Program Files/JetBrains/IntelliJ IDEA Community Edition 2024.2.0.1/bin:/c/Users/debongg/AppData/Local/Programs/Antigravity/bin:/usr/bin/vendor_perl:/usr/bin/core_perl'
