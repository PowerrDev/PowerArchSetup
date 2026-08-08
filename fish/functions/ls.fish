function ls --wraps='eza -ll --icons' --wraps='eza --icons=auto' --wraps='eza --grid --icons=auto' --description 'alias ls eza --grid --icons=auto'
    eza --grid --icons=auto $argv
end
