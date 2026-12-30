{ config, pkgs, ... }:

let
  username = config.username;
in {
	users = {
		users.${config.username} = {
			isNormalUser = true;
    	extraGroups = [
        "podman"
			];
      subUidRanges = [
        {
          count = 1;
          startUid = 1000;
        }
        {
          count = 65534;
          startUid = 100001;
        }
      ];
      subGidRanges = [
        {
          count = 1;
          startGid = 100;
        }
        {
          count = 999;
          startGid = 1001;
        }
      ];
		};
  };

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
