cmake_minimum_required(VERSION 3.16)

project(TenPlayer LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTOUIC ON)
set(CMAKE_AUTORCC ON)

find_package(Qt6 REQUIRED COMPONENTS
    Core
    Quick
    Sql
    QuickControls2
    Multimedia
)

set(SOURCES
    main.cpp
    CXX/albumloader.cpp
    CXX/artistloader.cpp
    CXX/databasemanager.cpp
    CXX/loader.cpp
    CXX/queueloader.cpp
    CXX/songloader.cpp
    CXX/activeinfo.cpp
    CXX/playlistloader.cpp
    CXX/recentlyaddedloader.cpp
    CXX/recentlyplayedloader.cpp
    CXX/pathmanager.cpp
    CXX/statusmanager.cpp
    CXX/trackmanager.cpp
    CXX/mainmanager.cpp
    CXX/tagdata.cpp
    CXX/library.cpp
    CXX/detailsmanager.cpp
    CXX/mediaplayer.cpp
    CXX/coloralt.cpp
    CXX/colorextractor.cpp
    CXX/qmediaplaylist.cpp
    CXX/qmediaplaylist_p.cpp
    CXX/qplaylistfileparser.cpp
)

set(HEADERS
    CXX/albumloader.h
    CXX/artistloader.h
    CXX/databasemanager.h
    CXX/loader.h
    CXX/model.h
    CXX/queueloader.h
    CXX/songloader.h
    CXX/structs.h
    CXX/activeinfo.h
    CXX/playlistloader.h
    CXX/recentlyaddedloader.h
    CXX/recentlyplayedloader.h
    CXX/pathmanager.h
    CXX/statusmanager.h
    CXX/trackmanager.h
    CXX/mainmanager.h
    CXX/tagdata.h
    CXX/detailsmanager.h
    CXX/mediaplayer.h
    CXX/coloralt.h
    CXX/colorextractor.h
    CXX/qmediaplaylist.h
    CXX/qmediaplaylist_p.h
    CXX/qplaylistfileparser.h
)

qt_add_resources(RESOURCES qml.qrc)

qt_add_executable(TenPlayer
    ${SOURCES}
    ${HEADERS}
    ${RESOURCES}
)

target_link_libraries(TenPlayer PRIVATE
    Qt6::Core
    Qt6::Quick
    Qt6::Sql
    Qt6::QuickControls2
    Qt6::Multimedia
    tag
)

install(TARGETS TenPlayer DESTINATION /opt/TenPlayer/bin)
