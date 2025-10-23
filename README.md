# PS2 Gaussian Splatting Engine

A real-time Gaussian Splatting renderer for PlayStation 2 hardware using the official PS2DEV toolchain.

## 🎮 Project Status

**COMPILES SUCCESSFULLY** ✅ - All source files compile and link into working ELF executable  
**PS2SDK INTEGRATED** ✅ - Uses official PS2SDK headers and libraries  
**BOOTABLE ISO CREATED** ✅ - Generates valid PS2 disc image  

**CRITICAL LIMITATION**: VU assembly uses incompatible vuasm syntax and must be converted to dvp-as for functional rendering.

## 📁 Project Structure

```
ps2gaussian/
├── src/                    # C source files (all compile successfully)
│   ├── main.c             # Engine initialization and main loop
│   ├── gs.c               # Graphics Synthesizer operations
│   ├── dma.c              # DMA channel management
│   ├── vu.c               # Vector Unit operations
│   ├── input.c            # Controller input with libpad
│   ├── mc.c               # Memory card operations with libmc
│   ├── iop.c              # IOP module management
│   ├── memory.c           # Memory allocation system
│   ├── debug.c            # Debug logging and profiling
│   ├── fixed_math.c       # Fixed-point math library
│   ├── mutation.c         # Splat mutation engine
│   ├── missing_stubs.c    # ⚠️ STUB IMPLEMENTATIONS (need real code)
│   └── ps2_stubs.c        # ⚠️ STUB IMPLEMENTATIONS (need real code)
├── vu/                    # ⚠️ VU assembly (vuasm syntax - needs dvp-as conversion)
│   ├── splatstorm_x.vu0   # VU0 microcode for culling
│   └── splatstorm_x.vu1   # VU1 microcode for rendering
├── include/               # Header files
│   ├── splatstorm_x.h     # Main engine header
│   └── splatstorm_debug.h # Debug system header
├── tools/                 # Asset generation tools
│   ├── build_mc.py        # Memory card image builder
│   ├── generate_test_scene.py # Test scene generator
│   └── splat_to_atlas.py  # Texture atlas generator
├── data/                  # Scene data
│   └── scene.splat        # Test scene (52KB binary data)
├── config/                # PS2 boot configuration
│   └── SYSTEM.CNF         # PS2 boot configuration
├── Makefile               # Complete build system
├── linker.ld              # ELF linker script
├── PS2_TESTING_GUIDE.md   # Testing instructions
└── TECHNICAL_ANALYSIS_COMPLETE.md # Detailed technical analysis
```

## 🔧 Build Requirements

- **PS2DEV Docker Container**: `ps2dev/ps2dev:v1.0`
- **Official PS2SDK**: Integrated and working
- **GCC 3.2.2**: C89 compatible compilation
- **dvp-as Assembler**: For VU microcode (currently uses incompatible vuasm)

## 🚀 Quick Start

### Using PS2DEV Docker

```bash
# Pull official PS2DEV container
docker pull ps2dev/ps2dev:v1.0

# Build the project
docker run --rm -v $(pwd):/workspace ps2dev/ps2dev:v1.0 bash -c "cd /workspace && make clean && make"

# Creates: SPLATSTORM_X.ELF (executable)
```

### Build Targets

```bash
make all          # Build everything
make debug        # Debug build with symbols
make release      # Optimized release build
make clean        # Clean build artifacts
make assets       # Generate test assets
make help         # Show all targets
```

## ⚠️ Critical Issues

### 1. VU Assembly Syntax (MUST FIX)
- **Problem**: VU files use vuasm syntax, PS2DEV uses dvp-as
- **Impact**: VU microcode doesn't compile into ELF
- **Status**: ❌ BROKEN - No rendering occurs

### 2. Stub Implementations (MUST REPLACE)
- **Files**: `missing_stubs.c`, `ps2_stubs.c`
- **Problem**: Most functions are debug stubs that do nothing
- **Impact**: Engine initializes but doesn't render
- **Status**: ❌ FAKE IMPLEMENTATIONS

### 3. Asset Loading (NEEDS IMPLEMENTATION)
- **Problem**: Asset functions return success but load nothing
- **Impact**: No scene data loaded
- **Status**: ❌ STUB FUNCTIONS

## 📊 What Works

✅ **PS2SDK Integration** - Official headers and libraries  
✅ **C Source Compilation** - All 13 C files compile successfully  
✅ **ELF Generation** - Working executable created  
✅ **ISO Creation** - Bootable PS2 disc image  
✅ **Memory Management** - Basic allocation system  
✅ **Debug System** - Logging and profiling infrastructure  
✅ **Input System** - Controller integration with libpad  
✅ **IOP Modules** - Module loading system  

## 📊 What's Broken

❌ **VU Assembly** - Incompatible syntax, not compiled  
❌ **Rendering Pipeline** - All VU functions are stubs  
❌ **Asset Loading** - Fake implementations  
❌ **GS Operations** - Direct hardware access instead of PS2SDK  

## 🎯 Next Steps

1. **Convert VU Assembly** - Rewrite vu/*.vu* files for dvp-as syntax
2. **Implement VU Control** - Replace VU function stubs with real PS2SDK calls
3. **Real Asset Loading** - Implement file I/O using PS2SDK fileio
4. **GS Integration** - Use libgs instead of direct hardware access

## 📚 Documentation

- `PS2_TESTING_GUIDE.md` - How to test on PCSX2 and real hardware
- `TECHNICAL_ANALYSIS_COMPLETE.md` - Detailed analysis of all issues
- `Makefile` - Complete build system with all targets

## 🏆 Achievement Summary

This project successfully demonstrates:
- Complete PS2SDK integration from scratch
- Professional C89-compatible codebase
- Working build system with Docker deployment
- Bootable PS2 executable generation

The foundation is solid - the remaining work is implementing the rendering pipeline with proper VU assembly and replacing stub functions with real implementations.

## 📄 License

This project is provided as-is for educational and development purposes.