/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2022 AllBinary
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
package org.allbinary.graphics.displayable.screen;

import org.allbinary.game.paint.AboutPaintable;
import org.allbinary.graphics.paint.NullPaintable;
import org.allbinary.graphics.paint.Paintable;
import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AboutPaintableFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AboutPaintableFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AboutPaintableFactory;
    private static function get_instance() : AboutPaintableFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AboutPaintableFactory
    #else
    private static final instance : AboutPaintableFactory = new AboutPaintableFactory()
    #end
    ;
    public static function getInstance() : AboutPaintableFactory {
        return AboutPaintableFactory.instance;
    }

    public function new() {
        final INFO : haxe.ds.Vector<String> = haxe.ds.Vector.fromArrayCopy((["Built with the", "AllBinary Platform", StringUtil.getInstance().EMPTY_STRING, "Comments or Questions:", "support@allbinary.com"] : Array<String>));
        final DEVELOPERS : haxe.ds.Vector<String> = haxe.ds.Vector.fromArrayCopy((["Developed By:", "Travis Berthelot"] : Array<String>));
        this.paintableArray = AboutPaintable.getInstance(INFO, DEVELOPERS).getPaintableArrayInstance();
    }

    public var paintableArray : haxe.ds.Vector<Paintable> = haxe.ds.Vector.fromArrayCopy(([NullPaintable.getInstance()] : Array<Paintable>));
}

