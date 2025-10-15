const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const linkage = b.option(std.builtin.LinkMode, "linkage", "Linkage type for the library") orelse .static;
    const png_prefix = b.option([]const u8, "PNG_PREFIX", "PNG_PREFIX");
    const have_dlfcn_h = b.option(bool, "HAVE_DLFCN_H", "HAVE_DLFCN_H") orelse true;
    const have_feenableexcept = b.option(bool, "HAVE_FEENABLEEXCEPT", "HAVE_FEENABLEEXCEPT");
    const have_inttypes_h = b.option(bool, "HAVE_INTTYPES_H", "HAVE_INTTYPES_H") orelse true;
    const have_libm = b.option(bool, "HAVE_LIBM", "HAVE_LIBM") orelse true;
    const have_libz = b.option(bool, "HAVE_LIBZ", "HAVE_LIBZ") orelse true;
    const have_pow = b.option(bool, "HAVE_POW", "HAVE_POW") orelse true;
    const have_stdint_h = b.option(bool, "HAVE_STDINT_H", "HAVE_STDINT_H") orelse true;
    const have_stdio_h = b.option(bool, "HAVE_STDIO_H", "HAVE_STDIO_H") orelse true;
    const have_stdlib_h = b.option(bool, "HAVE_STDLIB_H", "HAVE_STDLIB_H") orelse true;
    const have_strings_h = b.option(bool, "HAVE_STRINGS_H", "HAVE_STRINGS_H") orelse true;
    const have_string_h = b.option(bool, "HAVE_STRING_H", "HAVE_STRING_H") orelse true;
    const have_sys_stat_h = b.option(bool, "HAVE_SYS_STAT_H", "HAVE_SYS_STAT_H") orelse true;
    const have_sys_types_h = b.option(bool, "HAVE_SYS_TYPES_H", "HAVE_SYS_TYPES_H") orelse true;
    const have_unistd_h = b.option(bool, "HAVE_UNISTD_H", "HAVE_UNISTD_H") orelse true;
    const lt_objdir = b.option([]const u8, "LT_OBJDIR", "LT_OBJDIR");
    const package = b.option([]const u8, "PACKAGE", "PACKAGE") orelse "libpng";
    const package_bugreport = b.option([]const u8, "PACKAGE_BUGREPORT", "PACKAGE_BUGREPORT") orelse "png-mng-implement@lists.sourceforge.net";
    const package_name = b.option([]const u8, "PACKAGE_NAME", "PACKAGE_NAME") orelse "libpng";
    const package_string = b.option([]const u8, "PACKAGE_STRING", "PACKAGE_STRING") orelse "libpng 1.6.50";
    const package_tarname = b.option([]const u8, "PACKAGE_TARNAME", "PACKAGE_TARNAME") orelse "libpng";
    const package_url = b.option([]const u8, "PACKAGE_URL", "PACKAGE_URL") orelse "";
    const package_version = b.option([]const u8, "PACKAGE_VERSION", "PACKAGE_VERSION") orelse "1.6.50";
    const png_arm_neon_api_supported = b.option(bool, "PNG_ARM_NEON_API_SUPPORTED", "PNG_ARM_NEON_API_SUPPORTED") orelse target.result.cpu.arch.isArm() or target.result.cpu.arch.isAARCH64();
    const png_arm_neon_check_supported = b.option(bool, "PNG_ARM_NEON_CHECK_SUPPORTED", "PNG_ARM_NEON_CHECK_SUPPORTED");
    const png_arm_neon_opt = b.option(u8, "PNG_ARM_NEON_OPT", "PNG_ARM_NEON_OPT") orelse if (target.result.cpu.arch.isArm() or target.result.cpu.arch.isAARCH64()) @as(u8, 2) else 0;
    const png_intel_sse_opt = b.option(u8, "PNG_INTEL_SSE_OPT", "PNG_INTEL_SSE_OPT") orelse if (target.result.cpu.arch.isX86()) @as(u8, 1) else 0;
    const png_loongarch_lsx_opt = b.option(u8, "PNG_LOONGARCH_LSX_OPT", "PNG_LOONGARCH_LSX_OPT") orelse if (target.result.cpu.arch.isLoongArch()) @as(u8, 1) else 0;
    const png_mips_mmi_api_supported = b.option(bool, "PNG_MIPS_MMI_API_SUPPORTED", "PNG_MIPS_MMI_API_SUPPORTED") orelse target.result.cpu.arch.isMIPS();
    const png_mips_mmi_check_supported = b.option(bool, "PNG_MIPS_MMI_CHECK_SUPPORTED", "PNG_MIPS_MMI_CHECK_SUPPORTED");
    const png_mips_mmi_opt = b.option(u8, "PNG_MIPS_MMI_OPT", "PNG_MIPS_MMI_OPT") orelse if (target.result.cpu.arch.isMIPS()) @as(u8, 1) else 0;
    const png_mips_msa_api_supported = b.option(bool, "PNG_MIPS_MSA_API_SUPPORTED", "PNG_MIPS_MSA_API_SUPPORTED") orelse target.result.cpu.arch.isMIPS();
    const png_mips_msa_check_supported = b.option(bool, "PNG_MIPS_MSA_CHECK_SUPPORTED", "PNG_MIPS_MSA_CHECK_SUPPORTED");
    const png_mips_msa_opt = b.option(u8, "PNG_MIPS_MSA_OPT", "PNG_MIPS_MSA_OPT") orelse if (target.result.cpu.arch.isMIPS()) @as(u8, 2) else 0;
    const png_powerpc_vsx_api_supported = b.option(bool, "PNG_POWERPC_VSX_API_SUPPORTED", "PNG_POWERPC_VSX_API_SUPPORTED") orelse if (target.result.cpu.arch.isPowerPC()) true else null;
    const png_powerpc_vsx_check_supported = b.option(bool, "PNG_POWERPC_VSX_CHECK_SUPPORTED", "PNG_POWERPC_VSX_CHECK_SUPPORTED");
    const png_powerpc_vsx_opt = b.option(u8, "PNG_POWERPC_VSX_OPT", "PNG_POWERPC_VSX_OPT") orelse if (target.result.cpu.arch.isPowerPC()) @as(u8, 2) else 0;
    const png_riscv_rvv_opt = b.option(u8, "PNG_RISCV_RVV_OPT", "PNG_RISCV_RVV_OPT") orelse if (target.result.cpu.arch.isRISCV()) @as(u8, 2) else 0;
    const stdc_headers = b.option(bool, "STDC_HEADERS", "STDC_HEADERS") orelse true;
    const tm_in_sys_time = b.option(bool, "TM_IN_SYS_TIME", "TM_IN_SYS_TIME");
    const version = b.option([]const u8, "VERSION", "VERSION") orelse "1.6.50";
    const restrict = b.option([]const u8, "restrict", "restrict");

    const png_dep = b.dependency("png", .{});

    const z_dep = b.dependency("z", .{
        .target = target,
        .optimize = optimize,
    });
    const z = z_dep.artifact("z");

    const mawk_dep = b.dependency("mawk", .{
        .target = b.graph.host,
        .optimize = .ReleaseFast,
    });
    const mawk = mawk_dep.artifact("mawk");

    const flags = .{};

    const config_h = b.addConfigHeader(.{
        .style = .{ .autoconf_undef = png_dep.path("config.h.in") },
        .include_path = "config.h",
    }, .{
        .HAVE_DLFCN_H = have_dlfcn_h,
        .HAVE_FEENABLEEXCEPT = have_feenableexcept,
        .HAVE_INTTYPES_H = have_inttypes_h,
        .HAVE_LIBM = have_libm,
        .HAVE_LIBZ = have_libz,
        .HAVE_POW = have_pow,
        .HAVE_STDINT_H = have_stdint_h,
        .HAVE_STDIO_H = have_stdio_h,
        .HAVE_STDLIB_H = have_stdlib_h,
        .HAVE_STRINGS_H = have_strings_h,
        .HAVE_STRING_H = have_string_h,
        .HAVE_SYS_STAT_H = have_sys_stat_h,
        .HAVE_SYS_TYPES_H = have_sys_types_h,
        .HAVE_UNISTD_H = have_unistd_h,
        .LT_OBJDIR = lt_objdir,
        .PACKAGE = package,
        .PACKAGE_BUGREPORT = package_bugreport,
        .PACKAGE_NAME = package_name,
        .PACKAGE_STRING = package_string,
        .PACKAGE_TARNAME = package_tarname,
        .PACKAGE_URL = package_url,
        .PACKAGE_VERSION = package_version,
        .PNG_ARM_NEON_API_SUPPORTED = png_arm_neon_api_supported,
        .PNG_ARM_NEON_CHECK_SUPPORTED = png_arm_neon_check_supported,
        .PNG_ARM_NEON_OPT = png_arm_neon_opt,
        .PNG_INTEL_SSE_OPT = png_intel_sse_opt,
        .PNG_LOONGARCH_LSX_OPT = png_loongarch_lsx_opt,
        .PNG_MIPS_MMI_API_SUPPORTED = png_mips_mmi_api_supported,
        .PNG_MIPS_MMI_CHECK_SUPPORTED = png_mips_mmi_check_supported,
        .PNG_MIPS_MMI_OPT = png_mips_mmi_opt,
        .PNG_MIPS_MSA_API_SUPPORTED = png_mips_msa_api_supported,
        .PNG_MIPS_MSA_CHECK_SUPPORTED = png_mips_msa_check_supported,
        .PNG_MIPS_MSA_OPT = png_mips_msa_opt,
        .PNG_POWERPC_VSX_API_SUPPORTED = png_powerpc_vsx_api_supported,
        .PNG_POWERPC_VSX_CHECK_SUPPORTED = png_powerpc_vsx_check_supported,
        .PNG_POWERPC_VSX_OPT = png_powerpc_vsx_opt,
        .PNG_RISCV_RVV_OPT = png_riscv_rvv_opt,
        .STDC_HEADERS = stdc_headers,
        .TM_IN_SYS_TIME = tm_in_sys_time,
        .VERSION = version,
        .restrict = restrict,
    });

    const pnglibconf_c = generatePnglibconfC(b, .{ .src_dir = png_dep.path("."), .awk = mawk });
    const pnglibconf_out = generateOut(b, .{
        .flags = &flags,
        .src_dir = png_dep.path("."),
        .config_h = config_h,
        .png_prefix = png_prefix,
        .input = pnglibconf_c,
        .awk = mawk,
        .z = z,
    });

    const prefix_out = generateOut(b, .{
        .flags = &flags,
        .src_dir = png_dep.path("."),
        .config_h = config_h,
        .png_prefix = png_prefix,
        .input = png_dep.path("scripts/prefix.c"),
        .awk = mawk,
        .z = z,
    });
    const pnglibconf_h = generatePnglibconfH(b, .{
        .src_dir = png_dep.path("."),
        .png_prefix = png_prefix,
        .pnglibconf_out = pnglibconf_out,
        .prefix_out = prefix_out,
        .awk = mawk,
    });
    const intprefix_out = generateOut(b, .{
        .flags = &flags,
        .src_dir = png_dep.path("."),
        .config_h = config_h,
        .png_prefix = png_prefix,
        .input = png_dep.path("scripts/intprefix.c"),
        .awk = mawk,
        .z = z,
    });
    const pngprefix_h = generatePngprefixH(b, .{
        .src_dir = png_dep.path("."),
        .png_prefix = png_prefix,
        .intprefix_out = intprefix_out,
        .awk = mawk,
    });

    const png = b.addLibrary(.{
        .name = "png",
        .root_module = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        }),
        .linkage = linkage,
    });
    png.linkLibrary(z);
    png.addConfigHeader(config_h);
    png.addConfigHeader(pngprefix_h);
    png.addConfigHeader(pnglibconf_h);
    png.root_module.addCMacro("HAVE_CONFIG_H", "");
    if (target.result.os.tag == .windows) {
        png.root_module.addCMacro("_CRT_NONSTDC_NO_DEPRECATE", "");
        png.root_module.addCMacro("_CRT_SECURE_NO_DEPRECATE", "");
    }
    png.addCSourceFiles(.{
        .root = png_dep.path(""),
        .files = &lib_sources,
        .flags = &flags,
    });
    if (png_arm_neon_opt > 0) {
        png.addCSourceFiles(.{
            .root = png_dep.path("arm"),
            .files = &.{
                "arm_init.c",
                "filter_neon_intrinsics.c",
                "palette_neon_intrinsics.c",
            },
            .flags = &flags,
        });
    }
    if (png_powerpc_vsx_opt > 0) {
        png.addCSourceFiles(.{
            .root = png_dep.path("powerpc"),
            .files = &.{
                "powerpc_init.c",
                "filter_vsx_intrinsics.c",
            },
            .flags = &flags,
        });
    }

    if (png_intel_sse_opt > 0) {
        png.addCSourceFiles(.{
            .root = png_dep.path("intel"),
            .files = &.{
                "intel_init.c",
                "filter_sse2_intrinsics.c",
            },
            .flags = &flags,
        });
    }
    if (png_mips_mmi_opt > 0 or png_mips_msa_opt > 0) {
        png.addCSourceFiles(.{
            .root = png_dep.path("mips"),
            .files = &.{
                "mips_init.c",
                "filter_msa_intrinsics.c",
                "filter_mmi_inline_assembly.c",
            },
            .flags = &flags,
        });
    }

    if (png_loongarch_lsx_opt > 0) {
        png.addCSourceFiles(.{
            .root = png_dep.path("loongarch"),
            .files = &.{
                "loongarch_lsx_init.c",
                "filter_lsx_intrinsics.c",
            },
            .flags = &flags,
        });
    }

    b.installArtifact(png);
}

