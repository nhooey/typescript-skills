{
  description = "typescript-hygiene-functional-style: Agent skill — write TypeScript in pure functional style, at the library tier the user chooses";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    agent-skills-nix = {
      url = "github:nhooey/agent-skills-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, agent-skills-nix, ... }:
    agent-skills-nix.lib.mkSkillFlake {
      inherit nixpkgs;
      source = import ../../source.nix;
      skillName = "typescript-hygiene-functional-style";
      description = "Write TypeScript in pure functional style: small pure functions over readonly data, effects at the edges, no mutation or classes, array pipelines, errors as values, exhaustive matching, at a chosen library tier (standard library, remeda, or Immer)";
      extraDirs = [
        "harness"
        "model-tiers"
      ];
      src = ./.;
    };
}
