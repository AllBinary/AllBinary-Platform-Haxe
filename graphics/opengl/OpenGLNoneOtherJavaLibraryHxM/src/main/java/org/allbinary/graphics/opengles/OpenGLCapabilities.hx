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
package org.allbinary.graphics.opengles;

import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class OpenGLCapabilities {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OpenGLCapabilities();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OpenGLCapabilities;
    private static function get_instance() : OpenGLCapabilities { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OpenGLCapabilities
    #else
    private static final instance : OpenGLCapabilities = new OpenGLCapabilities()
    #end
    ;
    public static function getInstance() : OpenGLCapabilities {
        return OpenGLCapabilities.instance;
    }

    public final CUSTOM_GL_SURFACE_VIEW : Bool = true;
    public final VERSION_1_0 : String = "1.0";
    public final VERSION_1_1 : String = "1.1";
    public final VERSION_2_0 : String = "2.0";
    public final VERSION_3_0 : String = "3.0";
    public final VERSION_3_1 : String = "3.1";
    public final VERSION_3_2 : String = "3.2";
    public final VERSION_HIGHER_THAN_EXISTS : String = "999.999";
    private var glVersion : String = StringUtil.getInstance().EMPTY_STRING;
    public var shaderVersion : Int = 0;
    public var glInstanceVersion : String = StringUtil.getInstance().EMPTY_STRING;
    public var maxTextureSize : Int = 64;
    public function new() {
    }

    public function isInitialized() : Bool {
        return true;
    }

    public function initCapabilities(gl : Any) : Void {
    }

    public function isGlExtensionDrawTexture() : Bool {
        return false;
    }

    public function getGlVersion() : String {
        return this.glVersion;
    }

    public function isVertexBufferObjectSupport() : Bool {
        return false;
    }

    public function isTextureSizeValid(widthAndHeight : Int) : Bool {
        return true;
    }

}

