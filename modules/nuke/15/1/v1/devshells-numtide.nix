# an example for github:numtide/devshell shells (see flake.nix also)

# https://dev.to/arnu515/easy-development-environments-with-nix-and-nix-flakes-21mb

{ inputs, self, ... }:

{
  imports = [ inputs.devshell.flakeModule ];

  perSystem =
    { pkgs, lib, ... }:

    let
      # Base Deps
      # For all Nukes?
      pkgs-base = with pkgs; [
        # This could probably need some cleanup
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
        # wayland
        # egl-wayland
      ];

      # Nuke
      version = "15.1";
      version-dashed = builtins.replaceStrings ["."] ["-"] version;
      v = "v1";
      # version-dashed = builtins.replaceStrings ["."] ["-"] version;
      path = "/data/share/tools/Nuke15.1v1-linux-x86_64";
      # # Deps
      pkgs-deps-nuke = with pkgs; [
        bash
        ncurses5
        glib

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

        libgssglue
        libkrb5
        libxcrypt-legacy

        libxcb
        libxcb-image
        libxcb-render-util
        libxcb-cursor
        libxcb-keysyms
        libxcb-wm

        zlib
        zstd
      ] ++ pkgs-base;
      pkgs-deps-nuke-xvfb = with pkgs; [
        mesa
        xvfb-run
      ] ++ pkgs-deps-nuke;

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

        export DEFAULT_ARGS="${builtins.toString nuke-default-args}"

        export foundry_LICENSE="5053@miniboss.meemoo.lan"
      '';

      fhs-nuke = pkgs.buildFHSEnv {
        name = "nuke-${version}${v}-package";
        inherit profile;

        runScript = pkgs.lib.getExe runScript-nuke;

        # it seems like nix is `exec`ing:
        # runScript = "(${pkgs.lib.getExe runScript-4-4-3})";
        # Results in:
        # /nix/store/22hh7ylmf62r31vzas0ir8da9kprcll8-fhs-blender-4-4-3-init: line 3: syntax error near unexpected token `/nix/store/r8mmqvnjj3ln69slmz1p2c6azkclwr41-blender-4-4-3-bin/bin/blender-4-4-3-bin'
        # /nix/store/22hh7ylmf62r31vzas0ir8da9kprcll8-fhs-blender-4-4-3-init: line 3: `exec (/nix/store/r8mmqvnjj3ln69slmz1p2c6azkclwr41-blender-4-4-3-bin/bin/blender-4-4-3-bin) "$@"'
        # nix run /home/michael/git/repos/my-test-flake-01#blender-4-4-3

        # tarkgetPkgs expects a function
        targetPkgs = pkgs: (pkgs-deps-nuke);

        # houdini spawns hserver (and other license tools) that is supposed to live beyond the lifespan of houdini process
        # dieWithParent = false;

        # houdini needs to communicate with hserver process that it seem to be checking to be present in running processes
        # unsharePid = false;
      };

      fhs-nuke-xvfb = pkgs.buildFHSEnv {
        name = "nuke-${version-dashed}-xvfb-package";
        inherit profile;
        runScript = pkgs.lib.getExe runScript-nuke-xvfb;
        targetPkgs = pkgs: (pkgs-deps-nuke-xvfb);
      };

      pkgs-dev-nuke = (with pkgs; [
        # fhs shell
        (pkgs.buildFHSEnv {
          name = "fhs";
          runScript = "bash";
          targetPkgs = pkgs: (pkgs-deps-nuke);
        })
      ]);

      pkgs-dev-nuke-xvfb = (with pkgs; [
        # fhs shell
        (pkgs.buildFHSEnv {
          name = "fhs-xvfb";
          runScript = "bash";
          targetPkgs = pkgs: (pkgs-deps-nuke-xvfb);
        })
      ]);

      # # This is the launch script for Blender 4.4.3
      # maybe we could use `/run/current-system/sw/bin/xdg-terminal "command"`
      runScript-nuke = pkgs.writeScriptBin "nuke-${version}${v}-bin" ''
        echo "Process ID:" ''${$}

        # Print all AYON_* environment variables with their values
        printenv | grep '^AYON_'

        # We can't use `readlink /data` in the container
        # echo "/data points to: $(readlink /data)"

        check-data-mounted || echo "Warning: check-data-mounted script is not available. Skipped."

        echo "PYTHONPATH = ''${PYTHONPATH}"
        # PYTHONPATH = /data/share/tools/AYON-deps/addons/blender_1.1.9/ayon_blender/blender_addon:/data/share/tools/AYON-deps/addons/core_1.9.12/ayon_core/vendor/python:/data/share/tools/AYON-1.6.3-linux-rocky9/common:/data/share/tools/AYON-1.6.3-linux-rocky9/dependencies:/data/share/tools/AYON-deps/addons/aftereffects_0.3.7:/data/share/tools/AYON-deps/addons/applications_1.4.6:/data/share/tools/AYON-deps/addons/ayon_ocio_1.2.2:/data/share/tools/AYON-deps/addons/ayon_third_party_1.4.0:/data/share/tools/AYON-deps/addons/blender_1.1.9:/data/share/tools/AYON-deps/addons/celaction_0.2.5:/data/share/tools/AYON-deps/addons/cinema4d_0.2.0:/data/share/tools/AYON-deps/addons/clockify_0.2.2:/data/share/tools/AYON-deps/addons/core_1.9.12:/data/share/tools/AYON-deps/addons/deadline_0.7.3:/data/share/tools/AYON-deps/addons/equalizer_0.2.1:/data/share/tools/AYON-deps/addons/flame_1.4.3:/data/share/tools/AYON-deps/addons/fusion_0.4.2:/data/share/tools/AYON-deps/addons/harmony_0.5.4:/data/share/tools/AYON-deps/addons/hiero_0.6.3:/data/share/tools/AYON-deps/addons/houdini_0.10.7:/data/share/tools/AYON-deps/addons/kitsu_1.2.7:/data/share/tools/AYON-deps/addons/marvelous_designer_1.1.3:/data/share/tools/AYON-deps/addons/max_0.5.1:/data/share/tools/AYON-deps/addons/maya_0.6.12:/data/share/tools/AYON-deps/addons/mocha_1.1.0:/data/share/tools/AYON-deps/addons/motionbuilder_0.2.1:/data/share/tools/AYON-deps/addons/nuke_0.4.15:/data/share/tools/AYON-deps/addons/openrv_1.2.3:/data/share/tools/AYON-deps/addons/photoshop_0.4.7:/data/share/tools/AYON-deps/addons/premiere_0.2.3:/data/share/tools/AYON-deps/addons/resolve_0.6.3:/data/share/tools/AYON-deps/addons/silhouette_0.2.2:/data/share/tools/AYON-deps/addons/sitesync_1.3.2:/data/share/tools/AYON-deps/addons/slack_1.3.1:/data/share/tools/AYON-deps/addons/substancedesigner_0.2.1:/data/share/tools/AYON-deps/addons/substancepainter_0.3.6:/data/share/tools/AYON-deps/addons/timers_manager_0.2.0:/data/share/tools/AYON-deps/addons/traypublisher_0.4.5:/data/share/tools/AYON-deps/addons/tvpaint_0.4.3:/data/share/tools/AYON-deps/addons/unreal_0.4.0:/data/share/tools/AYON-deps/addons/zbrush_0.4.1:/data/share/tools/AYON-deps/dependency_packages/ayon_2609041250_linux-rocky9.zip/dependencies

        # maybe wrap this in a script that can be used by all DCCs of this family
        echo "Running ${pkgs.lib.getBin (pkgs.glibc)}/bin/ldd $(${pkgs.lib.getExe (pkgs.which)} Nuke${version})..." \
          && ${pkgs.lib.getBin (pkgs.glibc)}/bin/ldd $(${pkgs.lib.getExe (pkgs.which)} Nuke${version}) | sort --ignore-leading-blanks --ignore-case | grep -E --color "\b(not found)\b|$" \
          && echo "Launching $(${pkgs.lib.getExe (pkgs.which)} Nuke${version})" \
          && echo "- with default args \"${builtins.toString nuke-default-args}\"" \
          && echo "- with extra args \"''${@}\"" \
          && echo "..." \
          && exec $(${pkgs.lib.getExe (pkgs.which)} Nuke${version}) ${builtins.toString nuke-default-args} "''${@}"
      '';

      # # This is the xvfb wrapper script to launch headless OpenGL apps
      runScript-nuke-xvfb = pkgs.writeScriptBin "nuke-${version-dashed}-xvfb-bin" ''
        echo "Launching Nuke${version} with xvfb..."

        UMASK_WORKERS=0000
        echo "Current umask: $(umask)"
        echo "Setting umask for job to ''${UMASK_WORKERS}"
        umask ''${UMASK_WORKERS}
        echo "New umask: $(umask) ($(umask -S))"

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

        # ${pkgs.lib.getExe (pkgs.xvfb-run)} ${pkgs.mesa-demos}/bin/glxgears ''${@}
        exec ${pkgs.lib.getExe (pkgs.xvfb-run)} --auto-display ${pkgs.lib.getExe (runScript-nuke)} ''${@}
      '';

      nuke-default-args = [
        #   -V level                Print more stuff, choose level from:
        #                             0 (not verbose)
        #                             1 (output nuke script load and save)
        #                             2 (output loading plugins, python, tcl, nuke scripts, progress and buffer report)
        "-V 2"
      ];

  in

  {
    # https://determinate.systems/blog/nix-run/
    # A simple executable package
    packages = {
      "nuke-${version-dashed}${v}-package" = fhs-nuke;
      "nuke-${version-dashed}${v}-package-xvfb" = fhs-nuke-xvfb;
    };

    # https://discourse.nixos.org/t/flakes-way-of-creating-a-fhs-environment/20821
    # https://nixos.wiki/wiki/Flakes#nix_run
    # https://nix.dev/manual/nix/2.34/command-ref/new-cli/nix3-run.html#apps
    # https://vtimofeenko.com/posts/practical-nix-flake-anatomy-a-guided-tour-of-flake.nix/#apps}
    apps = {
      "nuke-${version-dashed}${v}-app" = {
        type = "app";
        program = self.packages.${pkgs.stdenv.hostPlatform.system}."nuke-${version-dashed}${v}-package";
        meta.description = "Launch Nuke ${version}${v}";
      };
      "nuke-${version-dashed}${v}-app-xvfb" = {
        type = "app";
        program = self.packages.${pkgs.stdenv.hostPlatform.system}."nuke-${version-dashed}${v}-package-xvfb";
        meta.description = "Launch Nuke ${version}${v} using xvfb";
      };
    };

    # https://hugosum.com/blog/recreating-development-environment-with-nix-flake
    devshells = {
      "nuke-${version-dashed}${v}-devshell" = {
        packages = pkgs-dev-nuke;
        name = "nuke-${version}${v}-devshell";
        motd = ''
          Available binaries:
          $(find ${path} -maxdepth 1 -executable -type f ! -size 0 -exec grep -IL . "{}" \; | sort)

          You are now in a Nuke ${version}${v} configured environment.
          Call "fhs" to setup File Hierarchy Standard.

          DEFAULT_ARGS = "''${DEFAULT_ARGS}"
          EXTRA_ARGS = "''${EXTRA_ARGS}"

          foundry_LICENSE = "''${foundry_LICENSE}"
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

          set +a
        '';
        # Custom Env:
        env = [
          {
            name = "DEV_SHELL";
            value = "nuke-${version}${v}";
          }
        ];
#            extraBwrapArgs = [
#              "--ro-bind-try /run/opengl-driver/etc/OpenCL/vendors /etc/OpenCL/vendors" # this is the case of NixOS
#              "--ro-bind-try /etc/OpenCL/vendors /etc/OpenCL/vendors" # this is the case of not NixOS
#            ];
      };
    };
  };
}
