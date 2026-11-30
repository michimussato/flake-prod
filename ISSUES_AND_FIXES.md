<!-- TOC -->
* [Known Issues](#known-issues)
  * [Remote over SSHFS](#remote-over-sshfs)
  * [Houdini via Ayon Launcher](#houdini-via-ayon-launcher)
<!-- TOC -->

---

# Known Issues

## Remote over SSHFS

```
Addon preparation failed: 'kitsu'
An unexpected error occurred.
Traceback (most recent call last):
  File "/data/share/tools/AYON-deps/addons/core_1.9.12/ayon_core/addon/utils.py", line 114, in ensure_addons_are_process_context_ready
    addon.ensure_is_process_ready(process_context)
  File "/data/share/tools/AYON-deps/addons/kitsu_1.2.7/ayon_kitsu/addon.py", line 83, in ensure_is_process_ready
    if not validate_credentials(
           ^^^^^^^^^^^^^^^^^^^^^
  File "/data/share/tools/AYON-deps/addons/kitsu_1.2.7/ayon_kitsu/credentials.py", line 34, in validate_credentials
    validate_host(kitsu_url)
  File "/data/share/tools/AYON-deps/addons/kitsu_1.2.7/ayon_kitsu/credentials.py", line 65, in validate_host
    raise gazu.exception.HostException(f"Host '{kitsu_url}' is invalid.")
gazu.exception.HostException: Host 'http://192.168.178.15:4545/api' is invalid.
```

---

## Houdini via Ayon Launcher

```
Running /nix/store/63q6d44vsh55d3scq8fg5lrbyxwc5x13-glibc-2.42-103-bin/bin/ldd /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/houdini-bin...
	/lib64/ld-linux-x86-64.so.2 => /nix/store/pagq7gjgxqbi09g0091x2cxwq2kwxyx8-glibc-2.42-103/lib64/ld-linux-x86-64.so.2 (0x000076ef56e7f000)
	libAlembic_sidefx.so.1.8 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libAlembic_sidefx.so.1.8 (0x000076ef26a00000)
	libarchive.so.20 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libarchive.so.20 (0x000076ef47f36000)
	libasound.so.2 => /lib/libasound.so.2 (0x000076ef1a0d4000)
	libblosc.so.1 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libblosc.so.1 (0x000076ef49f40000)
	libbrotlicommon.so.1 => /nix/store/zr19j7qrr15ckzblirbs8x6iwhk06bfc-brotli-1.2.1-lib/lib/libbrotlicommon.so.1 (0x000076ef21fdd000)
	libbrotlidec.so.1 => /nix/store/zr19j7qrr15ckzblirbs8x6iwhk06bfc-brotli-1.2.1-lib/lib/libbrotlidec.so.1 (0x000076ef268b8000)
	libbz2.so.1.0 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libbz2.so.1.0 (0x000076ef53edf000)
	libbz2.so.1 => /nix/store/w76qjlna8qbmc1yn1xks1ydi5lnqc2as-bzip2-1.0.8/lib/libbz2.so.1 (0x000076ef268c7000)
	libcollada_dae.so => not found
	libcollada_dae.so => not found
	libcollada_dae.so => not found
	libcollada_dae.so => not found
	libcollada_dae.so => not found
	libcollada_dae.so => not found
	libcollada_dae.so => not found
	libcollada_dom.so => not found
	libcollada_dom.so => not found
	libcollada_dom.so => not found
	libcollada_dom.so => not found
	libcollada_dom.so => not found
	libcollada_dom.so => not found
	libcollada_dom.so => not found
	libcollada_LIBXMLPlugin.so => not found
	libcollada_LIBXMLPlugin.so => not found
	libcollada_LIBXMLPlugin.so => not found
	libcollada_LIBXMLPlugin.so => not found
	libcollada_LIBXMLPlugin.so => not found
	libcollada_LIBXMLPlugin.so => not found
	libcollada_LIBXMLPlugin.so => not found
	libcollada_stdErrPlugin.so => not found
	libcollada_stdErrPlugin.so => not found
	libcollada_stdErrPlugin.so => not found
	libcollada_stdErrPlugin.so => not found
	libcollada_stdErrPlugin.so => not found
	libcollada_stdErrPlugin.so => not found
	libcollada_stdErrPlugin.so => not found
	libcollada_STLDatabase.so => not found
	libcollada_STLDatabase.so => not found
	libcollada_STLDatabase.so => not found
	libcollada_STLDatabase.so => not found
	libcollada_STLDatabase.so => not found
	libcollada_STLDatabase.so => not found
	libcollada_STLDatabase.so => not found
	libcrypto.so.1.1 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libcrypto.so.1.1 (0x000076ef1e600000)
	libc.so.6 => /lib/libc.so.6 (0x000076ef19e00000)
	libdbus-1.so.3 => /lib/libdbus-1.so.3 (0x000076ef262ed000)
	libdl.so.2 => /lib/libdl.so.2 (0x000076ef53ef4000)
	libdwelf.so.2 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libdwelf.so.2 (0x000076ef48b54000)
	libevent_core-2.1.so.7 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libevent_core-2.1.so.7 (0x000076ef53f6f000)
	libevent_extra-2.1.so.7 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libevent_extra-2.1.so.7 (0x000076ef53f4a000)
	libexpat.so.1 => /lib/libexpat.so.1 (0x000076ef26fcd000)
	libfbxsdk.so => not found
	libfontconfig.so.1 => /lib/libfontconfig.so.1 (0x000076ef26f7b000)
	libfreetype.so.6 => /nix/store/jwcfy3587dszy1lq5bpbb7fwff02qj1p-freetype-2.14.3/lib/libfreetype.so.6 (0x000076ef19c44000)
	libfreetype.so.6 => not found
	libfreetype.so.6 => not found
	libfreetype.so.6 => not found
	libgcc_s.so.1 => /lib/libgcc_s.so.1 (0x000076ef375d3000)
	libGLdispatch.so.0 => /nix/store/270lhqjk19l9fbq4ya2j6cp39qkw111v-libglvnd-1.7.0/lib/libGLdispatch.so.0 (0x000076ef26347000)
	libGL.so.1 => /lib/libGL.so.1 (0x000076ef56d8e000)
	libGLX.so.0 => /nix/store/270lhqjk19l9fbq4ya2j6cp39qkw111v-libglvnd-1.7.0/lib/libGLX.so.0 (0x000076ef362f5000)
	libhboost_atomic-mt-x64.so.1.82.0 => not found
	libhboost_atomic-mt-x64.so.1.82.0 => not found
	libhboost_chrono-mt-x64.so.1.82.0 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libhboost_chrono-mt-x64.so.1.82.0 (0x000076ef4a68a000)
	libhboost_date_time-mt-x64.so.1.82.0 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libhboost_date_time-mt-x64.so.1.82.0 (0x000076ef4a680000)
	libhboost_filesystem-mt-x64.so.1.82.0 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libhboost_filesystem-mt-x64.so.1.82.0 (0x000076ef4656f000)
	libhboost_iostreams-mt-x64.so.1.82.0 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libhboost_iostreams-mt-x64.so.1.82.0 (0x000076ef5254f000)
	libhboost_program_options-mt-x64.so.1.82.0 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libhboost_program_options-mt-x64.so.1.82.0 (0x000076ef47e18000)
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_python311-mt-x64.so.1.82.0 => not found
	libhboost_regex-mt-x64.so.1.82.0 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libhboost_regex-mt-x64.so.1.82.0 (0x000076ef452d5000)
	libhboost_system-mt-x64.so.1.82.0 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libhboost_system-mt-x64.so.1.82.0 (0x000076ef4a685000)
	libhboost_thread-mt-x64.so.1.82.0 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libhboost_thread-mt-x64.so.1.82.0 (0x000076ef4991b000)
	libHoudiniAPPS1.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libHoudiniAPPS1.so (0x000076ef54f4d000)
	libHoudiniAPPS2.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libHoudiniAPPS2.so (0x000076ef54000000)
	libHoudiniAPPS3.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libHoudiniAPPS3.so (0x000076ef55000000)
	libHoudiniDEVICE.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libHoudiniDEVICE.so (0x000076ef56e22000)
	libHoudiniGEO.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libHoudiniGEO.so (0x000076ef27a00000)
	libHoudiniHAPIL.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libHoudiniHAPIL.so (0x000076ef54ec9000)
	libHoudiniHARD.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libHoudiniHARD.so (0x000076ef52600000)
	libHoudiniOP1.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libHoudiniOP1.so (0x000076ef37600000)
	libHoudiniOP2.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libHoudiniOP2.so (0x000076ef38800000)
	libHoudiniOP3.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libHoudiniOP3.so (0x000076ef43a00000)
	libHoudiniOP4.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libHoudiniOP4.so (0x000076ef44a00000)
	libHoudiniOPZ.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libHoudiniOPZ.so (0x000076ef45400000)
	libHoudiniPDG.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libHoudiniPDG.so (0x000076ef26400000)
	libHoudiniPRM.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libHoudiniPRM.so (0x000076ef27000000)
	libHoudiniSIM.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libHoudiniSIM.so (0x000076ef36400000)
	libHoudiniUI.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libHoudiniUI.so (0x000076ef52c00000)
	libHoudiniUSD.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libHoudiniUSD.so (0x000076ef43e00000)
	libHoudiniUT.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libHoudiniUT.so (0x000076ef22000000)
	libiconv.so.2 => not found
	libiconv.so.2 => not found
	libiconv.so.2 => not found
	libiconv.so.2 => not found
	libiconv.so.2 => not found
	libiconv.so.2 => not found
	libiconv.so.2 => not found
	libiconv.so.2 => not found
	libiconv.so.2 => not found
	libiconv.so.2 => not found
	libiconv.so.2 => not found
	libiconv.so.2 => not found
	libiconv.so.2 => not found
	libiconv.so.2 => not found
	libiconv.so.2 => not found
	libiconv.so.2 => not found
	libiconv.so.2 => not found
	libiconv.so.2 => not found
	libiconv.so.2 => not found
	libicudata.so.51 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libicudata.so.51 (0x000076ef46600000)
	libicui18n.so.51 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libicui18n.so.51 (0x000076ef47c00000)
	libicuuc.so.51 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libicuuc.so.51 (0x000076ef49084000)
	libIex_sidefx.so.31 => not found
	libIlmThread_sidefx.so.31 => not found
	libImath_sidefx.so.29 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libImath_sidefx.so.29 (0x000076ef48b01000)
	libjemalloc.so.1 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libjemalloc.so.1 (0x000076ef56e2f000)
	libjpeg.so.8 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libjpeg.so.8 (0x000076ef45322000)
	liblzma.so.5 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/liblzma.so.5 (0x000076ef4a6c5000)
	libmbedcrypto.so.12 => not found
	libmbedtls.so.18 => not found
	libmbedx509.so.4 => not found
	libm.so.6 => /lib/libm.so.6 (0x000076ef26908000)
	libnng.so.1 => not found
	libnspr4.so => /lib/libnspr4.so (0x000076ef279bb000)
	libnss3.so => /lib/libnss3.so (0x000076ef1a4bc000)
	libnssutil3.so => /lib/libnssutil3.so (0x000076ef36291000)
	libonnxruntime.so.1.17.1 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libonnxruntime.so.1.17.1 (0x000076ef1d400000)
	libOpenCL.so.1 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libOpenCL.so.1 (0x000076ef5253d000)
	libOpenColorIO_sidefx.so.2.3 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libOpenColorIO_sidefx.so.2.3 (0x000076ef1cc00000)
	libOpenEXRCore_sidefx.so.31 => not found
	libOpenEXR_sidefx.so.31 => not found
	libOpenImageIO_sidefx.so.2.3 => not found
	libOpenImageIO_Util_sidefx.so.2.3 => not found
	libopenvdb_sesi.so.11.0 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libopenvdb_sesi.so.11.0 (0x000076ef1ec00000)
	libosdCPU.so.3.6.0 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libosdCPU.so.3.6.0 (0x000076ef4993c000)
	libpci.so.3 => /lib/libpci.so.3 (0x000076ef279a5000)
	libplc4.so => /lib/libplc4.so (0x000076ef44871000)
	libplds4.so => /lib/libplds4.so (0x000076ef46533000)
	libpng16.so.16 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpng16.so.16 (0x000076ef4a6f0000)
	libPtex_sidefx.so.2.4 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libPtex_sidefx.so.2.4 (0x000076ef47b6c000)
	libpthread.so.0 => /lib/libpthread.so.0 (0x000076ef52536000)
	libpxr_arch.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_arch.so (0x000076ef448aa000)
	libpxr_ar.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_ar.so (0x000076ef4528f000)
	libpxr_cameraUtil.so => not found
	libpxr_cameraUtil.so => not found
	libpxr_cameraUtil.so => not found
	libpxr_cameraUtil.so => not found
	libpxr_cameraUtil.so => not found
	libpxr_cameraUtil.so => not found
	libpxr_cameraUtil.so => not found
	libpxr_cameraUtil.so => not found
	libpxr_cameraUtil.so => not found
	libpxr_cameraUtil.so => not found
	libpxr_geomUtil.so => not found
	libpxr_gf.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_gf.so (0x000076ef43d5f000)
	libpxr_hdar.so => not found
	libpxr_hdGp.so => not found
	libpxr_hdGp.so => not found
	libpxr_hdGp.so => not found
	libpxr_hdGp.so => not found
	libpxr_hdGp.so => not found
	libpxr_hdGp.so => not found
	libpxr_hdGp.so => not found
	libpxr_hdGp.so => not found
	libpxr_hdGp.so => not found
	libpxr_hd.so => not found
	libpxr_hd.so => not found
	libpxr_hd.so => not found
	libpxr_hd.so => not found
	libpxr_hd.so => not found
	libpxr_hd.so => not found
	libpxr_hd.so => not found
	libpxr_hd.so => not found
	libpxr_hd.so => not found
	libpxr_hd.so => not found
	libpxr_hf.so => not found
	libpxr_hf.so => not found
	libpxr_hf.so => not found
	libpxr_hf.so => not found
	libpxr_hf.so => not found
	libpxr_hf.so => not found
	libpxr_hf.so => not found
	libpxr_hf.so => not found
	libpxr_hf.so => not found
	libpxr_hf.so => not found
	libpxr_hio.so => not found
	libpxr_js.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_js.so (0x000076ef45269000)
	libpxr_kind.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_kind.so (0x000076ef49078000)
	libpxr_ndr.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_ndr.so (0x000076ef44878000)
	libpxr_pcp.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_pcp.so (0x000076ef1ca4f000)
	libpxr_plug.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_plug.so (0x000076ef43d03000)
	libpxr_pxOsd.so => not found
	libpxr_pxOsd.so => not found
	libpxr_pxOsd.so => not found
	libpxr_pxOsd.so => not found
	libpxr_pxOsd.so => not found
	libpxr_pxOsd.so => not found
	libpxr_pxOsd.so => not found
	libpxr_pxOsd.so => not found
	libpxr_pxOsd.so => not found
	libpxr_pxOsd.so => not found
	libpxr_sdf.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_sdf.so (0x000076ef1b800000)
	libpxr_sdr.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_sdr.so (0x000076ef439cb000)
	libpxr_tf.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_tf.so (0x000076ef1b400000)
	libpxr_trace.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_trace.so (0x000076ef43963000)
	libpxr_usdGeom.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_usdGeom.so (0x000076ef1aa15000)
	libpxr_usdHydra.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_usdHydra.so (0x000076ef47b51000)
	libpxr_usdImaging.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_usdImaging.so (0x000076ef1c400000)
	libpxr_usdLux.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_usdLux.so (0x000076ef438cf000)
	libpxr_usdRender.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_usdRender.so (0x000076ef387c9000)
	libpxr_usdRi.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_usdRi.so (0x000076ef38795000)
	libpxr_usdShade.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_usdShade.so (0x000076ef36329000)
	libpxr_usdSkel.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_usdSkel.so (0x000076ef1a869000)
	libpxr_usd.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_usd.so (0x000076ef1ac00000)
	libpxr_usdUtils.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_usdUtils.so (0x000076ef448f1000)
	libpxr_usdVolImaging.so => not found
	libpxr_usdVolImaging.so => not found
	libpxr_usdVolImaging.so => not found
	libpxr_usdVolImaging.so => not found
	libpxr_usdVolImaging.so => not found
	libpxr_usdVolImaging.so => not found
	libpxr_usdVolImaging.so => not found
	libpxr_usdVolImaging.so => not found
	libpxr_usdVolImaging.so => not found
	libpxr_usdVol.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_usdVol.so (0x000076ef38776000)
	libpxr_vt.so => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libpxr_vt.so (0x000076ef1a600000)
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpxr_work.so => not found
	libpython3.11.so.1.0 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../python/lib/libpython3.11.so.1.0 (0x000076ef1be00000)
	libQt5Core.so.5 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libQt5Core.so.5 (0x000076ef48000000)
	libQt5Gui.so.5 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libQt5Gui.so.5 (0x000076ef49200000)
	libQt5Network.so.5 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libQt5Network.so.5 (0x000076ef48600000)
	libQt5OpenGL.so.5 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libQt5OpenGL.so.5 (0x000076ef54ef2000)
	libQt5Positioning.so.5 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libQt5Positioning.so.5 (0x000076ef4a773000)
	libQt5PrintSupport.so.5 => not found
	libQt5QmlModels.so.5 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libQt5QmlModels.so.5 (0x000076ef49f7b000)
	libQt5Qml.so.5 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libQt5Qml.so.5 (0x000076ef48c00000)
	libQt5Quick.so.5 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libQt5Quick.so.5 (0x000076ef49a00000)
	libQt5QuickWidgets.so.5 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libQt5QuickWidgets.so.5 (0x000076ef54eb4000)
	libQt5Svg.so.5 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libQt5Svg.so.5 (0x000076ef53fa8000)
	libQt5WebChannel.so.5 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libQt5WebChannel.so.5 (0x000076ef52566000)
	libQt5WebEngineCore.so.5 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libQt5WebEngineCore.so.5 (0x000076ef4a800000)
	libQt5WebEngine.so.5 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libQt5WebEngine.so.5 (0x000076ef5258c000)
	libQt5WebEngineWidgets.so.5 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libQt5WebEngineWidgets.so.5 (0x000076ef53f00000)
	libQt5Widgets.so.5 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libQt5Widgets.so.5 (0x000076ef4a000000)
	libQt5X11Extras.so.5 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libQt5X11Extras.so.5 (0x000076ef54ead000)
	libresolv.so.2 => /lib/libresolv.so.2 (0x000076ef52bec000)
	librt.so.1 => /lib/librt.so.1 (0x000076ef53ef9000)
	libsmime3.so => /lib/libsmime3.so (0x000076ef362c6000)
	libsqlite3.so.0 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libsqlite3.so.0 (0x000076ef1ea4a000)
	libssl.so.1.1 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libssl.so.1.1 (0x000076ef47e84000)
	libstdc++.so.6 => /lib/libstdc++.so.6 (0x000076ef1a200000)
	libsystemd.so.0 => /nix/store/h1895wirl3hfgffjprp2fh3an7322i9g-systemd-minimal-260.5/lib/libsystemd.so.0 (0x000076ef19a00000)
	libtbbmalloc.so.2 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libtbbmalloc.so.2 (0x000076ef4a694000)
	libtbb.so.2 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libtbb.so.2 (0x000076ef4653e000)
	libtiff.so.5 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libtiff.so.5 (0x000076ef46594000)
	libutil.so.1 => /lib/libutil.so.1 (0x000076ef26f76000)
	libvulkan.so.1 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libvulkan.so.1 (0x000076ef48b80000)
	libX11.so.6 => /lib/libX11.so.6 (0x000076ef1d2b0000)
	libX11-xcb.so.1 => /lib/libX11-xcb.so.1 (0x000076ef43cf4000)
	libXau.so.6 => /nix/store/qqggyfvsv74b96r4d8nzp8may176b7mk-libxau-1.0.12/lib/libXau.so.6 (0x000076ef26f5e000)
	libxcb-dri3.so.0 => /lib/libxcb-dri3.so.0 (0x000076ef438b4000)
	libxcb.so.1 => /lib/libxcb.so.1 (0x000076ef268dc000)
	libXcomposite.so.1 => /lib/libXcomposite.so.1 (0x000076ef43cfe000)
	libXcursor.so.1 => /lib/libXcursor.so.1 (0x000076ef3873d000)
	libXdamage.so.1 => /lib/libXdamage.so.1 (0x000076ef43cf9000)
	libXdmcp.so.6 => /nix/store/4yc2qzzgxp4v7i6l6kdjjnsmrq5rlp7v-libxdmcp-1.1.5/lib/libXdmcp.so.6 (0x000076ef268b0000)
	libXext.so.6 => /nix/store/c7fkhgdpdnr4xdlxmv68cp6hc05azc9d-libxext-1.3.7/lib/libXext.so.6 (0x000076ef45254000)
	libXfixes.so.3 => /lib/libXfixes.so.3 (0x000076ef438c7000)
	libXi.so.6 => /lib/libXi.so.6 (0x000076ef3627d000)
	libxkbcommon.so.0 => /lib/libxkbcommon.so.0 (0x000076ef1e9ea000)
	libxml2.so.2 => not found
	libxml2.so.2 => not found
	libxml2.so.2 => not found
	libxml2.so.2 => not found
	libxml2.so.2 => not found
	libxml2.so.2 => not found
	libxml2.so.2 => not found
	libxml2.so.2 => not found
	libxml2.so.2 => not found
	libxml2.so.2 => not found
	libxml2.so.2 => not found
	libxml2.so.2 => not found
	libxml2.so.2 => not found
	libxml2.so.2 => not found
	libxml2.so.2 => not found
	libxml2.so.2 => not found
	libxml2.so.2 => not found
	libxml2.so.2 => not found
	libxml2.so.2 => not found
	libXrandr.so.2 => /lib/libXrandr.so.2 (0x000076ef3874a000)
	libXrender.so.1 => /lib/libXrender.so.1 (0x000076ef438bb000)
	libxslt.so.1 => /data/share/tools/houdini-20.5.684-linux_x86_64_gcc11.2/bin/../dsolib/libxslt.so.1 (0x000076ef4a731000)
	libXss.so.1 => /lib/libXss.so.1 (0x000076ef36278000)
	libXtst.so.6 => /lib/libXtst.so.6 (0x000076ef38735000)
	libz.so.1 => /lib/libz.so.1 (0x000076ef38757000)
	libzstd.so.1 => /lib/libzstd.so.1 (0x000076ef19d2b000)
	linux-vdso.so.1 (0x000076ef56e7d000)
```

First, launched Blender 4-4-3-ayon-wrapper, then Nuke 15-1v1-ayon-wrapper, then Houdini 20-5-684-ayon-wrapper.
Could be just a network issue. Keep an eye on this.

-> Has not happened again since.

---
