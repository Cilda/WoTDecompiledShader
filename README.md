# WoTShaderDecompiled

Decompiled World of Tanks shaders, organized as readable HLSL (effect files).
The purpose of this repository is to compare shaders across client versions and to study the rendering process.

## Branches

Shaders differ by client publisher and version, so each is kept on its own branch.

| Branch | Contents |
| --- | --- |
| `main` | Shared headers and manually cleaned-up code |
| `WG_<version>` | Decompiled shaders from the Wargaming client (e.g. `WG_2.4.2`) |
| `Lesta_<version>` | Decompiled shaders from the Lesta client (planned) |

Switch to the branch that matches the client you are interested in.

```sh
git switch WG_2.4.2
```

Use `git diff` to see the differences between versions or publishers.

```sh
git diff <branchA> <branchB> -- std_effects/
```

## File names

Decompiled files are named as follows:

```
<shader name>.<10|11>.dx11.fx
```

The `10` and `11` variants of the same shader may differ, so compare files with the same number.

## Notes

- The code is the output of a decompiler, not the original source. Variable names, function names, comments and file organization differ from the original.
- There is no guarantee that the code compiles or that it matches the in-game rendering.
- Files larger than 100 MB are not included because of GitHub's file size limit.
- This is an unofficial repository, not affiliated with Wargaming or Lesta Games. All rights to the shaders belong to their respective owners.
