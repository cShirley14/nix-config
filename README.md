```
          _|                                                          _|_|  _|            
_|_|_|        _|    _|                _|_|_|    _|_|    _|_|_|      _|            _|_|_|  
_|    _|  _|    _|_|    _|_|_|_|_|  _|        _|    _|  _|    _|  _|_|_|_|  _|  _|    _|  
_|    _|  _|  _|    _|              _|        _|    _|  _|    _|    _|      _|  _|    _|  
_|    _|  _|  _|    _|                _|_|_|    _|_|    _|    _|    _|      _|    _|_|_|  
                                                                                      _|  
                                                                                  _|_|    
```

## What is This Madness?

For the uninitiated, NixOS is a unique and powerful Linux distribution that
embraces the philosophy of declarative configuration management. Think of it as
a grand symphony where every component, from your desktop environment to your
favorite command-line utilities, is meticulously orchestrated by a single,
all-knowing configuration file.

## How it fits together

![nix-config plus your flake gives a NixOS system](docs/inheritance.png)

This repo holds generic modules only. Your own flake supplies the versions
(nixpkgs, home-manager, ...), your username, your hardware and which
`my.<feature>.enable` switches to turn on. The modules plus your flake make
the system. The editable source of the diagram is in `docs/` (open it in
[draw.io](https://app.diagrams.net)).
