{inputs, ...}:


{

imports = [
inputs.flake-parts.flakeModules.modules
inputs.wrapper-modules.flakeModules.default



];

systems = [

"x86_64-linux"

];







}
