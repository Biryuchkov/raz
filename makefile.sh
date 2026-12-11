#!/bin/sh

pyrcc5 -o resources_rc.py resources.qrc
pyuic5 --from-imports -o route_ui.py ui/route.ui
pyuic5 --from-imports -o zone_ui.py ui/zone.ui
pylupdate5 raz.py route.py ui/route.ui route_worker.py zone.py ui/zone.ui zone_worker.py -ts i18n/raz_ru_RU.ts
lrelease i18n/raz_ru_RU.ts
