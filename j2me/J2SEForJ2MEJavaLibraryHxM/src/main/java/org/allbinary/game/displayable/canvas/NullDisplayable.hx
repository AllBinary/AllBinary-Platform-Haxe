// Generated Code Do Not Modify
package org.allbinary.game.displayable.canvas;

import javax.microedition.lcdui.Canvas;
import javax.microedition.lcdui.Graphics;
import org.allbinary.canvas.BaseGameStatistics;
import org.allbinary.canvas.GameStatisticsFactory;

//J2SEForJ2ME
#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullDisplayable extends Canvas {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new NullDisplayable();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : NullDisplayable;
    private static function get_SINGLETON() : NullDisplayable { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : NullDisplayable
    #else
    private static final SINGLETON : NullDisplayable = new NullDisplayable()
    #end
    ;
    public static function getInstance() : NullDisplayable {
        return NullDisplayable.SINGLETON;
    }

    public function new() {
        super();
        this.baseGameStatistics = GameStatisticsFactory.getInstance();
    }

    private final baseGameStatistics : BaseGameStatistics;
    public function paint(graphics : Graphics) : Void {
        this.baseGameStatistics.nextRefresh();
    }

}

