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
set(LIBADC_SOURCES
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
    ${CMAKE_CURRENT_SOURCE_DIR}/read_input.F
    ${CMAKE_CURRENT_SOURCE_DIR}/cstart.F
    ${CMAKE_CURRENT_SOURCE_DIR}/hstart.F
    ${CMAKE_CURRENT_SOURCE_DIR}/timestep.F
    ${CMAKE_CURRENT_SOURCE_DIR}/vsmy.F
    ${CMAKE_CURRENT_SOURCE_DIR}/transport.F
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
    ${CMAKE_CURRENT_SOURCE_DIR}/normal_flow_boundary.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/subgridLookup.F
    ${CMAKE_CURRENT_SOURCE_DIR}/couple2baroclinic3D.F)

if(NETCDF_WORKING)
  set(LIBADC_SOURCES
      ${LIBADC_SOURCES}
      ${CMAKE_CURRENT_SOURCE_DIR}/owiwind_netcdf.F
      ${CMAKE_CURRENT_SOURCE_DIR}/netcdfio.F90
      ${CMAKE_CURRENT_SOURCE_DIR}/netcdf_error.F90)
endif()

if(XDMF_WORKING)
  set(LIBADC_SOURCES ${LIBADC_SOURCES} ${CMAKE_CURRENT_SOURCE_DIR}/xdmfio.F)
endif()

if(BUILD_LIBADCIRC_STATIC AND MPI_FOUND)

  add_library(libadcirc_static STATIC ${LIBADC_SOURCES})
  install(TARGETS libadcirc_static ARCHIVE DESTINATION lib)
  set_target_properties(libadcirc_static PROPERTIES OUTPUT_NAME "adcirc")

  # Configure compiler flags and link libraries
  adcirc_set_module_directory(libadcirc_static)
  target_link_libraries(
    libadcirc_static
    PRIVATE adcirc::compiler_flags
            adcirc::option_flags
            adcirc::link_libraries
            adcirc_mpi_interface)

  if(ADDITIONAL_FLAGS_ADCIRC)
    target_compile_options(libadcirc_static PRIVATE ${ADDITIONAL_FLAGS_ADCIRC})
  endif()
  set_target_properties(libadcirc_static PROPERTIES ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR})

  install(
    TARGETS libadcirc_static
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR})

endif()

if(BUILD_LIBADCIRC_SHARED AND MPI_FOUND)
  set(LIBADC_SHARED_SOURCES ${LIBADC_SOURCES})
  add_library(libadcirc_shared SHARED ${LIBADC_SHARED_SOURCES})

  # Configure compiler flags and link libraries
  adcirc_set_module_directory(libadcirc_shared)
  target_link_libraries(
    libadcirc_shared
    PRIVATE adcirc::compiler_flags
            adcirc::option_flags
            adcirc::link_libraries
            adcirc::mpi)

  if(ADDITIONAL_FLAGS_ADCIRC)
    target_compile_options(libadcirc_shared PRIVATE ${ADDITIONAL_FLAGS_ADCIRC})
  endif()

  set_target_properties(libadcirc_shared PROPERTIES OUTPUT_NAME "adcirc")

  set_property(TARGET libadcirc_shared PROPERTY POSITION_INDEPENDENT_CODE ON)

  if(APPLE)
    set_property(TARGET libadcirc_shared PROPERTY MACOSX_RPATH ON)
  endif()

  set_target_properties(libadcirc_shared PROPERTIES VERSION ${ADCIRC_VERSION_NUMERIC} SOVERSION ${ADCIRC_VERSION_MAJOR})
  write_basic_package_version_file(
    libadcircConfigVersion.cmake
    VERSION ${ADCIRC_VERSION_NUMERIC}
    COMPATIBILITY SameMajorVersion)

  install(
    TARGETS libadcirc_shared
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR})

  install(FILES ${CMAKE_CURRENT_BINARY_DIR}/libadcircConfigVersion.cmake DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake)

  if(${CMAKE_INSTALL_PREFIX} STREQUAL "/usr/local")
    install(
      CODE "EXECUTE_PROCESS (COMMAND \"${CMAKE_COMMAND}\" -E copy_directory \"${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/mod/libadcirc_shared\" \"${CMAKE_INSTALL_PREFIX}/include/adcirc\")"
    )
  else()
    install(
      CODE "EXECUTE_PROCESS (COMMAND \"${CMAKE_COMMAND}\" -E copy_directory \"${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/mod/libadcirc_shared\" \"${CMAKE_INSTALL_PREFIX}/include\")"
    )
  endif()

  # Conditionally enable strict compiler flags for developers
  enable_developer_mode(${LIBADC_SOURCES})

endif()
