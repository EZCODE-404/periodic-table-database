#!/bin/bash

if [ $# -eq 0 ]; then
  echo "Please provide an element as an argument."
  exit 0
fi

result=$(psql -XAt -U freecodecamp -d periodic_table -v search="$1" -v ON_ERROR_STOP=1 <<'SQL'
SELECT atomic_number, symbol, name, type, atomic_mass,
       melting_point_celsius, boiling_point_celsius
FROM elements
JOIN properties USING (atomic_number)
JOIN types USING (type_id)
WHERE atomic_number::text = :'search'
   OR symbol = :'search'
   OR name = :'search';
SQL
) || exit 1

if [ -z "$result" ]; then
  echo "I could not find that element in the database."
  exit 0
fi
