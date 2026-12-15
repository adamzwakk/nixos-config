{
  flake-inputs,
  ...
}:

{
  imports = [
    ./chrome
    ./firefox
    ./ladybird
    ./tor-browser
  ];
}