{ pkgs }:
pkgs.dockerTools.buildLayeredImage {
  name = "testSFTPImage";
  runAsRoot = 
  let
    user = "testUser";
    userHome = "/home/${user}";
  in 
  ''
    #!${pkgs.runtimeShell}
    useradd -m ${user}
    chown root:root ${userHome}
    chmod 755 ${userHome}
  '';
}
