// Generated Code Do Not Modify
package org.allbinary.logic.visual.media;

//import javax.imageio.ImageIO;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class MediaIOUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new MediaIOUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : MediaIOUtil;
    private static function get_instance() : MediaIOUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : MediaIOUtil
    #else
    private static final instance : MediaIOUtil = new MediaIOUtil()
    #end
    ;
    public static function getInstance() : MediaIOUtil {
        return MediaIOUtil.instance;
    }

    public function getReaderFormatNames() : haxe.ds.Vector<String> {
        return ImageIO.getReaderFormatNames();
    }

    public function getWriterFormatNames() : haxe.ds.Vector<String> {
        return ImageIO.getWriterFormatNames();
    }

    public function new() {
    }
}

