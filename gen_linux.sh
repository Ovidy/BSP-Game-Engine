#!/bin/bash

PS3='Select Generation: '
options=("Make" "Ninja" "Quit")
select opt in "${options[@]}"
do
    case $opt in
        "Make")
            ./build/premake5 gmake
            break
            ;;
        "Ninja")
            ./build/premake5 ninja
            break
            ;;
        "Quit")
            exit
            ;;
        *) echo "invalid option $REPLY";;
    esac
done

PS3='Generate Compile Commands? '
options=("Yes" "Yes, in build/" "Quit")
select opt in "${options[@]}"
do
    case $opt in
        "Yes")
            ./build/premake5 ecc
            break
            ;;
        "Yes, in build/")
            ./build/premake5 ecc
            mv compile_commands.json build/
            break
            ;;
        "Quit")
            break
            ;;
        *) echo "invalid option $REPLY";;
    esac
done
