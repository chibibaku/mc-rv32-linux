scoreboard players operation #incoming vm %= #c65536 vm
scoreboard players operation #oldlane vm = #data vm
scoreboard players operation #oldlane vm /= #c65536 vm
scoreboard players operation #oldlane vm %= #c65536 vm
scoreboard players operation #incoming vm -= #oldlane vm
scoreboard players operation #incoming vm *= #c65536 vm
scoreboard players operation #data vm += #incoming vm
function mcvm:ram/put with storage mcvm:vm args
