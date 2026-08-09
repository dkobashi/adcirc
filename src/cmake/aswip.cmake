# ######################################################################################################################
#
# ADCIRC - The ADvanced CIRCulation model Copyright (C) 1994-2025 R.A. Luettich, Jr., J.J. Westerink
#
# This program is free software: you can redistribute it and/or modify it under the terms of the GNU Lesser General
# Public License as published by the Free Software Foundation, either version 3 of the License, or (at your option) any
# later version.
#
# This program is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied
# warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License for more details.
#
# You should have received a copy of the GNU Lesser General Public License along with this program.  If not, see
# <http://www.gnu.org/licenses/>.
#
# ######################################################################################################################
if(NOT BUILD_ASWIP)
  return()
endif()

set(ASWIP_SOURCES
    ${CMAKE_CURRENT_SOURCE_DIR}/sizes.F
    ${CMAKE_CURRENT_SOURCE_DIR}/constants.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/terminate.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/io.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/logging.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/global.F
    ${CMAKE_CURRENT_SOURCE_DIR}/global_3dvs.F
    ${CMAKE_CURRENT_SOURCE_DIR}/boundaries.F
    ${CMAKE_CURRENT_SOURCE_DIR}/hashtable.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/internaltide.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/nodalattr.F
    ${CMAKE_CURRENT_SOURCE_DIR}/mesh.F
    ${CMAKE_CURRENT_SOURCE_DIR}/wind.F
    ${CMAKE_CURRENT_SOURCE_DIR}/nws08.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/owiwind.F
    ${CMAKE_CURRENT_SOURCE_DIR}/subgridLookup.F
    ${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/KDTREE2/kdtree2.F
    ${CMAKE_CURRENT_SOURCE_DIR}/owi_ice.F
    ${CMAKE_CURRENT_SOURCE_DIR}/wind/vortex.F
    ${CMAKE_CURRENT_SOURCE_DIR}/wind/aswip.F)

if(NETCDF_WORKING)
  set(ASWIP_SOURCES ${ASWIP_SOURCES} ${CMAKE_CURRENT_SOURCE_DIR}/owiwind_netcdf.F
                    ${CMAKE_CURRENT_SOURCE_DIR}/netcdf_error.F90)
endif()

add_executable(aswip ${ASWIP_SOURCES})

# Configure compiler flags and link libraries
adcirc_set_module_directory(aswip)
target_link_libraries(aswip PRIVATE adcirc::compiler_flags adcirc::option_flags adcirc::link_libraries)

if(ADDITIONAL_FLAGS_ASWIP)
  target_compile_options(aswip PRIVATE ${ADDITIONAL_FLAGS_ASWIP})
endif()

install(TARGETS aswip RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
