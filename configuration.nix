{ config, pkgs, inputs, ... }:

let
  username = config.username;
  group = config.users.users.${username}.group or "users";
in {
  users = {
    users.${config.username} = {
      isNormalUser = true;
      extraGroups = [
        "podman"
      ];
      subUidRanges = [
        {
          count = 65534;
          startUid = 100001;
        }
      ];
      subGidRanges = [
        {
          count = 999;
          startGid = 1001;
        }
      ];
    };
  };

  system.activationScripts.podman = ''
    set -x
    if ! test -d /run/user/$(grep ${username} /etc/passwd | cut -d ':' -f 3)
    then
      mkdir /run/user/
      chown ${username}:${group} /run/user/$(grep ${username} /etc/passwd | cut -d ':' -f 3)
    fi
  '';

  environment.systemPackages = with pkgs; [
    dive            # look into docker image layers
    passt           # For Pasta rootless networking
    podman
    podman-compose
    podman-tui      # Terminal mgmt UI for Podman
  ];
  
  virtualisation =  {
    containers.enable = true;
    oci-containers.backend = "podman";
    podman = {
      enable = true;
      package = pkgs.podman;
      autoPrune.enable = true;
      # Create a `docker` alias for podman, to use it as a drop-in replacement
      dockerCompat = true;
      # Required for containers under podman-compose to be able to talk to each other.
      defaultNetwork.settings.dns_enabled = true;
    }; # podman

    containers.storage.settings = {
      storage = {
        driver = "btrfs";
        rootless = {
          runroot = "/run/containers/storage";
          graphroot = "/var/lib/containers/storage";
        };
        options.overlay.mountopt = "nodev,metacopy=on";
      }; # storage
    };
  }; # virtualisation

  users.groups.podman = {
    name = "podman";
  };

  # Add 'newuidmap' and 'sh' to the PATH for users' Systemd units. 
  # Required for Rootless podman.
#  systemd.user.settings.Manager = ''
#    DefaultEnvironment="PATH=/run/current-system/sw/bin:/run/wrappers/bin"
#  '';
}
