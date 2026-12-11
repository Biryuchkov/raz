@echo off
REM Run from the OSGeo4W Shell (QGIS 3) in the plugin directory
pyrcc5 -o resources_rc.py resources.qrc
call pyuic5.bat --from-imports -o route_ui.py ui\route.ui
call pyuic5.bat --from-imports -o zone_ui.py ui\zone.ui
pylupdate5  raz.py route.py ui\route.ui route_worker.py zone.py ui\zone.ui zone_worker.py -ts i18n\raz_ru_RU.ts
lrelease i18n\raz_ru_RU.ts