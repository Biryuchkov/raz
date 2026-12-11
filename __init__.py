# -*- coding: utf-8 -*-
def classFactory(iface):
    from .raz import Raz
    return Raz(iface)