fn generatePnglibconfC(
    b: *std.Build,
    options: struct {
        src_dir: std.Build.LazyPath,
        awk: *std.Build.Step.Compile,
    },
) std.Build.LazyPath {
    const cmd1 = b.addRunArtifact(options.awk);
    cmd1.setName("generate pnglibconf.c step 1");
    cmd1.expectExitCode(0);

    cmd1.addArg("-f");
    cmd1.addFileArg(options.src_dir.path(b, "scripts/options.awk"));
    cmd1.addArg("out=/dev/stdout");
    cmd1.addArg("version=search");
    cmd1.addFileArg(options.src_dir.path(b, "pngconf.h"));
    cmd1.addFileArg(options.src_dir.path(b, "scripts/pnglibconf.dfa"));
    cmd1.addFileArg(options.src_dir.path(b, "pngusr.dfa"));

    const cmd2 = b.addRunArtifact(options.awk);
    cmd2.setName("generate pnglibconf.c step 2");
    cmd2.expectExitCode(0);

    cmd2.addArg("-f");
    cmd2.addFileArg(options.src_dir.path(b, "scripts/options.awk"));
    cmd2.addArg("out=/dev/stdout");
    cmd2.addFileArg(cmd1.captureStdOut());

    return cmd2.captureStdOut();
}

