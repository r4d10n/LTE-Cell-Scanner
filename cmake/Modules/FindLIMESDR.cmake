# - Find LIMESDR
# Find the native LIMESDR (LimeSuite) includes and library
# This module defines
#  LIMESDR_INCLUDE_DIR, where to find lime/LimeSuite.h, etc.
#  LIMESDR_LIBRARIES, the libraries needed to use LIMESDR.
#  LIMESDR_FOUND, If false, do not try to use LIMESDR.
# also defined, but not for general use are
#  LIMESDR_LIBRARY, where to find the LIMESDR library.

#MESSAGE("LIMESDR_DIR set to ${LIMESDR_DIR}" )

FIND_PATH(LIMESDR_INCLUDE_DIR lime/LimeSuite.h
  ${LIMESDR_DIR}/include
  /usr/local/include
  /usr/include
)

FIND_LIBRARY(LIMESDR_LIBRARY
  NAMES LimeSuite
  PATHS ${LIMESDR_DIR}/lib
  "${LIMESDR_DIR}\\win32\\lib"
  /usr/pkgs64/lib
  /usr/lib64
  /usr/lib/x86_64-linux-gnu/
  /usr/lib
  /usr/local/lib
  /usr/lib/arm-linux-gnueabihf
  /usr/lib/aarch64-linux-gnu
  NO_DEFAULT_PATH
)

IF (LIMESDR_LIBRARY AND LIMESDR_INCLUDE_DIR)
  SET(LIMESDR_LIBRARIES ${LIMESDR_LIBRARY})
  SET(LIMESDR_FOUND "YES")
ELSE (LIMESDR_LIBRARY AND LIMESDR_INCLUDE_DIR)
  SET(LIMESDR_FOUND "NO")
ENDIF (LIMESDR_LIBRARY AND LIMESDR_INCLUDE_DIR)

IF (LIMESDR_FOUND)
  IF (NOT LIMESDR_FIND_QUIETLY)
#    MESSAGE(STATUS "Found LIMESDR: ${LIMESDR_LIBRARIES}")
  ENDIF (NOT LIMESDR_FIND_QUIETLY)
ELSE (LIMESDR_FOUND)
  IF (LIMESDR_FIND_REQUIRED)
#    MESSAGE(FATAL_ERROR "Could not find LIMESDR library")
  ENDIF (LIMESDR_FIND_REQUIRED)
ENDIF (LIMESDR_FOUND)

# Deprecated declarations.
GET_FILENAME_COMPONENT (NATIVE_LIMESDR_LIB_PATH ${LIMESDR_LIBRARY} PATH)

MARK_AS_ADVANCED(
  LIMESDR_LIBRARY
  LIMESDR_INCLUDE_DIR
)
