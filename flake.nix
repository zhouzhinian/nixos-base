{
  inputs = {
#    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
 # 适合国内用户使用
    nixpkgs.url = "git+https://mirrors.nju.edu.cn/git/nixpkgs.git?ref=nixos-unstable&shallow=1";
    clash-verge = {
        url = "github:zhouzhinian/clash-verge-nix";
        inputs.nixpkgs.follows = "nixpkgs";
        };
 };

  outputs = { self, nixpkgs, clash-verge, ... }: {
# hostname 为 Me 的主机会使用这个配置
    nixosConfigurations.Me = nixpkgs.lib.nixosSystem {
      modules = [
        ./configuration.nix
        clash-verge.nixosModules.default
        {
          programs.clash-verge = {
            enable = true;
            serviceMode = true;
            tunMode = true;
          };
        }
      ];
    };
  };
}