fn generatePnglibconfH(
    b: *std.Build,
    options: struct {
        src_dir: std.Build.LazyPath,
        png_prefix: ?[]const u8,
        pnglibconf_out: std.Build.LazyPath,
        prefix_out: std.Build.LazyPath,
        awk: *std.Build.Step.Compile,
    },
) *std.Build.Step.ConfigHeader {
    if (options.png_prefix) |png_prefix| {
        const cmd = b.addRunArtifact(options.awk);
        cmd.setName("generate pnglibconf.h");
        cmd.expectExitCode(0);
        cmd.addArg(b.fmt("s==0 && NR>1{{print prev}} s==0{{prev=$0}} s==1{{print \"#define\", $1, \"{s}\" $1}} s==2{{print \"#define {s}png_\" $1, \"PNG_\" $1}} END{{print prev}}", .{ png_prefix, png_prefix }));
        cmd.addArg("s=0");
        cmd.addFileArg(options.pnglibconf_out);
        cmd.addArg("s=1");
        cmd.addFileArg(options.prefix_out);
        cmd.addArg("s=2");
        cmd.addFileArg(options.src_dir.path(b, "scripts/macro.lst"));
        const pnglibconf_tf8 = cmd.captureStdOut();
        return b.addConfigHeader(.{
            .style = .{ .autoconf_undef = pnglibconf_tf8 },
            .include_path = "pnglibconf.h",
        }, .{});
    } else {
        return b.addConfigHeader(.{
            .style = .{ .autoconf_undef = options.pnglibconf_out },
            .include_path = "pnglibconf.h",
        }, .{});
    }
}

