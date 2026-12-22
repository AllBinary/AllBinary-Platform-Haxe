// Generated Code Do Not Modify
package org.allbinary.graphics.opengles;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class RenderQualityStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_INSTANCE = new RenderQualityStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_INSTANCE : RenderQualityStrings;
    private static function get_INSTANCE() : RenderQualityStrings { ensureJavaStaticFields(); return jvalue_INSTANCE; }
    private static var INSTANCE(get, never) : RenderQualityStrings
    #else
    private static final INSTANCE : RenderQualityStrings = new RenderQualityStrings()
    #end
    ;
    public function new() {
    }

    public static function getInstance() : RenderQualityStrings {
        return RenderQualityStrings.INSTANCE;
    }

    public final JOGL : String = "JOGL";
    public final DETAIL : String = "detail";
    public final CAMERA_BACK : String = "cameraBack";
    public final CAR_GLOW : String = "carGlow";
    public final SAMPLER : String = "myTexture";
    public final LIGHT_POSITION : String = "lightPos";
    public final LIGHT_COLOR : String = "lightColor";
    public final CAMERA_POSITION : String = "cameraPos";
    public final DIMENSION_SEPARATOR : String = "x";
    public final BEGIN_METHOD : String = "begin";
    public final LINKED_PROGRAM : String = " linked=true program=";
    public final SHADER_LABEL : String = " shader=";
    public final CREATE_METHOD : String = "create";
    public final LINK_FAILURE : String = "Failed to link ";
    public final ES3_REQUIRED : String = "Expected an ES 3 context, got major version ";
    public final LEGACY_CACHED : String = " quality=Legacy cached=true";
    public final AUTOMATIC_METHOD : String = "automatic";
}

