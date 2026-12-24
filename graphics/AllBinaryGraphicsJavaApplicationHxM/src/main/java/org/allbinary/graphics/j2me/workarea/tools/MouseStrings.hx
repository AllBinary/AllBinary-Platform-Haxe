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
package org.allbinary.graphics.j2me.workarea.tools;

import org.allbinary.string.CommonSeps;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class MouseStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new MouseStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : MouseStrings;
    private static function get_instance() : MouseStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : MouseStrings
    #else
    private static final instance : MouseStrings = new MouseStrings()
    #end
    ;
    public static function getInstance() : MouseStrings {
        return MouseStrings.instance;
    }

    public final MOUSE_PRESSED : String = "mousePressed";
    public final MOUSE_RELEASED : String = "mouseReleased";
    public final MOUSE_CLICKED : String = "mouseClicked";
    public final MOUSE_DRAGGED : String = "mouseDragged";
    public final MOUSE_MOVED : String = "mouseMoved";
    public final MOUSE_PRESSED_LABEL : String = "MousePressed" + jre.lang.JavaField.text(CommonSeps.getInstance().COLON_SEP);
    public final MOUSE_RELEASED_LABEL : String = "MouseReleased" + jre.lang.JavaField.text(CommonSeps.getInstance().COLON_SEP);
    public final MOUSE_CLICKED_LABEL : String = "MouseClicked" + jre.lang.JavaField.text(CommonSeps.getInstance().COLON_SEP);
    public final MOUSE_DRAGGED_LABEL : String = "MouseDragged" + jre.lang.JavaField.text(CommonSeps.getInstance().COLON_SEP);
    public final MOUSE_MOVED_LABEL : String = "MouseMoved" + jre.lang.JavaField.text(CommonSeps.getInstance().COLON_SEP);
    public function new() {
    }
}

