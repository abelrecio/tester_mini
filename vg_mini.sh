#!/bin/sh
exec valgrind \
    --leak-check=full \
    --show-leak-kinds=all \
    --track-origins=yes \
    --suppressions=/home/lacerda/Escritorio/test_minishell/minishell.supp \
    --log-file=/tmp/vg_%p.txt \
    /home/lacerda/Escritorio/ENTREGA/minishell "$@"
