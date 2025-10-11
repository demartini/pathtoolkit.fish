# Alias for quick access
abbr -a ptk path_toolkit

# On installation
function _pathtoolkit_install --on-event pathtoolkit_install
    echo "🧰 Installing pathtoolkit..."

    # Set alias again in case conf.d was skipped
    abbr -a ptk path_toolkit

    echo "✅ pathtoolkit ready to use!"
end

# On update
function _pathtoolkit_update --on-event pathtoolkit_update
    echo "🔄 pathtoolkit was updated."
end

# On uninstall
function _pathtoolkit_uninstall --on-event pathtoolkit_uninstall
    echo "🧹 Uninstalling pathtoolkit..."

    # Remove alias
    abbr -e ptk

    # Remove all internal functions prefixed with _ptk
    for func in (functions -n | string match -r '^_ptk')
        functions -e $func
    end

    echo "✅ Cleanup complete."
end
