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

import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.opengles.GL10;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonSeps;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class CompositeShaderUpdater extends ShaderUpdater {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instanceC = new CompositeShaderUpdater(StringUtil.getInstance().getArrayInstance(), StringUtil.getInstance().getArrayInstance(), StringUtil.getInstance().getArrayInstance(), NullUtil.getInstance().NULL_INT_ARRAY);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final commonSeps : CommonSeps;
    public final shaderStrings : ShaderStrings;
    #if cpp
    private static var jvalue_instanceC : CompositeShaderUpdater;
    private static function get_instanceC() : CompositeShaderUpdater { ensureJavaStaticFields(); return jvalue_instanceC; }
    private static var instanceC(get, never) : CompositeShaderUpdater
    #else
    private static final instanceC : CompositeShaderUpdater = new CompositeShaderUpdater(StringUtil.getInstance().getArrayInstance(), StringUtil.getInstance().getArrayInstance(), StringUtil.getInstance().getArrayInstance(), NullUtil.getInstance().NULL_INT_ARRAY)
    #end
    ;
    public static function getInstance() : CompositeShaderUpdater {
        return CompositeShaderUpdater.instanceC;
    }

    public final uniformBlockHandleArray : haxe.ds.Vector<Int>;
    public final uniformBlockArray : haxe.ds.Vector<String>;
    public final uniformHandleArray : haxe.ds.Vector<Int>;
    public final uniformArray : haxe.ds.Vector<String>;
    public final attributeHandleArray : haxe.ds.Vector<Int>;
    public final attributeArray : haxe.ds.Vector<String>;
    public function new(uniformBlockArray : haxe.ds.Vector<String>, uniformArray : haxe.ds.Vector<String>, attributeArray : haxe.ds.Vector<String>, attributeHandleArray : haxe.ds.Vector<Int>) {
        super();
        this.commonSeps = CommonSeps.getInstance();
        this.shaderStrings = ShaderStrings.getInstance();
        this.uniformBlockArray = uniformBlockArray;
        this.uniformBlockHandleArray = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.uniformBlockArray.length) 0]);
        this.uniformArray = uniformArray;
        this.uniformHandleArray = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.uniformArray.length) 0]);
        this.attributeArray = attributeArray;
        this.attributeHandleArray = attributeHandleArray;
    }

    public override function onSurfaceCreated(...args : Dynamic) : Dynamic {
        if (args.length == 3 && (args[0] == null || Std.isOfType(args[0], GL10)) && (args[1] == null || Std.isOfType(args[1], EGLConfig)) && Std.isOfType(args[2], Int)) {
            this.onSurfaceCreated_GL10_EGLConfig_int(args[0], args[1], args[2]);
            return null;
        }
        return super.onSurfaceCreated(...args);
    }

    public function onSurfaceCreated_GL10_EGLConfig_int(gl : GL10, eglConfig : EGLConfig, programHandle : Int) : Void {
    }

    public function onSurfaceDestroyed(gl : GL10) : Void {
    }

}

