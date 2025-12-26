#!/bin/sh

#set -x
ok="\xE2\x9C\x94"
delim="%|"

tagTblHead=$(grep "@Tag" *.grm | awk -F'\''[.\"]' '{print $4}' | sort -u | tr "\n" " " | sed "s/ / ${delim} /g")
tagTblLine=$(echo ${tagTblHead} | tr -C "[${delim}]" "-" | sed 's/-*$//g')

report="${delim} Name ${delim} ${tagTblHead} \n${delim} ---- ${delim} ${tagTblLine} \n"

# Build iteration lists
uniqueFiles=$(ls -1 *.grm | sort -u)
uniqueTags=$(grep "@Tag" *.grm | awk -F'\''[.\"]' '{print $4}' | sort -u)

# Process each file
while IFS= read -r ruleName
do
  ruleLine="${ruleName}"

  # Process each tag
  while IFS= read -r tagName
  do
    tagFound=$(grep "@Tag" "${ruleName}" | awk -F '"' '{print $2}' | grep "${tagName}")

    # Found?
    if [ "${tagName}" == "${tagFound}" ]; then
      ruleLine="${ruleLine} ${delim} ${ok}"
    else
      ruleLine="${ruleLine} ${delim} "
    fi

  done <<< "$uniqueTags"

  report="${report} \n${delim} ${ruleLine} ${delim}"

done <<< "$uniqueFiles"

report="${header} \n${report}"
while IFS= read -r line; do
  echo "${line}" | column -t -s "%"
done <<< "$report"
