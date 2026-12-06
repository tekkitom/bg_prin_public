# The following variables contains the files used by the different stages of the build process.
set(dataSender1_ma_default_default_XC8_FILE_TYPE_assemble)
set_source_files_properties(${dataSender1_ma_default_default_XC8_FILE_TYPE_assemble} PROPERTIES LANGUAGE ASM)

# For assembly files, add "." to the include path for each file so that .include with a relative path works
foreach(source_file ${dataSender1_ma_default_default_XC8_FILE_TYPE_assemble})
        set_source_files_properties(${source_file} PROPERTIES INCLUDE_DIRECTORIES "$<PATH:NORMAL_PATH,$<PATH:REMOVE_FILENAME,${source_file}>>")
endforeach()

set(dataSender1_ma_default_default_XC8_FILE_TYPE_assemblePreprocess)
set_source_files_properties(${dataSender1_ma_default_default_XC8_FILE_TYPE_assemblePreprocess} PROPERTIES LANGUAGE ASM)

# For assembly files, add "." to the include path for each file so that .include with a relative path works
foreach(source_file ${dataSender1_ma_default_default_XC8_FILE_TYPE_assemblePreprocess})
        set_source_files_properties(${source_file} PROPERTIES INCLUDE_DIRECTORIES "$<PATH:NORMAL_PATH,$<PATH:REMOVE_FILENAME,${source_file}>>")
endforeach()

set(dataSender1_ma_default_default_XC8_FILE_TYPE_compile "${CMAKE_CURRENT_SOURCE_DIR}/../../../main.c")
set_source_files_properties(${dataSender1_ma_default_default_XC8_FILE_TYPE_compile} PROPERTIES LANGUAGE C)
set(dataSender1_ma_default_default_XC8_FILE_TYPE_link)
set(dataSender1_ma_default_default_XC8_FILE_TYPE_objcopy_avr)
set(dataSender1_ma_default_image_name "default.elf")
set(dataSender1_ma_default_image_base_name "default")

# The output directory of the final image.
set(dataSender1_ma_default_output_dir "${CMAKE_CURRENT_SOURCE_DIR}/../../../out/dataSender1_ma")

# The full path to the final image.
set(dataSender1_ma_default_full_path_to_image ${dataSender1_ma_default_output_dir}/${dataSender1_ma_default_image_name})

# Potential output file extensions
set(output_extensions
    .hex
    .hxl
    .mum
    .o
    .sdb
    .sym
    .cmf)
list(TRANSFORM output_extensions PREPEND "${dataSender1_ma_default_output_dir}/${dataSender1_ma_default_image_base_name}")
