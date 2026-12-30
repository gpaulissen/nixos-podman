{ config, pkgs, ... }:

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
    if ! test -f /run/user/$(id -u)
    then
      sudo mkdir /run/user/$(id -u)
      sudo chown ${username}:${group} /run/user/$(id -u)
    fi
  '';

  environment.systemPackages = with pkgs; [
    passt # necessary for podman rootless
    podman
    podman-compose
  ];
  
	virtualisation.podman = {
		package = pkgs.podman;
		enable = true;
	};
}
