if not status is-interactive
    exit
end

if not type -q fisher
    echo "Installing Fisher..."
    curl -sL https://git.io/fisher | source && fisher update
end

set -U __done_notification_urgency_level low
set -U __done_min_cmd_duration 10000

# Run fastfetch on shell startup with random logo (only in interactive shells)
if status is-interactive; and type -q fastfetch
    set logo_dir "$HOME/.config/fastfetch/images"
    
    # Check if images directory exists and has images
    if test -d $logo_dir
        # Find random image (Fish-compatible)
        set random_logo (find $logo_dir -type f \( -name "*.png" -o -name "*.jpg" -o -name "*.jpeg" \) 2>/dev/null | shuf -n 1)
        
        if test -n "$random_logo"
            fastfetch --logo "$random_logo" --logo-type kitty
        else
            fastfetch
        end
    else
        fastfetch
    end
end
