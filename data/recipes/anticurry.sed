#!/usr/bin/env -S sed -f
s/inputs/TEMP/g
s/outputs/inputs/g
s/TEMP/outputs/g
s/points: -/TEMP/g
s/points: /points: -/g
s/TEMP/points: /g
