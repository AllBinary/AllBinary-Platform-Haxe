/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
package org.allbinary.graphics.opengles.shader;

import javax.microedition.khronos.opengles.GL10;
import org.allbinary.string.CommonStrings;
import org.allbinary.util.BasicArrayList;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ShaderManager {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ShaderManager(-1, -1);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ShaderManager;
    private static function get_instance() : ShaderManager { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ShaderManager
    #else
    private static final instance : ShaderManager = new ShaderManager(-1, -1)
    #end
    ;
    public static function getInstance() : ShaderManager {
        return ShaderManager.instance;
    }

    public final commonStrings : CommonStrings = CommonStrings.getInstance();
    public final LOAD_SHADER : String = "loadShader";
    public final __VERSION__ : String = "__VERSION__";
    public final GL_VERTEX_SHADER : Int;
    public final GL_FRAGMENT_SHADER : Int;
    public function new(GL_VERTEX_SHADER : Int, GL_FRAGMENT_SHADER : Int) {
        this.GL_VERTEX_SHADER = GL_VERTEX_SHADER;
        this.GL_FRAGMENT_SHADER = GL_FRAGMENT_SHADER;
    }

    public function load(gl : GL10, resource : String, shaderAsStringArray : haxe.ds.Vector<String>, shaderType : Int) : Int {
        return -1;
    }

    public function loadShader(gl : GL10, resource : String, stringList : BasicArrayList, shaderType : Int) : Int {
        return -1;
    }

}

