#!/bin/bash

version=$(grep 'set(RELEASE "v' CMakeLists.txt | sed -E 's/^set\(RELEASE "v(.*)"\)$/\1/')
date=$(grep 'set(RELEASE_DATE "' CMakeLists.txt | sed -E 's/^set\(RELEASE_DATE "(.*)"\)$/\1/' | sed 's/-/\\\\-/g')
sed -e "s/VERSION/$version/g" -e "s/DATE/$date/g" manual.1
