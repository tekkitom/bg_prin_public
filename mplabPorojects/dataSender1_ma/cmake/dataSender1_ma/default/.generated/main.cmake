include("${CMAKE_CURRENT_LIST_DIR}/rule.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/file.cmake")

set(dataSender1_ma_default_library_list )

set(OUTPUT_SUFFIX elf)
# Handle files with suffix (s|as|asm|AS|ASM|As|aS|Asm), for group default-XC8
if(dataSender1_ma_default_default_XC8_FILE_TYPE_assemble)
add_library(dataSender1_ma_default_default_XC8_assemble OBJECT ${dataSender1_ma_default_default_XC8_FILE_TYPE_assemble})
    dataSender1_ma_default_default_XC8_assemble_rule(dataSender1_ma_default_default_XC8_assemble)
    list(APPEND dataSender1_ma_default_library_list "$<TARGET_OBJECTS:dataSender1_ma_default_default_XC8_assemble>")

endif()

# Handle files with suffix S, for group default-XC8
if(dataSender1_ma_default_default_XC8_FILE_TYPE_assemblePreprocess)
add_library(dataSender1_ma_default_default_XC8_assemblePreprocess OBJECT ${dataSender1_ma_default_default_XC8_FILE_TYPE_assemblePreprocess})
    dataSender1_ma_default_default_XC8_assemblePreprocess_rule(dataSender1_ma_default_default_XC8_assemblePreprocess)
    list(APPEND dataSender1_ma_default_library_list "$<TARGET_OBJECTS:dataSender1_ma_default_default_XC8_assemblePreprocess>")

endif()

# Handle files with suffix [cC], for group default-XC8
if(dataSender1_ma_default_default_XC8_FILE_TYPE_compile)
add_library(dataSender1_ma_default_default_XC8_compile OBJECT ${dataSender1_ma_default_default_XC8_FILE_TYPE_compile})
    dataSender1_ma_default_default_XC8_compile_rule(dataSender1_ma_default_default_XC8_compile)
    list(APPEND dataSender1_ma_default_library_list "$<TARGET_OBJECTS:dataSender1_ma_default_default_XC8_compile>")

endif()

# Handle files with suffix elf, for group default-XC8
if(dataSender1_ma_default_default_XC8_FILE_TYPE_objcopy_avr)
add_library(dataSender1_ma_default_default_XC8_objcopy_avr OBJECT ${dataSender1_ma_default_default_XC8_FILE_TYPE_objcopy_avr})
    dataSender1_ma_default_default_XC8_objcopy_avr_rule(dataSender1_ma_default_default_XC8_objcopy_avr)
    list(APPEND dataSender1_ma_default_library_list "$<TARGET_OBJECTS:dataSender1_ma_default_default_XC8_objcopy_avr>")

endif()


# Main target for this project
add_executable(dataSender1_ma_default_image_9BZXECRn ${dataSender1_ma_default_library_list})

set_target_properties(dataSender1_ma_default_image_9BZXECRn PROPERTIES
    OUTPUT_NAME "default"
    SUFFIX ".elf"
    ADDITIONAL_CLEAN_FILES "${output_extensions}"
    RUNTIME_OUTPUT_DIRECTORY "${dataSender1_ma_default_output_dir}")
target_link_libraries(dataSender1_ma_default_image_9BZXECRn PRIVATE ${dataSender1_ma_default_default_XC8_FILE_TYPE_link})
# Add the link options from the rule file.
dataSender1_ma_default_link_rule( dataSender1_ma_default_image_9BZXECRn)


#Add objcopy steps
dataSender1_ma_default_objcopy_avr_rule(dataSender1_ma_default_image_9BZXECRn)

