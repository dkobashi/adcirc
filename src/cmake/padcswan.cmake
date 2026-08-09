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
if(NOT BUILD_PADCSWAN
   OR NOT MPI_FOUND
   OR NOT PERL_FOUND)
  return()
endif()

set(SWAN1PARALLEL_SOURCES
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/swmod1.f
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/swmod2.f
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanSpectPart.f
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/m_constants.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/m_fileio.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/serv_xnl4v5.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/mod_xnl4v5.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanGriddata.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanGridobjects.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanCompdata.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/couple2adcirc.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SdsBabanin.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanIEM.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanBraggScat.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanQCM.f90)

set(SWAN2PARALLEL_SOURCES
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/swanmain.f
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/swanpre1.f
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/swanpre2.f
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/swancom1.f
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/swancom2.f
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/swancom3.f
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/swancom4.f
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/swancom5.f
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/swanout1.f
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/swanout2.f
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/swanser.f
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/swanparll.f
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanReadGrid.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanReadADCGrid.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanReadTriangleGrid.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanReadEasymeshGrid.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanInitCompGrid.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanCheckGrid.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanCreateEdges.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanGridTopology.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanGridVert.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanGridCell.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanGridFace.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanPrintGridInfo.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanFindPoint.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanPointinMesh.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanBpntlist.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanPrepComp.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanVertlist.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanCompUnstruc.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanDispParm.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanPropvelX.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanSweepSel.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanPropvelS.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanTranspAc.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanTranspX.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanDiffPar.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanGSECorr.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanGradDepthorK.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanGradVel.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanInterpolatePoint.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanInterpolateAc.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanInterpolateOutput.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanConvAccur.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanConvStopc.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanFindObstacles.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanCrossObstacle.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanComputeForce.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanIntgratSpc.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanBndStruc.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanReadfort18.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanPunCollect.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanSumOverNodes.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanMinOverNodes.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanMaxOverNodes.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanVTKWriteHeader.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanVTKWriteData.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/SwanVTKPDataSets.f90
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/ocpids.f
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/ocpcre.f
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/ocpmix.f
    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source/fftpack51.f90)

set(PADCSWAN1_SOURCES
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
    ${CMAKE_CURRENT_SOURCE_DIR}/write_output.F
    ${CMAKE_CURRENT_SOURCE_DIR}/writer.F
    ${CMAKE_CURRENT_SOURCE_DIR}/couple2swan.F
    ${CMAKE_CURRENT_SOURCE_DIR}/subdomain.F
    ${CMAKE_CURRENT_SOURCE_DIR}/sponge_layer.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/quadrature.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/couple2baroclinic3D.F
    ${CMAKE_CURRENT_SOURCE_DIR}/gl2loc_mapping.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/subgridLookup.F
    ${CMAKE_CURRENT_SOURCE_DIR}/wetdry.F
    ${CMAKE_CURRENT_SOURCE_DIR}/gwce.F
    ${CMAKE_CURRENT_SOURCE_DIR}/momentum.F
    ${CMAKE_CURRENT_SOURCE_DIR}/internaltide.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/ephemerides.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/tidalpotential.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/astronomic.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/sun.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/moon.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/sun_moon_system.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/control.F
    ${CMAKE_CURRENT_SOURCE_DIR}/normal_flow_boundary.F90)

set(PADCSWAN_SOURCES
    ${CMAKE_CURRENT_SOURCE_DIR}/adcirc.F
    ${CMAKE_CURRENT_SOURCE_DIR}/weir_boundary.F90
    ${CMAKE_CURRENT_SOURCE_DIR}/read_input.F
    ${CMAKE_CURRENT_SOURCE_DIR}/cstart.F
    ${CMAKE_CURRENT_SOURCE_DIR}/hstart.F
    ${CMAKE_CURRENT_SOURCE_DIR}/timestep.F
    ${CMAKE_CURRENT_SOURCE_DIR}/vsmy.F
    ${CMAKE_CURRENT_SOURCE_DIR}/transport.F
    ${CMAKE_CURRENT_SOURCE_DIR}/driver.F)

