# =====================================================
# Backup file for PATH
# =====================================================
set -gx PATH_TOOLKIT_BACKUP "$HOME/.path_toolkit_backup"

# =====================================================
# Session action history and snapshots
# =====================================================
set -g __ptk_history
set -g __ptk_snapshots

# =====================================================
# path_pretty
# =====================================================
function path_pretty
    set -l path_entries (string split : -- $PATH)
    set_color green
    echo "🌐 PATH entries:"
    set_color normal
    if test (count $path_entries) -eq 0
        echo "  (empty)"
    else
        for i in (seq (count $path_entries))
            if test -z "$path_entries[$i]"
                echo "  $i. (empty entry)"
            else
                echo "  $i. $path_entries[$i]"
            end
        end
    end
    echo ""

    set -l user_entries (string split : -- $fish_user_paths)
    set_color cyan
    echo "🧑‍💻 fish_user_paths entries:"
    set_color normal
    if test (count $user_entries) -eq 0
        echo "  (empty)"
    else
        for i in (seq (count $user_entries))
            if test -z "$user_entries[$i]"
                echo "  $i. (empty entry)"
            else
                echo "  $i. $user_entries[$i]"
            end
        end
    end
    echo ""
    set_color brblack
    echo "💡 Tip: Use '--remove <path>' or '--clean-apply' to modify PATH."
    set_color normal
end

# =====================================================
# path_check_duplicates
# =====================================================
function path_check_duplicates
    if not set -q PATH[1]
        set_color red
        echo "✗ PATH is empty or not set."
        set_color normal
        return 1
    end

    set -l _path_entries (string split : -- $PATH)
    set -l _seen
    set -l _dupes
    set -l _invalid

    for p in $_path_entries
        if test -z "$p"
            continue
        end
        if contains -- $p $_seen
            if not contains -- $p $_dupes
                set _dupes $p $_dupes
            end
        else
            set _seen $p $_seen
        end
        if not test -d $p
            if not contains -- $p $_invalid
                set _invalid $p $_invalid
            end
        end
    end

    if test (count $_dupes) -eq 0; and test (count $_invalid) -eq 0
        set_color green
        echo "✔ PATH looks clean — no duplicates or invalid directories."
        set_color normal
        return 0
    end

    if test (count $_dupes) -gt 0
        set_color yellow
        echo "⚠ Found "(count $_dupes)" duplicate PATH entries:"
        set_color normal
        for i in (seq (count $_dupes))
            echo "  $i. $_dupes[$i]"
        end
        echo
    end

    if test (count $_invalid) -gt 0
        set_color red
        echo "✗ Found "(count $_invalid)" invalid (non-existent) PATH directories:"
        set_color normal
        for i in (seq (count $_invalid))
            echo "  $i. $_invalid[$i]"
        end
        echo
        set_color brblack
        echo "💡 Hint: Remove or fix these paths in your config.fish or environment."
        set_color normal
    end
end

# =====================================================
# path_clean
# =====================================================
function path_clean --argument-names mode
    set -l dry_run 1
    if test "$mode" = --apply
        set dry_run 0
    end

    set -l entries (string split : -- $PATH)
    set -l seen
    set -l clean
    set -l dupes
    set -l invalid

    for p in $entries
        if test -z "$p"
            continue
        end
        if contains -- $p $seen
            set dupes $dupes $p
            continue
        end
        if not test -d $p
            set invalid $invalid $p
            continue
        end
        set seen $seen $p
        set clean $clean $p
    end

    if test (count $dupes) -eq 0; and test (count $invalid) -eq 0
        set_color green
        echo "✔ PATH is already clean — nothing to do."
        set_color normal
        return 0
    end

    if test (count $dupes) -gt 0
        set_color yellow
        echo "⚠ Found "(count $dupes)" duplicate entries:"
        for i in (seq (count $dupes))
            echo "  $i. $dupes[$i]"
        end
        echo
    end

    if test (count $invalid) -gt 0
        set_color red
        echo "✗ Found "(count $invalid)" invalid directories:"
        for i in (seq (count $invalid))
            echo "  $i. $invalid[$i]"
        end
        echo
    end

    set_color cyan
    if test $dry_run -eq 1
        echo "🧪 Dry-run mode — showing what would change:"
        echo "Old PATH:"
        echo "  $PATH"
        echo
        echo "New PATH:"
        echo "  "(string join : $clean)
        echo
        set_color brblack
        echo "💡 Tip: Run '--clean-apply' to apply these changes."
        set_color normal
    else
        # Save snapshot before applying
        set -g __ptk_snapshots $__ptk_snapshots $PATH
        set -gx PATH $clean
        set -g __ptk_history $__ptk_history "clean PATH applied"
        set_color green
        echo "✔ PATH cleaned successfully."
        set_color normal
    end
