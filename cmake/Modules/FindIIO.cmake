# - Find IIO
# Find the native IIO (libiio for PlutoSDR) includes and library
# This module defines
#  IIO_INCLUDE_DIR, where to find iio.h, etc.
#  IIO_LIBRARIES, the libraries needed to use IIO.
#  IIO_FOUND, If false, do not try to use IIO.
# also defined, but not for general use are
#  IIO_LIBRARY, where to find the IIO library.

#MESSAGE("IIO_DIR set to ${IIO_DIR}" )

FIND_PATH(IIO_INCLUDE_DIR iio.h
  ${IIO_DIR}/include
  /usr/local/include
  /usr/include
)

FIND_LIBRARY(IIO_LIBRARY
  NAMES iio
  PATHS ${IIO_DIR}/lib
  "${IIO_DIR}\\win32\\lib"
  /usr/pkgs64/lib
  /usr/lib64
  /usr/lib/x86_64-linux-gnu/
  /usr/lib
  /usr/local/lib
  /usr/lib/arm-linux-gnueabihf
  /usr/lib/aarch64-linux-gnu
  NO_DEFAULT_PATH
)

IF (IIO_LIBRARY AND IIO_INCLUDE_DIR)
  SET(IIO_LIBRARIES ${IIO_LIBRARY})
  SET(IIO_FOUND "YES")
ELSE (IIO_LIBRARY AND IIO_INCLUDE_DIR)
  SET(IIO_FOUND "NO")
ENDIF (IIO_LIBRARY AND IIO_INCLUDE_DIR)

IF (IIO_FOUND)
  IF (NOT IIO_FIND_QUIETLY)
#    MESSAGE(STATUS "Found IIO: ${IIO_LIBRARIES}")
  ENDIF (NOT IIO_FIND_QUIETLY)
ELSE (IIO_FOUND)
  IF (IIO_FIND_REQUIRED)
#    MESSAGE(FATAL_ERROR "Could not find IIO library")
  ENDIF (IIO_FIND_REQUIRED)
ENDIF (IIO_FOUND)

# Deprecated declarations.
GET_FILENAME_COMPONENT (NATIVE_IIO_LIB_PATH ${IIO_LIBRARY} PATH)

MARK_AS_ADVANCED(
  IIO_LIBRARY
  IIO_INCLUDE_DIR
)
