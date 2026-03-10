# ── Ejecución de comandos ────────────────────────────────────────────────────

# Ruta absoluta
→ /bin/echo foo bar⏎
↵ foo bar

# Ruta relativa
→ ./helpers/echo-rot13 foo⏎
↵ sbb

# Desde PATH
→ echo-exit ./helpers/successful-exit-status⏎
↵ 0

# cd cambia directorio
→ /bin/pwd⏎
≠ /tmp\n
→ cd /tmp⏎
→ cd ..⏎
→ /bin/pwd⏎
↵ /\n

# ── Builtins ─────────────────────────────────────────────────────────────────

# echo básico
→ echo foo bar⏎
↵ foo bar

# echo -n
→ echo -n foo⏎
← foo

# pwd
→ cd /tmp⏎
→ pwd⏎
↵ /tmp

# cd sin argumentos va a $HOME
→ cd /tmp⏎
→ cd⏎
→ pwd⏎
≠ /tmp

# export VAR=valor
→ export TESTVAR=42madrid⏎
→ env | grep TESTVAR⏎
↵ TESTVAR=42madrid

# export sin argumentos lista variables
→ export LISTTEST=yes⏎
→ export | grep LISTTEST⏎
← LISTTEST

# unset
→ export DELVAR=borrame⏎
→ unset DELVAR⏎
→ echo $DELVAR⏎
≠ borrame

# env
→ export ENVTEST=hola⏎
→ env | grep ENVTEST⏎
↵ ENVTEST=hola

# ── Pipes ────────────────────────────────────────────────────────────────────

# pipe simple
→ echo foo | grep -c foo⏎
↵ 1

# pipe múltiple
→ echo foo | tr a-z A-Z | cat⏎
↵ FOO

# cerrar fds del pipe (bug clásico: si no cierras, cat se queda colgado)
→ cat </etc/passwd | cat | cat | cat >/dev/null | echo-rot13 foo⏎
↵ sbb

# ── Redirecciones ────────────────────────────────────────────────────────────

# > salida
→ echo zim > foo && cat foo | tr n-za-m a-z⏎
↵ mvz

# > trunca
→ echo a > foo⏎
→ echo b > foo⏎
→ cat foo⏎
↵ b

# >> append
→ echo -n a > foo⏎
→ echo b >> foo⏎
→ cat foo⏎
↵ ab

# < entrada
→ echo quux > foo && cat < foo⏎
↵ quux

# < con fichero inexistente no crashea
→ cat < /non-existent-file || echo-rot13 foo⏎
↵ sbb

# ── Heredoc ──────────────────────────────────────────────────────────────────

# heredoc básico con expansión de variable
→ cat <<reindeer⏎$KNOWN_VARIABLE foo⏎reindeer⏎
← reindeer flotilla foo

# ── Variables de entorno ─────────────────────────────────────────────────────

# variable heredada del entorno padre
→ echo $KNOWN_VARIABLE⏎
↵ reindeer flotilla

# $? tras éxito
→ true⏎
→ echo $?⏎
↵ 0

# $? tras fallo
→ false⏎
→ echo $?⏎
↵ 1

# ── Comillas ─────────────────────────────────────────────────────────────────

# comillas dobles expanden $VAR
→ echo "$KNOWN_VARIABLE"⏎
↵ reindeer flotilla

# comillas dobles preservan espacios (un único argumento)
→ echo-argc "$KNOWN_VARIABLE"⏎
↵ 1

# sin comillas, $VAR con espacios se divide en palabras
→ echo-argc $KNOWN_VARIABLE⏎
↵ 2

# comillas simples no expanden $VAR
→ echo '$KNOWN_VARIABLE'⏎
↵ $KNOWN_VARIABLE

# ── Señales ──────────────────────────────────────────────────────────────────

# proceso hijo recibe SIGINT (Ctrl+C)
→ echo-signal INT⏎
↵ ready
→ ^C
⌛
← INT

# Ctrl+\ no hace nada en modo interactivo
→ echo prueba⏎
↵ prueba
→ ^\
→ echo despues⏎
↵ despues

# ── BONUS: && y || ───────────────────────────────────────────────────────────

→ true && echo-rot13 foo⏎
↵ sbb
→ false && echo-rot13 foo⏎
≠ sbb
→ false || echo-rot13 foo⏎
↵ sbb
→ true || false || echo-rot13 foo⏎
≠ sbb
→ false || true && echo-rot13 foo⏎
↵ sbb

# paréntesis para prioridad
→ pwd⏎
≠ /tmp\n
→ (cd /tmp; pwd)⏎
↵ /tmp\n
→ pwd⏎
≠ /tmp\n
→ (exit 1) && echo-rot13 foo⏎
≠ sbb\n

# ── BONUS: wildcards * ───────────────────────────────────────────────────────

→ touch foo fob bar barf⏎
→ echo bar*⏎
↵ bar barf
→ echo *b*⏎
↵ bar barf fob
→ echo "f*"⏎
↵ f*