end

# =====================================================
# path_remove
# =====================================================
function path_remove
    if test (count $argv) -eq 0
        set_color red
        echo "✗ Usage: path_toolkit --remove <path_to_remove> [another_path ...]"
        set_color normal
        return 1
    end

    set -l removed
    set -l not_found

    for target in $argv
        set -l indices (contains -i -- $target $PATH)
        if test (count $indices) -gt 0
            for i in (string reverse $indices)
                set --erase PATH[$i]
            end
            set removed $removed $target
        else
            set not_found $not_found $target
        end
    end

    if test (count $removed) -gt 0
        set -g __ptk_snapshots $__ptk_snapshots $PATH
        set -g __ptk_history $__ptk_history "removed: $removed"
        set_color green
        echo "✔ Removed from PATH:"
        for p in $removed
            echo "  $p"
        end
        echo "Updated PATH:"
        echo "  $PATH"
        set_color normal
    end

    if test (count $not_found) -gt 0
        set_color yellow
        echo "⚠ Not found in PATH:"
        for p in $not_found
            echo "  $p"
        end
        set_color normal
    end
end

# =====================================================
# path_backup
# =====================================================
function path_backup
    if test -f $PATH_TOOLKIT_BACKUP
        set_color yellow
        echo "⚠ Backup already exists at $PATH_TOOLKIT_BACKUP — overwriting..."
        set_color normal
    end
    echo $PATH >$PATH_TOOLKIT_BACKUP
    set_color green
    echo "✔ PATH backed up to $PATH_TOOLKIT_BACKUP"
    set_color normal
end

# =====================================================
# path_restore
# =====================================================
function path_restore
    if test -f $PATH_TOOLKIT_BACKUP
        set -g __ptk_snapshots $__ptk_snapshots $PATH
        set -gx PATH (cat $PATH_TOOLKIT_BACKUP)
        set -g __ptk_history $__ptk_history "restore PATH from backup"
        set_color green
        echo "✔ PATH restored from backup"
        set_color normal
    else
        set_color red
        echo "✗ No backup found at $PATH_TOOLKIT_BACKUP"
        set_color normal
    end
end

# =====================================================
# path_undo
# =====================================================
function path_undo
    if test -n "$__ptk_history"
        if test (count $__ptk_snapshots) -ne (count $__ptk_history)
            set_color yellow
            echo "⚠ Snapshot/history count mismatch!"
            set_color normal
        end

        set_color brblack
        echo "Undo actions:"
        for i in (seq (count $__ptk_history))
            echo "  $i) "$__ptk_history[$i]
        end
        set_color normal
        echo ""
        read -l choice -P "Enter the number of the action to undo (or empty to cancel): "

        if test -z "$choice"
            echo "Cancelled undo."
            return 0
        end

        if not contains $choice (seq (count $__ptk_history))
            set_color red
            echo "✗ Invalid choice."
            set_color normal
            return 1
        end

        if not set -q __ptk_snapshots[$choice]
            set_color red
            echo "✗ Snapshot missing for this action."
            set_color normal
            return 1
        end

        # Restore PATH to snapshot before selected action
        set -gx PATH $__ptk_snapshots[$choice]
        # Remove this action and all subsequent snapshots/history
        set -g __ptk_snapshots (string sub -s 1 -l (math $choice - 1) $__ptk_snapshots)
        set -g __ptk_history (string sub -s 1 -l (math $choice - 1) $__ptk_history)

        set_color green
        echo "✔ Action undone. PATH restored to previous state."
        set_color normal
    else
        set_color yellow
        echo "⚠ No action to undo."
        set_color normal
    end
