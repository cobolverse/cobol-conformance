       >>SOURCE FORMAT IS FREE
identification division.
program-id. s02-probe.
data division.
working-storage section.
01 a pic 9(3) value 42.
procedure division.
display "free format, starting in column 1, and running well past column 72: " a.
stop run.
