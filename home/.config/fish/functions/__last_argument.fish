function __last_argument
    echo "$history[1]" | read --list --local --tokenize result
    echo $result[-1]
end
