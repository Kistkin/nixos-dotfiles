{config, pkgs, ...}: {
	security = {
	     protectKernelImage = true;
	     apparmor.enable = true;
	     auditd.enable = true;
	     audit.enable = true;

	     sudo-rs = {
	         enable = true;
		 execWheelOnly = true;
		 wheelNeedsPassword = true;
	};
    };

    programs.gnupg.agent = {
    	enable = true;
	enableSSHSupport = true;
    };

    networking = {
    	firewall = {
	    enable = true;
	    logRefusedConnections = false;
	    allowPing = false;
	};
      };
      services = {
      avahi.enable = false;
      printing.enable = false;
      geoclue2.enable = false;
  };
}
