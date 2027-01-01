{ lib, ... }:
{
  options.ports = lib.mkOption {
    type = lib.types.attrsOf lib.types.portContract;
    default = { };
  };

  options.bad = lib.mkOption {
    type = lib.types.attrsOf lib.types.portContract;
    default = { };
  };

  config.ports = {
    http = {
      port = 8080;
      hostname = "app.example.com";
      tls.acme = true;
      healthCheck.path = "/health";
    };
    dns-udp = {
      port = 53;
      protocol = "udp";
      transport = "udp";
    };
  };

  config.bad = {
    badProtocol = {
      port = 53;
      protocol = "both";
    };
    badPort = {
      port = 70000;
    };
  };
}
