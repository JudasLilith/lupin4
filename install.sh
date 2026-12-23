#!/bin/bash

directory="$HOME/.local/share/FreeCAD/v26-3/Mod/"

printf "Are you using a apt package manager? The add folder is going to be in a different place than if it was in an Arch based system. (lowercase y/n): "
read answer

if [[ "$answer" = "y" ]]; then

  echo "alrighty, I'll check if the place exists!"
  if [[ -d "$directory" ]]; then
    echo "the place exists"
  fi

else
  echo "alr, I reckon you're using an arch based system."

fi

git clone "https://github.com/JudasLilith/lupin4.git"

cd "./lupin4"

cp -r "$(pwd)/freecad/lupin4" "$directory/lupin4"
echo "yeah, the plugin is installed now, just made a git clone to that directory"
