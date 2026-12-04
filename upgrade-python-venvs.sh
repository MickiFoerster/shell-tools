#!/bin/bash  -x

for i in $HOME/programs/python-venv-*; do
    source $i/bin/activate
    python3 -m pip install pip
    python3 -m pip install --upgrade pip

    t=$(echo $i | sed "s#$HOME/programs/python-venv-\(.*\)#\1#")
    python3 -m pip install --upgrade $t
done