fn generatePngprefixH(
    b: *std.Build,
    options: struct {
        src_dir: std.Build.LazyPath,
        png_prefix: ?[]const u8,
        intprefix_out: std.Build.LazyPath,
        awk: *std.Build.Step.Compile,
    },
) *std.Build.Step.ConfigHeader {
    if (options.png_prefix) |png_prefix| {
        const cmd = b.addRunArtifact(options.awk);
        cmd.stdio = .{ .check = .empty };
        cmd.addArg(b.fmt("{{print \"#define\", $1, \"{s}\" $1}}", .{png_prefix}));
        cmd.addFileArg(options.intprefix_out);
        const pngprefix_tf1 = cmd.captureStdOut();
        return b.addConfigHeader(.{
            .style = .{ .autoconf_undef = pngprefix_tf1 },
            .include_path = "pngprefix.h",
        }, .{});
    } else {
        const wf = b.addWriteFiles();
        const pngprefix_tf1 = wf.add("pngprefix.tf1", "/* No libpng symbol prefix configured. */");
        return b.addConfigHeader(.{
            .style = .{ .autoconf_undef = pngprefix_tf1 },
            .include_path = "pngprefix.h",
        }, .{});
    }
}

fn generateOut(
    b: *std.Build,
    options: struct {
        flags: []const []const u8,
        src_dir: std.Build.LazyPath,
        config_h: ?*std.Build.Step.ConfigHeader,
        png_prefix: ?[]const u8 = null,
        input: std.Build.LazyPath,
        awk: *std.Build.Step.Compile,
        z: *std.Build.Step.Compile,
    },
) std.Build.LazyPath {
    const cc_cmd = b.addSystemCommand(&.{b.graph.zig_exe});
    cc_cmd.addArg("cc");
    cc_cmd.addArg("-E");
    for (options.flags) |flag| {
        cc_cmd.addArg(flag);
    }
    cc_cmd.addPrefixedDirectoryArg("-I", options.src_dir);
    cc_cmd.addPrefixedDirectoryArg("-I", options.z.getEmittedIncludeTree());
    if (options.config_h) |config_h| {
        cc_cmd.addPrefixedDirectoryArg("-I", config_h.getOutputDir());
        cc_cmd.addArg("-DHAVE_CONFIG_H");
    }

    cc_cmd.addArg(b.fmt("-DPNGLIB_LIBNAME=PNG{d}{d}_0", .{ 1, 6 }));
    cc_cmd.addArg(b.fmt("-DPNGLIB_VERSION={s}", .{"1.6.50"}));
    cc_cmd.addArg("-DPNG_NO_USE_READ_MACROS");
    cc_cmd.addArg("-DPNG_BUILDING_SYMBOL_TABLE");
    if (options.png_prefix) |png_prefix| {
        cc_cmd.addArg(b.fmt("-DPNG_PREFIX={s}", .{png_prefix}));
    }
    cc_cmd.addArg("-x");
    cc_cmd.addArg("c");
    cc_cmd.addFileArg(options.input);

    const awk_cmd = b.addRunArtifact(options.awk);
    awk_cmd.expectExitCode(0);
    awk_cmd.addArg("-f");
    awk_cmd.addFileArg(options.src_dir.path(b, "scripts/dfn.awk"));
    awk_cmd.addArg("out=/dev/stdout");
    awk_cmd.addFileArg(cc_cmd.captureStdOut());
    return awk_cmd.captureStdOut();
}

const lib_sources = .{
    "png.c",
    "pngerror.c",
    "pngget.c",
    "pngmem.c",
    "pngpread.c",
    "pngread.c",
    "pngrio.c",
    "pngrtran.c",
    "pngrutil.c",
    "pngset.c",
    "pngtrans.c",
    "pngwio.c",
    "pngwrite.c",
    "pngwtran.c",
    "pngwutil.c",
};
