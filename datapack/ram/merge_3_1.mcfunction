scoreboard players operation #incoming vm %= #c256 vm
scoreboard players operation #oldlane vm = #data vm
scoreboard players operation #oldlane vm /= #c16777216 vm
scoreboard players operation #oldlane vm %= #c256 vm
scoreboard players operation #incoming vm -= #oldlane vm
scoreboard players operation #incoming vm *= #c16777216 vm
scoreboard players operation #data vm += #incoming vm
function mcvm:ram/put with storage mcvm:vm args
