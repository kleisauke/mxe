# This file is part of MXE. See LICENSE.md for licensing information.

PKG             := imath
$(PKG)_WEBSITE  := https://github.com/AcademySoftwareFoundation/Imath
$(PKG)_IGNORE   :=
$(PKG)_VERSION  := 3.2.3
$(PKG)_CHECKSUM := 72f498e7073890a2a1b870e453908a07c9725f9d1384527043a38578bfb4ef31
$(PKG)_GH_CONF  := AcademySoftwareFoundation/Imath/releases,v
$(PKG)_SUBDIR   := Imath-$($(PKG)_VERSION)
$(PKG)_FILE     := Imath-$($(PKG)_VERSION).tar.gz
$(PKG)_DEPS     := cc

define $(PKG)_BUILD
    mkdir -p '$(BUILD_DIR)'
    cd '$(BUILD_DIR)' && '$(TARGET)-cmake' '$(SOURCE_DIR)' \
        -DBUILD_SHARED_LIBS=$(CMAKE_SHARED_BOOL) \
        -DCMAKE_INSTALL_PREFIX='$(PREFIX)/$(TARGET)' \
        -DCMAKE_BUILD_TYPE=Release
    $(MAKE) -C '$(BUILD_DIR)' -j '$(JOBS)'
    $(MAKE) -C '$(BUILD_DIR)' -j 1 install

    '$(TARGET)-g++' \
        '$(TEST_FILE)' -o '$(PREFIX)/$(TARGET)/bin/test-imath.exe' \
        `'$(TARGET)-pkg-config' Imath --cflags --libs`

endef
