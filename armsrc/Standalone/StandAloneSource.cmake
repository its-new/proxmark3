# --------------------- Standalone Source Files  ---------------------

set(DIR_STANDALONE ${CMAKE_CURRENT_LIST_DIR})
set(SRC_STANDALONE "${DIR_STANDALONE}/placeholder.c")

# Check which standalone mode is selected, and set the corresponding source file.
if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_LF_SKELETON")
    set(SRC_STANDALONE "${DIR_STANDALONE}/lf_skeleton.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_LF_EM4100EMUL")
    set(SRC_STANDALONE "${DIR_STANDALONE}/lf_em4100emul.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_LF_EM4100RSWB")
    set(SRC_STANDALONE "${DIR_STANDALONE}/lf_em4100rswb.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_LF_EM4100RSWW")
    set(SRC_STANDALONE "${DIR_STANDALONE}/lf_em4100rsww.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_LF_EM4100RWC")
    set(SRC_STANDALONE "${DIR_STANDALONE}/lf_em4100rwc.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_LF_HIDBRUTE")
    set(SRC_STANDALONE "${DIR_STANDALONE}/lf_hidbrute.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_LF_HIDFCBRUTE")
    set(SRC_STANDALONE "${DIR_STANDALONE}/lf_hidfcbrute.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_LF_ICEHID")
    set(SRC_STANDALONE "${DIR_STANDALONE}/lf_icehid.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_LF_MULTIHID")
    set(SRC_STANDALONE "${DIR_STANDALONE}/lf_multihid.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_LF_NEDAP_SIM")
    set(SRC_STANDALONE "${DIR_STANDALONE}/lf_nedap_sim.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_LF_NEXID")
    set(SRC_STANDALONE "${DIR_STANDALONE}/lf_nexid.c" "${DIR_STANDALONE}/../../common/lfnexwatch.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_LF_SAMYRUN")
    set(SRC_STANDALONE "${DIR_STANDALONE}/lf_samyrun.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_LF_PROXBRUTE")
    set(SRC_STANDALONE "${DIR_STANDALONE}/lf_proxbrute.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_LF_PROX2BRUTE")
    set(SRC_STANDALONE "${DIR_STANDALONE}/lf_prox2brute.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_LF_THAREXDE")
    set(SRC_STANDALONE "${DIR_STANDALONE}/lf_tharexde.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_14ASNIFF")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_14asniff.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_14BSNIFF")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_14bsniff.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_15SNIFF")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_15sniff.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_GDB_GATEWAY")
    set(SRC_STANDALONE "${DIR_STANDALONE}/gdb_gateway.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_15SIM")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_15sim.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_AVEFUL")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_aveful.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_BOG")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_bog.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_CARDHOPPER")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_cardhopper.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_COLIN")
    set(SRC_STANDALONE
        "${DIR_STANDALONE}/vtsend.c"
        "${DIR_STANDALONE}/hf_colin.c"
        "${DIR_STANDALONE}/frozen.c"
        "${DIR_STANDALONE}/nprintf.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_CRAFTBYTE")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_craftbyte.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_ICECLASS")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_iceclass.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_LEGIC")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_legic.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_LEGIC_RDV4")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_legic_rdv4.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_LEGICSIM")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_legicsim.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_MATTYRUN")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_mattyrun.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_MFCSIM")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_mfcsim.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_MSDSAL")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_msdsal.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_REBLAY")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_reblay.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_TCPRST")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_tcprst.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_TMUDFORD")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_tmudford.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_UNISNIFF")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_unisniff.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_YOUNG")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_young.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_ST25_TEAROFF")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_st25_tearoff.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_HF_EMVPNG")
    set(SRC_STANDALONE "${DIR_STANDALONE}/hf_emvpng.c")
endif ()

if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_DANKARMULTI")
    set(SRC_STANDALONE "${DIR_STANDALONE}/dankarmulti.c")
endif ()

# --------------------- Modes without a block above, and ULTRAMULTI ---------------------

# Extra source files a mode needs besides <mode name in lowercase>.c, read from
# Makefile.inc (STANDALONE_EXTRA_SRC_<MODE> = ...), so they are listed once for both builds.
set(STANDALONE_MAKEFILE_INC ${DIR_STANDALONE}/Makefile.inc)
set_property(DIRECTORY APPEND PROPERTY CMAKE_CONFIGURE_DEPENDS ${STANDALONE_MAKEFILE_INC})

# Sets 'out' to the full paths of the sources of 'mode': its own file and its extra files.
# Files are searched like the Makefile's VPATH: Standalone/, armsrc/, common/.
function(pm3_standalone_sources mode out)
    string(TOLOWER ${mode} file)
    pm3_read_make_list(${STANDALONE_MAKEFILE_INC} STANDALONE_EXTRA_SRC_${mode} extra)
    set(result)
    foreach (f IN ITEMS ${file}.c ${extra})
        foreach (dir IN ITEMS ${DIR_STANDALONE} ${DIR_STANDALONE}/.. ${DIR_STANDALONE}/../../common)
            if (EXISTS ${dir}/${f})
                list(APPEND result ${dir}/${f})
                break()
            endif ()
        endforeach ()
    endforeach ()
    set(${out} ${result} PARENT_SCOPE)
