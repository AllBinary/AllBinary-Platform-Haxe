// Generated Code Do Not Modify
package org.allbinary.game.configuration.feature;

import javax.microedition.lcdui.Canvas;
import org.allbinary.game.commands.GameCommandsFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class MultiPlayerGameFeatureFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new MultiPlayerGameFeatureFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : MultiPlayerGameFeatureFactory;
    private static function get_instance() : MultiPlayerGameFeatureFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : MultiPlayerGameFeatureFactory
    #else
    private static final instance : MultiPlayerGameFeatureFactory = new MultiPlayerGameFeatureFactory()
    #end
    ;
    public static function getInstance() : MultiPlayerGameFeatureFactory {
        return MultiPlayerGameFeatureFactory.instance;
    }

    public function new() {
    }

    public function addCommands(anyType : Any) : Void {
        final gameCommandsFactory : GameCommandsFactory = GameCommandsFactory.getInstance();
        final canvas : Canvas = (cast anyType : Canvas);
        canvas.addCommand(gameCommandsFactory.QUIT_COMMAND);
    }

}

