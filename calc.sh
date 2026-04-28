#!/bin/bash
if [ $# -lt 3 ]; then
    echo "Usage: $0 <num1> <num2> <operator>" >&2
    exit 1
fi

num1=$1
num2=$2

# * がグロブ展開された場合を検出して掛け算と見なす
if [ $# -gt 3 ]; then
    op='*'
else
    case "$3" in
        +|-|\*|/|x|X) op="$3" ;;
        *) op='*' ;;
    esac
fi

case "$op" in
    +) echo $(( num1 + num2 )) ;;
    -) echo $(( num1 - num2 )) ;;
    \*|x|X) echo $(( num1 * num2 )) ;;
    /) echo $(( num1 / num2 )) ;;
    *)
        echo "Unsupported operator: $op" >&2
        exit 1
        ;;
esac
