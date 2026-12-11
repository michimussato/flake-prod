# an example for github:numtide/devshell shells (see flake.nix also)

# https://dev.to/arnu515/easy-development-environments-with-nix-and-nix-flakes-21mb

{ inputs, self, ... }:

{
  imports = [ inputs.devshell.flakeModule ];

  perSystem =
    { pkgs, lib, ... }:

    let
      # Base Deps
      # For all Blenders?
      # Can we have a stripped down pkgs list for
      # commandline rendering
      pkgs-base = with pkgs; [
        udev
        alsa-lib
        libX11
        libXrender
        libXfixes
        libXi
        libxkbcommon
        libSM
        libICE
        libGL
        wayland
        egl-wayland

#        glibc
#
#        mesa
      ];

      # Blender 4.4.3
      version = "4.4.3";
      version-dashed = builtins.replaceStrings ["."] ["-"] version;
      path = "/data/share/tools/blender-${version}-linux-x64";
      # # Deps
      pkgs-deps-blender = with pkgs; [
        libxxf86vm
        libdecor

        ## For Ayon Launcher
        glib
        fontconfig
        freetype
        xwayland
        qt5.qtwayland
        qt6.qtwayland
        libxcb
        libxcb-image
        libxcb-render-util
        libxcb-cursor
        libxcb-keysyms
        libxcb-wm

        # testing manual command
        zlib
        zstd
        dbus
        libc

        # for xvfb
        # mesa
        # xvfb-run
      ] ++ pkgs-base;
      pkgs-deps-blender-xvfb = with pkgs; [
        mesa
        xvfb-run
      ] ++ pkgs-deps-blender;

      profile = ''
        export PATH=${path}:''${PATH}

        export BLENDER_USER_SCRIPTS="/data/share/tools/AYON-deps/addons/blender_1.1.9/ayon_blender/blender_addon/"

        # don't remember what this was for:
        # (does not seem to have an effect on the env anyway)
        # an alternative could be to use lib.makeLibraryPath
        # - https://noogle.dev/f/lib/makeLibraryPath/
        export LD_LIBRARY_PATH=${pkgs.lib.makeLibraryPath [
          pkgs.wayland
        ]}:''${LD_LIBRARY_PATH}

        # export QT_QPA_PLATFORM=xcb
        # Does this have an effect?
        # equivalent to --python-use-system-env
        export AYON_BLENDER_USE_SYSTEM_PATH=1

        # No effect; still uses xterm:
        # export TERM=linux

        export DEFAULT_ARGS="${builtins.toString blender-default-args}"
      '';

      fhs-blender = pkgs.buildFHSEnv {
        name = "blender-${version-dashed}-package";
        inherit profile;

        runScript = pkgs.lib.getExe runScript-blender;

        # it seems like nix is `exec`ing:
        # runScript = "(${pkgs.lib.getExe runScript-4-4-3})";
        # Results in:
        # /nix/store/22hh7ylmf62r31vzas0ir8da9kprcll8-fhs-blender-init: line 3: syntax error near unexpected token `/nix/store/r8mmqvnjj3ln69slmz1p2c6azkclwr41-blender-4-4-3-bin/bin/blender-4-4-3-bin'
        # /nix/store/22hh7ylmf62r31vzas0ir8da9kprcll8-fhs-blender-init: line 3: `exec (/nix/store/r8mmqvnjj3ln69slmz1p2c6azkclwr41-blender-4-4-3-bin/bin/blender-4-4-3-bin) "$@"'
        # nix run /home/michael/git/repos/my-test-flake-01#blender-4-4-3

        # tarkgetPkgs expects a function
        targetPkgs = pkgs: (pkgs-deps-blender);
      };

      fhs-blender-xvfb = pkgs.buildFHSEnv {
        name = "blender-${version-dashed}-xvfb-package";
        inherit profile;
        runScript = pkgs.lib.getExe runScript-blender-xvfb;
        targetPkgs = pkgs: (pkgs-deps-blender-xvfb);
      };

      pkgs-dev-blender = (with pkgs; [
        # fhs shell
        (pkgs.buildFHSEnv {
          name = "fhs";
          runScript = "bash";
          targetPkgs = pkgs: (pkgs-deps-blender);
        })
      ]);

      pkgs-dev-blender-xvfb = (with pkgs; [
        # fhs shell
        (pkgs.buildFHSEnv {
          name = "fhs-xvfb";
          runScript = "bash";
          targetPkgs = pkgs: (pkgs-deps-blender-xvfb);
        })
      ]);

      # # This is the launch script for Blender 4.4.3
      # maybe we could use `/run/current-system/sw/bin/xdg-terminal "command"`
      runScript-blender = pkgs.writeScriptBin "blender-${version-dashed}-bin" ''
        echo "This process ID (fhs-blender): ''${$}"

        echo "BLENDER_USER_SCRIPTS = ''${BLENDER_USER_SCRIPTS}"

        # Print all AYON_* environment variables with their values
        printenv | grep '^AYON_'

        # We can't use `readlink /data` in the container
        # echo "/data points to: $(readlink /data)"

        # minions:
        # 2026-12-11 10:41:34:  0: STDOUT: /nix/store/91mgf60404vq3j8fhabbhws0zrfh37k2-blender-4-4-3-bin/bin/blender-4-4-3-bin: line 11: pkg-check-data-mounted: command not found
        # lenovo:
        # /nix/store/91mgf60404vq3j8fhabbhws0zrfh37k2-blender-4-4-3-bin/bin/blender-4-4-3-bin: line 11: pkg-check-data-mounted: command not found
        # pkg-check-data-mounted
        check-data-mounted || echo "Warning: check-data-mounted script is not available. Skipped."

        echo "PYTHONPATH = ''${PYTHONPATH}"
        # PYTHONPATH = /data/share/tools/AYON-deps/addons/blender_1.1.9/ayon_blender/blender_addon:/data/share/tools/AYON-deps/addons/core_1.9.12/ayon_core/vendor/python:/data/share/tools/AYON-1.6.3-linux-rocky9/common:/data/share/tools/AYON-1.6.3-linux-rocky9/dependencies:/data/share/tools/AYON-deps/addons/aftereffects_0.3.7:/data/share/tools/AYON-deps/addons/applications_1.4.6:/data/share/tools/AYON-deps/addons/ayon_ocio_1.2.2:/data/share/tools/AYON-deps/addons/ayon_third_party_1.4.0:/data/share/tools/AYON-deps/addons/blender_1.1.9:/data/share/tools/AYON-deps/addons/celaction_0.2.5:/data/share/tools/AYON-deps/addons/cinema4d_0.2.0:/data/share/tools/AYON-deps/addons/clockify_0.2.2:/data/share/tools/AYON-deps/addons/core_1.9.12:/data/share/tools/AYON-deps/addons/deadline_0.7.3:/data/share/tools/AYON-deps/addons/equalizer_0.2.1:/data/share/tools/AYON-deps/addons/flame_1.4.3:/data/share/tools/AYON-deps/addons/fusion_0.4.2:/data/share/tools/AYON-deps/addons/harmony_0.5.4:/data/share/tools/AYON-deps/addons/hiero_0.6.3:/data/share/tools/AYON-deps/addons/houdini_0.10.7:/data/share/tools/AYON-deps/addons/kitsu_1.2.7:/data/share/tools/AYON-deps/addons/marvelous_designer_1.1.3:/data/share/tools/AYON-deps/addons/max_0.5.1:/data/share/tools/AYON-deps/addons/maya_0.6.12:/data/share/tools/AYON-deps/addons/mocha_1.1.0:/data/share/tools/AYON-deps/addons/motionbuilder_0.2.1:/data/share/tools/AYON-deps/addons/nuke_0.4.15:/data/share/tools/AYON-deps/addons/openrv_1.2.3:/data/share/tools/AYON-deps/addons/photoshop_0.4.7:/data/share/tools/AYON-deps/addons/premiere_0.2.3:/data/share/tools/AYON-deps/addons/resolve_0.6.3:/data/share/tools/AYON-deps/addons/silhouette_0.2.2:/data/share/tools/AYON-deps/addons/sitesync_1.3.2:/data/share/tools/AYON-deps/addons/slack_1.3.1:/data/share/tools/AYON-deps/addons/substancedesigner_0.2.1:/data/share/tools/AYON-deps/addons/substancepainter_0.3.6:/data/share/tools/AYON-deps/addons/timers_manager_0.2.0:/data/share/tools/AYON-deps/addons/traypublisher_0.4.5:/data/share/tools/AYON-deps/addons/tvpaint_0.4.3:/data/share/tools/AYON-deps/addons/unreal_0.4.0:/data/share/tools/AYON-deps/addons/zbrush_0.4.1:/data/share/tools/AYON-deps/dependency_packages/ayon_2609041250_linux-rocky9.zip/dependencies

        # maybe wrap this in a script that can be used by all DCCs of this family
        echo "Running ${pkgs.lib.getBin (pkgs.glibc)}/bin/ldd $(${pkgs.lib.getExe (pkgs.which)} blender)..." \
          && ${pkgs.lib.getBin (pkgs.glibc)}/bin/ldd $(${pkgs.lib.getExe (pkgs.which)} blender) | sort --ignore-leading-blanks --ignore-case | grep -E --color "\b(not found)\b|$" \
          && echo "Launching $(${pkgs.lib.getExe (pkgs.which)} blender)" \
          && echo "- with default args \"${builtins.toString blender-default-args}\"" \
          && echo "- with extra args \"''${@}\"" \
          && echo "..." \
          && exec $(${pkgs.lib.getExe (pkgs.which)} blender) ${builtins.toString blender-default-args} "''${@}"
          # && exec $(${pkgs.lib.getExe (pkgs.which)} blender) ${builtins.toString blender-default-args} "''${@}"
          # && $(${pkgs.lib.getExe (pkgs.which)} blender) ${builtins.toString blender-default-args} "''${@}"
          # Works with or without exec; exec will replace bash init with blender, small process tree
          # Issue with launch loops? Nope; looks fine now.
      '';

      # # This is the xvfb wrapper script to launch headless OpenGL apps
      runScript-blender-xvfb = pkgs.writeScriptBin "blender-${version-dashed}-xvfb-bin" ''
        echo "Launching Blender ${version} with xvfb..."

        UMASK=000
        echo "Setting umask for job to ''${UMASK}"
        umask ''${UMASK}

        stat /run/opengl-{driver,driver-32} > /dev/null \
            || echo "/run/opengl-driver not found." # does that mean return code 0?

        # 2026-12-03 14:21:02:  0: STDOUT: stat: cannot statx '/run/opengl-driver': No such file or directory
        # 2026-12-03 14:21:02:  0: STDOUT: stat: cannot statx '/run/opengl-driver-32': No such file or directory
        # 2026-12-03 14:21:02:  0: STDOUT: Launching Blender 4.4.3 with xvfb...
        # 2026-12-03 14:21:02:  0: STDOUT: /run/opengl-driver not found.
        # 2026-12-03 14:21:02:  0: STDOUT: /run/opengl-driver successfully found. Ready to go...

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

        # 2026-12-05 11:11:42:  0: STDOUT: Blender quit
        # 2026-12-05 11:11:42:  0: STDOUT: Error: Not freed memory blocks: 9, total unfreed memory 0.004154 MB
        # 2026-12-05 11:11:42:  0: STDOUT: /nix/store/hgkrxr4qy9a8hz9crjvw865bc191fir9-xvfb-run-1+g87f6705/bin/.xvfb-run-wrapped: line 186: kill: (4986) - No such process
        # 2026-12-05 11:11:43:  0: INFO: Process exit code: 1
        #
        # try with --auto-display
        # -> seems to fix the issue

        # ${pkgs.lib.getExe (pkgs.xvfb-run)} ${pkgs.mesa-demos}/bin/glxgears ''${@}
        exec ${pkgs.lib.getExe (pkgs.xvfb-run)} --auto-display ${pkgs.lib.getExe (runScript-blender)} ''${@}
      '';

    blender-default-args = [
      "--python-use-system-env"
      "--enable-autoexec"
      "--verbose" # expects a verbosity level
      "4"  # fatal, error, warning, info, debug, and trace
      "--debug"
      "--debug-cycles"
      "--debug-ffmpeg"
    ];

  in

  {
    # https://determinate.systems/blog/nix-run/
    # A simple executable package
    packages = {
      "blender-${version-dashed}-package" = fhs-blender;
      "blender-${version-dashed}-package-xvfb" = fhs-blender-xvfb;
    };

    # https://discourse.nixos.org/t/flakes-way-of-creating-a-fhs-environment/20821
    # https://nixos.wiki/wiki/Flakes#nix_run
    # https://nix.dev/manual/nix/2.34/command-ref/new-cli/nix3-run.html#apps
    # https://vtimofeenko.com/posts/practical-nix-flake-anatomy-a-guided-tour-of-flake.nix/#apps}
    apps = {
      "blender-${version-dashed}-app" = {
        type = "app";
        program = self.packages.${pkgs.stdenv.hostPlatform.system}."blender-${version-dashed}-package";
        meta.description = "Launch Blender ${version}";
      };
      "blender-${version-dashed}-app-xvfb" = {
        type = "app";
        program = self.packages.${pkgs.stdenv.hostPlatform.system}."blender-${version-dashed}-package-xvfb";
        meta.description = "Launch Blender ${version} using xvfb";
      };
    };

    # https://hugosum.com/blog/recreating-development-environment-with-nix-flake
    devshells = {
      "blender-${version-dashed}-devshell" = {
        packages = pkgs-dev-blender;
        name = "blender-${version-dashed}-devshell";
        motd = ''
          Available binaries:
          $(find ${path} -maxdepth 1 -executable -type f ! -size 0 -exec grep -IL . "{}" \; | sort)

          # Maybe not quite there yet
          # -rwxr-xr-x 1 nobody nogroup 153083464 Apr 29  2025 blender
          # -rw-r--r-- 1 nobody nogroup      5626 Feb  5  2025 blender.desktop
          # -rwxr-xr-x 1 nobody nogroup       389 Feb  5  2025 blender-launcher
          # -rwxr-xr-x 1 nobody nogroup       728 Feb  5  2025 blender-softwaregl

          You are now in a Blender ${version} configured environment.
          Call "fhs" to setup File Hierarchy Standard.

          DEFAULT_ARGS = "''${DEFAULT_ARGS}"
          EXTRA_ARGS = "''${EXTRA_ARGS}"
        '';
        devshell.startup.fhs.text = ''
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

          blenderhelp() {
            set -x;
            command blender ''${DEFAULT_ARGS} --background --help;
            set +x;
          }

          blender() {
            set -x;
            command blender ''${DEFAULT_ARGS} "''${@}";
            set +x;
          }

          blenderpy() {
            set -x;
            command blender ''${DEFAULT_ARGS} --background --python-console "''${@}";
            set +x;
          }

          set +a
        '';
        # Custom Env:
        # env = [
        #   {
        #     name = "DEV_SHELL";
        #     value = "blender-4-4-3";
        #   }
        #   # {
        #   #   name = "PATH";
        #   #   prefix = path;
        #   # }
        #   # {
        #   #   name = "DEFAULT_ARGS";
        #   #   value = "${builtins.toString blender-default-args}";
        #   # }
        # ];
      };
    };
  };
}