endfunction()

# A valid mode without a block of its own above: <mode>.c and its extra sources.
if (STANDALONE_UPPER AND ("${SRC_STANDALONE}" STREQUAL "${DIR_STANDALONE}/placeholder.c"))
    pm3_standalone_sources(${STANDALONE_UPPER} SRC_STANDALONE)
    if (NOT SRC_STANDALONE)
        message(FATAL_ERROR "No source file found for standalone mode ${STANDALONE_UPPER}")
    endif ()
endif ()

# ULTRAMULTI: every mode of STANDALONE_MODES (Makefile.hal), except STANDALONE_ULTRAMULTI_IGNORE
# and the modes this platform cannot support. Each mode's RunMod/ModInfo are renamed to
# RunMod_<file>/ModInfo_<file> for its source file, and ultramulti.c includes the mode table
# generated by ultramulti_gen.sh. Mirrors armsrc/Makefile and Standalone/Makefile.inc.
if ("${APP_CFLAGS}" MATCHES "WITH_STANDALONE_ULTRAMULTI")
    set(ULTRAMULTI_MODES ${STANDALONE_MODES})
    macro(ultramulti_drop)
        if (NOT "${ARGN}" STREQUAL "")
            list(REMOVE_ITEM ULTRAMULTI_MODES ${ARGN})
        endif ()
    endmacro()
    ultramulti_drop(${STANDALONE_ULTRAMULTI_IGNORE})
    if (NOT "${APP_CFLAGS}" MATCHES "-DWITH_FLASH(;|$)")
        ultramulti_drop(${STANDALONE_MODES_REQ_FLASH})
    endif ()
    if (NOT "${APP_CFLAGS}" MATCHES "-DWITH_SMARTCARD(;|$)")
        ultramulti_drop(${STANDALONE_MODES_REQ_SMARTCARD})
    endif ()
    if (NOT "${APP_CFLAGS}" MATCHES "-DWITH_FPC_USART_HOST(;|$)")
        ultramulti_drop(${STANDALONE_MODES_REQ_BT})
    endif ()
    if (NOT "${APP_CFLAGS}" MATCHES "-DPM5(;|$)")
        ultramulti_drop(${STANDALONE_MODES_REQ_PM5})
    endif ()
    message(STATUS "ULTRAMULTI_MODES = ${ULTRAMULTI_MODES}")

    set(ULTRAMULTI_MODE_SRC)
    set(ULTRAMULTI_EXTRA_SRC)
    foreach (mode IN LISTS ULTRAMULTI_MODES)
        string(TOLOWER ${mode} file)
        pm3_standalone_sources(${mode} mode_src)
        list(POP_FRONT mode_src own_src)
        if (NOT own_src)
            message(FATAL_ERROR "No source file found for standalone mode ${mode}")
        endif ()
        set_source_files_properties(${own_src} PROPERTIES
            COMPILE_DEFINITIONS "RunMod=RunMod_${file};ModInfo=ModInfo_${file}")
        list(APPEND ULTRAMULTI_MODE_SRC ${own_src})
        list(APPEND ULTRAMULTI_EXTRA_SRC ${mode_src})
    endforeach ()
    list(REMOVE_DUPLICATES ULTRAMULTI_EXTRA_SRC)

    set(ULTRAMULTI_HEADER ${CMAKE_CURRENT_BINARY_DIR}/ultramulti_modes.h)
    add_custom_command(
        OUTPUT ${ULTRAMULTI_HEADER}
        COMMAND sh ${DIR_STANDALONE}/ultramulti_gen.sh ${DIR_STANDALONE} ${DEFAULT_STANDALONE} ${ULTRAMULTI_MODES} > ${ULTRAMULTI_HEADER}
        DEPENDS ${DIR_STANDALONE}/ultramulti_gen.sh ${ULTRAMULTI_MODE_SRC} ${STANDALONE_MAKEFILE_HAL}
        COMMENT "Generating ultramulti_modes.h"
    )
    set_source_files_properties(${DIR_STANDALONE}/ultramulti.c PROPERTIES
        OBJECT_DEPENDS ${ULTRAMULTI_HEADER}
        INCLUDE_DIRECTORIES ${CMAKE_CURRENT_BINARY_DIR})

    set(SRC_STANDALONE
        ${DIR_STANDALONE}/ultramulti.c
        ${ULTRAMULTI_HEADER}
        ${ULTRAMULTI_MODE_SRC}
        ${ULTRAMULTI_EXTRA_SRC})
endif ()
