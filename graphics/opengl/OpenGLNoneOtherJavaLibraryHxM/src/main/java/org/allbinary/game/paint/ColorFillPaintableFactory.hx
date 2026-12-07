/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package org.allbinary.game.paint;

import org.allbinary.graphics.color.BasicColor;
import org.allbinary.logic.system.os.GenericOperatingSystem;
import org.allbinary.logic.system.os.OperatingSystemFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ColorFillPaintableFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ColorFillPaintableFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ColorFillPaintableFactory;
    private static function get_instance() : ColorFillPaintableFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ColorFillPaintableFactory
    #else
    private static final instance : ColorFillPaintableFactory = new ColorFillPaintableFactory()
    #end
    ;
    public static function getInstance() : ColorFillPaintableFactory {
        return ColorFillPaintableFactory.instance;
    }

    public function getInstanceFor(basicColor : BasicColor, forThreedCanvas : Bool) : ColorFillBasePaintable {
        final operatingSystem : GenericOperatingSystem = OperatingSystemFactory.getInstance().getOperatingSystemInstance();
        if (operatingSystem.isOverScan()) {
            return new OverScanColorFillPaintable(basicColor);
        } else {
            return new ColorFillPaintable(basicColor);
        }
    }

    public function new() {
    }
}