if(NETCDF_WORKING)
  set(PADCSWAN1_SOURCES
      ${PADCSWAN1_SOURCES}
      ${CMAKE_CURRENT_SOURCE_DIR}/owiwind_netcdf.F
      ${CMAKE_CURRENT_SOURCE_DIR}/netcdfio.F90
      ${CMAKE_CURRENT_SOURCE_DIR}/netcdf_error.F90)
endif()

if(XDMF_WORKING)
  set(PADCSWAN1_SOURCES ${PADCSWAN1_SOURCES} ${CMAKE_CURRENT_SOURCE_DIR}/xdmfio.F)
endif()

# ...SWAN Configuration
adcirc_swan_configure_padcswan()

set_directory_properties(PROPERTIES ADDITIONAL_MAKE_CLEAN_FILES
                                    ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/swan_parallel_source)

add_library(templib_swan1parallel OBJECT ${SWAN1PARALLEL_SOURCES})
add_library(templib_swan2parallel OBJECT ${SWAN2PARALLEL_SOURCES})
add_library(templib_padcswan1 OBJECT ${PADCSWAN1_SOURCES})
add_executable(padcswan ${PADCSWAN_SOURCES})

add_dependencies(templib_swan1parallel generate_swan_parallel_sources)
add_dependencies(templib_swan2parallel generate_swan_parallel_sources)

# Configure SWAN object libraries
adcirc_set_module_directory(templib_swan1parallel)
adcirc_set_module_directory(templib_swan2parallel)
target_link_libraries(templib_swan1parallel PRIVATE adcirc::swan_compiler_flags adcirc::mpi)
target_link_libraries(templib_swan2parallel PRIVATE adcirc::swan_compiler_flags adcirc::mpi)

if(ADDITIONAL_FLAGS_SWAN)
  target_compile_options(templib_swan1parallel PRIVATE ${ADDITIONAL_FLAGS_SWAN})
  target_compile_options(templib_swan2parallel PRIVATE ${ADDITIONAL_FLAGS_SWAN})
endif()

# Configure ADCIRC+SWAN object library
adcirc_set_module_directory(templib_padcswan1)
target_link_libraries(
  templib_padcswan1
  PRIVATE adcirc::compiler_flags
          adcirc::option_flags
          adcirc::link_libraries
          adcirc::mpi)

if(ADDITIONAL_FLAGS_ADCIRC)
  target_compile_options(templib_padcswan1 PRIVATE ${ADDITIONAL_FLAGS_ADCIRC})
endif()

# Configure padcswan executable
adcirc_set_module_directory(padcswan)
target_link_libraries(
  padcswan
  PRIVATE adcirc::compiler_flags
          adcirc::option_flags
          adcirc::link_libraries
          adcirc::mpi)

if(ADDITIONAL_FLAGS_ADCIRC)
  target_compile_options(padcswan PRIVATE ${ADDITIONAL_FLAGS_ADCIRC})
endif()

target_compile_definitions(templib_padcswan1 PRIVATE CSWAN)
target_compile_definitions(padcswan PRIVATE CSWAN)

target_include_directories(templib_padcswan1 PRIVATE ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/mod/templib_swan1parallel)
target_include_directories(templib_swan2parallel PRIVATE ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/mod/templib_padcswan1)
target_include_directories(templib_swan2parallel
                           PRIVATE ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/mod/templib_swan1parallel)
target_include_directories(padcswan PRIVATE ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/mod/templib_padcswan1)
target_include_directories(padcswan PRIVATE ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/mod/templib_swan1parallel)
target_include_directories(padcswan PRIVATE ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/mod/templib_swan2parallel)

target_link_libraries(templib_swan2parallel PRIVATE templib_swan1parallel templib_padcswan1)
target_link_libraries(templib_padcswan1 PRIVATE templib_swan1parallel)
target_link_libraries(padcswan PRIVATE templib_swan2parallel templib_padcswan1 templib_swan1parallel)

install(TARGETS padcswan RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})

# Conditionally enable strict compiler flags for developers
enable_developer_mode(${PADCSWAN1_SOURCES})
enable_developer_mode(${PADCSWAN_SOURCES})
