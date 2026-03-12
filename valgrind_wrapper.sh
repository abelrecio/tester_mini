#!/bin/sh
exec valgrind --leak-check=full --show-leak-kinds=all --track-origins=yes \
    --log-file=/tmp/valgrind_out.txt \
    --vgdb=no \
    ../ENTREGA/minishell "$@"