end

# =====================================================
# path_toolkit: unified flags + interactive menu
# =====================================================
function path_toolkit --description "Smart PATH management toolkit for Fish Shell"
    if test (count $argv) -gt 0
        # Flags mode
        while test (count $argv) -gt 0
            set flag $argv[1]
            set argv $argv[2..-1]

            switch $flag
                case -v --version
                    echo "path_toolkit, version 0.1.0"
                    return
                case --pretty
                    path_pretty
                case --check-duplicates
                    path_check_duplicates
                case --clean
                    path_clean
                case --clean-apply
                    path_clean --apply
                case --remove
                    if test (count $argv) -eq 0
                        set_color red
                        echo "✗ Usage: path_toolkit --remove <path_to_remove> [another_path ...]"
                        set_color normal
                        return 1
                    end
                    path_remove $argv
                    set argv ""
                case --backup
                    path_backup
                case --restore
                    path_restore
                case --undo
                    path_undo
                case --help
                    echo "PATH Toolkit - Smart PATH management for Fish Shell"
                    echo
                    echo "Usage: path_toolkit [flag]"
                    echo ""
                    echo "Flags:"
                    echo "  --pretty              → Print PATH nicely"
                    echo "  --check-duplicates    → Check duplicate/invalid PATH entries"
                    echo "  --clean               → Dry-run clean"
                    echo "  --clean-apply         → Apply clean"
                    echo "  --remove <path>       → Remove PATH entry"
                    echo "  --backup              → Backup current PATH"
                    echo "  --restore             → Restore PATH from backup"
                    echo "  --undo                → Undo modifications"
                    echo "  --help                → Show this help"
                    echo "  --version             → Print version information"
                    return 0
                case '*'
                    set_color red
                    echo "✗ Unknown flag: $flag"
                    set_color normal
                    return 1
            end
        end
    else
        # Interactive menu mode
        while true
            clear
            set_color blue
            echo "==============================="
            echo "   PATH Toolkit Interactive.   "
            echo "==============================="
            set_color normal

            # Display last actions
            if test -n "$__ptk_history"
                set_color brblack
                echo "Last actions:"
                for i in (seq (count $__ptk_history))
                    echo "  $i) "$__ptk_history[$i]
                end
                echo ""
                set_color normal
            end

            echo "1) Print PATH nicely"
            echo "2) Check duplicate/invalid PATH entries"
            echo "3) Dry-run clean"
            echo "4) Apply clean"
            echo "5) Remove PATH entry"
            echo "6) Backup current PATH"
            echo "7) Restore PATH from backup"
            echo "8) Undo modifications"
            echo "9) Exit"
            echo ""
            set_color brblack
            echo "Enter a number (1-9):"
            set_color normal

            read -l choice

            switch $choice
                case 1
                    path_pretty
                case 2
                    path_check_duplicates
                case 3
                    path_clean
                case 4
                    path_clean --apply
                case 5
                    echo "Enter path(s) to remove, separated by spaces:"
                    read -l paths
                    path_remove $paths
                case 6
                    path_backup
                case 7
                    path_restore
                case 8
                    path_undo
                case 9
                    echo "Exiting PATH Toolkit..."
                    return 0
                case '*'
                    set_color red
                    echo "✗ Invalid option: $choice"
                    set_color normal
            end

            # Pause before returning to menu
            echo ""
            read -l dummy -P "Press Enter to continue… "
        end
    end
end
