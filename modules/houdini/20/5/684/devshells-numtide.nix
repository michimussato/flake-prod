# an example for github:numtide/devshell shells (see flake.nix also)

# https://dev.to/arnu515/easy-development-environments-with-nix-and-nix-flakes-21mb

{ inputs, self, ... }:

{
  imports = [ inputs.devshell.flakeModule ];

  perSystem =
    { pkgs, lib, ... }:

    let
      # Base Deps
      # For all Houdinis?
      pkgs-base = with pkgs; [
        alsa-lib
        libX11
        libXrender
        libXfixes
        libXi
        libxkbcommon
        libSM
        libICE
        libGL
      ];

      # Houdini 20.5.684
      version = "20.5.684";
      version-dashed = builtins.replaceStrings ["."] ["-"] version;
      houdini-setup-base = "/data/share/tools/houdini-${version}-linux_x86_64_gcc11.2";
      path = "${houdini-setup-base}/bin";
      # # Deps
      pkgs-deps-houdini = with pkgs; [
        bash
        ncurses5
        xmessage
        curl

        libxmu
        libxext
        libxcursor
        libxcomposite
        libxdamage
        libGLU

        fontconfig
        libpng
        dbus
        nss
        nspr
        expat
        pciutils
        libudev0-shim
        tbb
        xwayland
        qt5.qtwayland
        nettools  # needed by licensing tools
        bintools  # needed for ld and other tools, so ctypes can find/load sos from python
        ocl-icd  # needed for opencl
        numactl  # needed by hfs ocl backend

        libxscrnsaver
        libxrandr
        libxcb-util
        libxtst

        libdrm
        libxshmfence
        libxkbfile

        libxcb
        libxcb-image
        libxcb-render-util
        libxcb-cursor
        libxcb-keysyms
        libxcb-wm

        zlib
        zstd
      ] ++ pkgs-base;
      pkgs-deps-houdini-xvfb = with pkgs; [
        mesa
        xvfb-run
      ] ++ pkgs-deps-houdini;

      profile = ''
        export PATH=${path}:''${PATH}

        # don't remember what this was for:
        # (does not seem to have an effect on the env anyway)
        # an alternative could be to use lib.makeLibraryPath
        # - https://noogle.dev/f/lib/makeLibraryPath/
        export LD_LIBRARY_PATH=${pkgs.lib.makeLibraryPath [
          pkgs.wayland
        ]}:''${LD_LIBRARY_PATH}

        # export QT_QPA_PLATFORM=xcb
        # export AYON_BLENDER_USE_SYSTEM_PATH=1

        # No effect; still uses xterm:
        # export TERM=linux

        export DEFAULT_ARGS="${builtins.toString houdini-default-args}"

        export SESI_LMHOST="http://miniboss.meemoo.lan:1715"
      '';

      fhs-houdini = pkgs.buildFHSEnv {
        name = "houdini-${version-dashed}-package";
        inherit profile;

        runScript = pkgs.lib.getExe runScript-houdini;

        # it seems like nix is `exec`ing:
        # runScript = "(${pkgs.lib.getExe runScript-4-4-3})";
        # Results in:
        # /nix/store/22hh7ylmf62r31vzas0ir8da9kprcll8-fhs-blender-4-4-3-init: line 3: syntax error near unexpected token `/nix/store/r8mmqvnjj3ln69slmz1p2c6azkclwr41-blender-4-4-3-bin/bin/blender-4-4-3-bin'
        # /nix/store/22hh7ylmf62r31vzas0ir8da9kprcll8-fhs-blender-4-4-3-init: line 3: `exec (/nix/store/r8mmqvnjj3ln69slmz1p2c6azkclwr41-blender-4-4-3-bin/bin/blender-4-4-3-bin) "$@"'
        # nix run /home/michael/git/repos/my-test-flake-01#blender-4-4-3

        # tarkgetPkgs expects a function
        targetPkgs = pkgs: (pkgs-deps-houdini);

        # houdini spawns hserver (and other license tools) that is supposed to live beyond the lifespan of houdini process
        dieWithParent = false;

        # houdini needs to communicate with hserver process that it seem to be checking to be present in running processes
        unsharePid = false;
      };

      fhs-houdini-xvfb = pkgs.buildFHSEnv {
        name = "houdini-${version-dashed}-xvfb-package";
        inherit profile;
        runScript = pkgs.lib.getExe runScript-houdini-xvfb;
        targetPkgs = pkgs: (pkgs-deps-houdini-xvfb);
      };

      fhs-houdini-husk = pkgs.buildFHSEnv {
        name = "houdini-husk-${version-dashed}-package";
        inherit profile;

        runScript = pkgs.lib.getExe runScript-houdini-husk;

        # it seems like nix is `exec`ing:
        # runScript = "(${pkgs.lib.getExe runScript-4-4-3})";
        # Results in:
        # /nix/store/22hh7ylmf62r31vzas0ir8da9kprcll8-fhs-blender-4-4-3-init: line 3: syntax error near unexpected token `/nix/store/r8mmqvnjj3ln69slmz1p2c6azkclwr41-blender-4-4-3-bin/bin/blender-4-4-3-bin'
        # /nix/store/22hh7ylmf62r31vzas0ir8da9kprcll8-fhs-blender-4-4-3-init: line 3: `exec (/nix/store/r8mmqvnjj3ln69slmz1p2c6azkclwr41-blender-4-4-3-bin/bin/blender-4-4-3-bin) "$@"'
        # nix run /home/michael/git/repos/my-test-flake-01#blender-4-4-3

        # tarkgetPkgs expects a function
        targetPkgs = pkgs: (pkgs-deps-houdini);

        # houdini spawns hserver (and other license tools) that is supposed to live beyond the lifespan of houdini process
        dieWithParent = false;

        # houdini needs to communicate with hserver process that it seem to be checking to be present in running processes
        unsharePid = false;
      };

      fhs-houdini-husk-xvfb = pkgs.buildFHSEnv {
        name = "houdini-husk-${version-dashed}-xvfb-package";
        inherit profile;
        runScript = pkgs.lib.getExe runScript-houdini-husk-xvfb;
        targetPkgs = pkgs: (pkgs-deps-houdini-xvfb);
      };

      pkgs-dev-houdini = (with pkgs; [
        # fhs shell
        (pkgs.buildFHSEnv {
          name = "fhs";
          runScript = "bash";
          targetPkgs = pkgs: (pkgs-deps-houdini);
        })
      ]);

      pkgs-dev-houdini-xvfb = (with pkgs; [
        # fhs shell
        (pkgs.buildFHSEnv {
          name = "fhs-xvfb";
          runScript = "bash";
          targetPkgs = pkgs: (pkgs-deps-houdini-xvfb);
        })
      ]);

      # # This is the launch script for Blender 4.4.3
      # maybe we could use `/run/current-system/sw/bin/xdg-terminal "command"`
      runScript-houdini = pkgs.writeScriptBin "houdini-${version-dashed}-bin" ''
        echo "Process ID:" ''${$}

        EXECUTABLE="houdini-bin"

        # Testing if we can find the required executable
        ${pkgs.lib.getExe (pkgs.which)} ''${EXECUTABLE} 2> /dev/null
        RESULT=''${?}
        case ''${RESULT} in
          0)
            echo "Launching..."
            ;;
          *)
            echo "Error: Can't continue. Is /data mounted?"
            echo "Return code: ''${RESULT}"
            exit ''${RESULT}
            ;;
        esac

        printenv | grep '^AYON_'

        echo "PYTHONPATH = ''${PYTHONPATH}"

        # maybe wrap this in a script that can be used by all DCCs of this family
        echo "Running ${pkgs.lib.getBin (pkgs.glibc)}/bin/ldd $(${pkgs.lib.getExe (pkgs.which)} ''${EXECUTABLE})..." \
          && ${pkgs.lib.getBin (pkgs.glibc)}/bin/ldd $(${pkgs.lib.getExe (pkgs.which)} ''${EXECUTABLE}) | sort --ignore-leading-blanks --ignore-case | grep -E --color "\b(not found)\b|$" \
          && echo "Launching $(${pkgs.lib.getExe (pkgs.which)} ''${EXECUTABLE})" \
          && echo "- with default args \"${builtins.toString houdini-default-args}\"" \
          && echo "- with extra args \"''${@}\"" \
          && echo "..." \
          && $(${pkgs.lib.getExe (pkgs.which)} ''${EXECUTABLE}) ${builtins.toString houdini-default-args} "''${@}"
          # && exec $(${pkgs.lib.getExe (pkgs.which)} ''${EXECUTABLE}) ${builtins.toString houdini-default-args} "''${@}"
      '';

      # # This is the xvfb wrapper script to launch headless OpenGL apps
      runScript-houdini-xvfb = pkgs.writeScriptBin "houdini-${version-dashed}-xvfb-bin" ''
        echo "Launching Houdini ${version} with xvfb..."

        echo "pwd = $(pwd)"

        # UMASK_WORKERS=0000
        # echo "Current umask: $(umask)"
        # echo "Setting umask for job to ''${UMASK_WORKERS}"
        # umask ''${UMASK_WORKERS}
        # echo "New umask: $(umask) ($(umask -S))"

        stat /run/opengl-{driver,driver-32} > /dev/null \
            || echo "/run/opengl-driver not found." # does that mean return code 0?

        if [ ''${?} -gt 0 ]; then
          # echo "/run/opengl-driver not found."
          echo "Install mesa/mesa-utils or mount"
          echo "- /run/opengl-driver"
          echo "- /run/opengl-driver-32"
          echo "Exitting..."
          read -n 1 -r -s -p $'Press any key to continue...\n'
          exit 1
        else
          echo "/run/opengl-driver successfully found. Ready to go..."
        fi

        # While we have permission issues when publishing
        # with Ayon, this is an easy hack to make sure
        # the output has 777. Umask does not behave
        # equally across blender/houdini/nuke, so
        # this is a somewhat universal fix for the
        # time being. It won't work when exec-ing though.
        echo "Setting traps..."
        echo "RENDER_ROOT = ''${RENDER_ROOT}"
        trap 'chmod -R 777 ''${RENDER_ROOT}' 0
        trap 'chmod -R 777 ''${RENDER_ROOT}' 1

        # ${pkgs.lib.getExe (pkgs.xvfb-run)} ${pkgs.mesa-demos}/bin/glxgears ''${@}
        ${pkgs.lib.getExe (pkgs.xvfb-run)} --auto-display ${pkgs.lib.getExe (runScript-houdini)} ''${@}
        # exec ${pkgs.lib.getExe (pkgs.xvfb-run)} --auto-display ${pkgs.lib.getExe (runScript-houdini)} ''${@}
      '';

    houdini-default-args = [
      "-foreground"
    ];

    runScript-houdini-husk = pkgs.writeScriptBin "houdini-husk-${version-dashed}-bin" ''
      echo "Process ID:" ''${$}

      EXECUTABLE="husk"

      # Testing if we can find the required executable
      ${pkgs.lib.getExe (pkgs.which)} ''${EXECUTABLE} 2> /dev/null
      RESULT=''${?}
      case ''${RESULT} in
        0)
          echo "Launching..."
          ;;
        *)
          echo "Error: Can't continue. Is /data mounted?"
          echo "Return code: ''${RESULT}"
          exit ''${RESULT}
          ;;
      esac

      printenv | grep '^AYON_'

      echo "PYTHONPATH = ''${PYTHONPATH}"

      # maybe wrap this in a script that can be used by all DCCs of this family
      echo "Running ${pkgs.lib.getBin (pkgs.glibc)}/bin/ldd $(${pkgs.lib.getExe (pkgs.which)} ''${EXECUTABLE})..." \
        && ${pkgs.lib.getBin (pkgs.glibc)}/bin/ldd $(${pkgs.lib.getExe (pkgs.which)} ''${EXECUTABLE}) | sort --ignore-leading-blanks --ignore-case | grep -E --color "\b(not found)\b|$" \
        && echo "Launching $(${pkgs.lib.getExe (pkgs.which)} ''${EXECUTABLE})" \
        && echo "- with default args \"${builtins.toString husk-default-args}\"" \
        && echo "- with extra args \"''${@}\"" \
        && echo "..." \
        && $(${pkgs.lib.getExe (pkgs.which)} ''${EXECUTABLE}) ${builtins.toString husk-default-args} "''${@}"
        # && exec $(${pkgs.lib.getExe (pkgs.which)} ''${EXECUTABLE}) ${builtins.toString husk-default-args} "''${@}"
    '';

    # # This is the xvfb wrapper script to launch headless OpenGL apps
    runScript-houdini-husk-xvfb = pkgs.writeScriptBin "houdini-husk-${version-dashed}-xvfb-bin" ''
      echo "Launching Husk ${version} with xvfb..."

      echo "pwd = $(pwd)"

      # UMASK_WORKERS=0000
      # echo "Current umask: $(umask)"
      # echo "Setting umask for job to ''${UMASK_WORKERS}"
      # umask ''${UMASK_WORKERS}
      # echo "New umask: $(umask) ($(umask -S))"

      stat /run/opengl-{driver,driver-32} > /dev/null \
          || echo "/run/opengl-driver not found." # does that mean return code 0?

      if [ ''${?} -gt 0 ]; then
        # echo "/run/opengl-driver not found."
        echo "Install mesa/mesa-utils or mount"
        echo "- /run/opengl-driver"
        echo "- /run/opengl-driver-32"
        echo "Exitting..."
        read -n 1 -r -s -p $'Press any key to continue...\n'
        exit 1
      else
        echo "/run/opengl-driver successfully found. Ready to go..."
      fi

      # While we have permission issues when publishing
      # with Ayon, this is an easy hack to make sure
      # the output has 777. Umask does not behave
      # equally across blender/houdini/nuke, so
      # this is a somewhat universal fix for the
      # time being. It won't work when exec-ing though.
      echo "Setting traps..."
      echo "RENDER_ROOT = ''${RENDER_ROOT}"
      trap 'chmod -R 777 ''${RENDER_ROOT}' 0
      trap 'chmod -R 777 ''${RENDER_ROOT}' 1

      # ${pkgs.lib.getExe (pkgs.xvfb-run)} ${pkgs.mesa-demos}/bin/glxgears ''${@}
      ${pkgs.lib.getExe (pkgs.xvfb-run)} --auto-display ${pkgs.lib.getExe (runScript-houdini-husk)} ''${@}
      # exec ${pkgs.lib.getExe (pkgs.xvfb-run)} --auto-display ${pkgs.lib.getExe (runScript-houdini-husk)} ''${@}
    '';

    husk-default-args = [
      # "-foreground"
    ];

  in

  {
    # https://determinate.systems/blog/nix-run/
    # A simple executable package
    packages = {
      "houdini-${version-dashed}-package" = fhs-houdini;
      "houdini-${version-dashed}-package-xvfb" = fhs-houdini-xvfb;
      "houdini-husk-${version-dashed}-package" = fhs-houdini-husk;
      "houdini-husk-${version-dashed}-package-xvfb" = fhs-houdini-husk-xvfb;
    };

    # https://discourse.nixos.org/t/flakes-way-of-creating-a-fhs-environment/20821
    # https://nixos.wiki/wiki/Flakes#nix_run
    # https://nix.dev/manual/nix/2.34/command-ref/new-cli/nix3-run.html#apps
    # https://vtimofeenko.com/posts/practical-nix-flake-anatomy-a-guided-tour-of-flake.nix/#apps}
    apps = {
      "houdini-${version-dashed}-app" = {
        type = "app";
        program = self.packages.${pkgs.stdenv.hostPlatform.system}."houdini-${version-dashed}-package";
        meta.description = "Launch Houdini ${version}";
      };
      "houdini-${version-dashed}-app-xvfb" = {
        type = "app";
        program = self.packages.${pkgs.stdenv.hostPlatform.system}."houdini-${version-dashed}-package-xvfb";
        meta.description = "Launch Houdini ${version} using xvfb";
      };
      "houdini-husk-${version-dashed}-app" = {
        type = "app";
        program = self.packages.${pkgs.stdenv.hostPlatform.system}."houdini-husk-${version-dashed}-package";
        meta.description = "Launch Husk ${version}";
      };
      "houdini-husk-${version-dashed}-app-xvfb" = {
        type = "app";
        program = self.packages.${pkgs.stdenv.hostPlatform.system}."houdini-husk-${version-dashed}-package-xvfb";
        meta.description = "Launch Husk ${version}";
      };
    };

    # https://hugosum.com/blog/recreating-development-environment-with-nix-flake
    devshells = {
      "houdini-${version-dashed}-devshell" = {
        packages = pkgs-dev-houdini;
        name = "houdini-${version-dashed}-devshell";
        motd = ''
          Discovered binaries:
          $(find ${path} -maxdepth 1 -executable -type f ! -size 0 -exec grep -IL . "{}" \; | sort)

          In macOS and Linux, when you run Houdini from the command line,
          by default it “backgrounds” itself, returning control of the
          terminal to the shell. This option instead keeps Houdini in the
          “foreground”, meaning you won’t be able to type more commands
          to the shell until Houdini exists or you press ⌃ Ctrl + Z
          to pause the foreground process.

          Also, bear in mind that houdini will replace
          the process with houdini-bin. So call
          houdini-bin directly for an expected behavior.

          houdini-bin ''${DEFAULT_ARGS} ''${EXTRA_ARGS}
          is NOT an equivalent to
          houdini ''${DEFAULT_ARGS} ''${EXTRA_ARGS}
          however, this may SOMEWHAT be
          exec houdini ''${DEFAULT_ARGS} ''${EXTRA_ARGS}

          USE *-bin executables!

          You are now in a Houdini ${version} configured environment.
          Call "fhs" to setup File Hierarchy Standard.

          DEFAULT_ARGS = "''${DEFAULT_ARGS}"
          EXTRA_ARGS = "''${EXTRA_ARGS}"

          SESI_LMHOST = "''${SESI_LMHOST}"
        '';
        devshell.startup.fhs.text = ''
          echo "Initializing Houdini..."
          echo "sourcing houdini_setup..."
          pushd ${houdini-setup-base} &> /dev/null
          source ./houdini_setup
          popd &> /dev/null

          # `inherit profile;` does not work for devshells.
          # so seems to be the only option to get the
          # same env in the devshell
          ${profile}

          # aliases are not exported to subshells
          # hence, use functions
          #
          # automatically export all functions declared here:
          set -a

          # Custom functions go in here

          # override houdini with houdini-bin
          houdini() {
            set -x;
            command houdini-bin;
            set +x;
          }

          set +a
        '';
        # Custom Env:
        # env = [
        #   {
        #     name = "DEV_SHELL";
        #     value = "houdini-base";
        #   }
        # ];
#            extraBwrapArgs = [
#              "--ro-bind-try /run/opengl-driver/etc/OpenCL/vendors /etc/OpenCL/vendors" # this is the case of NixOS
#              "--ro-bind-try /etc/OpenCL/vendors /etc/OpenCL/vendors" # this is the case of not NixOS
#            ];
        # runScript = pkgs.writeScript "houdini-wrapper" ''
        #   # ncurses5 is needed by hfs ocl backend
        #   # workaround for this issue: https://github.com/NixOS/nixpkgs/issues/89769
        #   export LD_LIBRARY_PATH=/nix/store/qz68yx7v9zcpq490y6sb83v2dvygj4cr-ncurses-abi5-compat-6.6/lib:$LD_LIBRARY_PATH
        #   exec "$@"
        # '';
        # set the environment variables that Qt apps expect
#            shellHook = ''
#              echo "You are now in a Houdini configured environment."
#              # There must be a better way:
#              # pkgs.ncurses5 ?
#              # export LD_LIBRARY_PATH=/nix/store/qz68yx7v9zcpq490y6sb83v2dvygj4cr-ncurses-abi5-compat-6.6/lib:$LD_LIBRARY_PATH
#              fhs
#            '';
      };
    };
  };
}
