
project(chapter_01)


file(GLOB SRC_FILES src/*.cpp)


foreach(src_file ${SRC_FILES})
    get_filename_component(exec_name ${src_file} NAME_WE) 
    add_executable(${exec_name} ${src_file})
endforeach()
