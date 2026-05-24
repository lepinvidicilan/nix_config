{self, inputs, ...}: {

  flake.nixosModules.niri = {pkgs, lib, ... }: {
    programs.niri = {
      enable=true;
      package=self.packages.${pkgs.stdenv.hostPlatform.system}.myNiri;
    };
  };


  perSystem = {pkgs, lib, self', ...}: {
    packages.myNiri = inputs.wrapper-modules.wrappers.niri.wrap {
      inherit pkgs;
      settings = {
        spawn-at-startup = [
          (lib.getExe self'.packages.myNoctalia)
        ];

	xwayland-satellite.path = 
		lib.getExe pkgs.xwayland-satellite;

        input = {
          keyboard = {
            xkb.layout = "fr";
	    numlock = null;
          };
          touchpad = {
            natural-scroll = null;
            tap = null;
          };
        };
	

        layout.gaps = 5;

        binds = {
          "Mod+Return".spawn-sh = lib.getExe pkgs.wezterm;
          "Mod+Q".close-window = null;

	    "Mod+Left".focus-column-left=null;
	    "Mod+Down".focus-window-down=null;
	    "Mod+Up".focus-window-up=null;
	    "Mod+Right".focus-column-right=null;
	    "Mod+H".focus-column-left=null;
	    "Mod+J".focus-window-down=null;
	    "Mod+K".focus-window-up=null;
	    "Mod+L".focus-column-right=null;

	    "Mod+Ctrl+Left".move-column-left=null;
	    "Mod+Ctrl+Down".move-window-down=null;
	    "Mod+Ctrl+Up".move-window-up=null;
	    "Mod+Ctrl+Right".move-column-right=null;
	    "Mod+Ctrl+H".move-column-left=null;
	    "Mod+Ctrl+J".move-window-down=null;
	    "Mod+Ctrl+K".move-window-up=null;
	    "Mod+Ctrl+L".move-column-right=null;


	    "Mod+Shift+Page_Down".move-workspace-down=null; 
	    "Mod+Shift+Page_Up".move-workspace-up=null; 
	    "Mod+Shift+U".move-workspace-down=null; 
	    "Mod+Shift+I".move-workspace-up=null; 
	    "Mod+F".maximize-column=null; 

	  "Mod+Shift+E".quit=null;
        };
      };
    };
  };
}
