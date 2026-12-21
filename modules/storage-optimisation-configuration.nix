{config, pkgs, ...}: 
 
{
    
    # Garbage collection 
    
    nix.gc.automatic = true;   
    nix.gc.options = "";
      nix.gc.dates = [
    "weekly"
  ];
    nix.gc.persistent = true;
    nix.gc.randomizedDelaySec = "30s";
    # Store Optimisation
     nix.optimise.automatic = true;
     nix.optimise.dates = [
    "hourly"
    "1 min"
  ];
   /* Takes a boolean argument. 
      If true, the time when 
      the service unit was last triggered is stored on disk. When the timer is activated, 
      the service unit is triggered immediately if it would have been triggered at 
      least once during the time when the timer was inactive. 
      Such triggering is nonetheless subject to the delay imposed by RandomizedDelaySec=. 
      This is useful to catch up on missed runs of the service when the system was powered down.
   */
   nix.optimise.persistent = true;
   nix.optimise.randomizedDelaySec = "30s";
   


}
