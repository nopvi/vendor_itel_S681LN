LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),S681LN)

endif

ifeq ($(TARGET_DEVICE),S681LN)
$(TARGET_OUT_VENDOR)/lib/hw/vulkan.ums9230.so: $(TARGET_OUT_VENDOR)/lib/egl/libGLES_mali.so
	@mkdir -p $(dir $@)
	$(hide) ln -sf ../egl/libGLES_mali.so $@
ALL_DEFAULT_INSTALLED_MODULES += $(TARGET_OUT_VENDOR)/lib/hw/vulkan.ums9230.so

$(TARGET_OUT_VENDOR)/lib/libOpenCL.so: $(TARGET_OUT_VENDOR)/lib/libOpenCL.so.1.2
	@mkdir -p $(dir $@)
	$(hide) ln -sf libOpenCL.so.1.2 $@
ALL_DEFAULT_INSTALLED_MODULES += $(TARGET_OUT_VENDOR)/lib/libOpenCL.so

$(TARGET_OUT_VENDOR)/lib/libOpenCL.so.1: $(TARGET_OUT_VENDOR)/lib/libOpenCL.so.1.2
	@mkdir -p $(dir $@)
	$(hide) ln -sf libOpenCL.so.1.2 $@
ALL_DEFAULT_INSTALLED_MODULES += $(TARGET_OUT_VENDOR)/lib/libOpenCL.so.1

$(TARGET_OUT_VENDOR)/lib/libOpenCL.so.1.1: $(TARGET_OUT_VENDOR)/lib/libOpenCL.so.1.2
	@mkdir -p $(dir $@)
	$(hide) ln -sf libOpenCL.so.1.2 $@
ALL_DEFAULT_INSTALLED_MODULES += $(TARGET_OUT_VENDOR)/lib/libOpenCL.so.1.1

$(TARGET_OUT_VENDOR)/lib/libOpenCL.so.1.2: $(TARGET_OUT_VENDOR)/lib/libGLES_mali_cl.so
	@mkdir -p $(dir $@)
	$(hide) ln -sf libGLES_mali_cl.so $@
ALL_DEFAULT_INSTALLED_MODULES += $(TARGET_OUT_VENDOR)/lib/libOpenCL.so.1.2

$(TARGET_OUT_VENDOR)/lib64/hw/vulkan.ums9230.so: $(TARGET_OUT_VENDOR)/lib64/egl/libGLES_mali.so
	@mkdir -p $(dir $@)
	$(hide) ln -sf ../egl/libGLES_mali.so $@
ALL_DEFAULT_INSTALLED_MODULES += $(TARGET_OUT_VENDOR)/lib64/hw/vulkan.ums9230.so

$(TARGET_OUT_VENDOR)/lib64/libOpenCL.so: $(TARGET_OUT_VENDOR)/lib64/libOpenCL.so.1.2
	@mkdir -p $(dir $@)
	$(hide) ln -sf libOpenCL.so.1.2 $@
ALL_DEFAULT_INSTALLED_MODULES += $(TARGET_OUT_VENDOR)/lib64/libOpenCL.so

$(TARGET_OUT_VENDOR)/lib64/libOpenCL.so.1: $(TARGET_OUT_VENDOR)/lib64/libOpenCL.so.1.2
	@mkdir -p $(dir $@)
	$(hide) ln -sf libOpenCL.so.1.2 $@
ALL_DEFAULT_INSTALLED_MODULES += $(TARGET_OUT_VENDOR)/lib64/libOpenCL.so.1

$(TARGET_OUT_VENDOR)/lib64/libOpenCL.so.1.1: $(TARGET_OUT_VENDOR)/lib64/libOpenCL.so.1.2
	@mkdir -p $(dir $@)
	$(hide) ln -sf libOpenCL.so.1.2 $@
ALL_DEFAULT_INSTALLED_MODULES += $(TARGET_OUT_VENDOR)/lib64/libOpenCL.so.1.1

$(TARGET_OUT_VENDOR)/lib64/libOpenCL.so.1.2: $(TARGET_OUT_VENDOR)/lib64/libGLES_mali_cl.so
	@mkdir -p $(dir $@)
	$(hide) ln -sf libGLES_mali_cl.so $@
ALL_DEFAULT_INSTALLED_MODULES += $(TARGET_OUT_VENDOR)/lib64/libOpenCL.so.1.2

endif
