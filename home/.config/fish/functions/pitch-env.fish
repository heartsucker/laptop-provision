# helper for pitch

function pitch-env
    if command -q direnv
        eval (direnv hook fish)
    end

    if test -d ~/.asdf/shims
        set -gx PATH ~/.asdf/shims $PATH
    end

    if command -q asdf
        asdf completion fish | source

        if asdf which assume &> /dev/null
            abbr --add --position command assume -- 'asdf which assume | source'
        end
    end
end
