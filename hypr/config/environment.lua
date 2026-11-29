-- uwsm = /.config/uwsm/env
-- NVIDIA config



----Force GBM as a backend----
hl.env("GBM_BACKEND", "nvidia-drm")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")


----Hardware acceleration----
hl.env("LIBVA_DRIVER_NAME", "nvidia") -- Hardware acceleration on NVIDIA GPUs


----Controls if G-Sync capable monitors should use Variable Refresh Rate (VRR)----
hl.env("__GL_GSYNC_ALLOWED", "1")
