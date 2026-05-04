if("$ENV{QNX_HOST}" STREQUAL "")
    message(FATAL_ERROR "QNX_HOST environment variable not found. Please set the variable to your host's build tools")
endif()
if("$ENV{QNX_TARGET}" STREQUAL "")
    message(FATAL_ERROR "QNX_TARGET environment variable not found. Please set the variable to the qnx target location")
endif()
 
set(QNX_HOST "$ENV{QNX_HOST}")
set(QNX_TARGET "$ENV{QNX_TARGET}")
 
message(STATUS "using QNX_HOST ${QNX_HOST}")
message(STATUS "using QNX_TARGET ${QNX_TARGET}")
 
set(QNX TRUE)
set(CMAKE_CXX_STANDARD 14)
set(CMAKE_SYSTEM_NAME QNX)
set(QNX_ARCH gcc_ntoaarch64le)
set(CMAKE_SYSTEM_PROCESSOR aarch64)
set(CMAKE_C_COMPILER ${QNX_HOST}/usr/bin/qcc)
set(CMAKE_CXX_COMPILER ${QNX_HOST}/usr/bin/q++)
set(CMAKE_ASM_COMPILER ${QNX_HOST}/usr/bin/qcc)
set(CMAKE_AR     "${QNX_HOST}/usr/bin/ntoaarch64-ar")
set(CMAKE_RANLIB "${QNX_HOST}/usr/bin/ntoaarch64-ranlib")
 
 
set(CMAKE_C_FLAGS_INIT
    "-V${QNX_ARCH} -D_XOPEN_SOURCE=700 -DAT_HWCAP2=26 \
     -include sys/elf.h -include sys/auxv.h -include elfdefinitions.h \
     -DElf64_auxv_t=auxv64_t -DAT_HWCAP=NT_GNU_HWCAP \
     ${EXTRA_CMAKE_C_FLAGS}")
 
set(CMAKE_CXX_FLAGS_INIT
    "-V${QNX_ARCH} -D_XOPEN_SOURCE=700 -DAT_HWCAP2=26 -std=gnu++11 -w \
     -include sys/elf.h -include sys/auxv.h -include elfdefinitions.h \
     -DElf64_auxv_t=auxv64_t -DAT_HWCAP=NT_GNU_HWCAP \
     ${EXTRA_CMAKE_CXX_FLAGS}")
 
 
set(CMAKE_ASM_FLAGS "${CMAKE_ASM_FLAGS} ${EXTRA_CMAKE_ASM_FLAGS}" CACHE STRING "asm_flags")
 
set(CMAKE_EXE_LINKER_FLAGS "${CMAsKE_EXE_LINKER_FLAGS} ${EXTRA_CMAKE_LINKER_FLAGS}" CACHE STRING "exe_linker_flags")
set(CMAKE_SHARED_LINKER_FLAGS "${CMAKE_SHARED_LINKER_FLAGS} ${EXTRA_CMAKE_LINKER_FLAGS}" CACHE STRING "so_linker_flags")
