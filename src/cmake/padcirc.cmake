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
if(NOT BUILD_PADCIRC OR NOT MPI_FOUND)
  return()
endif()

set(PADCIRC_SOURCES
    ${CMAKE_CURRENT_SOURCE_DIR}/sizes.F
    ${CMAKE_CURRENT_SOURCE_DIR}/constants.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/terminate.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/io.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/logging.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/KDTREE2/kdtree2.F
    ${CMAKE_CURRENT_SOURCE_DIR}/global.F
    ${CMAKE_CURRENT_SOURCE_DIR}/boundaries.F
    ${CMAKE_CURRENT_SOURCE_DIR}/global_3dvs.F
    ${CMAKE_CURRENT_SOURCE_DIR}/messenger.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/mesh.F
    ${CMAKE_CURRENT_SOURCE_DIR}/vew1d.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/harm.F
    ${CMAKE_CURRENT_SOURCE_DIR}/wind/vortex.F
    ${CMAKE_CURRENT_SOURCE_DIR}/wind.F
    ${CMAKE_CURRENT_SOURCE_DIR}/nws08.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/hashtable.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/owiwind.F
    ${CMAKE_CURRENT_SOURCE_DIR}/rs2.F
    ${CMAKE_CURRENT_SOURCE_DIR}/owi_ice.F
    ${CMAKE_CURRENT_SOURCE_DIR}/itpackv.F
    ${CMAKE_CURRENT_SOURCE_DIR}/nodalattr.F
    ${CMAKE_CURRENT_SOURCE_DIR}/globalio.F
    ${CMAKE_CURRENT_SOURCE_DIR}/subdomain.F
    ${CMAKE_CURRENT_SOURCE_DIR}/gwce.F
    ${CMAKE_CURRENT_SOURCE_DIR}/wetdry.F
    ${CMAKE_CURRENT_SOURCE_DIR}/momentum.F
    ${CMAKE_CURRENT_SOURCE_DIR}/control.F
    ${CMAKE_CURRENT_SOURCE_DIR}/writer.F
    ${CMAKE_CURRENT_SOURCE_DIR}/write_output.F
    ${CMAKE_CURRENT_SOURCE_DIR}/couple2swan.F
    ${CMAKE_CURRENT_SOURCE_DIR}/adcirc.F
    ${CMAKE_CURRENT_SOURCE_DIR}/weir_boundary.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/normal_flow_boundary.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/read_input.F
    ${CMAKE_CURRENT_SOURCE_DIR}/cstart.F
    ${CMAKE_CURRENT_SOURCE_DIR}/hstart.F
    ${CMAKE_CURRENT_SOURCE_DIR}/timestep.F
    ${CMAKE_CURRENT_SOURCE_DIR}/vsmy.F
    ${CMAKE_CURRENT_SOURCE_DIR}/transport.F
    ${CMAKE_CURRENT_SOURCE_DIR}/driver.F
    ${CMAKE_CURRENT_SOURCE_DIR}/sponge_layer.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/quadrature.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/couple2baroclinic3D.F
    ${CMAKE_CURRENT_SOURCE_DIR}/gl2loc_mapping.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/internaltide.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/astronomic.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/ephemerides.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/tidalpotential.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/sun.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/moon.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/sun_moon_system.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/subgridLookup.F)

if(NETCDF_WORKING)
  set(PADCIRC_SOURCES
      ${PADCIRC_SOURCES}
      ${CMAKE_CURRENT_SOURCE_DIR}/owiwind_netcdf.F
      ${CMAKE_CURRENT_SOURCE_DIR}/netcdfio.F90
      ${CMAKE_CURRENT_SOURCE_DIR}/netcdf_error.F90)
endif()

if(XDMF_WORKING)
  set(PADCIRC_SOURCES ${PADCIRC_SOURCES} ${CMAKE_CURRENT_SOURCE_DIR}/xdmfio.F)
endif()

add_executable(padcirc ${PADCIRC_SOURCES})

# Configure compiler flags and link libraries
adcirc_set_module_directory(padcirc)
target_link_libraries(
  padcirc
  PRIVATE adcirc::compiler_flags
          adcirc::option_flags
          adcirc::link_libraries
          adcirc::mpi)

if(ADDITIONAL_FLAGS_ADCIRC)
  target_compile_options(padcirc PRIVATE ${ADDITIONAL_FLAGS_ADCIRC})
endif()

install(TARGETS padcirc RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})

# Conditionally enable strict compiler flags for developers
enable_developer_mode(${PADCIRC_SOURCES})
