#!/bin/bash

sudo ufw status | grep "Status"

echo -e ":: Verificación de UFW activo..."

echo ":: Instalaciones"

yes s | sudo pacman -S tree speedtest-cli kitty yazi jdk-openjdk lazygit lazydocker starship fastfetch tldr lsd

echo -e ":: Comienzo de script de configuración para Omarchy"

cp .bashrc /home/nahue/

cd /home/nahue/

source .bashrc

echo -e ":: Bashrc instalado"

echo -e "Agreagado de fuente cursiva"

cp ~/config-omarchy/Hack iCursive S12 Italic.ttf ~/.local/share/fonts/

echo "windowrule = size 1200 600, match:class (kitty)" >>/home/nahue/.local/share/omarchy/default/hypr/apps/terminals.conf

echo ":: Agregado de opciones de tamaño de ventana para terminales"

echo ":: Copiado de starship a .config"

cd ~/config-omarchy/ && cp starship.toml ~/.config/

echo ":: Bindings para hyprland copiadas"

cat bindings >~/.config/hypr/bindings.conf

echo ":: Copiado de config de fastfetch"

cd ~/config-omarchy/ && cat fastfetch >~/.config/fastfetch/config.jsonc

echo ":: Repo de tmux"

cd /home/nahue && git clone git@github.com:NahueDintal/tmux.git && mv tmux/ .tmux/

echo ":: Repo Syntax Helper"

git clone git@github.com:NahueDintal/.syntaxHelp.git

echo ":: Repo de Tasker"

git clone git@github.com:NahueDintal/tasker.git

echo "Repo Java commander"

git clone git@github.com:NahueDintal/.jc-cli.git

echo "Repo de kitty"

git clone git@github.com:NahueDintal/kitty.git

echo "Repo de Work"

git clone git@github.com:NahueDintal/Work.git

echo "::Repo nvim"

git clone git@github.com:NahueDintal/nvim.git

echo ":: Agreagado de script para sy, jc, tk"

cd ~/.local/ && mkdir bin/ && cd bin/

echo '#!/bin/bash\n~/.syntaxHelp/bin/shelp "$@"' >~/.local/bin/sy
chmod +x ~/.local/bin/sy

echo '#!/bin/bash\njava -jar ~/.jc-cli/jc.jar "$@"' >~/.local/bin/jc
chmod +x ~/.local/bin/jc

echo '#!/bin/bash\njava -jar ~/.tk/tk.jar "$@"' >~/.local/bin/tk
chmod +x ~/.local/bin/tk
