_spinner-braille:
    #!/usr/bin/env bash
    chars="⠋⠙⠹⠸⠼⠴⠦⠧⠇⠏"
    while true; do
        for (( i=0; i<${#chars}; i++ )); do
            echo -ne "${chars:$i:1}\b"
            sleep 0.08
        done
    done


[positional-arguments]
commit *args:
    #!/usr/bin/env bash
    tmpfile=$(mktemp)
    echo -n "Generating commit message... "
    tput civis  # Hide cursor
    just _spinner-braille 2>/dev/null &
    spinner_pid=$!
    claude -p "/commit $@" > "$tmpfile" &
    pid=$!
    wait $pid
    kill $spinner_pid 2>/dev/null
    tput cnorm  # Show cursor
    echo "✓"
    git commit -e -m "$(cat "$tmpfile")"
    rm "$tmpfile"

[positional-arguments]
pr *args:
    #!/usr/bin/env bash
    tmpfile=$(mktemp --suffix=.md)
    bodyfile=$(mktemp --suffix=.md)
    echo -n "Generating PR description... "
    tput civis  # Hide cursor
    just _spinner-braille 2>/dev/null &
    spinner_pid=$!
    claude -p "/pr $@" > "$tmpfile" &
    pid=$!
    wait $pid
    kill $spinner_pid 2>/dev/null
    tput cnorm  # Show cursor
    echo "✓"
    ${EDITOR:-vim} "$tmpfile"
    if [ -s "$tmpfile" ]; then
        title=$(head -n 1 "$tmpfile")
        tail -n +3 "$tmpfile" > "$bodyfile"
        gh pr create --title "$title" --body-file "$bodyfile"
    else
        echo "PR creation aborted (empty message)"
    fi
    rm "$tmpfile" "$bodyfile"

[positional-arguments]
simple-pr *args:
    #!/usr/bin/env bash
    tmpfile=$(mktemp --suffix=.md)
    bodyfile=$(mktemp --suffix=.md)
    echo -n "Generating simple PR description... "
    tput civis  # Hide cursor
    just _spinner-braille 2>/dev/null &
    spinner_pid=$!
    claude -p "/simple-pr $@" > "$tmpfile" &
    pid=$!
    wait $pid
    kill $spinner_pid 2>/dev/null
    tput cnorm  # Show cursor
    echo "✓"
    ${EDITOR:-vim} "$tmpfile"
    if [ -s "$tmpfile" ]; then
        title=$(head -n 1 "$tmpfile")
        tail -n +3 "$tmpfile" > "$bodyfile"
        gh pr create --title "$title" --body-file "$bodyfile"
    else
        echo "PR creation aborted (empty message)"
    fi
    rm "$tmpfile" "$bodyfile"
